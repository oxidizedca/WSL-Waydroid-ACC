"""Backport the Waydroid cursor-plane opt-out to the verified x86-64 libgui."""
import argparse
import hashlib
import struct
import subprocess
from pathlib import Path

BASE = 'e986596279e4259ad3ffbd74347cf403e4883f4faa4b52fa716fee416cad951a'
FIXED = 'f0c7a5f08c2fc7b3f6ba728512463d575466e55cec8f3256f854992ab07ac58c'
SYMBOL = '_ZN7android7Surface35IsCursorPlaneCompatibilitySupportedEv'


def build(path):
    data = bytearray(path.read_bytes())
    if hashlib.sha256(data).hexdigest() != BASE:
        raise ValueError('unsupported input libgui; do not substitute the raw system.img library')
    rows = subprocess.check_output(['nm', '-D', '--defined-only', str(path)], text=True)
    address, = [int(v[0], 16) for line in rows.splitlines()
                if len(v := line.split()) == 3 and v[1:] == ['T', SYMBOL]]
    off = struct.unpack_from('<Q', data, 32)[0]
    size, count = struct.unpack_from('<HH', data, 54)
    segments = (struct.unpack_from('<IIQQQQQQ', data, off + i * size) for i in range(count))
    # Convert the symbol virtual address to an offset in its executable ELF segment.
    pos, = [fo + address - va for t, flags, fo, va, _, fs, _, _ in segments
            if t == 1 and flags & 1 and va <= address and address + 8 <= va + fs]
    if data[pos:pos+8] != bytes.fromhex('554889e54883ec30'):
        raise ValueError('unexpected cursor capability function')
    data[pos:pos+3] = bytes.fromhex('31c0c3')  # return false; existing RGBA fallback
    if hashlib.sha256(data).hexdigest() != FIXED:
        raise ValueError('unexpected result')
    return data


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('input', type=Path)
    p.add_argument('output', type=Path)
    args = p.parse_args()
    data = build(args.input)
    with args.output.open('xb') as f:
        f.write(data)
