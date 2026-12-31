"""Builds docs/banner.png and docs/demo.webp from captures of the real window. Needs Pillow.

usage: make_banner.py [DARK.png LIGHT.png] FRAMES_DIR   (captures of the window alone)
"""
import pathlib, sys
from PIL import Image, ImageDraw, ImageFilter, ImageFont

ROOT = pathlib.Path(__file__).resolve().parent.parent
FONTS = pathlib.Path("C:/Windows/Fonts")

def font(size, weight):
    f = ImageFont.truetype(str(FONTS / "SegUIVar.ttf"), size)
    f.set_variation_by_axes([weight, min(size, 36)]); return f

def window(path, scale):
    im = Image.open(path).convert("RGB"); s = 4
    mask = Image.new("L", (im.width * s, im.height * s), 0)
    ImageDraw.Draw(mask).rounded_rectangle((s, s, im.width * s - s, im.height * s - s), 11 * s, fill=255)
    im.putalpha(mask.resize(im.size, Image.LANCZOS))
    return im.resize((round(im.width * scale), round(im.height * scale)), Image.LANCZOS)

def glow(base, x, y, r, colour, strength):
    layer = Image.new("L", (base.width // 8, base.height // 8), 0)
    ImageDraw.Draw(layer).ellipse([(v) / 8 for v in (x - r, y - r, x + r, y + r)], fill=strength)
    base.paste(Image.new("RGB", base.size, colour), (0, 0), layer.filter(ImageFilter.GaussianBlur(r / 18)).resize(base.size, Image.BICUBIC))

def place(base, im, x, y):
    shade = Image.new("L", base.size, 0); shade.paste(im.getchannel("A").point(lambda v: v * 150 // 255), (x, y + 24))
    base.paste(Image.new("RGB", base.size, (0, 0, 0)), (0, 0), shade.filter(ImageFilter.GaussianBlur(36)))
    base.paste(im, (x, y), im)

def banner(dark, light):
    b = Image.new("RGB", (1920, 1000), (9, 11, 16))
    for g in ((200, 60, 620, (44, 84, 210), 150), (1500, 940, 640, (18, 170, 142), 130), (1900, 100, 380, (70, 60, 170), 90)): glow(b, *g)
    place(b, window(light, .86), 1400, 130); place(b, window(dark, .92), 1010, 70)
    d = ImageDraw.Draw(b)
    mark = Image.open(ROOT / "assets/splitcast.png").resize((104, 104), Image.LANCZOS); b.paste(mark, (120, 150), mark)
    d.text((248, 202), "Splitcast", font=font(64, 600), fill=(245, 247, 250), anchor="lm")
    # Three levels: what it does, how small it is, then the detail.
    d.text((116, 334), "Share the sound.", font=font(100, 700), fill=(245, 247, 250))
    d.text((116, 452), "Not the earbud.", font=font(100, 700), fill=(245, 247, 250))
    d.text((117, 620), "Under 300 KB.", font=font(72, 700), fill=(92, 230, 194))
    d.text((120, 744), "One PC, up to eight headphones. Nothing to install.", font=font(32, 400), fill=(170, 180, 194))
    b.save(ROOT / "docs/banner.png", optimize=True)

def demo(folder):
    files = sorted(pathlib.Path(folder).glob("*.png")); out = []
    for f in files:
        w = window(f, .7); c = Image.new("RGBA", (w.width, w.height), (0, 0, 0, 0)); c.paste(w, (0, 0), w); out.append(c)
    out[0].save(ROOT / "docs/demo.webp", save_all=True, append_images=out[1:], duration=[90] * len(out), loop=0, quality=78, method=2)

if len(sys.argv) > 2: banner(sys.argv[1], sys.argv[2])
if len(sys.argv) != 3: demo(sys.argv[-1])
