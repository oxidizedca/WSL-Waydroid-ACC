# Zygisk Next 冷启动自动加载修复（Waydroid + KernelSU）

本目录是一套让 Waydroid 冷启动后 Zygisk Next 模块自动加载的方案，包含源码补丁、校验清单和安装、卸载、验证脚本。脚本所需的配套 `ksud` 是单独输入，版本见 `SHA256SUMS`。

## 1. 解决的问题

Waydroid 冷启动（sudo waydroid-acc-start）后，已启用的 Zygisk Next 模块不会自动加载：必须在 KernelSU 管理器里手动“启用”再软重启才生效；而且管理器里显示“已启用”时，实际 daemon 并未运行（znctl 报 failed to connect / Last injection failed）。

容器启动时执行维护钩子，冷启动验证结果见下文。

## 2. 根因（三层）

1. cgroup v2 “无内部进程”规则：Waydroid 容器内 /sys/fs/cgroup 实际是宿主的 lxc.payload.waydroid，属于非全局 root 的内部 cgroup（subtree_control 已开启且下面有子组）。向它写 cgroup.procs 返回 EBUSY。KernelSU 的 switch_cgroups() 四个迁移目标（/acct、/dev/cg2_bpf、/sys/fs/cgroup、/dev/memcg/apps）在 Waydroid 下全部落空，于是模块脚本派生的守护进程留在了一次性 service 的 cgroup 里，被 Android init 的 cgroup.kill 整组杀掉，随后 zygote 才启动。
2. zygisk-next 自禁：daemon 被强杀后残留 /data/adb/zygisksu/.injecting 与 .abort_msg，下次 post-fs-data 阶段 daemon 一启动就判 Last injection failed 并 abort，同时写 /data/adb/modules/zygisksu/disable 自禁，之后每轮直接跳过。
3. 版本行为：单纯替换 /data/adb/ksud 会被 KernelSU Manager 重装/更新 APK 时用 APK 内置的 lib/x86_64/libksud.so 覆盖回旧版；zygisk-next 1.5.3 有模块文件完整性校验（verify1），改动模块内脚本会导致 Module files corrupted 拒载。

## 3. 实际修改内容

### 3.1 源码修改（KernelSU 用户态程序 ksud，非内核模块）

文件：userspace/ksud/src/utils.rs，函数 switch_cgroup。

- 原逻辑：直接向目标 cgroup 的 cgroup.procs 写 pid，失败静默忽略。
- 新逻辑：向 cgroup v2 root（/sys/fs/cgroup）写进程遇到 EBUSY 时，回退到专用叶子 cgroup /sys/fs/cgroup/ksu_daemon（先 mkdir，再写其中的 cgroup.procs）。叶子 cgroup 的 subtree_control 为空，不受“无内部进程”限制，可以容纳进程。
- 新增函数 switch_cgroup_v2_fallback(pid: u32) -> bool 实现上述回退。
- 同时把写 cgroup 失败的 errno 打到 stderr，便于诊断（本次一并包含的既有诊断改动）。

关键 diff（完整见 switch-cgroup-cgroupv2-fallback.patch）：

