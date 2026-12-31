"""Prüft die fertige PDF auf alles, was sich ohne Lesen finden lässt.
python3 pruefen.py {pdf} [--alt {frühere.pdf}] [--woerter {ordner mit index.aff und index.dic}]
Die Treffer sind Verdachtsstellen: jede ansehen, dann beheben oder begründet lassen.
"""
import collections, re, sys
import pymupdf

args = sys.argv[1:]
option = lambda name: args[args.index(name) + 1] if name in args else None
doc = pymupdf.open(args[0])
MM = 72 / 25.4
TOP, BOTTOM, LEFT, RIGHT = 11 * MM, 286 * MM, 18 * MM, 197 * MM
hits = collections.defaultdict(list)
text = [re.sub(r'\s+', ' ', p.get_text()) for p in doc]
toc = doc.get_toc()
starts = {t[2] for t in toc if t[0] == 1}
practice = {t[2] for t in toc if t[1].startswith('Üben')}
appendix = min((n for n, t in enumerate(text, 1) if n in starts and re.search(r', Anhang A\b', t)), default=len(doc) + 1)


def lines(page):
    for block in page.get_text('dict')['blocks']:
        for line in block.get('lines', []):
            yield line, ''.join(s['text'] for s in line['spans']).strip()


for n, page in enumerate(doc, 1):
    bottom = 0
    for d in page.get_drawings():
        r = d['rect']
        if r.x0 > LEFT and r.height < 250 * MM:
            bottom = max(bottom, min(r.y1, BOTTOM))
    body = [(l, t) for l, t in lines(page) if t and l['bbox'][1] > TOP and l['bbox'][3] < BOTTOM + 8]
    for line, t in body:
        x0, y0, x1, y1 = line['bbox']
        if x1 > RIGHT or y1 > BOTTOM + 6:
            hits['Text ragt über den Satzspiegel'].append((n, t[-60:]))
        spans = [s for s in line['spans'] if s['text'].strip()]
        if abs(line['dir'][0] - 1) < 0.01 and len(t) > 12 and 'Geist' not in spans[-1]['font'] \
                and re.search(r'[=≈·−+/∼≪≫<>]$', spans[-1]['text'].strip()):
            hits['Formel im Text am Zeilenende getrennt'].append((n, t[-60:]))
    if body:
        last = max(body, key=lambda v: v[0]['bbox'][3])
        if last[1].endswith(':') and last[0]['dir'][0] > 0:
            hits['Seite endet mit Doppelpunkt'].append((n, last[1][-60:]))
        bottom = max(bottom, last[0]['bbox'][3])
        if bottom < 0.45 * page.rect.height and n not in starts and n + 1 not in starts | practice and n < len(doc):
            hits['Seite mehr als halb leer'].append((n, f'Inhalt endet bei {bottom / MM:.0f} mm'))

PATTERNS = {
    'Größe ohne Namen und Einheit': r'\?\?',
    'Anrede': r'\b([Dd]u|[Dd]ich|[Dd]ir|[Dd]ein\w*|[Ww]ir|[Uu]ns|[Uu]nser\w*|Ihnen)\b',
    'Anrede mit „Sie“ oder „Ihr“': r'(?<=[a-zäöüß,;]) (?:Sie|Ihr(?:e[nmrs]?)?)\b',
    'Aufforderung': r'(?:^|[.!?:)]\s)(Berechne|Bestimme|Beachte|Begründe|Beschreibe|Erkläre|Ermittle|Ergänze|Gib|Lies|'
                    r'Leite|Merke|Nenne|Nimm|Nutze|Prüfe|Rechne|Schreibe|Setze|Skizziere|Stelle|Überlege|Verwende|'
                    r'Vergleiche|Wähle|Zeichne|Zeige)\b',
    'Füllwort oder Floskel': r'\b(natürlich|selbstverständlich|bekanntlich|spannend\w*|stell(?:t man)? (?:dir|sich) vor|'
                             r'Willkommen|Viel Erfolg|Gepäck|Reise|zauber\w*|magisch\w*)\b',
    'doppeltes Wort': r'\b(\w{3,}) \1\b',
    'Dezimalpunkt': r'(?<![\d.])\d+\.\d+ ?(?:V|mV|A|mA|µA|W|Ω|kΩ|Hz|kHz|MHz|m|cm|mm|µm|nm|s|ms|µs|ns|K|kg|N|J|eV)\b',
}
for n, t in enumerate(text, 1):
    for name, pattern in PATTERNS.items():
        for m in re.finditer(pattern, t):
            hits[name].append((n, t[max(0, m.start() - 25):m.end() + 25]))

# below each section heading of a chapter stands a small grey line with its source
for n, page in enumerate(doc, 1):
    if n >= appendix:
        break
    found = list(lines(page))
    for line, t in found:
        size = line['spans'][0]['size']
        if 21 < size < 22.5 and n not in starts and not t.startswith('Üben'):
            y = line['bbox'][3]
            below = [l for l, u in found if u and 0 < l['bbox'][1] - y + 6 < 24 and l['spans'][0]['size'] < 9]
            if not below:
                hits['Abschnitt ohne Fundstelle'].append((n, t))
        if size > 9 and re.search(r'\b(Folien?|laut Vorlesung)\b', t):
            hits['Verweis auf Folien im Fließtext statt in der Fundstelle'].append((n, t[-60:]))

