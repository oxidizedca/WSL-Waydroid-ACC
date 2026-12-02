"""Assemble the image-specific Waydroid bootstrap files in a private staging directory."""
import argparse
import configparser
import hashlib
import os
from pathlib import Path
import shutil
import struct
import subprocess
import sys

HWC = "lib64/hw/hwcomposer.waydroid.so"
MAPPER = "lib64/hw/android.hardware.graphics.mapper@4.0-impl.minigbm.so"
MINIGBM = "lib64/hw/gralloc.minigbm.so"
STOCK = {
    HWC: "9908498c71cbe8e52ec4bc4b532ebebcd6f55c0342590ecb63358c240757b931",
    MAPPER: "cd7a53e47d2893d32d2bb2e0a70dc3ea4fd79afcf03a3af746374c4681c64b9d",
    MINIGBM: "558e1049bab9e4aa64f15817b515178c417caca6efac41e947187c496937456e",
    "lib64/hw/gralloc.default.so": "eb44d02e031e3e99b4ec09412d8f9be36a11da36406a49b8d0e41c1052235231",
    "lib64/hw/vulkan.pastel.so": "83ccf4707ba7bd0c6f5c2e2036bf1df13801df0245c0ea3bbbc3170fa81694ee",
    "system/lib64/libEGL_angle.so": "8df46ecc653ee946e9a4b0912a2b71a4df808d6f0efb7a9fe3c723592eccd17f",
    "system/lib64/libGLESv2_angle.so": "84163a53e8fd8c58a96351aa96d2d9b959868c219fcafc7211ef021951a410d8",
    "system/lib64/libGLESv1_CM_angle.so": "14a7f14b2ff3acd298d96dbdc934180c84c765e03c68e9188ffa7b163485d4ac",
    "system/bin/surfaceflinger": "2604ff0aa99db34e25c7f40a2ffa2532e4ded00ef689e313f0d57cf8bd2a6080",
    "system/lib64/libgui.so": "be5260b69e5a28a5a40d5ff97c373892cf75a7eab7d9d13668f91dad8bede1fb",
}
BASE = "942fad47d8372ea1eb6873a8ccad0954d91592b0fc6137d8eff2f638043f1a29"
FIXED_MAPPER = "c5e417e66e33d5e8a2c075b94c687c6337352f55bc3f15c9a2f31c8405431fd3"
VROOT = Path("vendor/lib64/waydroid-acc/vulkan")
DATA = Path("vendor/lib64/waydroid-acc/gles")
STORE = Path("/usr/lib/wsl/drivers")
def digest(p):
    with p.open("rb") as f:
        return hashlib.file_digest(f, "sha256").hexdigest()
def checked(p, want):
    got = digest(p)
    if got != want:
        raise ValueError(f"{p.name}: expected {want}, got {got}")
def choose_driver():
    manual = os.getenv("ACC_AMD_UMD_DIR")
    dirs = ([Path(manual).resolve(strict=True)] if manual else sorted(
        {p.parent.resolve() for pat in ("*/amdxc64.so", "*/*/amdxc64.so")
         for p in STORE.glob(pat) if (p.parent / "libamdenc64.so").is_file()}))
    if len(dirs) != 1 or not dirs[0].is_relative_to(STORE):
        raise ValueError("Select one AMD UMD directory under /usr/lib/wsl/drivers with ACC_AMD_UMD_DIR; candidates: " + str(dirs))
    return dirs[0]
def patch(src, offset, old, new):
    data = bytearray(src.read_bytes())
    if data[offset:offset+len(old)] != old:
        raise ValueError("Unexpected stock instruction: " + src.name)
    data[offset:offset+len(old)] = new
    src.write_bytes(data)
def elf64(p):
    with p.open("rb") as f:
        h = f.read(20)
    if h[:6] != b"\x7fELF\x02\x01" or struct.unpack_from("<HH", h, 16) != (3, 62):
        raise ValueError("Expected an x86-64 ELF shared library: " + str(p))
