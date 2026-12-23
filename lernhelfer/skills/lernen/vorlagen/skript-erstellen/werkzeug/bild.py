"""Zeigt Seiten einer PDF zusammen auf einem Bild, jede mit ihrer Nummer.
python3 bild.py {pdf} "1,3-8" {ziel.jpg} [spalten=2] [breite je Seite=900] [ausschnitt x0,y0,x1,y1 von 0 bis 1]
"""
import sys
import pymupdf
from PIL import Image, ImageDraw


def main(pdf, pages, target, columns=2, width=900, clip='0,0,1,1'):
    columns, width = int(columns), int(width)
    x0, y0, x1, y1 = (float(v) for v in clip.split(','))
    doc, images = pymupdf.open(pdf), []
    for part in pages.split(','):
        a, _, b = part.partition('-')
        for n in range(int(a), min(int(b or a), len(doc)) + 1):
            page = doc[n - 1]
            w, h = page.rect.width, page.rect.height
            zoom = width / ((x1 - x0) * w)
            pix = page.get_pixmap(matrix=pymupdf.Matrix(zoom, zoom), clip=pymupdf.Rect(x0 * w, y0 * h, x1 * w, y1 * h))
            image = Image.frombytes('RGB', (pix.width, pix.height), pix.samples)
            ImageDraw.Draw(image).text((4, 2), str(n), fill='blue', font_size=22)
            images.append(image)
    height = max(i.height for i in images)
    sheet = Image.new('RGB', (min(columns, len(images)) * width, -(-len(images) // columns) * height), '#999')
    for k, image in enumerate(images):
        sheet.paste(image, (k % columns * width, k // columns * height))
    sheet.save(target)
    print(sheet.size)


main(*sys.argv[1:])
