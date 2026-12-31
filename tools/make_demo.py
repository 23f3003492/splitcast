"""Builds docs/demo.webp from captures of the real window. Needs Pillow.

usage: make_demo.py FRAMES_DIR
"""
import pathlib, sys
from PIL import Image, ImageDraw

ROOT = pathlib.Path(__file__).resolve().parent.parent

def window(path, scale):
    im = Image.open(path).convert("RGB"); s = 4
    mask = Image.new("L", (im.width * s, im.height * s), 0)
    ImageDraw.Draw(mask).rounded_rectangle((s, s, im.width * s - s, im.height * s - s), 11 * s, fill=255)
    im.putalpha(mask.resize(im.size, Image.LANCZOS))
    return im.resize((round(im.width * scale), round(im.height * scale)), Image.LANCZOS)

def demo(folder):
    files = sorted(pathlib.Path(folder).glob("*.png")); out = []
    for f in files:
        w = window(f, .7); c = Image.new("RGBA", (w.width, w.height), (0, 0, 0, 0)); c.paste(w, (0, 0), w); out.append(c)
    out[0].save(ROOT / "docs/demo.webp", save_all=True, append_images=out[1:], duration=[90] * len(out), loop=0, quality=78, method=2)

demo(sys.argv[1])