def prepare(images, stage, egl):
    stage.mkdir(mode=0o700)  # Each invocation owns a fresh staging directory.
    for name, want in {
        "system.img": "582629757cb379f3e6699d1681e3358d2c6f82cf08b8ce1f1c1584e22d409aff",
        "vendor.img": "63e002329543ef42a67cc6cfcd40655060ccdd6d00f87bbcc7510683cf07cf72",
    }.items():
        checked(images/name, want)
    raw = stage/"original"; raw.mkdir()
    files = stage/"files"
    def dest(rel):
        p = files/rel
        p.parent.mkdir(parents=True, exist_ok=True)
        return p
    # Read the original HAL and libraries directly from the image files.
    for rel, want in STOCK.items():
        p = raw/Path(rel).name
        cmd = (["dump.erofs", "--cat", "--path=/"+rel, images/"system.img"] if rel.startswith("system/") else
               ["debugfs", "-R", "cat /"+rel, images/"vendor.img"])
        with p.open("wb") as f:
            subprocess.run(cmd, stdout=f, check=True)
        checked(p, want)
    # GNU objcopy's section layout and name table are part of the expected HAL digest.
    p = stage/"hwc.tmp"; shutil.copyfile(raw/Path(HWC).name, p)
    patch(p, 0x406ad, bytes.fromhex("b803000000"), bytes.fromhex("b801000000"))
    base = dest("vendor/lib64/hw/hwcomposer.vendor-base.so")
    subprocess.run(["objcopy", p, base], check=True); checked(base, BASE)
    p = dest("vendor/"+MAPPER); shutil.copyfile(raw/p.name, p)
    patch(p, 0xcd86, bytes.fromhex("753f"), bytes.fromhex("9090")); checked(p, FIXED_MAPPER)
    shutil.copyfile(raw/Path(MINIGBM).name, dest("vendor/lib64/hw/gralloc.default.so"))
    for name in ("libEGL_angle", "libGLESv2_angle", "libGLESv1_CM_angle"):
        shutil.copyfile(raw/(name+".so"), dest("system/lib64/"+name+"_orig.so"))
    # WSL supplies the D3D12 bridge, DriverStore the adapter UMD, and Ubuntu its guest dependencies.
    umd = choose_driver()
    def pair(rel, src):
        src = src.resolve(strict=True)
        elf64(src)
        a = dest(VROOT/rel); shutil.copyfile(src, a)
        os.link(a, dest(DATA/rel))
    for n in ("libdxcore.so", "libd3d12.so", "libd3d12core.so"):
        pair(n, Path("/usr/lib/wsl/lib")/n)
    for n in ("amdxc64.so", "libamdenc64.so"):
        if not (umd/n).resolve(strict=True).is_relative_to(STORE):
            raise ValueError("UMD resolves outside the WSL DriverStore")
        pair("wsl_drivers/"+n, umd/n)
    linux = Path("/usr/lib/x86_64-linux-gnu")
    for n in ("libdrm.so.2", "libdisplay-info.so.3", "libexpat.so.1", "libudev.so.1", "libzstd.so.1"):
        pair("mesa/"+n, linux/n)
    for n in ("libcrypto.so.3", "libssl.so.3", "libgcc_s.so.1", "libstdc++.so.6", "libz.so.1"):
        pair("wsl_drivers/"+n, linux/n)
    for root in (DATA, VROOT):
        dest(root/"wsl_drivers/libssl.so.1.1").symlink_to("libssl.so.3")
    shutil.copyfile(egl, dest(DATA/"mesa/libEGL.so.1.0.0"))
    dest(DATA/"mesa/d3d12_dri.so").symlink_to("libgallium-26.0.8.so")
    print(f"Verified stock image pair, generated vendor-base {BASE}, selected AMD UMD {umd}")
    print(f"AMD UMD SHA-256: {digest(files/VROOT/'wsl_drivers/amdxc64.so')}")
def hardware(cfg, nodes, output, card):
    # deploy.sh selects the primary VKMS node for both udev and the LXC binding.
    if not Path("/dev/dxg").is_char_device():
        raise ValueError("Missing WSL /dev/dxg")
    c = configparser.ConfigParser(interpolation=None); c.read(cfg)
    if c.get("waydroid","arch") != "x86_64" or not c.getboolean("waydroid","mount_overlays"):
        raise ValueError("An initialized x86_64 Waydroid with overlays enabled is required")
    text = nodes.read_text()
    def mounted(src, target):
        for l in text.splitlines():
            k, _, v = l.partition("="); words = v.split()
            if k.strip()=="lxc.mount.entry" and words[:2]==[str(src), target] and len(words)>3 and ("bind" in words[3].split(",") or "rbind" in words[3].split(",")):
                return True
        return False
    for src, target in ((Path("/dev/dxg"), "dev/dxg"), (card, str(card)[1:])):
        if src==card and mounted("/dev/dri","dev/dri"): continue
        if not mounted(src, target):
            if any(l.partition("=")[0].strip()=="lxc.mount.entry" and l.partition("=")[2].split()[1:2]==[target] for l in text.splitlines()):
                raise ValueError("Conflicting LXC mount: " + target)
            text = text.rstrip()+"\n"+f"lxc.mount.entry = {src} {target} none bind,create=file 0 0\n"
    (output/"nodes").write_text(text)
    (output/"card").write_text(str(card)+"\n")
if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("images", type=Path); parser.add_argument("stage", type=Path); parser.add_argument("host_egl", type=Path)
    a = parser.parse_args()
    try: prepare(a.images, a.stage, a.host_egl)
    except (OSError, ValueError, subprocess.CalledProcessError) as e: sys.exit(f"Stock bootstrap: {e}")
