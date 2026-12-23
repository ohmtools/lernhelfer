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
appendix = max((t[2] for t in toc if t[0] == 1), default=len(doc) + 1)


def lines(page):
    for block in page.get_text('dict')['blocks']:
        for line in block.get('lines', []):
            yield line, ''.join(s['text'] for s in line['spans']).strip()


squares = collections.Counter()
for n, page in enumerate(doc, 1):
    size = tuple(round(v / MM) for v in (page.rect.width, page.rect.height))
    if size != (210, 297):
        hits['Seite nicht A4'].append((n, size))
    vertical, bottom = set(), 0
    for d in page.get_drawings():
        r = d['rect']
        if r.x0 > LEFT and r.height < 250 * MM:
            bottom = max(bottom, min(r.y1, BOTTOM))
        paper = d['width'] and 0.55 < d['width'] < 0.59 and len(d['items']) > 40
        for item in d['items']:
            if paper and item[0] == 'l' and abs(item[1].x - item[2].x) < 0.01 and abs(item[1].y - item[2].y) > 50:
                vertical.add(round(item[1].x, 3))
    for a, b in zip(sorted(vertical), sorted(vertical)[1:]):
        if 3 < (b - a) / MM < 7:
            squares[round((b - a) / MM, 2)] += 1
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
    if n < appendix:
        for m in re.finditer(r'\b(Folien?|Foliensatz|Vorlesungsskript|laut Vorlesung)\b', t):
            hits['Verweis auf Folien oder Vorlesung vor dem Anhang'].append((n, t[max(0, m.start() - 25):m.end() + 25]))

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
print('Kästchen in mm:', dict(squares) or 'keine')
if set(squares) - {5.0}:
    hits['Kästchen nicht 5 mm'].append((0, dict(squares)))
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
