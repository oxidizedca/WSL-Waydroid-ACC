#!/bin/sh
SRC=/var/lib/waydroid-acc/runtime/kernelsu/ksud-coldfix
KDIR=/var/lib/waydroid-acc/runtime/kernelsu
# Maintenance applies when the active session mounts the recorded Android /data.
data=$(sh "$KDIR/session-data.sh") && [ "$data" = "$(cat "$KDIR/data-root")" ] || {
  echo "Skipping maintenance: no matching Waydroid /data" >&2; exit 0;
}
DST=$data/adb/ksud
if [ -f "$SRC" ] && [ -f "$DST" ] && [ ! -L "$DST" ]; then
  cp -f "$SRC" "$DST" && chmod 0755 "$DST"
fi
exit 0
