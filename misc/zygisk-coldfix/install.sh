#!/usr/bin/env bash
set -euo pipefail
# Run the mutating entry under the preview and file-report supervisor.
entry=$(realpath -e -- "$0")
if [[ ${ACC_DEPLOY_AUDITOR:-} != "$PPID:$entry" ]]; then
    audit="${entry%/*}/deploy-audit.py"
    exec python3 -B "$audit" coldfix "$entry" install "$@"
fi
[ "$(id -u)" = 0 ] || { echo "请用 sudo 运行: sudo bash $0"; exit 1; }
HERE=$(cd "$(dirname "$0")" && pwd)
KDIR=/var/lib/waydroid-acc/runtime/kernelsu
data=$(sh "$HERE/session-data.sh")
ADB=$data/adb
DST=$ADB/ksud
ZY=$ADB/modules/zygisksu
BK=/var/lib/waydroid-acc/backups/kernelsu-coldfix/ksud-orig.bak
mkdir -p "$KDIR"
install -d -m700 /var/lib/waydroid-acc/backups "${BK%/*}"
# The recorded /data path identifies the Android installation that owns the backup.
if [[ -f $KDIR/data-root ]]; then
  [[ $(cat "$KDIR/data-root") == "$data" ]] || { echo "Backup belongs to a different /data" >&2; exit 1; }
elif [[ -e $BK ]]; then
  echo "Legacy backup has no /data identity; verify its origin before recording data-root (see README)." >&2; exit 1
fi
[[ -f $DST && ! -L $DST ]] || { echo "Expected a regular /data/adb/ksud" >&2; exit 1; }
printf '%s\n' "$data" > "$KDIR/data-root"
install -m755 "$HERE/session-data.sh" "$KDIR/session-data.sh"
# The first installation saves the original ksud for uninstall.
if [ -f "$DST" ] && [ ! -f "$BK" ]; then
  cp -a "$DST" "$BK"
  echo "已备份原 ksud -> $BK"
fi
cp -f "$HERE/ksud" "$KDIR/ksud-coldfix"; chmod 0755 "$KDIR/ksud-coldfix"
cp -f "$HERE/apply-ksud-fix.sh" "$KDIR/apply-ksud-fix.sh"; chmod 0755 "$KDIR/apply-ksud-fix.sh"
mkdir -p /etc/systemd/system/waydroid-container.service.d
cp -f "$HERE/10-ksud-coldfix.conf" /etc/systemd/system/waydroid-container.service.d/10-ksud-coldfix.conf
systemctl daemon-reload
"$KDIR/apply-ksud-fix.sh"
rm -f "$ZY/disable" "$ADB/zygisksu/.injecting" "$ADB/zygisksu/.abort_msg"
echo "已安装。当前部署的 ksud:"; sha256sum "$DST"
if [ -f "$BK" ]; then echo "原 ksud 备份:"; sha256sum "$BK"; fi
echo "下一步: sudo waydroid-acc-start 冷启动"
