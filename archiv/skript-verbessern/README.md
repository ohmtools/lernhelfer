# Archiv: Skript verbessern

Frühere Fähigkeit des Lernhelfers: machte aus einem Skript eine interaktive
Webseite mit wortgleichem Originaltext, Ergänzungen und Wiederholungsfragen.
Am 2026-12-18 auf Wunsch des Nutzers aus dem Plugin entfernt. Seit 2026-12-23 gibt es
stattdessen „Skript erstellen“, das ein neues Skript als PDF schreibt und beide Vorschläge
unten aufgreift. Dieser Ordner
gehört zu keinem Plugin, Claude.ai stellt ihn nicht bereit.

- `skript-verbessern.md`: die Fähigkeit, unverändert.
- Was im Plugin dazugehörte (Tabelle und Beschreibung in `lernen/SKILL.md`,
  Hilfetext, Test 1 „Webseite“, Konventionen für Node- und Webseiten-Vorlagen
  in `entwicklung.md`), steht im Commit `802dd0a` von
  <https://github.com/ohmtools/claude-plugins>.
- `vorlage/`: die Vorlage der Webseite aus dem früheren Repository
  `ohmtools/lernhelfer-skript` (Commit `e343ffd`, 100 Dateien).
- `vorlage-verlauf.bundle`: ihr ganzer git-Verlauf. Zurückholen mit
  `git clone -b main vorlage-verlauf.bundle lernhelfer-skript`.

## Vorschläge

1. **Skripte im Basting Stil umschreiben** (wichtigster Vorschlag, wichtiger
   als alle Erfahrungen unten)
2. Eine kompakte Zusammenfassung des ganzen Skripts als PDF (Erfahrung vom
   2026-10-29)

## Erfahrungen aus der Nutzung

Aus `gedaechtnis/benutzererfahrung.md` des Projekts. Einige sind in der
archivierten Fassung schon umgesetzt (Etappen von etwa 20 Seiten, „alles in
einem Durchgang“, Hinweis zur weißen Vorschau).

