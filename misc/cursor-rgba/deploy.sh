#!/usr/bin/env bash
# Stage libgui beside its writable overlay target and rename it into place.
set -euo pipefail
die(){ echo "Error: $*" >&2; exit 1; }
[[ $# == 1 && $1 =~ ^(verify|install|restore)$ ]] || die "Usage: $0 verify|install|restore"
action=$1
# Run the mutating entry under the preview and file-report supervisor.
if [[ $action != verify ]]; then
    entry=$(realpath -e -- "$0")
    if [[ ${ACC_DEPLOY_AUDITOR:-} != "$PPID:$entry" ]]; then
        audit="${entry%/*}/deploy-audit.py"
        [[ -f $audit ]] || audit="${entry%/*}/../../scripts/deploy-audit.py"
        exec python3 -B "$audit" cursor "$entry" "$action" "$@"
    fi
fi
here=$(cd -- "$(dirname -- "$0")" && pwd -P)
base=/var/lib/waydroid
target=$base/overlay_rw/system/system/lib64/libgui.so
save=/var/lib/waydroid-acc/backups/cursor-rgba
stock=e986596279e4259ad3ffbd74347cf403e4883f4faa4b52fa716fee416cad951a
fixed=f0c7a5f08c2fc7b3f6ba728512463d575466e55cec8f3256f854992ab07ac58c
hash(){ sha256sum < "$1" | cut -d' ' -f1; }
[[ $EUID == 0 ]] || die "Run as WSL root."
[[ -f $target && $(realpath -e -- "$target") == "$target" ]] || die "Expected a pre-existing regular Waydroid-ACC overlay library."
exec 9>/run/waydroid-acc-deploy.lock;flock -n 9 || die "Deployment in progress."
exec 8>/run/waydroid-acc-start.lock;flock -n 8 || die "Launch in progress."
cur=$(hash "$target");[[ $cur == "$stock" || $cur == "$fixed" ]] || die "Unknown upper-layer library; refusing to replace."
work=$(mktemp -d);tmp=
trap 'rm -rf -- "$work"; if [[ -n $tmp ]]; then rm -f -- "$tmp"; fi' EXIT
ref=$target
if [[ $cur == "$fixed" ]];then ref=$save/original.so;fi
[[ -f $ref && $(hash "$ref") == "$stock" ]] || die "Verified pre-fix library missing."
python3 "$here/make_libgui.py" "$ref" "$work/fixed.so"
if [[ $action == verify ]];then echo "Verified input and generated candidate; upper layer: $cur";exit 0;fi
want=$fixed;src=$work/fixed.so
if [[ $action == restore ]];then want=$stock;src=$ref;fi
if [[ $cur == "$want" ]];then echo "Upper layer already matches requested state.";exit 0;fi
[[ $(lxc-info -P "$base/lxc" -n waydroid -sH) == STOPPED ]] || die "Stop waydroid-container.service first."
if findmnt -rn -t overlay -M "$base/rootfs" >/dev/null;then die "Android overlay still mounted.";fi
if [[ $action == install ]];then
    install -d -m 700 "$save"
    if [[ ! -e $save/original.so ]];then
        cp --preserve=all "$target" "$work/original.so"
        install -m 600 "$work/original.so" "$save/original.so.new"
        mv -T "$save/original.so.new" "$save/original.so"
    fi
    [[ $(hash "$save/original.so") == "$stock" ]] || die "Unexpected backup."
fi
tmp=$(mktemp "$(dirname "$target")/.cursor-rgba.XXXXXXXX")
cp --preserve=all "$target" "$tmp";cat "$src" >"$tmp"
[[ $(hash "$tmp") == "$want" && $(hash "$target") == "$cur" ]] || die "Staging or current file mismatch."
mv -fT "$tmp" "$target";tmp=
echo "Installed $want in the writable overlay. Start Waydroid to load it."
