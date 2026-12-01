#!/bin/sh
# Read the session's Android /data bind source from the LXC mount table.
set -eu
cfg=/var/lib/waydroid/lxc/waydroid/config_session
raw=$(awk '
    $1 == "lxc.mount.entry" && $2 == "=" && ($4 == "data" || $4 == "/data") {
        if ($3 !~ /^\// || $6 !~ /(^|,)(rbind|bind)(,|$)/) exit 1
        path=$3; count++
    }
    END { if (count != 1) exit 1; print path }
' "$cfg") || { echo "Expected one absolute /data bind in $cfg" >&2; exit 1; }
# LXC encodes spaces as \040 in fstab paths. Other escape sequences are unsupported.
raw=$(printf '%s\n' "$raw" | sed 's/\\040/ /g')
case "$raw" in *'\'*) echo "Unsupported escape in /data source" >&2; exit 1;; esac
data=$(realpath -e -- "$raw")
[ "$data" != / ] && [ -d "$data/adb" ] && [ ! -L "$data/adb" ] || exit 1
printf '%s\n' "$data"
