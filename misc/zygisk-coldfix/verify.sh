#!/usr/bin/env bash
set -uo pipefail
[ "$(id -u)" = 0 ] || { echo "请用 sudo 运行: sudo bash $0"; exit 1; }
PKG="-P /var/lib/waydroid/lxc -n waydroid"
lxc-attach $PKG -- /system/bin/sh -c '
  echo boot_completed=$(getprop sys.boot_completed)
  echo zygote=$(getprop init.svc.zygote) zygote_secondary=$(getprop init.svc.zygote_secondary)
  echo zn-daemon_pid=$(pidof zn-daemon)
  echo ksu_daemon_procs:
  cat /sys/fs/cgroup/ksu_daemon/cgroup.procs 2>/dev/null || echo "(no ksu_daemon)"
  /data/adb/ksu/bin/znctl status 2>&1; echo znctl_exit=$?
'