| Datum | Art | Was passiert ist |
|---|---|---|
| 2026-10-25 | Anweisung | Der Abschnitt „Dateien“ im Index des Moduls war leer, die Datenquelle enthielt aber ein passendes, noch nicht indiziertes Skript. Die Fähigkeit regelt nicht, was dann im Projekt geschieht (nur die Nachricht für den Chat passt teilweise); ich habe die Datei nicht benutzt und auf Indizieren oder Anhängen verwiesen. |
| 2026-10-25 | Anweisung | Die Regel „Etappen von höchstens einem Kapitel“ ergibt bei einem kurzen Skript (12 Seiten, Kapitel von nur einer Seite) mehrere sehr kleine Etappen; außerdem regelt sie nicht, wohin ein kurzes Verzeichnis ohne Nummer (Verweise) gehört. Ich habe es der Etappe des letzten Kapitels zugeschlagen. |
| 2026-10-25 | Bedienung | Nach der ersten Etappe (nur Kapitel 1, eine Seite) dachte der Nutzer, der Großteil des Skripts fehle; die Etappen-Ankündigung ging in der Fertig-Nachricht unter. Bei kurzen Skripten wären größere Etappen (mehrere Kapitel bis 20 Seiten) verständlicher. |
| 2026-10-25 | Anweisung | Beginnt das nächste Kapitel auf derselben Seite, enthält die Referenz original.txt aus Schritt 4 auch dessen Text, und der Wortlaut-Check meldet ihn als fehlend. Die Fähigkeit regelt das nicht; ich habe original.txt an der Überschrift des nächsten Kapitels gekürzt. |
| 2026-10-25 | Technik | Zeigerdiagramm hat nur drei Zeigerstile (rot, schwarz gestrichelt, grau), der vierte Zeiger wird wieder rot und sieht aus wie der erste; das Drehfeld-Beispiel der ANLEITUNG.md (drei Strangzeiger plus Summe) hat genau dieses Problem. Ich habe Strangzeiger und Raumzeiger auf zwei Zeigerdiagramme im selben Element verteilt. |
| 2026-10-25 | Bedienung | Wieder schrieb der Nutzer nach der ersten Etappe (Kapitel 1, eine Seite) „das ganze asm skript“, statt „Mach mit dem Skript weiter“; er erwartete das ganze Skript auf einmal. |
| 2026-10-25 | Anweisung | Die Fähigkeit regelt nicht, was passiert, wenn der Nutzer ausdrücklich alle übrigen Etappen will. Ich habe die restlichen Etappen (Kapitel 2, Kapitel 3 mit Verweisen) in einer Antwort nacheinander gebaut und nach jeder einen Zwischenstand gesendet. |
| 2026-10-26 | Wunsch | Nach der ersten Etappe (Kapitel 1, Seite 1–8 von 97) wollte der Nutzer ausdrücklich keine weiteren Etappen mit Rückmeldung, sondern alles bis Kapitel 4 in einem Durchgang. Ich habe die übrigen Etappen ohne Zwischenstopp gebaut und Kapitel, die über 20 Seiten gehen, als eine Datei pro Kapitel gesetzt statt sie in Etappen-Dateien zu teilen. |
| 2026-10-26 | Technik | Beim Setzen von Kapitel 2–4 fielen Grenzen der Bausteine auf: `Funktionsgraph` beschriftet Achsenzahlen nur an x = 0 bzw. y = 0 (bei Zehnerexponent-Achsen mussten Zahlen per `Hilfslinie` mit Text gesetzt werden), `Wert` schreibt sehr kleine Zahlen als lange Dezimalziffern und läuft über den Rand, und `Regler`/`Wert` kennen keine Einheit eV mit Vorsatz. |
| 2026-10-26 | Technik | Die Webseite für Kapitel 1–4 (97 Seiten, 7,8 MB, davon 4,6 MB eingebettete Bilder und Schriften) blieb am iPad weiß, während die erste Etappe (1,7 MB) lief; ohne WebKit in der Arbeitsumgebung ließ sich die Ursache nicht prüfen. Ich habe die Bilder verkleinert (5,8 MB) und zusätzlich Dateien pro Kapitel (2,4–3,2 MB) gebaut; die Fähigkeit nennt keine Größengrenze für die HTML-Datei. |
| 2026-10-26 | Wunsch | Am iPad blieb die Webseite in der Vorschau weiß, in Edge lief dieselbe große Datei (7,8 MB) problemlos; die Größe war also nicht die Ursache, sondern die Vorschau ohne JavaScript. Der Nutzer wünscht, dass die Fertig-Nachricht einen Hinweis enthält, wie man die Datei öffnet (in einem Browser, am iPad z.B. über „Teilen“ in Edge oder Chrome, nicht in der Vorschau). |
| 2026-10-29 | Wunsch | Der Nutzer wollte das ganze Skript als kompakte Zusammenfassung im PDF, im Stil der aufbereiteten Version (Ergänzungen, Variablen, Grafiken, Wiederholungsfragen). Keine Fähigkeit erzeugt eine Zusammenfassung oder ein PDF; ich habe nach den Regeln für Belege und Nachrechnen eine LaTeX-Zusammenfassung (39 Seiten) gebaut. |
| 2026-10-29 | Bedienung | Der Nutzer lehnte den Zugriff auf die Datenquelle zuerst ab und schrieb dann nur den Dateinamen als Text, statt die Datei anzuhängen; erst auf Nachfrage erlaubte er den Zugriff. Dass für das Holen aus der Datenquelle eine Freigabe nötig ist, war ihm offenbar nicht klar. |
| 2026-10-31 | Technik | Einige Folien enthalten ihren Text nur als Rasterbild; pdftotext liefert dafür nichts, und `npm run wortlaut` kann den abgeschriebenen Text nicht gegen das Original prüfen. Außerdem stand auf einer Folie Text in der Textebene, der im Bild nicht sichtbar ist. Die Fähigkeit regelt beides nicht; der Text wurde vom Bild abgeschrieben, unsichtbarer Text weggelassen. |
| 2026-10-31 | Technik | `npm run ausschnitt --grau` lieferte RGB-Bilder, und jeder Regler steht im DOM doppelt als `input[type=range]` (wichtig für die Sichtprüfung mit Playwright). Die ganze Seite mit 181 Seiten wurde 10,5 MB groß. |

## Entscheidungen und doppelte Stellen

Aus `CLAUDE.md`, Stand beim Entfernen. Pfade gelten ab `lernhelfer/skills/`.

- Skript verbessern: Vorlage im eigenen Repository, immer vom Hauptzweig,
  Originaltext wortgleich, Ergänzungen nur in Markierungen.
