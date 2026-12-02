#!/usr/bin/env bash
# Install a verified ACC payload over an initialized Waydroid image.
set -euo pipefail
here=$(cd -P "$(dirname "$0")" && pwd)
usage(){ cat <<'HELP'
Usage: sudo bash deploy.sh [ARTIFACT_DIR]          install (stock or ACC is auto-detected)
       sudo bash deploy.sh plan [ARTIFACT_DIR]     read-only environment preflight
       bash deploy.sh verify [ARTIFACT_DIR]        verify files only
       bash deploy.sh stock-check [ARTIFACT_DIR]   verify stock images offline
       sudo bash deploy.sh restore-check BACKUP_DIR    validate snapshot and restore paths without restoring
       sudo bash deploy.sh restore BACKUP_DIR      restore files and remove this backup on success; leave services stopped
ARTIFACT_DIR defaults to the current working directory, not the script directory.
On a new instance install Waydroid and complete one stock Android boot first.
HELP
}
mode=install
case ${1:-} in
    -h|--help) usage; exit;;
    restore|restore-check) mode=$1; [[ $# == 2 ]] || { usage >&2; exit 2; };;
    verify|plan|stock-check) mode=$1; shift;;
    -*) usage >&2; exit 2;;
esac
if [[ $mode != restore* ]]; then (( $# <= 1 )) || { usage >&2; exit 2; }; fi
# Run the mutating entry under the preview and file-report supervisor.
if [[ $mode == install || $mode == restore ]]; then
    entry=$(realpath -e -- "$0")
    if [[ ${ACC_DEPLOY_AUDITOR:-} != "$PPID:$entry" ]]; then
        audit="${entry%/*}/deploy-audit.py"
        exec python3 -B "$audit" acc "$entry" "$mode" "$@"
    fi
fi
die(){ echo "$*" >&2; exit 1; }
need_pkgs(){
    local p; local -a missing=()
    for p in "$@"; do [[ $(dpkg-query -W -f='${db:Status-Status}' "$p" 2>/dev/null) == installed ]] || missing+=("$p"); done
    (( ${#missing[@]} == 0 )) || die "Missing deployment dependencies. Run: sudo apt install ${missing[*]}"
}
if [[ $mode == install || $mode == plan ]]; then
    command -v waydroid >/dev/null || die 'Waydroid is not installed. Install Waydroid and boot the stock image first.'
    need_pkgs python3 coreutils util-linux procps kmod lxc weston systemd udev iproute2 libdisplay-info3 libdrm2 libexpat1 libudev1 libzstd1 libssl3t64 libgcc-s1 libstdc++6 zlib1g
    [[ $(waydroid --version) == 1.6.3 && -s /var/lib/waydroid/waydroid.cfg ]] || die 'Expected an initialized Waydroid 1.6.3 installation; complete stock setup first.'
    [[ $(weston --version) == 'weston 14.0.2' && $(uname -m) == x86_64 && -c /dev/dxg && -S /mnt/wslg/runtime-dir/wayland-0 ]] || die 'Unsupported ACC target: expected x86_64, Weston 14.0.2, WSLg and /dev/dxg.'
fi
if [[ $mode != verify && $mode != stock-check && $EUID != 0 ]]; then die 'Run as WSL root'; fi

state=/var/lib/waydroid-acc/backups/acc

# Install and restore share this VKMS device check.
vkms_rule=/etc/udev/rules.d/99-waydroid-acc-vkms.rules
vkms_mode(){
    python3 - "$@" <<'PY'
import json, os, re, stat, sys
from pathlib import Path
action, directory, *args = sys.argv[1:]
folder = Path(directory)
record = folder / "vkms-mode.json"
def die(s): raise SystemExit("VKMS: " + s)
def primary_cards():
    for entry in Path("/sys/class/drm").glob("card[0-9]*"):
        if not re.fullmatch(r"card[0-9]+", entry.name): continue
        node = Path("/dev/dri") / entry.name
        syspath = entry.resolve(strict=True)
        major, minor = map(int, (entry / "dev").read_text().split(":"))
        debug = Path(f"/sys/kernel/debug/dri/{minor}/name")
        if not debug.is_file() or debug.read_text().split()[:1] != ["vkms"]: continue
        parent = "/" + str(syspath.parent.relative_to("/sys"))
        if not re.fullmatch(r"/devices/[a-zA-Z0-9_./:+-]+/drm", parent): die("unsupported sysfs path: " + parent)
        if syspath.name != entry.name or "DEVTYPE=drm_minor" not in (entry/"uevent").read_text().splitlines(): die("not a DRM minor: " + str(entry))
        yield str(node), parent, os.makedev(major, minor)
cards = list(primary_cards())
if action == "plan":
    selected = [c for c in cards if not args[0] or c[0] == args[0]]
    if len(selected) != 1: die("expected one primary VKMS node; check DRM debugfs or set ACC_VKMS_CARD")
    name, parent, dev = selected[0]
else:
    info = json.loads(record.read_text())
    matches = [c for c in cards if c[1] == info["parent"]]
    if not matches and action == "restore":
        print("VKMS node absent: prior udev rules restored; no live permission to reset.")
        sys.exit(0)
    if len(matches) != 1: die("selected VKMS hardware is missing or ambiguous")
    name, parent, dev = matches[0]
if sum(c[1] == parent for c in cards) != 1: die("multiple primary cards under one udev parent")
fd = os.open(name, os.O_PATH | os.O_NOFOLLOW)
st = os.fstat(fd)
if not stat.S_ISCHR(st.st_mode) or st.st_rdev != dev: die("DRM node does not match sysfs: " + name)
mode = stat.S_IMODE(st.st_mode)
if action == "plan":
    target = mode | 0o666
    record.write_text(json.dumps(dict(parent=parent, mode=mode, target=target, node=name))+"\n")
    (folder/"vkms-card").write_text(name+"\n")
    # Match the primary DRM card by parent device; its minor number is assigned at boot.
    (folder/"99-waydroid-acc-vkms.rules").write_text(
        '# Managed by WSL-Waydroid-ACC\n'
        f'SUBSYSTEM=="drm", ENV{{DEVTYPE}}=="drm_minor", KERNEL=="card[0-9]*", KERNEL!="*-*", DEVPATH=="{parent}/card[0-9]*", MODE:="{target:04o}"\n')
    print(f"VKMS: {name} ({parent}), mode {mode:04o} -> {target:04o}; install will persist access only for this display device.")
elif action in ("apply", "restore"):
    target = info["target" if action == "apply" else "mode"]
    if action == "apply" and (name != info["node"] or mode not in (info["mode"], target)): die("node changed after preflight; retry")
    if mode != target: os.chmod(f"/proc/self/fd/{fd}", target)
    if stat.S_IMODE(os.fstat(fd).st_mode) != target: die("permission verification failed")
else: die("unknown action")
PY
}

# Seal the original file/absent inventory independently of installation artifacts.
# Numbered entries may themselves be symlinks, including dangling ones.
snapshot(){
    python3 - "$@" <<'PY'
import hashlib, json, os, re, shutil, stat, sys
from pathlib import Path
mode, directory, *args = sys.argv[1:]
backup_name = re.compile(r"deploy\.(?:(stock|acc)\.)?[A-Za-z0-9]{8}")
def fail(msg):
    raise SystemExit(msg)
def digest(path):
    with path.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()
def location(name):
    # Verify the original inventory verbatim; translate its destinations only for replay.
    old = {"/usr/local/lib/wsl-waydroid-acc":"/var/lib/waydroid-acc/runtime/acc",
           "/var/lib/waydroid/wsl-waydroid-acc":"/var/lib/waydroid-acc/backups/acc",
           "/var/lib/waydroid/overlay_rw/vendor/lib64/acc-dzn":"/var/lib/waydroid/overlay_rw/vendor/lib64/waydroid-acc/vulkan"}
    for key, value in old.items():
        if name.startswith(key+"/"): return value+name[len(key):]
    m=re.fullmatch(r"/.+/\.local/share/waydroid/data/local/tmp/((?:mesa|wsl_drivers)/[^/]+|lib(?:d3d12(?:core)?|dxcore)\.so)",name)
    return "/var/lib/waydroid/overlay_rw/vendor/lib64/waydroid-acc/gles/"+m[1] if m else name
def verify(mode, b):
    def entry(i):
        p = b / str(i)
        try:
            s = p.lstat()
        except FileNotFoundError:
            return None
        if stat.S_ISLNK(s.st_mode):
            value = os.readlink(p)
        elif stat.S_ISREG(s.st_mode):
            value = digest(p)
        else:
            fail(f"Unsupported backup entry: {p}")
        return [s.st_mode, s.st_uid, s.st_gid, value]
    paths = (b / "paths").read_text().splitlines()
    if not paths or len(set(paths)) != len(paths):
        fail("Invalid backup path list")
    entries = []
    for i, name in enumerate(paths):
        p = Path(name)
        if not p.is_absolute() or str(p) != name or ".." in p.parts or p == p.parent:
            fail(f"Invalid backup destination: {name}")
        original = entry(i)
        p = Path(location(name))
        if mode in ("check","destinations"):
            if p.parent.resolve() != p.parent or (original is not None and not p.parent.is_dir()):
                fail(f"Missing or redirected restore directory: {p.parent}")
            if os.path.lexists(p) and not (p.is_symlink() or p.is_file()):
                fail(f"Unexpected restore destination type: {p}")
            if str(p) == "/var/lib/waydroid-acc/runtime/acc/current" and original and (b / str(i)).is_symlink():
                if not (p.parent / original[-1]).is_dir():
                    fail(f"Previous host release no longer exists: {original[-1]}")
        entries.append([name, original])
    # Snapshots that include the VKMS rule also seal the original node permissions.
    if "/etc/udev/rules.d/99-waydroid-acc-vkms.rules" in paths:
        entries.append(["vkms-mode.json", digest(b / "vkms-mode.json")])
    sealed = hashlib.sha256(json.dumps(entries, ensure_ascii=True).encode()).hexdigest()
    if mode == "seal":
        (b / "snapshot.pending").write_text(sealed + "\n")
    elif sealed != (b / "snapshot.v1").read_text().strip():
        fail("Backup integrity check failed; no files restored")
    paths = [location(name) for name in paths]
    if len(set(paths)) != len(paths): fail("Duplicate mapped backup destination")
    label = backup_name.fullmatch(b.name)
    if label and label[1]:
        markers = ("/var/lib/waydroid-acc/runtime/acc/current", str(b.parent/"installed.sha256"))
        if not all(p in paths for p in markers):
            fail(f"Missing installation markers in labeled backup: {b}")
        current, manifest = (b / str(paths.index(p)) for p in markers)
        stock = not os.path.lexists(current) and not os.path.lexists(manifest)
        acc = current.is_symlink() and manifest.is_file() and not manifest.is_symlink()
        if not (stock if label[1] == "stock" else acc):
            fail(f"Backup name does not match saved installation: {b}")
    return paths

def rotate(state, newest):
    # Installation and restore rotate releases under the deployment lock after commit.
    prefix = Path("/var/lib/waydroid-acc/runtime/acc")
    releases, current = prefix / "releases", prefix / "current"
    def owned_dir(p):
        return p.resolve(strict=True) == p and p.is_dir() and p.stat().st_uid == 0 and not p.stat().st_mode & 0o022
    if not owned_dir(state) or not owned_dir(releases):
        fail("Unsafe deployment state or releases directory; skipping rotation")
    def release_of(link):
        if not os.path.lexists(link): return None
        if not link.is_symlink(): fail(f"Invalid release link: {link}")
        # Interpret a saved relative link from the directory that originally contained it.
        p = prefix / location(os.readlink(link))
        if p.parent != releases or not owned_dir(p): fail(f"Unrecognized release target: {p}")
        return p

    live = release_of(current)
    if bool(live) != (state / "installed.sha256").is_file():
        fail("Inconsistent ACC markers; skipping rotation")
    protected = {live}
    snapshots = {}
    for b in state.glob("deploy.*"):
        if not backup_name.fullmatch(b.name): continue
        if not owned_dir(b) or stat.S_IMODE(b.stat().st_mode) != 0o700:
            fail(f"Unexpected backup directory: {b}")
        for name in ("paths", "snapshot.v1"):
            if not (b/name).is_file() or (b/name).is_symlink():
                fail(f"Unsealed backup; inspect before cleanup: {b}")
        paths = verify("audit", b)
        if str(current) not in paths or str(state/"installed.sha256") not in paths:
            fail(f"Unrecognized snapshot inventory: {b}")
        prev = release_of(b / str(paths.index(str(current))))
        if bool(prev) != os.path.lexists(b / str(paths.index(str(state/"installed.sha256")))):
            fail(f"Inconsistent snapshot markers: {b}")
        snapshots[b] = prev
    # Sealed pre-layout snapshots also retain the release needed by their original service files.
    keep = {b for b in snapshots if "/usr/local/lib/wsl-waydroid-acc/current" in (b/"paths").read_text().splitlines()}
    if newest:
        b = Path(newest)
        if not live or b not in snapshots: fail("Missing committed deployment; skipping rotation")
        keep.add(b)
    # Retain the stock snapshot across ACC upgrades.
    stock = [b for b, prev in snapshots.items() if prev is None]
    if live and stock and not any(snapshots[b] is None for b in keep):
        keep.add(max(stock, key=lambda b: ((b/"snapshot.v1").stat().st_mtime_ns, b.name)))
    protected.update(snapshots[b] for b in keep)
    remove = sorted(snapshots.keys() - keep)
    for r in releases.iterdir():
        if r in protected or not re.fullmatch(r"(install|built)\.[A-Za-z0-9]{8}", r.name): continue
        if not owned_dir(r) or not all((r/f).is_file() for f in ("bin/input-broker","bin/texture-consumer","weston/weston.ini")):
            continue
        remove.append(r)
    # Treat every mount point, including same-filesystem bind mounts, as a retention boundary.
    mounts = [Path(re.sub(r"\\([0-7]{3})", lambda m: chr(int(m[1],8)), line.split()[4]))
              for line in Path("/proc/self/mountinfo").read_text().splitlines()]
    if any(m.is_relative_to(p) for p in remove for m in mounts):
        fail("Mount found under cleanup targets; skipping rotation")
    for p in remove:
        shutil.rmtree(p)
        print(f"Removed superseded {p}")

if mode == "rotate":
    rotate(Path(directory), args[0] if args else None)
else:
    paths = verify(mode, Path(directory))
    if mode == "destinations": print("\n".join(paths))
PY
}
# Copy files and symlinks without dereferencing; rename on the target filesystem.
replace(){
    local from=$1 to=$2 tmp
    tmp=$(mktemp -d "${to%/*}/.wd-acc.XXXXXXXX") || return 1
    cp -aT -- "$from" "$tmp/new" && mv -fT -- "$tmp/new" "$to" && rmdir -- "$tmp"
}
if [[ $mode == restore || $mode == restore-check ]]; then
    exec 9>/run/waydroid-acc-deploy.lock; flock -n 9
    backup=$(realpath -e -- "$2")
    [[ ${backup%/*} == "$state" && ${backup##*/} =~ ^deploy\.((stock|acc)\.)?[a-zA-Z0-9]{8}$ &&
       $(realpath -e "$state") == "$state" && $(stat -c '%u:%a' "$state" "$backup") == $'0:700\n0:700' &&
       -f $backup/snapshot.v1 && ! -L $backup/snapshot.v1 && -f $backup/paths && ! -L $backup/paths ]] ||
        { echo 'Expected a completed, sealed deployment backup in the root-private ACC state directory.' >&2; exit 1; }
    inventory=$(snapshot destinations "$backup")
    mapfile -t paths <<<"$inventory"
    if [[ $mode == restore-check ]]; then echo "Verified sealed backup and ${#paths[@]} restore destinations: $backup"; exit; fi
    exec 8>/run/waydroid-acc-start.lock; flock -n 8
    for unit in waydroid-adb-local.socket waydroid-adb-local.service waydroid-acc-touch.service waydroid-container.service waydroid-acc-input.service waydroid-acc-consumer.service waydroid-acc-weston.service; do
        # LoadState distinguishes an absent unit from a failed systemd query.
        load=$(systemctl show --all "$unit" -p LoadState --value) || [[ $load == not-found ]]
        if [[ $load != not-found ]]; then systemctl stop "$unit"; fi
    done
    for i in "${!paths[@]}"; do
        path=${paths[i]}
        [[ $(realpath -m -- "${path%/*}") == "${path%/*}" ]] || { echo "Redirected restore directory: $path" >&2; exit 1; }
        if [[ -e $backup/$i || -L $backup/$i ]]; then replace "$backup/$i" "$path"
        else rm -f -- "$path"; fi
    done
    if grep -Fxq "$vkms_rule" "$backup/paths"; then
        reload_rc=0; udevadm control --reload || reload_rc=$?
        vkms_mode restore "$backup"
        (( reload_rc == 0 )) || die "Restored files and node mode, but udev reload failed; reload the rules before restarting Waydroid."
    fi
    systemctl daemon-reload
    # Remove the consumed snapshot after the files and service configuration are restored.
    rm -r --one-file-system -- "$backup" || die "Restore succeeded, but backup cleanup failed: $backup"
    snapshot rotate "$state" || echo "Restore succeeded, but retention cleanup was incomplete; inspect $state and the host releases." >&2
    echo "Restored files and removed the used backup: $backup. Waydroid is stopped."
    exit 0
fi

# Verification, planning and installation all use the same private copy of the payload.
payload=$(realpath -e -- "${1:-.}") || die 'Artifact directory does not exist. Please check input directory.'
parts=(host runtime licenses vendor SHA256SUMS deploy.sh migrate-layout.py deploy-audit.py LICENSE THIRD_PARTY_NOTICES.md)
for part in "${parts[@]}"; do
    [[ -e $payload/$part && ! -L $payload/$part ]] || die "Missing or linked ACC artifact: $payload/$part. Please check input directory."
done
unpack=$(mktemp -d)
cleanup(){ rm -rf -- "$unpack"; }
trap cleanup EXIT
root=$unpack
for part in "${parts[@]}"; do cp -RP -- "$payload/$part" "$root/"; done
python3 - "$root" <<'PY'
import hashlib, re, sys
from pathlib import Path
root=Path(sys.argv[1])
def check(base, required):
    manifest=base/"SHA256SUMS"
    if manifest.is_symlink() or not manifest.is_file(): raise SystemExit(f"Missing manifest: {manifest}")
    seen=set()
    for line in manifest.read_text().splitlines():
        m=re.fullmatch(r"([0-9a-f]{64})  ([a-zA-Z0-9_./@+-]+)",line)
        if not m or m[2] not in required or m[2] in seen: raise SystemExit(f"Invalid {manifest}: {line}")
        name=m[2]; seen.add(name); path=base/name
        if path.resolve()!=path or not path.is_file(): raise SystemExit(f"Missing or linked file: {path}")
        with path.open('rb') as f:
            if hashlib.file_digest(f,'sha256').hexdigest()!=m[1]: raise SystemExit(f"Checksum mismatch: {path}")
    if seen!=required: raise SystemExit(f"Missing manifest entries in {manifest}: {sorted(required-seen)}")
check(root,{'host/SHA256SUMS','runtime/SHA256SUMS','licenses/SHA256SUMS','deploy.sh','migrate-layout.py','deploy-audit.py',
            'LICENSE','THIRD_PARTY_NOTICES.md','vendor/libdeflate-COPYING'})
if {p.name for p in (root/'vendor').iterdir()} != {'libdeflate-COPYING'}:
    raise SystemExit("Expected only the libdeflate copyright notice in vendor/")
# Check the required notices independently of the manifests; both Mesa trees use the same license names.
notices=set("""android-platform/NOTICE.xml.gz angle/LICENSE AOSP-NOTICES.txt aosp-header-notices.txt
blake3/LICENSE_A2 blake3/LICENSE_A2LLVM blake3/LICENSE_CC0 common/Apache-2.0 common/GPL-1 common/GPL-2
directx-headers/bundled-LICENSE directx-headers/debian-copyright libucontext/LICENSE
mesa/debian-copyright mesa/source-notices.txt musl/COPYRIGHT ndk/NOTICE ndk/NOTICE.toolchain
ndk/llvm-NOTICE ndk/sysroot-NOTICE wayland/debian-copyright wayland/source-notices.txt
wayland-protocols/debian-copyright weston/COPYING weston/data-COPYING weston/debian-copyright
weston/source-notices.txt""".split())
for mesa in ('mesa','mesa-dzn'):
    notices.add(f'{mesa}/license.rst')
    notices.update(f'{mesa}/licenses/{n}' for n in
                   'Apache-2.0 BSL-1.0 exceptions/Linux-Syscall-Note GPL-1.0-or-later GPL-2.0-only MIT SGI-B-2.0'.split())
for part,required in [('licenses',notices),('host',set("""egl/libEGL.so.1
gallium/targets/dri/libgallium-26.0.8.so""".split())),('runtime',set("""android/system/bin/acc-systemui-hwui
android/system/bin/surfaceflinger
android/system/lib64/acc-systemui/libhwui.so
android/system/lib64/libgui.so
android/vendor/lib64/waydroid-acc/vulkan/libvulkan_dzn.so
android/vendor/lib64/hw/acc-dzn-app.so
android/vendor/lib64/hw/acc-dzn-sf.so
android/vendor/lib64/hw/acc-dzn-ui.so
android/vendor/lib64/hw/vulkan.pastel.so
gl-renderer.so
hwcomposer.phase-parent.so
hwcomposer.waydroid.so
input-broker
libEGL_angle.so
libGLESv2_angle.so
libgallium-26.0.8.so
libweston-14.so.0
services/decoder-output.rc
services/graphics-profile.py
services/query.conf
services/screencap
services/stock-bootstrap.py
services/systemd/waydroid-acc-consumer.service
services/systemd/waydroid-acc-input.service
services/systemd/waydroid-acc-touch.service
services/systemd/waydroid-acc-weston.service
services/systemd/waydroid-container.service.d/graphics-acc.conf
services/upgrade.sha256
services/waydroid-acc-start
services/waydroid-acc-touch-node
services/waydroid-acc-wait-weston
services/weston.ini
texture-consumer
virtual-touch
waydroid-acc-png
wayland-backend.so""".split()))]:
    base=root/part
    actual=set()
    for path in base.rglob('*'):
        if path.is_symlink() or not (path.is_file() or path.is_dir()): raise SystemExit(f"Unsupported artifact: {path}")
        if path.is_file(): actual.add(path.relative_to(base).as_posix())
    if actual!=required|{'SHA256SUMS'}: raise SystemExit(f"Unexpected or missing files in {part}: {sorted(actual^(required|{'SHA256SUMS'}))}")
    check(base,required)
PY
profile_files=(vendor/lib64/hw/{vulkan.pastel,acc-dzn-app,acc-dzn-sf,acc-dzn-ui}.so
               vendor/lib64/waydroid-acc/vulkan/libvulkan_dzn.so system/bin/{surfaceflinger,acc-systemui-hwui}
               system/lib64/{libgui.so,acc-systemui/libhwui.so})
if [[ $mode == verify ]]; then echo 'Verified complete ACC artifacts (runtime, host, installer, licenses and notices).'; exit; fi
host="$root/host"; source="$root/runtime"; services="$source/services"
stock=0; card_args=(); extra_targets=(); extra_sources=(); newdirs=()
base=/var/lib/waydroid
if [[ $mode == install ]]; then exec 9>/run/waydroid-acc-deploy.lock; flock -n 9 || die 'Another deployment is in progress'; fi
if [[ $mode == stock-check ]]; then stock=1
else
    link=/var/lib/waydroid-acc/runtime/acc/current; start=/usr/local/sbin/waydroid-acc-start
    if [[ -L $link && -d $link && $(realpath -e "$link") == /var/lib/waydroid-acc/runtime/acc/releases/* && -s $state/installed.sha256 && ! -L $state/installed.sha256 && -L $start && $start -ef "$link/bin/waydroid-acc-start" ]]; then
        echo 'Target: existing ACC; using upgrade checks.'
    elif [[ ! -e $link && ! -L $link && ! -e $start && ! -L $start && ! -e $state/installed.sha256 && ! -L $state/installed.sha256 ]]; then
        stock=1; echo 'Target: no ACC markers; checking for a pristine stock installation.'
    elif [[ -L /usr/local/lib/wsl-waydroid-acc/current && ! -e $link ]]; then
        die 'Legacy installation: run the bundled migrate-layout.py plan --user <session-user> before installing.'
    else die 'Partial ACC installation; refusing to guess. Inspect current, launcher and installed.sha256 or restore a backup.'; fi
fi
if ((stock)); then
    need_pkgs binutils e2fsprogs erofs-utils
    images=$(python3 -c 'import configparser,sys; c=configparser.ConfigParser(interpolation=None); c.read(sys.argv[1]); print(c.get("waydroid","images_path",fallback="/var/lib/waydroid/images"))' "$base/waydroid.cfg")
    if [[ $mode == stock-check ]]; then images=${ACC_IMAGES_DIR:-$images}; fi
    [[ $images == /* && -f $images/vendor.img && -f $images/system.img ]] || { echo "Missing original system.img/vendor.img in $images. On a new instance follow the WayDroid-ATV 20260717 OTA setup in the README." >&2; exit 1; }
    python3 "$services/stock-bootstrap.py" "$images" "$unpack/stock" "$host/egl/libEGL.so.1"
    [[ $mode != stock-check ]] || { echo 'Stock image and host-library staging passed. No target was written.'; exit 0; }
fi
# Prepare the host and Android inputs common to stock installs and upgrades.
systemctl is-active --quiet systemd-udevd.service || die 'An active systemd-udevd is required for persistent VKMS permissions.'
vkms_mode plan "$unpack" "${ACC_VKMS_CARD:-}"
vkms_card=$(<"$unpack/vkms-card")
staged_rule="$unpack/${vkms_rule##*/}"
udevadm verify "$staged_rule" >/dev/null
[[ $(realpath -e "${vkms_rule%/*}") == "${vkms_rule%/*}" ]] || die 'Missing or redirected udev rules directory.'
if [[ -e $vkms_rule || -L $vkms_rule ]]; then
    [[ -f $vkms_rule && ! -L $vkms_rule ]] && cmp -s "$staged_rule" "$vkms_rule" ||
        die "Refusing to replace a conflicting VKMS rule: $vkms_rule"
fi
prefix=/var/lib/waydroid-acc/runtime/acc
current="$prefix/current"
launcher=/usr/local/sbin/waydroid-acc-start
launcher_target="$current/bin/${launcher##*/}"
config=/etc/tmpfiles.d/waydroid-acc.conf
marker=/run/waydroid-acc-query-on
units=/etc/systemd/system
input=waydroid-acc-input.service
consumer=waydroid-acc-consumer.service
weston=waydroid-acc-weston.service
hook=waydroid-container.service.d/graphics-acc.conf
# The existing Android overlay supplies the stock vendor HAL, platform libraries
# and D3D12/UMD. Preserve allocation data, Android ownership and SELinux xattrs.
# Bind the installation to one non-root WSL session account. The launcher's
# systemctl query reads the rendered User=, including on a later root-only boot.
account=${ACC_SESSION_USER:-}
if [[ -z $account ]]; then
    if [[ -n ${SUDO_USER:-} && $SUDO_USER != root ]]; then account=$SUDO_USER
    else account=$(systemctl show "$weston" -p User --value 2>/dev/null || :); fi
fi
bad_account(){ echo "Select the non-root Waydroid user: sudo env ACC_SESSION_USER=<user> bash deploy.sh $mode" >&2; exit 1; }
[[ $account =~ ^[a-zA-Z_][a-zA-Z0-9_.-]*$ ]] || bad_account
entry=$(getent passwd "$account") || bad_account
IFS=: read -r login _ uid _ _ userdir _ <<<"$entry"
[[ $login == "$account" && $uid =~ ^[1-9][0-9]*$ && $userdir == /* && $userdir != / && -d $userdir ]] || bad_account
pkglist="$userdir/.local/share/waydroid/data/system/packages.list"
socket_test="$userdir/.local/share/waydroid/data/local/tmp/waydroid-acc/frames"
(( $(printf '%s' "$socket_test" | wc -c) < 108 )) || { echo 'Waydroid Unix socket path is too long.' >&2; exit 1; }
[[ -f $pkglist && $(realpath -e "$pkglist") == "$pkglist" ]] && runuser -u "$account" -- test -r "$pkglist" ||
    { echo "Complete stock setup first; the broker session user must be able to read $pkglist." >&2; exit 1; }
package_uid(){
    awk -v p="$1" '$1==p{n++; id=$2} END{if(n!=1 || id !~ /^[0-9]+$/ || id<10000 || id>99999)exit 1; print id}' "$pkglist"
}
ui_uid=$(package_uid com.android.systemui) && launcher_uid=$(package_uid com.android.launcher3) && [[ $ui_uid != "$launcher_uid" ]] ||
    { echo 'Expected distinct primary-user SystemUI and Launcher3 application UIDs.' >&2; exit 1; }
# Render all three units before any service is stopped. Only User= is
# substituted; systemd expands ${HOME} for that account when starting it.
for unit in "$input" "$consumer" "$weston"; do
    template=$services/systemd/$unit
    [[ $(grep -Fxc 'User=@ACC_SESSION_USER@' "$template") == 1 ]] || { echo "Invalid account template: $unit" >&2; exit 1; }
    sed -e "s/^User=@ACC_SESSION_USER@$/User=$account/" -e "s/@ACC_SYSTEMUI_UID@/$ui_uid/g" -e "s/@ACC_LAUNCHER_UID@/$launcher_uid/g" "$template" >"$unpack/$unit"
done
overlay=/var/lib/waydroid/overlay_rw
android_files=("$overlay/system/system/lib64/libEGL_angle.so" "$overlay/vendor/lib64/waydroid-acc/gles/mesa/libgallium-26.0.8.so"
               "$overlay/system/system/lib64/libGLESv2_angle.so" "$overlay/vendor/lib64/hw/hwcomposer.waydroid.so")
data="$userdir/.local/share/waydroid/data/local/tmp"
if ((stock)); then
    [[ ! -e $current && ! -L $current && ! -e $state/installed.sha256 ]] || { echo 'ACC markers appeared during preflight; retry.' >&2; exit 1; }
    [[ -d $data && $data == "$(realpath -e "$data")" && -s $data/../../system/packages.list ]] ||
        { echo 'Complete one stock Waydroid session with the selected account first.' >&2; exit 1; }
    [[ $(weston --version) == "weston 14.0.2" && $(waydroid --version) == 1.6.3 && -S /mnt/wslg/runtime-dir/wayland-0 ]] ||
        { echo 'Bootstrap requires Weston 14.0.2, Waydroid 1.6.3 and a WSLg parent socket.' >&2; exit 1; }
    nodes="$base/lxc/waydroid/config_nodes"
    [[ -f $nodes && ! -L $nodes ]]
    PYTHONDONTWRITEBYTECODE=1 python3 - "$services/stock-bootstrap.py" "$base/waydroid.cfg" "$nodes" "$unpack/stock" "$vkms_card" <<'PY'
import runpy,sys
from pathlib import Path
runpy.run_path(sys.argv[1])["hardware"](*map(Path,sys.argv[2:]))
PY
    card_args+=("$(<"$unpack/stock/card")")
    while IFS= read -r -d '' from; do
        rel=${from#"$unpack/stock/files/"}
        case $rel in data/*) to="$data/${rel#data/}";;
            system/*) to="$overlay/system/$rel";; vendor/*) to="$overlay/$rel";; *) exit 1;; esac
        [[ $(realpath -m "${to%/*}") == "${to%/*}" && ! -e $to && ! -L $to ]] ||
            { echo "Refusing non-pristine bootstrap destination: $to" >&2; exit 1; }
        if [[ $rel != data/* ]]; then
            for lower in "$base/overlay/$rel" "$base/rootfs/$rel"; do
                [[ -e $lower || -L $lower ]] || continue
                [[ -f $lower && ! -L $lower && -f $unpack/stock/original/${rel##*/} ]] &&
                    cmp -s "$lower" "$unpack/stock/original/${rel##*/}" ||
                    { echo "Unknown lower-layer bootstrap file: $lower" >&2; exit 1; }
            done
        fi
        extra_sources+=("$from"); extra_targets+=("$to")
    done < <(find "$unpack/stock/files" \( -type f -o -type l \) -print0)
    if ! cmp -s "$nodes" "$unpack/stock/nodes"; then extra_sources+=("$unpack/stock/nodes"); extra_targets+=("$nodes"); fi
fi
for path in "${android_files[@]}"; do
    if ((stock)); then
        [[ $(realpath -m "${path%/*}") == "${path%/*}" && ! -e $path && ! -L $path ]] || { echo "Refusing existing file: $path" >&2; exit 1; }
        case $path in "$overlay/system/"*) rel=${path#"$overlay/system/"};; "$overlay/"*) rel=${path#"$overlay/"};; *) continue;; esac
        for lower in "$base/overlay/$rel" "$base/rootfs/$rel"; do
            [[ -e $lower || -L $lower ]] || continue
            [[ -f $lower && ! -L $lower ]] && cmp -s "$lower" "$unpack/stock/original/${path##*/}" || { echo "Non-stock lower file: $lower" >&2; exit 1; }
        done
        continue
    fi
    name=${path##*/}
    [[ -f $path && ! -L $path ]] || { echo "Missing configured Android runtime file: $path" >&2; exit 1; }
    if ! cmp -s "$path" "$root/runtime/$name"; then
        checksum=$(cd "${path%/*}" && sha256sum "$name")
        grep -Fxq -- "$checksum" "$services/upgrade.sha256" || grep -Fxq -- "$checksum" "$state/installed.sha256" 2>/dev/null || { echo "Unrecognized Android runtime file: $path" >&2; exit 1; }
    fi
done
# Choose the writable upper target, but validate any existing lower/upper copy.
base=/var/lib/waydroid
android_targets=(); android_sources=(); android_refs=()
for rel in vendor/lib64/hw/hwcomposer.phase-parent.so "${profile_files[@]}"; do
    short=${rel##*/}
    psrc="$root/runtime/android/$rel"
    if [[ $short == hwcomposer.phase-parent.so ]]; then psrc="$root/runtime/$short"; fi
    case $rel in vendor/*) to="$overlay/$rel";; system/*) to="$overlay/system/$rel";; esac
    [[ $(realpath -m -- "$to") == "$to" && ! -L $to ]] || { echo "Unsafe overlay path: $to" >&2; exit 1; }
    ref=
    for f in "$to" "$base/overlay/$rel" "$base/rootfs/$rel"; do
        [[ -e $f || -L $f ]] || continue
        [[ -f $f && ! -L $f ]] || { echo "Unexpected file: $f" >&2; exit 1; }
        sum="$(sha256sum < "$f" | cut -d' ' -f1)  $short"
        if ! cmp -s "$f" "$psrc" &&
           ! grep -Fxq -- "$sum" "$services/upgrade.sha256" &&
           ! grep -Fxq -- "$sum" "$state/installed.sha256" 2>/dev/null; then
            echo "Unknown Android component: $f" >&2; exit 1
        fi
        [[ -n $ref ]] || ref=$f
    done
    if [[ -n $ref ]]; then
        refcopy="$unpack/attr-${#android_targets[@]}"
        cp --attributes-only --preserve=all -- "$ref" "$refcopy"; ref=$refcopy
    fi
    android_targets+=("$to"); android_sources+=("$psrc"); android_refs+=("$ref")
done
if ((!stock)); then
# Source the WSL bridge and adapter libraries from the configured installation.
for dep in libdxcore.so libd3d12.so libd3d12core.so mesa/{libdisplay-info.so.3,libdrm.so.2,libexpat.so.1,libudev.so.1,libzstd.so.1}; do
    found=0
    for dir in "$overlay/vendor" "$base/overlay/vendor" "$base/rootfs/vendor"; do
        [[ ! -s "$dir/lib64/waydroid-acc/vulkan/$dep" ]] || found=1
    done
    ((found)) || { echo "Missing guest runtime dependency: /vendor/lib64/waydroid-acc/vulkan/$dep" >&2; exit 1; }
done
adapter=0
for dir in "$overlay/vendor" "$base/overlay/vendor" "$base/rootfs/vendor"; do
    for f in "$dir"/lib64/waydroid-acc/vulkan/wsl_drivers/*.so; do [[ ! -s $f ]] || adapter=1; done
done
((adapter)) || { echo "Missing adapter UMDs in /vendor/lib64/waydroid-acc/vulkan/wsl_drivers" >&2; exit 1; }
fi
configs=("$base/waydroid.cfg" "$base/waydroid_base.prop" "$base/waydroid.prop")
for i in "${!configs[@]}"; do
    f=${configs[i]}; [[ -f $f && ! -L $f ]]
    python3 "$services/graphics-profile.py" "$f" "$unpack/prop-$i" "${card_args[@]}"
done
[[ ! -e $current || -L $current ]]
if [[ -e $launcher || -L $launcher ]]; then
    [[ -L $launcher && $launcher -ef $launcher_target ]] || {
        echo "Refusing to replace unrelated $launcher" >&2; exit 1
    }
fi
socket_dir="$userdir/.local/share/waydroid/data/local/tmp/waydroid-acc"
launch_args=()
if [[ -f /run/waydroid-acc-window.env ]]; then
    for field in WINDOW_MODE WIDTH HEIGHT MOUSE_MODE; do
        value=$(sed -n "s/^ACC_${field}=//p" /run/waydroid-acc-window.env)
        case $field in WINDOW_MODE) win=$value;; WIDTH) w=$value;; HEIGHT) h=$value;; MOUSE_MODE) mouse=$value;; esac
    done
    if [[ $win =~ ^(free|fix|ratio)$ && $mouse =~ ^(pointer|touch)$ && $w =~ ^[1-9][0-9]{2,3}$ && $h =~ ^[1-9][0-9]{2,3}$ ]]; then
        launch_args=(-w "$win" -r "${w}x${h}" -m "$mouse")
    fi
fi
vendor_hal="$overlay/vendor/lib64/hw/hwcomposer.vendor-base.so"
video_init="$overlay/system/system/etc/init/waydroid-acc-video.rc"
((stock)) || [[ -f $vendor_hal && ! -L $vendor_hal && $(sha256sum "$vendor_hal" | cut -d' ' -f1) == 942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29 ]] || { echo "Missing or unsupported configured HWC base: $vendor_hal (not the stock HWC)." >&2; exit 1; }
if [[ -f $video_init ]]; then cmp "$video_init" "$services/decoder-output.rc"; fi
# The system_ext PATH entry handles bare screencap calls; /system/bin/screencap is the platform encoder.
capdir="$overlay/system/system/system_ext/bin"
cap="$capdir/screencap"
cap_src="$services/screencap"
png="$capdir/waydroid-acc-png"
for dir in "$capdir" /var/lib/waydroid/{rootfs,overlay}/system/system_ext/bin; do
    for name in screencap waydroid-acc-png; do
        path="$dir/$name"
        [[ -e $path || -L $path ]] || continue
        if [[ ! -L $path && -f $path ]]; then
            sum=$(cd "$dir" && sha256sum "$name")
            grep -Fxq -- "$sum" "$state/installed.sha256" && continue
            # Recognize the 256 KiB buffering wrapper by its installed digest.
            [[ $sum == "5f1e47af12f6af9b3fbf9597c72abbef4055932715629af25b4c3931a10344b7  screencap" ]] && continue
            [[ $name == waydroid-acc-png ]] && cmp -s "$source/waydroid-acc-png" "$path" && continue
            [[ $name == screencap ]] && cmp -s "$cap_src" "$path" && continue
        fi
        echo "Refusing to overwrite unrelated $path" >&2; exit 1
    done
done
if [[ $mode == plan ]]; then
    echo "Preflight passed for $account: fixed-phase HWC, GLES, app/UI/SF Vulkan roles, Dozen and Android platform files. No live changes."
    exit 0
fi
install -d -m755 /var/lib/waydroid-acc /var/lib/waydroid-acc/runtime /var/lib/waydroid-acc/logs
install -d -m755 -o "$account" -g "$(id -gn "$account")" /var/lib/waydroid-acc/logs/weston
install -d -m700 /var/lib/waydroid-acc/backups "$state"
if ((stock)); then backup_kind=stock; else backup_kind=acc; fi
backup=$(mktemp -d "$state/deploy.$backup_kind.XXXXXXXX")
release=''
discard_unpublished(){
    # Both paths were freshly allocated by this transaction under the deploy lock.
    if [[ -n $release ]]; then rm -rf --one-file-system -- "$release"; fi
    rm -rf --one-file-system -- "$backup"
}
trap 'discard_unpublished; cleanup' EXIT
echo "Backing up files to $backup"
was_running=0; systemctl is-active --quiet waydroid-container && was_running=1
active_units=()
for unit in "$input" "$consumer" "$weston"; do
    if systemctl is-active --quiet "$unit"; then active_units+=("$unit"); fi
done
cp -- "$unpack/vkms-mode.json" "$backup/vkms-mode.json"
paths=("$vkms_rule" "${extra_targets[@]}" "${android_targets[@]}" "${configs[@]}" "${android_files[@]}" "$units/$input" "$units/$consumer" "$units/$weston" "$units/$hook" "$units/waydroid-acc-touch.service"
       "$units/multi-user.target.wants/$input" "$units/multi-user.target.wants/$consumer"
       "$units/multi-user.target.wants/waydroid-container.service"
       "$current" "$launcher" "$config" "$marker" /run/waydroid-acc-window.env "$video_init" "$state/installed.sha256" "$cap" "$png")
for i in "${!paths[@]}"; do
    path=${paths[i]}
    printf '%s\n' "$path" >>"$backup/paths"
    if [[ -e $path || -L $path ]]; then
        [[ -f $path || -L $path ]] || { echo "Not a file or symlink: $path" >&2; exit 1; }
        cp -aT -- "$path" "$backup/$i"
    fi
done
snapshot seal "$backup"
install -d -m755 "$prefix/releases" /usr/local/sbin
release=$(mktemp -d "$prefix/releases/$mode.XXXXXXXX")
echo "Runtime $release; backup $backup"
chmod 755 "$release"
install -d "$release"/{bin,weston,host/egl,host/gallium/targets/dri}
for name in texture-consumer input-broker virtual-touch; do install -m755 "$source/$name" "$release/bin/$name"; done
install -m755 "$services/"{waydroid-acc-wait-weston,waydroid-acc-start,waydroid-acc-touch-node} "$release/bin/"
install -m644 "$host/egl/libEGL.so.1" "$release/host/egl/"
driver=libgallium-26.0.8.so
dri="$release/host/gallium/targets/dri"
install -m644 "$host/gallium/targets/dri/$driver" "$dri/"
ln -s "$driver" "$dri/d3d12_dri.so"
weston_modules=(libweston-14.so.0 gl-renderer.so wayland-backend.so)
for name in "${weston_modules[@]}"; do install -m644 "$source/$name" "$release/weston/$name"; done
install -m644 "$services/weston.ini" "$release/weston/weston.ini"
ensure_dir(){
    local dir=$1
    [[ ! -L $dir && $(realpath -m "$dir") == "$dir" ]] || { echo "Unsafe directory: $dir" >&2; return 1; }
    [[ -d $dir ]] && return 0
    ensure_dir "${dir%/*}"
    mkdir -m0755 -- "$dir"; newdirs+=("$dir")
}
install_android(){
    local to=$1 from tmp
    from="$source/${to##*/}"
    cmp -s "$from" "$to" && return 0
    tmp=$(mktemp -d "${to%/*}/.wd-acc.XXXXXXXX")
    if [[ -f $to ]]; then cp --preserve=all "$to" "$tmp/new"; else install -m0644 /dev/null "$tmp/new"; fi
    cat "$from" > "$tmp/new"
    cmp "$from" "$tmp/new"
    mv -fT "$tmp/new" "$to"
    rmdir "$tmp"
}
recover(){
    local status=$? rollback_ok=1
    trap - EXIT
    if ((status)); then
        echo "Restoring previous deployment from $backup" >&2
        set +e
        systemctl stop waydroid-container
        systemctl stop "$input" "$consumer" "$weston" 2>/dev/null
        for i in "${!paths[@]}"; do
            if [[ -e $backup/$i || -L $backup/$i ]]; then replace "$backup/$i" "${paths[i]}" || rollback_ok=0
            else rm -f -- "${paths[i]}" || rollback_ok=0; fi
        done
        for ((i=${#newdirs[@]}-1;i>=0;i--)); do rmdir -- "${newdirs[i]}" 2>/dev/null || :; done
        if [[ ${vkms_touched:-0} == 1 ]]; then
            udevadm control --reload || rollback_ok=0
            vkms_mode restore "$backup" || rollback_ok=0
        fi
        systemctl daemon-reload || rollback_ok=0
        if ((${#active_units[@]})); then systemctl start "${active_units[@]}" || rollback_ok=0; fi
        if ((was_running)); then
            if [[ -x $launcher ]] && [[ " ${active_units[*]} " == *" $weston "* ]]; then "$launcher" 9>&- || rollback_ok=0; else systemctl start waydroid-container || rollback_ok=0; fi
        fi
        if ((rollback_ok)) && [[ $(realpath -m -- "$current") != "$release" ]]; then discard_unpublished
        else echo "Rollback incomplete. Retained transaction: $backup and $release" >&2; fi
    fi
    cleanup
    exit "$status"
}
trap recover EXIT
vkms_touched=1
install -m644 "$staged_rule" "$backup/new-vkms.rules"
replace "$backup/new-vkms.rules" "$vkms_rule"
udevadm control --reload
vkms_mode apply "$backup"
echo "Stopping the Waydroid container..."
systemctl stop waydroid-container
# Publish the Weston stop policy before stopping the old process. The original
# unit is already in the sealed backup; daemon-reload leaves the process running.
install -D -m644 "$unpack/$weston" "$backup/new-units/$weston"
replace "$backup/new-units/$weston" "$units/$weston"
if ((${#active_units[@]})); then
    systemctl daemon-reload
    echo "Stopping ACC host services: ${active_units[*]}"
    systemctl stop "${active_units[@]}"
fi
echo "Installing the ACC runtime and Android files..."
if ((stock)); then
    for i in "${!extra_targets[@]}"; do
        to=${extra_targets[i]}; from=${extra_sources[i]}; ensure_dir "${to%/*}"
        if [[ $to == "$nodes" ]]; then
            cp --preserve=all "$to" "$backup/nodes-new"; cat "$from" > "$backup/nodes-new"; replace "$backup/nodes-new" "$to"
        else
            [[ ! -e $to && ! -L $to ]] || { echo "Destination appeared during bootstrap: $to" >&2; exit 1; }
            if [[ -L $from ]]; then ln -s -- "$(readlink "$from")" "$to"; else install -m0644 -- "$from" "$to"; fi
        fi
    done
    for to in "${android_files[@]}" "$video_init" "$units/$hook" "$socket_dir/dummy"; do ensure_dir "${to%/*}"; done
fi
install -d -o "$account" -g "$(id -gn "$account")" -m0711 "$socket_dir"
if [[ ! -e $socket_dir/home && ! -L $socket_dir/home ]]; then
    install -d -m1777 "$socket_dir/home"
fi
if [[ ! -f $video_init ]]; then install -m644 "$services/decoder-output.rc" "$video_init"; fi
# Match the image's root:shell 0751 bin directory when copying it up.
if [[ ! -d $capdir ]]; then install -d -o 0 -g 2000 -m0751 "$capdir"; fi
install -o 0 -g 2000 -m0755 "$cap_src" "$backup/new-screencap"
install -o 0 -g 2000 -m0755 "$source/waydroid-acc-png" "$backup/new-png"
replace "$backup/new-png" "$png"
replace "$backup/new-screencap" "$cap"
for path in "${android_files[@]}"; do install_android "$path"; done
# Keep existing ownership, mode and security labels when copying up installed platform files.
for i in "${!android_targets[@]}"; do
    to=${android_targets[i]}; ref=${android_refs[i]}
    ensure_dir "${to%/*}"
    if [[ -n $ref ]]; then cp --preserve=all -- "$ref" "$backup/profile-$i"
    else case "$to" in */system/bin/*) install -o 0 -g 2000 -m0755 /dev/null "$backup/profile-$i";; *) install -m0644 /dev/null "$backup/profile-$i";; esac; fi
    cat "${android_sources[i]}" > "$backup/profile-$i"
    replace "$backup/profile-$i" "$to"
done
for i in "${!configs[@]}"; do
    cp --preserve=all "${configs[i]}" "$backup/config-$i"; cat "$unpack/prop-$i" > "$backup/config-$i"; replace "$backup/config-$i" "${configs[i]}"
done
ln -s "$release" "$backup/new-current"
ln -s "$launcher_target" "$backup/new-launcher"
replace "$backup/new-current" "$current"
replace "$backup/new-launcher" "$launcher"
for file in "$input" "$consumer" "$hook" waydroid-acc-touch.service; do
    unit_source=$services/systemd/$file
    case "$file" in "$input"|"$consumer") unit_source=$unpack/$file ;; esac
    install -D -m644 "$unit_source" "$backup/new-units/$file"
    replace "$backup/new-units/$file" "$units/$file"
done
install -m644 "$services/query.conf" "$config"
systemd-tmpfiles --create "$config"
test -f "$marker"
systemctl daemon-reload
systemctl enable "$input" "$consumer"
systemctl restart "$input" "$consumer"
"$launcher" "${launch_args[@]}" 9>&-

for name in "$input" "$consumer" "$weston"; do systemctl is-active --quiet "$name"; done
for spec in "$input:input-broker" "$consumer:texture-consumer"; do
    pid=$(systemctl show "${spec%:*}" -p MainPID --value)
    [[ $(readlink -e "/proc/$pid/exe") == "$release/bin/${spec#*:}" ]]
    for lib in host/egl/libEGL.so.1 "host/gallium/targets/dri/$driver"; do grep -qF "$release/$lib" "/proc/$pid/maps"; done
done
pid=$(systemctl show "$weston" -p MainPID --value)
for lib in "${weston_modules[@]}"; do grep -qF "$release/weston/$lib" "/proc/$pid/maps"; done
test -S "$socket_dir/input"
test -S "$socket_dir/frames"
sf=$(pgrep -xo surfaceflinger)
hwc=$(pgrep -xo composer@2.1-se)
# lxc-attach inherits the WSL PATH, not the PATH set by adbd.
lxc-attach -P /var/lib/waydroid/lxc -n waydroid -- /system/bin/test -x /system_ext/bin/screencap
cmp "$cap_src" "/var/lib/waydroid/rootfs/system/system_ext/bin/screencap"
cmp "$source/waydroid-acc-png" "/var/lib/waydroid/rootfs/system/system_ext/bin/waydroid-acc-png"
grep -qF "/vendor/lib64/hw/hwcomposer.phase-parent.so" "/proc/$hwc/maps"
grep -qF "/vendor/lib64/hw/acc-dzn-sf.so" "/proc/$sf/maps"
grep -qF "/vendor/lib64/hw/${vendor_hal##*/}" "/proc/$hwc/maps"
for name in libEGL_angle.so libGLESv2_angle.so; do cmp "$source/$name" "/proc/$sf/root/system/lib64/$name"; done
cmp "$source/$driver" "/proc/$sf/root/vendor/lib64/waydroid-acc/gles/mesa/$driver"
cmp "$source/hwcomposer.waydroid.so" "/proc/$hwc/root/vendor/lib64/hw/hwcomposer.waydroid.so"
for i in "${!profile_files[@]}"; do cmp "${android_sources[i+1]}" "/proc/$sf/root/${profile_files[i]}"; done
if ((stock)); then
    for node in /dev/dxg "${card_args[0]}"; do
        [[ -c /proc/$sf/root$node && $(stat -Lc '%t:%T' "$node") == "$(stat -Lc '%t:%T' "/proc/$sf/root$node")" ]] || { echo "Wrong container device: $node" >&2; exit 1; }
    done
    for i in "${!extra_targets[@]}"; do
        from=${extra_sources[i]}; rel=${from#"$unpack/stock/files/"}
        case $rel in data/*) guest="/data/local/tmp/${rel#data/}";; system/*|vendor/*) guest="/$rel";; *) guest=;; esac
        if [[ -n $guest ]]; then
            if [[ -L $from ]]; then [[ $(readlink "/proc/$sf/root$guest") == "$(readlink "$from")" ]]; else cmp "$from" "/proc/$sf/root$guest"; fi
        fi
        if [[ -L ${extra_sources[i]} ]]; then [[ -L ${extra_targets[i]} && $(readlink "${extra_sources[i]}") == "$(readlink "${extra_targets[i]}")" ]]; else cmp -- "${extra_sources[i]}" "${extra_targets[i]}"; fi
    done
fi
boot_checks=(); if ((stock)); then boot_checks+=(ro.hardware.egl=angle ro.hardware.gralloc=default "gralloc.gbm.device=${card_args[0]}"); fi
for spec in "${boot_checks[@]}" ro.hardware.vulkan=pastel debug.hwui.renderer=skiavk debug.renderengine.backend=skiavkthreaded debug.acc.hwc.phase=2 ro.zygote.disable_gl_preload=true; do
    got=$(lxc-attach -P "$base/lxc" -n waydroid -- /system/bin/getprop "${spec%%=*}")
    [[ $got == "${spec#*=}" ]] || { echo "Inactive graphics setting: $spec (got $got)" >&2; exit 1; }
done
for path in "${android_files[@]}" "${android_targets[@]}"; do (cd "${path%/*}" && sha256sum "${path##*/}"); done >"$backup/new-hashes"
(cd "$capdir" && sha256sum screencap waydroid-acc-png) >>"$backup/new-hashes"
replace "$backup/new-hashes" "$state/installed.sha256"
# The packaged container is WantedBy=multi-user.target. Keep the verified
# session running, but let the launcher start the container on demand next boot.
systemctl disable waydroid-container.service
mv -T -- "$backup/snapshot.pending" "$backup/snapshot.v1"
trap cleanup EXIT
# Rotate older backups after the new installation has passed its live checks.
snapshot rotate "$state" "$backup" || echo "Install succeeded, but retention cleanup was incomplete; inspect $state and the host releases." >&2
echo "Installed and booted $release"
printf 'Restore these files: sudo bash %q restore %q\n' "$here/deploy.sh" "$backup"
