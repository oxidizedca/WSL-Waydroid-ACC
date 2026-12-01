"""Generate the Mesa C header containing the precompiled ASTC decoder NIR."""
from pathlib import Path
import struct
import sys

def emit(pack, dest):
    b = pack.read_bytes()
    if b[:8] != b"ACC-NIR1":
        raise ValueError("invalid ASTC NIR pack")
    pos, entries, parts = 8, [], []
    for i in range(28):
        raw, size = struct.unpack_from("<II", b, pos)
        pos += 8
        if not (0 < raw <= 1024 * 1024 and 0 < size <= len(b) - pos):
            raise ValueError("invalid NIR entry")
        buf = b[pos:pos+size]
        pos += size
        literal = "\n".join('"' + ''.join(f'\\x{x:02x}' for x in buf[j:j+64]) + '"'
                            for j in range(0, size, 64))
        parts.append(f"static const unsigned char acc_nir_{i}[] =\n{literal};")
        entries.append(f"   {{acc_nir_{i}, {size}, {raw}}},")
    if pos != len(b):
        raise ValueError("unexpected trailing data")
    parts.append("static const struct {const unsigned char *data; unsigned packed, raw;} acc_nir[] = {\n"
                 + "\n".join(entries) + "\n};\n")
    text = "\n".join(parts).encode()
    if not dest.exists() or text != dest.read_bytes():
        dest.write_bytes(text)

if __name__ == "__main__":
    emit(*(Path(s) for s in sys.argv[1:]))
