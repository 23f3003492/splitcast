"""Draws the Splitcast mark, one line in and two out: assets/splitcast.ico, .png and .svg.

Needs Pillow, and only to change the icon.
"""
import pathlib, struct, zlib
from PIL import Image, ImageDraw

OUT = pathlib.Path(__file__).resolve().parent.parent / "assets"
TOP, END, LINE, DOT = (0x1B, 0x22, 0x2E), (0x0A, 0x0C, 0x11), (0xF5, 0xF7, 0xFA), (0x5C, 0xE6, 0xC2)

def draw(size):
    s = 1024
    tile = Image.new("RGB", (1, s))
    for y in range(s): tile.putpixel((0, y), tuple(round(a + (b - a) * y / s) for a, b in zip(TOP, END)))
    mask = Image.new("L", (s, s), 0)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, s - 1, s - 1), 232, fill=255)
    im = Image.new("RGBA", (s, s), (0, 0, 0, 0))
    im.paste(tile.resize((s, s)), (0, 0), mask)
    d = ImageDraw.Draw(im)
    w, r = (112, 128) if size <= 24 else (76, 100)
    a, b, up, down = (200, 512), (440, 512), (736, 280), (736, 744)
    for p, q in ((a, b), (b, up), (b, down)): d.line((p, q), fill=LINE, width=w)
    for x, y in (a, b): d.ellipse((x - w / 2, y - w / 2, x + w / 2, y + w / 2), fill=LINE)
    for x, y in (up, down): d.ellipse((x - r, y - r, x + r, y + r), fill=DOT)
    # Plain averaging leaves no stray shades around the edges, so the largest size packs far smaller.
    return im.resize((size, size), Image.BOX if size == 256 else Image.LANCZOS)

def png(im):
    """The smallest of every plain way to pack a PNG, which beats Pillow's one guess."""
    # Edges are a few hundred near-identical blends. Rounding them by at most 4 in 255 cannot be seen.
    counts = {p: k for k, p in im.getcolors(1 << 16)}
    near = lambda p: p if counts[p] > 150 else tuple(min(255, round(v / 8) * 8) for v in p)
    n, raw = im.width, b"".join(bytes(near(im.getpixel((x, y)))) for y in range(im.height) for x in range(im.width))
    rows = [raw[y * n * 4:(y + 1) * n * 4] for y in range(n)]
    none = b"".join(b"\0" + r for r in rows)
    up = b"".join(b"\2" + bytes((a - b) & 255 for a, b in zip(r, rows[y - 1] if y else bytes(n * 4))) for y, r in enumerate(rows))
    left = b"".join(b"\1" + bytes((a - b) & 255 for a, b in zip(r, bytes(4) + r)) for r in rows)
    packed = []
    for data in (none, up, left):
        for strategy in range(5):
            for memory in (8, 9):
                z = zlib.compressobj(9, zlib.DEFLATED, 15, memory, strategy); packed.append(z.compress(data) + z.flush())
    part = lambda kind, body: struct.pack(">I", len(body)) + kind + body + struct.pack(">I", zlib.crc32(kind + body))
    return b"\x89PNG\r\n\x1a\n" + part(b"IHDR", struct.pack(">IIBBBBB", n, n, 8, 6, 0, 0, 0)) + part(b"IDAT", min(packed, key=len)) + part(b"IEND", b"")

def image(im):
    """The standard forms every Windows program can read: plain 32-bit bitmaps, and PNG for the largest."""
    n = im.width
    if n == 256:
        return png(im)
    rows = [im.crop((0, y, n, y + 1)).tobytes("raw", "BGRA") for y in reversed(range(n))]
    mask = b"".join(sum((im.getpixel((x, y))[3] < 128) << (n - 1 - x) for x in range(n)).to_bytes((n + 7) // 8, "big").ljust((n + 31) // 32 * 4, b"\0") if n % 8 == 0
                    else bytes((n + 31) // 32 * 4) for y in reversed(range(n)))
    return struct.pack("<IiiHHIIiiII", 40, n, n * 2, 1, 32, 0, 0, 0, 0, 0, 0) + b"".join(rows) + mask

sizes = [16, 24, 32, 48, 256]
blobs = [image(draw(n)) for n in sizes]
head, at = struct.pack("<HHH", 0, 1, len(sizes)), 6 + 16 * len(sizes)
for n, b in zip(sizes, blobs):
    head += struct.pack("<BBBBHHII", n % 256, n % 256, 0, 0, 1, 32, len(b), at); at += len(b)
(OUT / "splitcast.ico").write_bytes(head + b"".join(blobs))
draw(512).save(OUT / "splitcast.png", optimize=True)
(OUT / "splitcast.svg").write_text('''<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1024 1024"><defs><linearGradient id="g" x2="0" y2="1"><stop stop-color="#1b222e"/><stop offset="1" stop-color="#0a0c11"/></linearGradient></defs><rect width="1024" height="1024" rx="232" fill="url(#g)"/><path d="M200 512h240l296-232M440 512l296 232" fill="none" stroke="#f5f7fa" stroke-width="76" stroke-linecap="round" stroke-linejoin="round"/><g fill="#5ce6c2"><circle cx="736" cy="280" r="100"/><circle cx="736" cy="744" r="100"/></g></svg>
''', encoding="utf8")
print("icon", at, "bytes")
