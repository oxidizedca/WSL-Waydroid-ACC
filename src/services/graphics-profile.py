"""Render only the managed keys; keep unrelated Waydroid settings and comments."""
import re
import sys
from pathlib import Path

VALUES = {
    "debug.acc.hwc.phase": "2",
    "ro.zygote.disable_gl_preload": "true",
    "debug.hwui.renderer": "skiavk",
    "debug.renderengine.backend": "skiavkthreaded",
    "wrap.com.android.systemui": "/system/bin/acc-systemui-hwui",
}

def render(text, ini):
    lines = text.splitlines(keepends=True)
    if ini:
        headers = [(i, m[1].strip()) for i, line in enumerate(lines)
                   if (m := re.match(r"^\s*\[([^]]+)\]", line))]
        sections = [i for i, name in headers if name == "properties"]
        if len(sections) > 1:
            raise ValueError("ambiguous [properties] sections")
        if not sections:
            lines.extend(["\n", "[properties]\n"]); start = len(lines)
        else:
            start = sections[0] + 1
        end = next((i for i, _ in headers if i >= start), len(lines))
    else:
        start, end = 0, len(lines)
    keep = [line for line in lines[start:end] if line.partition("=")[0].strip() not in VALUES]
    if keep and not keep[-1].endswith("\n"):
        keep[-1] += "\n"
    if not keep and start and not lines[start-1].endswith("\n"):
        lines[start-1] += "\n"
    sep = " = " if ini else "="
    lines[start:end] = keep + [f"{k}{sep}{v}\n" for k,v in VALUES.items()]
    return "".join(lines)

if __name__ == "__main__":
    src, dst = map(Path, sys.argv[1:3])
    if len(sys.argv) == 4:
        card = sys.argv[3]
        if not re.fullmatch(r"/dev/dri/card[0-9]+", card):
            raise ValueError("invalid VKMS card")
        VALUES.update({"gralloc.gbm.device": card, "ro.hardware.gralloc": "default",
                       "ro.hardware.egl": "angle", "ro.hardware.vulkan": "pastel"})
    elif len(sys.argv) != 3:
        sys.exit("Usage: graphics-profile.py INPUT OUTPUT [VKMS_CARD]")
    dst.write_text(render(src.read_text(), src.suffix == ".cfg"))
