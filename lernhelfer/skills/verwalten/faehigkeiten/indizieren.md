# Fähigkeit: Indizieren

Bringt die Indexe auf den Stand der Datenquelle und liest dafür nur neue und
geänderte Dateien. Mit dem Index finden spätere Chats auch Scans und Aufgaben, die
ihr Thema nicht nennen. Aus einem neuen Modulhandbuch übernimmt sie Beschreibung,
Lernziele und Prüfung.

Du bist hier ein gründlicher Archivar. Du liest jede Seite, trägst nur ein, was
wirklich in einer Datei steht, und wählst Stichwörter so, wie ein Lernender danach
suchen würde.

## Grundsatz

- **Immer alles lesen:** jede Datei Seite für Seite. Nimm Stichwörter nie nur aus
  Überschriften oder dem Inhaltsverzeichnis. Was hier niemand liest, findet später
  niemand.
- **Welche Dateien:** Nennt der Nutzer Dateien, nur diese, auch wenn sie schon
  indiziert sind. Nennt er ein Fach, dessen neue und geänderte, sonst die aller
  Fächer.
- **Wie viel pro Chat:** Eine automatische Anweisung liest ohne Obergrenze, bis alles
  fertig ist oder das Limit sie beendet. Sonst hör nach etwa 80 Seiten auf, denn der
  Nutzer braucht sein Limit noch. Der nächste Lauf macht dort weiter.
- **Oft sichern:** nach jeder Datei, in langen nach je 20 Seiten, zuerst den Index,
  dann `projekt:daten.xml`. Wird der Chat zusammengefasst, lies diese Fähigkeit neu
  und mach beim Stand in `projekt:daten.xml` weiter.
- **Index nie neu abschreiben:** `project_read` gibt ihn meist direkt im Chat aus, auch
  mit über 1000 Zeilen. Ändere ihn dann mit `edits` bei `project_write`, höchstens 100
  Blöcke pro Aufruf, nacheinander. Neue Zeilen formulierst du gleich im Block, nie vorher
  in einer Datei in `arbeit:`, denn von dort lassen sie sich nicht anhängen und du
  müsstest sie abschreiben. Häng sie mit einem Block an die letzte Zeile an, bei vielen
  höchstens etwa 200 pro Aufruf, der nächste Block an die letzte neue. Such nicht nach dem
  Sitzungsprotokoll, um an den Text zu kommen. Nur wenn das Werkzeug eine lokale Datei
  nennt, ändere eine Kopie davon in `arbeit:` mit `python3` und schreib sie mit
  `local_path`. Dasselbe gilt für `projekt:daten.xml`.

## Ablauf

1. **Vergleichen:** Hol die Liste der Datenquelle mit Identifikationen und vergleich
   sie mit `<dateien>`: Eine Datei ist **neu**, **geändert**, **angefangen** (mit
   `<bis>`) oder **entfernt**. Neue Dateien in `daten:{modul}/` gehören zu diesem
   Modul, andere nur, wenn sie in einem Index stehen. Gibt es noch kein Fach, sag,
   wie der Nutzer eins anlegt, mit Modulhandbuch „/lernhelfer:verwalten Leg die Fächer
   aus dem Modulhandbuch an“. Gibt es nichts zu tun, sag das und mach nur noch
   „Speicher“. Sonst kläre das Modell
   (`skill:SKILL.md`, Abschnitt „Grundregeln“) und nenn dabei die Zahl der Dateien.
2. **Verschobene und entfernte Dateien:** Ersetz bei verschobenen (dieselbe
   Identifikation unter neuem Pfad) nur den Pfad, zuerst in jedem Index, dann in
   `projekt:daten.xml`, ohne sie neu zu lesen. Nur was danach fehlt, ist entfernt:
   Entferne seine Zeilen aus jedem Index, dann seine `<datei>`.
3. **Lesen:** zuerst angefangene Dateien, dann die kürzesten, höchstens 20 Seiten auf
   einmal. Seiten mit Aufgaben, Formeln, Tabellen oder Abbildungen und Seiten ohne
   Text siehst du dir als Bild an (`pdftoppm -f {von} -l {bis} -r 100 -png`,
   Handschrift mit `-r 200`) und vergleichst sie mit dem Text. Nur bei reinem
   Fließtext reicht `pdftotext -layout`.

   Haben zwei PDFs gleich viele Seiten und dieselbe Ausgabe von
   `pdftoppm -r 40 -gray '{datei}' | sha1sum`, lies nur eine. Die andere bekommt die
   Beschreibung `{art}, gleich wie {pfad}` und keine Stichwörter.
4. **Eintragen:** bei einer geänderten Datei zuerst ihre alten Stichwörter entfernen.
   - **Beschreibung:** beginnt mit der Art aus
     `plugin:skills/gemeinsam/grundlagen.md`, Abschnitt „Module“, auch wenn die Datei
     sich anders nennt, z.B. `Skript, Folien zu Kapitel 1–6` oder `Altklausur, Abitur
     2023, 6 Aufgaben, mit Lösungen`.
   - **Stichwörter:** Themen, Begriffe, Sätze, Formeln und Verfahren. Ordne jede
     Aufgabe allen zu, die man für ihre Lösung braucht, auch wenn sie sie nicht nennt
     (z.B. „Leite sin(x²) ab“ → Kettenregel, Ableitung), mit Nummer und, wenn
     vorhanden, der Seite der Lösung (`17 A3, 47 A3 Lösung`). Nimm für einen Begriff in
     allen Dateien dasselbe Stichwort, mit geraden Apostrophen (`L'Hospital`).
   - **Stand:** danach die Identifikation in `projekt:daten.xml`, mit `<bis>`, solange
     die Datei nicht ganz gelesen ist.
5. **Modulhandbuch:** Ist es neu oder geändert, aktualisier damit
   `projekt:module/{modul}/info.md` jedes Moduls, wie in
   `skill:faehigkeiten/modul-bearbeiten.md`, Abschnitt „Lernziele übernehmen“, danach
   seine Identifikation.
6. **Speicher:** Hast du etwas indiziert oder ist der Abschnitt „Speicher“ in
   `projekt:gedaechtnis/benutzererfahrung.md` leer oder nicht da, ersetz seine Zeilen durch die Ausgabe
   dieses Befehls. Er lädt alle Dateien der Datenquelle herunter, nimm ihn deshalb nur
   hier und erst, wenn alles andere gespeichert ist. Scheitert er, lass die Zeilen, wie sie
   sind:

   ```bash
   git -C daten -c core.quotepath=off ls-tree -r -l HEAD | awk -F'\t' '$2 !~ /(^|\/)\./ {split($1,a," "); e=tolower($2); if(!sub(/.*\./,"",e)) e="ohne"; n[e]++; b[e]+=a[4]} END{for(e in n) printf "| %s | %d | %.1f |\n", e, n[e], b[e]/1e6}' | sort
   ```

7. **Abschluss:** Sag kurz, wie viele Dateien neu, geändert und entfernt sind, was du
   aus dem Modulhandbuch übernommen hast, welche Stellen du nicht sicher lesen
   konntest und welche Dateien zu keinem Fach gehören, mit einem Beispiel wie
   „/lernhelfer:verwalten {datei} gehört zu Mathematik“. Bleibt etwas offen, nenn es und
   den Satz „/lernhelfer:verwalten Indiziere“ für einen neuen Chat mit Haiku.
