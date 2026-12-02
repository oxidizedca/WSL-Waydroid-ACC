#!/usr/bin/env bash
# Install or restore the framework patch in the Waydroid image's writable overlay.
set -euo pipefail
usage() { echo 'Usage: sudo bash deploy.sh {verify|install|restore}'; }
die() { echo "GPU boot warning: $*" >&2; exit 1; }
case ${1:-} in
    -h|--help) usage; exit 0 ;;
    verify|install|restore) [[ $# == 1 ]] || { usage >&2; exit 2; }; action=$1 ;;
    *) usage >&2; exit 2 ;;
esac
# Run the mutating entry under the preview and file-report supervisor.
if [[ $action != verify ]]; then
    entry=$(realpath -e -- "$0")
    if [[ ${ACC_DEPLOY_AUDITOR:-} != "$PPID:$entry" ]]; then
        audit="${entry%/*}/deploy-audit.py"
        [[ -f $audit ]] || audit="${entry%/*}/../../scripts/deploy-audit.py"
        exec python3 -B "$audit" gpu-warning "$entry" "$action" "$@"
    fi
fi
(( EUID == 0 )) || die "Run in WSL as root."
here=$(cd -P -- "$(dirname -- "$0")" && pwd)
base=/var/lib/waydroid
jar=system/framework/services.jar
rootfs=$base/rootfs
upper=$base/overlay_rw/system/system/framework
target=$upper/services.jar
launcher=/usr/local/sbin/waydroid-acc-start
stock=8c5b2d79045de041cde92f83d9949c15a4e7553216aa974f36e273c2da0711d2
patched=f1f8131ffa032e15eb8195ba3d5205d8f210b2e3f1de068aaa6c571f1faa465c
hash() { sha256sum < "$1" | cut -d' ' -f1; }
work=$(mktemp -d)
staged=
clean() {
    if mountpoint -q "$work/image"; then umount "$work/image" || return 1; fi
    [[ -z $staged ]] || rm -f -- "$staged"
    rm -rf -- "$work"
}
trap clean EXIT
mkdir "$work/image"
mount -t erofs -o loop,ro "$base/images/system.img" "$work/image"
cp -- "$work/image/$jar" "$work/stock.jar"
umount "$work/image"
[[ $(hash "$work/stock.jar") == "$stock" ]] || die "Unsupported system image; no files changed."
if [[ $action != restore ]]; then
    python3 "$here/make_services_jar.py" "$work/stock.jar" "$work/patched.jar"
    [[ $(hash "$work/patched.jar") == "$patched" ]] || die "Patch hash mismatch."
fi
if [[ $action == verify ]]; then
    echo "Verified stock and generated JAR; no installation or service change."
    exit 0
fi

[[ -x $launcher && -d $base/overlay_rw/system ]] || die "Expected the configured Waydroid-ACC installation."
exec 9>/run/waydroid-acc-deploy.lock
flock -n 9 || die "Another deployment is in progress."
exec 8>/run/waydroid-acc-start.lock
flock -n 8 || die "Another launch is in progress."
check_target() {
    [[ $(realpath -m -- "$target") == "$target" ]] || die "Unexpected symlink in writable layer."
    [[ ! -e $target || -f $target ]] || die "Unexpected file type in writable layer."
}
check_target
want=$stock; source_jar=$work/stock.jar
if [[ $action == install ]]; then want=$patched; source_jar=$work/patched.jar; fi
if findmnt -rn -t overlay -M "$rootfs" >/dev/null; then
    effective=$rootfs/$jar
elif [[ $action == restore && -f $target ]]; then
    effective=$target  # Offline restore reads the current JAR from the writable layer.
else
    die "Start Waydroid first; offline restore requires an existing writable-layer JAR."
fi
current=$(hash "$effective")
[[ $current == "$stock" || $current == "$patched" ]] || die "Unrecognized effective JAR; refusing to replace it."
if [[ $current == "$want" ]]; then echo "Already at requested version; no restart."; exit 0; fi

# Reconstruct the launch arguments from the saved window settings.
cfg=/run/waydroid-acc-window.env
args=()
if [[ -f $cfg ]]; then
    val() { sed -n "s/^$1=//p" "$cfg"; }
    width=$(val ACC_WIDTH); height=$(val ACC_HEIGHT); mode=$(val ACC_WINDOW_MODE); mouse=$(val ACC_MOUSE_MODE)
    width=${width:-1920}; height=${height:-1080}
    for axis in "$width" "$height"; do
        [[ $axis =~ ^[1-9][0-9]{0,3}$ ]] && (( axis >= 128 && axis <= 8192 )) || die "Unexpected resolution."
    done
    args=(-r "${width}x${height}")
    case ${mode:-free} in fix|ratio) args+=(-w "$mode");; free) :;; *) die "Unexpected window mode.";; esac
    case ${mouse:-pointer} in pointer|touch) args+=(-m "${mouse:-pointer}");; *) die "Unexpected mouse mode.";; esac
fi
store=/var/lib/waydroid-acc/backups/gpu-boot-warning
backup=$(mktemp -d "$store/services.XXXXXXXX")
cp --preserve=all -- "$effective" "$backup/before.jar"
[[ $(hash "$backup/before.jar") == "$current" ]] || die "Backup verification failed."
echo "Backup: $backup/before.jar"
systemctl stop waydroid-container.service
[[ $(lxc-info -P "$base/lxc" -n waydroid -sH) == STOPPED ]] || die "Container still running or status unknown."
if findmnt -rn -t overlay -M "$rootfs" >/dev/null; then die "Overlay still mounted; no replacement made."; fi
check_target
if [[ -e $target && $(hash "$target") != "$current" ]]; then die "Writable layer differs from backup; no replacement made."; fi
mkdir -p "$upper"
staged=$(mktemp "$upper/.services.XXXXXXXX")
cp --preserve=all -- "$backup/before.jar" "$staged"
cat "$source_jar" > "$staged"
[[ $(hash "$staged") == "$want" ]] || die "Staged hash mismatch."
mv -fT -- "$staged" "$target"
staged=
exec 8>&-  # The launcher takes its own start lock.
"$launcher" "${args[@]}" 9>&- || die "Launch failed. To recover stock, run this script with restore."
android=(lxc-attach -P "$base/lxc" -n waydroid --)
boot=$(timeout 6 "${android[@]}" getprop sys.boot_completed)
sum=$(timeout 15 "${android[@]}" sha256sum /system/framework/services.jar)
[[ $boot == 1 && ${sum%% *} == "$want" ]] || die "Boot or live JAR verification failed. Use restore to recover stock."
echo "Verified boot and /system/framework/services.jar: $want"
