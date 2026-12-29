"""Draws the gray pictures from the Noto Color Emoji font (SIL Open Font License 1.1)."""
import json, os, sys
import numpy as np
from PIL import Image, ImageDraw, ImageFont

FONT = "/usr/share/fonts/truetype/noto/NotoColorEmoji.ttf"
# In order of preference: the first 24 that every system can name are used.
MAIN = dict(banana="🍌", car="🚗", dog="🐕", elephant="🐘", fish="🐟", bicycle="🚲", umbrella="☂", guitar="🎸",
    clock="🕒", key="🔑", tree="🌳", house="🏠", airplane="✈", chair="🪑", apple="🍎", scissors="✂",
    bird="🐦", horse="🐎", hammer="🔨", book="📖", snail="🐌", mushroom="🍄", shoe="👞", hat="🎩",
    butterfly="🦋", cat="🐈", camel="🐪", rocket="🚀", turtle="🐢", rabbit="🐇", carrot="🥕", glasses="👓",
    train="🚂", bell="🔔", bed="🛏", anchor="⚓", crab="🦀", violin="🎻", cow="🐄", snake="🐍")
CALIBRATION = dict(spider="🕷", lemon="🍋", bus="🚌", duck="🦆", candle="🕯", telephone="☎")

def draw(ch):
    im = Image.new("RGBA", (160, 160), (255, 255, 255, 0))
    ImageDraw.Draw(im).text((80, 80), ch, font=ImageFont.truetype(FONT, 109), embedded_color=True, anchor="mm")
    box = im.getbbox()
    im = im.crop(box)
    k = 360 / max(im.size)
    im = im.resize((round(im.width * k), round(im.height * k)), Image.LANCZOS)
    a = np.asarray(im, float) / 255
    g = a[..., :3] @ [0.299, 0.587, 0.114]
    al = a[..., 3]
    # signed difference from the gray background, scaled to the full range
    d = (g - g[al > 0.5].mean()) * al
    d = d / np.percentile(np.abs(d[al > 0.5]), 98) * 0.5 - 0.25 * al
    out = np.full((448, 448), 0.5)
    y, x = (448 - d.shape[0]) // 2, (448 - d.shape[1]) // 2
    out[y : y + d.shape[0], x : x + d.shape[1]] += d
    return Image.fromarray((np.clip(out, 0, 1) * 255).round().astype("uint8"))

for name, ch in {**MAIN, **CALIBRATION}.items():
    draw(ch).save(f"pictures/{name}.png")
json.dump({"main": list(MAIN), "calibration": list(CALIBRATION)}, open("pictures.json", "w"), indent=1)
