#!/usr/bin/env bash
# Prepare the checkout's pinned build tools under the invoking user's account.
set -euo pipefail
t=$(cd "$(dirname "$0")/../../toolchains" && pwd -P)
mkdir -p "$t"/{.downloads,installed}
exec 7>"$t/.downloads/prepare.lock"; flock 7
tmp=$(mktemp -d "$t/.downloads/prepare.XXXXXXXX"); trap 'rm -rf -- "$tmp"' EXIT
native_tmp=
cleanup(){ rm -rf -- "$tmp"; if [[ -n $native_tmp ]]; then rm -rf -- "$native_tmp"; fi; }
trap cleanup EXIT
usable(){
    case "$1" in
    android-ndk-r27c)
        grep -Eq '^Pkg.Revision *= *27\.2\.12479018[[:space:]]*$' "$2/source.properties" &&
        [[ -r $2/toolchains/llvm/prebuilt/linux-x86_64/sysroot/usr/include/EGL/Platform.h ]] &&
        "$2/toolchains/llvm/prebuilt/linux-x86_64/bin/clang-18" --version >/dev/null;;
    glslang-tools) "$2/usr/bin/glslang" --version >/dev/null;;
    *) return 1;;
    esac
}
seen=()
while read -r name hash url extra; do
    [[ -n $name && $name != \#* ]] || continue
    [[ $hash =~ ^[0-9a-f]{64}$ && $url == https://* && -z $extra && " ${seen[*]} " != *" $name "* ]] || exit 2
    case $name in android-ndk-r27c|glslang-tools) ;; *) echo "Unknown toolchain: $name" >&2; exit 2;; esac
    seen+=("$name"); dest="$t/installed/$name"
    if [[ -d $dest && -f $dest/.acc-source && $(<"$dest/.acc-source") == "$hash" ]] && usable "$name" "$dest"; then
        echo "Reusing $name"; continue
    fi
    archive="$t/.downloads/${url##*/}"
    if [[ ! -f $archive ]] || ! (cd "$t/.downloads"; printf '%s  %s\n' "$hash" "${url##*/}" | sha256sum -c --status); then
        curl --fail --location --silent --show-error --proto '=https' --proto-redir '=https' --retry 2 "$url" -o "$tmp/download"
        printf '%s  %s\n' "$hash" "$tmp/download" | sha256sum --strict -c -
        mv -fT "$tmp/download" "$archive"
    fi
    case $name in
    android-ndk-r27c)
        # The NDK has headers whose names differ only by case. On a case-insensitive
        # checkout, toolchains/ points to the copy extracted on Linux storage.
        touch "$tmp/CaseProbe"
        if [[ -e $tmp/caseprobe ]]; then
            key=$(printf '%s' "$t" | sha256sum | cut -c1-16)
            native="${XDG_CACHE_HOME:-$HOME/.cache}/wsl-waydroid-acc/toolchains/$key"
            mkdir -p "$native"
            native_tmp=$(mktemp -d "$native/.ndk.XXXXXXXX")
            touch "$native_tmp/CaseProbe"
            [[ ! -e $native_tmp/caseprobe ]] || { echo 'Use a case-sensitive WSL filesystem for the checkout or XDG_CACHE_HOME.' >&2; exit 1; }
            echo "Case-insensitive checkout: NDK backing directory is $native/$hash" >&2
            if [[ ! -f $native/$hash/.acc-source || $(<"$native/$hash/.acc-source") != "$hash" ]] || ! usable "$name" "$native/$hash"; then
                unzip -q "$archive" -d "$native_tmp" </dev/null
                usable "$name" "$native_tmp/$name"
                printf '%s\n' "$hash" > "$native_tmp/$name/.acc-source"
                [[ ! -e $native/$hash ]] || mv -T "$native/$hash" "$native_tmp/previous"
                mv -T "$native_tmp/$name" "$native/$hash"
            fi
            ln -s "$native/$hash" "$tmp/$name"
        else unzip -q "$archive" -d "$tmp" </dev/null; fi;;
    glslang-tools) dpkg-deb -x "$archive" "$tmp/$name";;
    esac
    usable "$name" "$tmp/$name"; printf '%s\n' "$hash" >"$tmp/$name/.acc-source"
    if [[ -e $dest || -L $dest ]]; then mv -T "$dest" "$tmp/old-$name"; fi
    mv -T "$tmp/$name" "$dest"; echo "Prepared $name"
done <"$t/source.txt"
[[ " ${seen[*]} " == *' android-ndk-r27c '* && " ${seen[*]} " == *' glslang-tools '* ]] || { echo 'Incomplete toolchain source manifest' >&2; exit 2; }
