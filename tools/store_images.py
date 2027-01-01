"""Draws the Microsoft Store package's images from assets/splitcast.png: store_images.py FOLDER"""
import pathlib, sys
from PIL import Image

out = pathlib.Path(sys.argv[1])
mark = Image.open(pathlib.Path(__file__).resolve().parent.parent / "assets" / "splitcast.png").convert("RGBA")

def save(name, width, height, size):
    im = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    im.paste(mark.resize((size, size), Image.LANCZOS), ((width - size) // 2, (height - size) // 2))
    im.save(out / name, optimize=True)

for scale in (100, 200):
    at = lambda n: n * scale // 100
    save(f"StoreLogo.scale-{scale}.png", at(50), at(50), at(50))
    save(f"Square44x44Logo.scale-{scale}.png", at(44), at(44), at(44))
    save(f"Square150x150Logo.scale-{scale}.png", at(150), at(150), at(80))
    save(f"Wide310x150Logo.scale-{scale}.png", at(310), at(150), at(80))
# The taskbar and Start menu use these, without a coloured square behind them.
for n in (16, 24, 32, 48, 256):
    for form in ("", "_altform-unplated", "_altform-lightunplated"): save(f"Square44x44Logo.targetsize-{n}{form}.png", n, n, n)