~~~diff
 fn switch_cgroup(grp: &str, pid: u32) {
     let path = Path::new(grp).join("cgroup.procs");
-    if !path.exists() {
-        return;
+    let result = match OpenOptions::new().append(true).open(path) {
+        Ok(mut file) => write!(file, "{pid}"),
+        Err(e) if e.kind() == NotFound => return,
+        Err(e) => Err(e),
+    };
+    // cgroup v2 no-internal-process：写内部 cgroup 返回 EBUSY 时回退叶子 cgroup
+    if let Err(ref err) = result {
+        if err.raw_os_error() == Some(libc::EBUSY)
+            && grp == "/sys/fs/cgroup"
+            && switch_cgroup_v2_fallback(pid)
+        { return; }
+    }
+    ...
+fn switch_cgroup_v2_fallback(pid: u32) -> bool {
+    let dir = Path::new("/sys/fs/cgroup/ksu_daemon");
+    if std::fs::create_dir_all(dir).is_err() { return false; }
+    let path = dir.join("cgroup.procs");
+    match OpenOptions::new().append(true).open(path) {
+        Ok(mut file) => write!(file, "{pid}").is_ok(),
+        Err(_) => false,
+    }
+}
~~~

产物：重新编译的 x86_64 Android 26 ksud，SHA-256 为 017bc9410f464ce7363261a7521659edb66ff05d5a95004cdbe10d3189deeb57（本目录 ksud）。

### 3.2 系统层面修改（由 install.sh 部署）

- /var/lib/waydroid-acc/runtime/kernelsu/ksud-coldfix：上面这份修复版 ksud 的副本。
- /var/lib/waydroid-acc/runtime/kernelsu/apply-ksud-fix.sh：把修复版写回 当前容器的 Android 数据目录下的 `adb/ksud`（即容器内 /data/adb/ksud）。
- /etc/systemd/system/waydroid-container.service.d/10-ksud-coldfix.conf：给 waydroid-container.service 增加
  [Service]
  ExecStartPre=/var/lib/waydroid-acc/runtime/kernelsu/apply-ksud-fix.sh
  作用：每次容器启动前自动重放修复版 ksud，抵消 Manager 重装 APK 的覆盖。
- 原 ksud 备份：install 首次运行会把安装前的 /data/adb/ksud 复制到 /var/lib/waydroid-acc/backups/kernelsu-coldfix/ksud-orig.bak，后续安装沿用这份备份。uninstall 用它恢复。
- 首次部署时清理 zygisk 失败标记：删除 /data/adb/modules/zygisksu/disable 和 /data/adb/zygisksu/.injecting、.abort_msg。

不改动：kernelsu.ko、Manager APK、任何模块文件；除上述 drop-in 外不改 systemd 主服务。

## 4. 脚本用法

安装、卸载和启动钩子从 Waydroid 的 `/var/lib/waydroid/lxc/waydroid/config_session` 解析实际挂入 Android `/data` 的宿主路径。安装时将其与备份绑定在 `/var/lib/waydroid-acc/runtime/kernelsu/data-root`，不使用调用者的 HOME。没有唯一挂载或路径改变时，启动钩子跳过维护；安装或恢复拒绝使用其他数据目录的备份。

旧版本的 `ksud-orig.bak` 可能没有配套的 `data-root`。若仍保留旧脚本，宜先按原配置卸载并归档这份备份。也可用 `sudo sh misc/zygisk-coldfix/session-data.sh` 只读查看候选数据目录，**人工确认旧备份确实来自该目录后**，才将这个规范绝对路径作为单行写入上述 root 所有的 `data-root`。无法确认时保留备份，不将其用于另一实例。

写入操作需要 `sudo`。脚本先预览修改范围；在 `Continue? [y/N]` 输入 `y` 或 `yes` 后才开始。终端实时显示输出和错误，结束时打印结果、退出码和脚本旁的 `deploy-*.log` 路径。权限不足、取消或只读检查均不创建部署日志。

下列命令从 WSL 中的仓库根目录执行。

### install.sh —— 安装

    sudo bash misc/zygisk-coldfix/install.sh

依次执行：
1. 首次安装：把安装前的 /data/adb/ksud 备份到 /var/lib/waydroid-acc/backups/kernelsu-coldfix/ksud-orig.bak（备份已存在则跳过，不覆盖）
2. 复制 ksud、apply-ksud-fix.sh 到 /var/lib/waydroid-acc/runtime/kernelsu/
3. 复制 10-ksud-coldfix.conf 到 /etc/systemd/system/waydroid-container.service.d/
4. systemctl daemon-reload
5. 立即执行一次 apply-ksud-fix.sh（把修复版写回 /data/adb/ksud）
6. 删除 zygisksu/disable 与 /data/adb/zygisksu/{.injecting,.abort_msg}
7. 打印当前部署的 ksud 与原版备份的哈希

安装完成后执行一次冷启动即可：sudo waydroid-acc-start

### uninstall.sh —— 卸载 / 回退

    sudo bash misc/zygisk-coldfix/uninstall.sh

依次执行：
1. 删除 drop-in 并 systemctl daemon-reload
2. 删除 /var/lib/waydroid-acc/runtime/kernelsu/{ksud-coldfix,apply-ksud-fix.sh}
3. 若存在安装时备份的 ksud-orig.bak，则用它恢复 /data/adb/ksud；否则给出警告、不改动 /data/adb/ksud

### verify.sh —— 冷启动后验证

    sudo bash misc/zygisk-coldfix/verify.sh

输出 boot_completed、zygote/zygote_secondary 状态、zn-daemon 的 pid、ksu_daemon 内的进程列表、以及 znctl status。
通过判据：zygote_states:2、inject_state:1、modules_with_issue:0，ksu_daemon 内有进程，zn-daemon 的 pid 非空。

## 5. 文件清单

- ksud：安装输入（单独准备，与清单中的 017bc941... 匹配）
- switch-cgroup-cgroupv2-fallback.patch：utils.rs 源码补丁（相对基线 4e752f94，含既有诊断改动）
- apply-ksud-fix.sh：写回 /data/adb/ksud 的脚本
- 10-ksud-coldfix.conf：waydroid-container.service 的 drop-in
- install.sh / uninstall.sh / verify.sh：安装 / 卸载 / 验证
- SHA256SUMS：以上文件校验和

卸载时使用首次安装前保存的 ksud 副本。

## 6. 冷启动验证结果

- 连续 2 轮完整冷启动（sudo waydroid-acc-start）均自动加载：inject_state:1、zygote_states:2、modules_with_issue:0，disable 与 .injecting 均不出现，zn-daemon 存活于 ksu_daemon cgroup。
- 模拟 Manager 重装（把 /data/adb/ksud 覆盖回旧版 61b6a248）后冷启动：ksud 自动恢复为 017bc941，加载依旧成功。

## 7. 注意事项

- 日常直接用 sudo waydroid-acc-start 冷启动即可，不需要在管理器里点启用/软重启。
- Manager 重装或更新 APK 会把 /data/adb/ksud 覆盖成旧版，但下一次容器启动时 ExecStartPre 会自动恢复修复版，无需手动处理。
- 若某次异常导致 daemon 被杀，zygisk-next 仍可能写 disable 自禁；此时删除 /data/adb/modules/zygisksu/disable 再冷启动即可恢复。
- 不要修改 zygisk-next 模块目录内的文件（会触发完整性校验 verify1，报 Module files corrupted）。
- 备份 ksud-orig.bak 由 install 首次生成、uninstall 只读取不删除；如需彻底清理连同它一起删即可。