# lines and labels that run through a label
for n, page in enumerate(doc, 1):
    labels = []
    for line, t in lines(page):
        if abs(line['dir'][0] - 1) > 0.01:
            continue
        for s in line['spans']:
            if 'Geist' in s['font'] and s['text'].strip():
                x0, _, x1, _ = s['bbox']
                y = s['origin'][1]
                labels.append((s['text'].strip(), x0, y - 0.62 * s['size'], x1, y + 0.05 * s['size']))
    for i, a in enumerate(labels):
        for b in labels[i + 1:]:
            if min(a[3], b[3]) - max(a[1], b[1]) > 1.2 and min(a[4], b[4]) - max(a[2], b[2]) > 1.2:
                hits['Text auf Text'].append((n, f'{a[0][:30]} | {b[0][:30]}'))
    for d in page.get_drawings():
        if d.get('color') is None or d['rect'].height > 250 * MM or sum(d['color']) > 2.2:
            continue
        for item in d['items']:
            if item[0] != 'l':
                continue
            p, q = item[1], item[2]
            for t, x0, y0, x1, y1 in labels:
                upright = abs(p.x - q.x) < 0.1 and abs(p.y - q.y) > 6 and x0 + 1 < p.x < x1 - 1 \
                    and min(p.y, q.y) < y1 - 1.2 and max(p.y, q.y) > y0 + 1.2
                level = abs(p.y - q.y) < 0.1 and abs(p.x - q.x) > 8 and y0 + 1 < p.y < y1 - 1 \
                    and min(p.x, q.x) < x1 - 1 and max(p.x, q.x) > x0 + 1
                if (upright or level) and (n, t[:40]) not in hits['Linie durch Beschriftung']:
                    hits['Linie durch Beschriftung'].append((n, t[:40]))

external, internal = [], 0
for n, page in enumerate(doc, 1):
    for link in page.get_links():
        if link['kind'] == pymupdf.LINK_URI:
            external.append((n, link['uri']))
        else:
            internal += 1
            if not 0 <= link.get('page', -1) < len(doc):
                hits['toter Link'].append((n, page.get_textbox(link['from']).strip()))

whole = '\n'.join(p.get_text() for p in doc)
count = lambda word: len(set(re.findall(rf'^{word} ((?:\d+|[A-Z])\.\d+)', whole, re.M)))
print(f"{len(doc)} Seiten, {count('Aufgabe')} Aufgaben, {count('Beispiel')} Beispiele, {internal} interne Links")
for name, found in hits.items():
    print(f'\n{name} ({len(found)})')
    for n, what in found[:25]:
        print(f'  S. {n}: {what}')
if external:
    print(f'\nexterne Links ({len(external)}), im Browser zu prüfen')
    for n, uri in external:
        print(f'  S. {n}: {uri}')

if option('--woerter'):
    from spylls.hunspell import Dictionary
    dictionary, words = Dictionary.from_files(option('--woerter') + '/index'), collections.defaultdict(int)
    for n, page in enumerate(doc, 1):
        flags = pymupdf.TEXT_PRESERVE_WHITESPACE | pymupdf.TEXT_DEHYPHENATE
        t = '\n'.join(''.join(s['text'] if 'Geist' in s['font'] else ' ' for s in l['spans'])
                      for b in page.get_text('dict', flags=flags)['blocks'] for l in b.get('lines', []))
        for w in re.findall(r'[A-Za-zÄÖÜäöüß]{4,}(?:-[A-Za-zÄÖÜäöüß]+)*', t.replace('\u00ad\n', '').replace('\u00ad', '')):
            words.setdefault(w, n)
    known = lambda w: dictionary.lookup(w) or dictionary.lookup(w[0].lower() + w[1:]) or dictionary.lookup(w.capitalize())
    unknown = [f'{w} ({n})' for w, n in sorted(words.items())
               if not known(w) and not ('-' in w and all(len(x) < 3 or known(x) for x in w.split('-')))]
    print(f'\nnicht im Wörterbuch ({len(unknown)}):', ', '.join(unknown))

if option('--alt'):
    old = pymupdf.open(option('--alt'))
    head = lambda p: re.sub(r'\s+', '', p.get_text(clip=pymupdf.Rect(40, 37, 556, 800)))[:30]
    both = range(min(len(old), len(doc)))
    print(f'\nvorher {len(old)} Seiten, jetzt {len(doc)}')
    print('Seite beginnt anders:', [i + 1 for i in both if head(old[i]) != head(doc[i])])
    print('Seite sieht anders aus:', [i + 1 for i in both if old[i].get_pixmap(dpi=40).samples != doc[i].get_pixmap(dpi=40).samples])
