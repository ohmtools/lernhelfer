"""Baut das Skript und meldet Fehler und Warnungen.
python3 bauen.py {ordner} {ziel.pdf} [{ziel.zip}]
Mit Zip: packt den Ordner, entpackt ihn in einen leeren und baut die PDF daraus.
Braucht: pip install --break-system-packages typst pymupdf pillow
"""
import os, sys, tempfile, zipfile
import typst

folder, target = os.path.abspath(sys.argv[1]), sys.argv[2]
if len(sys.argv) > 3:
    name = os.path.splitext(os.path.basename(sys.argv[3]))[0]
    with zipfile.ZipFile(sys.argv[3], 'w', zipfile.ZIP_DEFLATED) as z:
        for root, dirs, files in os.walk(folder):
            dirs[:] = [d for d in dirs if not d.startswith(('.', '__'))]
            for f in sorted(files):
                if not f.startswith('.') and not (root == folder and f.endswith('.pdf')):
                    path = os.path.join(root, f)
                    z.write(path, os.path.join(name, os.path.relpath(path, folder)))
    fresh = tempfile.mkdtemp()
    zipfile.ZipFile(sys.argv[3]).extractall(fresh)
    folder = os.path.join(fresh, name)
fonts = typst.Fonts(include_system_fonts=False, font_paths=[folder + '/fonts'])
try:
    _, warnings = typst.compile_with_warnings(folder + '/main.typ', output=target, font_paths=fonts, root=folder)
except Exception as e:
    print('FEHLER', e, *getattr(e, 'hints', []), str(getattr(e, 'trace', ''))[:800], sep='\n')
    sys.exit(1)
for w in warnings[:15]:
    print('WARNUNG', getattr(w, 'message', w))
print('gebaut,', len(warnings), 'Warnungen')
