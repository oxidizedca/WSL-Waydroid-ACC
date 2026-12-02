#!/usr/bin/env bash
set -euo pipefail
# Run the mutating entry under the preview and file-report supervisor.
entry=$(realpath -e -- "$0")
if [[ ${ACC_DEPLOY_AUDITOR:-} != "$PPID:$entry" ]]; then
    audit="${entry%/*}/deploy-audit.py"
    exec python3 -B "$audit" coldfix "$entry" uninstall "$@"
fi
[ "$(id -u)" = 0 ] || { echo "请用 sudo 运行: sudo bash $0"; exit 1; }
KDIR=/var/lib/waydroid-acc/runtime/kernelsu
HERE=$(cd "$(dirname "$0")" && pwd)
data=$(sh "$HERE/session-data.sh")
[[ -f $KDIR/data-root && $(cat "$KDIR/data-root") == "$data" ]] || {
  echo "Backup is unbound or belongs to another /data; refusing restore (see README)." >&2; exit 1;
}
DST=$data/adb/ksud
[[ -f $DST && ! -L $DST ]] || { echo "Unexpected /data/adb/ksud target" >&2; exit 1; }
BK=/var/lib/waydroid-acc/backups/kernelsu-coldfix/ksud-orig.bak
rm -f /etc/systemd/system/waydroid-container.service.d/10-ksud-coldfix.conf
systemctl daemon-reload
rm -f "$KDIR/ksud-coldfix" "$KDIR/apply-ksud-fix.sh" "$KDIR/session-data.sh"
if [ -f "$BK" ]; then
  cp -f "$BK" "$DST"; chmod 0755 "$DST"
  echo "已从备份恢复原 ksud:"; sha256sum "$DST"
else
  echo "警告: 未找到原 ksud 备份 ($BK)，/data/adb/ksud 未改动" >&2
fi
echo "已卸载"
