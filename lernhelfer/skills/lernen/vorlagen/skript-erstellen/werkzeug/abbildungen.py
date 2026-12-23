"""Schneidet jede Abbildung vergrößert aus und legt sie auf Bögen, mit Nummer und Seite.
python3 abbildungen.py {ordner} {zielordner} ["3,7-9" nur diese Seiten]
"""
import json, os, sys
import pymupdf, typst
from PIL import Image, ImageChops, ImageDraw

folder, target = os.path.abspath(sys.argv[1]), sys.argv[2]
wanted = set()
for part in (sys.argv[3].split(',') if len(sys.argv) > 3 else []):
    a, _, b = part.partition('-')
    wanted |= set(range(int(a), int(b or a) + 1))
os.makedirs(target, exist_ok=True)
fonts = typst.Fonts(include_system_fonts=False, font_paths=[folder + '/fonts'])
doc = pymupdf.open(stream=typst.compile(folder + '/main.typ', font_paths=fonts, root=folder))
marks = json.loads(typst.query(folder + '/main.typ', '<rf-figure>', field='value', font_paths=fonts, root=folder))
SIZE, zoom = 1900, 200 / 72
sheets, sheet, x, y, row = [], None, 0, 0, 0
for n, m in enumerate(marks, 1):
    if wanted and m['page'] not in wanted:
        continue
    page = doc[m['page'] - 1]
    clip = pymupdf.Rect(m['x'] - 14, m['y'] - 8, m['x'] + m['width'] + 14, m['y'] + m['height'] + 34) & page.rect
    pix = page.get_pixmap(matrix=pymupdf.Matrix(zoom, zoom), clip=clip)
    image = Image.frombytes('RGB', (pix.width, pix.height), pix.samples)
    if x + image.width > SIZE:
        x, y, row = 0, y + row + 34, 0
    if sheet is None or y + image.height + 34 > SIZE:
        sheet = Image.new('RGB', (SIZE, SIZE), 'white')
        sheets.append(sheet)
        x = y = row = 0
    draw = ImageDraw.Draw(sheet)
    draw.text((x + 4, y + 2), f'Nr. {n}, S. {m["page"]}', fill=(0, 0, 200), font_size=20)
    sheet.paste(image, (x, y + 26))
    draw.rectangle((x, y, x + image.width, y + image.height + 28), outline=(200, 200, 220))
    x, row = x + image.width + 16, max(row, image.height)
for i, s in enumerate(sheets, 1):
    used = ImageChops.difference(s, Image.new('RGB', s.size, 'white')).getbbox()
    s.crop((0, 0, used[2] + 8, used[3] + 8)).save(f'{target}/bogen{i:02d}.png')
print(len(marks), 'Abbildungen,', len(sheets), 'Bögen')