- Skript verbessern: Wiederholungsfragen nur gesammelt am Ende jedes
  Kapitels (eine Seite der Webseite), nicht nach Abschnitten, und sonst
  keine Fragen im Skript (kein Denkanstoß). Ihre Zahl richtet sich nach der
  Zeit: etwa ein Drittel der Zeit zum Lesen, Durchdenken und Bearbeiten des
  Kapitels. Ergänzungen nur, wenn sie beim Verstehen helfen, keine
  Randinformationen. Jede Ergänzung endet sichtbar („Ende der
  Ergänzung“). Was sich im
  Skript bewegt oder zeitlich ändert, wird eine Animation; Erlernen war das
  Vorbild für bildliche Erklärungen. Die Webseite und ihr Quellcode werden
  nie hochgeladen, auch nicht in die Vorlage.
- Skript verbessern: Bei mehr als einer Etappe fragt Claude am Anfang, ob es
  nach jeder Etappe wartet oder alles in einem Durchgang macht. Ein Skript,
  das im Projekt noch nicht indiziert ist, nimmt es nicht aus der
  Datenquelle (2026-11-09).
- Skript verbessern:
  - URL der Vorlage `https://github.com/ohmtools/lernhelfer-skript`:
    `skript-verbessern.md`, `entwicklung.md` („Vorlagen“), `testen.md`
    (Test 1), `helfen/SKILL.md`, README.
  - Was `skript-verbessern.md` von der Vorlage benutzt, muss zu ihrem
    Hauptzweig passen: die Markierungen (`:::variablen`, `:::anmerkung`,
    `:::grafik`, `:::interaktiv`, `:::frage`, `:::auswahl`
    mit eingerückten Erklärungen pro Option, `:::rechnen`, `:anm`,
    `::seite[n]`, `:::abbildung` für Teilbilder; dort in
    `plugins/ergaenzungen.mjs` und `ANLEITUNG.md`), die Bausteine aus
    „Was die Bausteine können“ (u.a. `Regler art="zeit"`, `Rechnung`,
    `Hilfslinie`), die Befehle (`npm ci --omit=dev`, `npm run wortlaut`,
    `mdx`, `pruefen`, `build`, `quelle`, `ausschnitt` mit `.png` oder
    `.jpg`), `pdfimages -png -j`, `src/inhalt/`, `skript.json`,
    `dist/index.html` mit Adressen `#/{kapitel}`, der Ordner
    `lernhelfer-skript/` in der ZIP und die Kapitel „Originaltext“
    („Ausschneiden“), „Angaben zum Skript“ und „Häufige Fehler“ der
    Anleitung. `testen.md` (Test 1) nennt ihr Beispiel („Grundlagen der
    Elektrotechnik“, Kapitel 2 mit Regler für R und Animation „Vom Zeiger
    zur Sinuskurve“).
  - Fragen nur gesammelt am Ende jedes Kapitels (keine im Text, kein
    `:::denkanstoss`, Satz unter `:::interaktiv` als Aussage), so viele,
    dass sie etwa ein Drittel der Lese- und Bearbeitungszeit brauchen
    (Richtwerte 2 und 4 Minuten pro Seite, Auswahl 1, Erklären 2, Rechnen
    3 bis 5), mindestens eine, höchstens ein Drittel Rechenfragen, keine bei
    Literatur und Anhang; Ergänzungen ohne Randinformationen:
    `skript-verbessern.md`, `ANLEITUNG.md` der Vorlage (Kapitel 2, Regeln 5
    und 6, Kapitel 3, 7, 8 und 15), `helfen/SKILL.md`.
  - Endmarke „Ende der Ergänzung“: `DESIGN.md` in `ohmtools/lernhelfer-skript`
    („Original and Ergänzung“), `ergaenzungen.tsx` und `ANLEITUNG.md`
    (Kapitel 7) der Vorlage, `helfen/SKILL.md`.
  - Etappen (etwa 20 Seiten aus ganzen Kapiteln, lange Kapitel geteilt, ein
    Teil ohne Nummer beim Kapitel davor, Rückfrage „Etappe für Etappe“ oder
    „alles in einem Durchgang“, ZIP `{name}-quelle.zip` zum Weitermachen):
    `skript-verbessern.md`, `helfen/SKILL.md`.
  - Im Projekt ohne indiziertes Skript nur der Verweis aufs Anhängen und
    Indizieren (Entscheidung des Nutzers, 2026-11-09):
    `skript-verbessern.md` (Schritt 1), `helfen/SKILL.md`.
  - Vorschau weiß (ohne JavaScript), dann im Browser öffnen:
    Fertig-Nachricht in `skript-verbessern.md` (Schritt 9),
    `helfen/SKILL.md`.
