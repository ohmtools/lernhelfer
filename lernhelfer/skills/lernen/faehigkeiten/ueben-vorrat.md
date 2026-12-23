# Fähigkeit: Üben – Vorrat

Teil der Fähigkeit „Üben“ in `skill:faehigkeiten/ueben.md`, deren Rolle und Regeln
weiter gelten. Schritte mit Nummer meinen den Abschnitt „Übungsblatt“ dort.

## Vorrat

Bis zu zwei vorbereitete Blätter pro Modul, je etwa 45 Minuten auf Klausurniveau+ zu
Schwachstellen und fälligen Themen. Die automatische Anweisung „Übungsblätter
vorbereiten“ legt sie an. So bekommt der Nutzer ein Blatt sofort und fast ohne
Nutzung. Gespeichert wird nur der LaTeX-Quelltext, als
`projekt:vorrat/{modul}/uebungsblatt-{datum}.tex` (am selben Tag mit `-2`, `-3`), mit
diesem Kopf vor dem Inhalt von `uebungsblatt.tex`:

```latex
% Lernhelfer-Vorrat
% erstellt: 2026-10-22
% dauer: 45 Minuten
% aufgaben: 3
% punkte: 45
% themen: Kettenregel, Partielle Integration
```

`themen` sind die abgedeckten Schwachstellen und fälligen Themen, genau wie in der
Spalte `Thema` von `projekt:gedaechtnis/{modul}/probleme.md`.

Dieselben Angaben stehen in `projekt:vorrat/{modul}/uebersicht.md`, damit niemand die
Blätter zum Auswählen lesen muss. Ein Blatt ohne Zeile dort bietest du nie an.

```markdown
# Vorrat

| Datei | Erstellt | Dauer | Aufgaben | Punkte | Themen |
|---|---|---|---|---|---|
| uebungsblatt-2026-10-22.tex | 2026-10-22 | 45 Minuten | 3 | 45 | Kettenregel, Partielle Integration |
```

## Speichern

Nur die automatische Anweisung speichert, und nur ein Blatt, das Schritt 8
(„Prüfen“) bestanden hat und keine eigenen Dateien einbindet (z.B. mit `\bild` oder
`\codedatei`). Setz es in `arbeit:uebungsblatt/vorrat.tex` mit seinem Kopf zusammen,
prüf, dass es mit `\end{document}` endet, und schreib es mit Pfad statt Inhalt (z.B.
`local_path`). Erst danach ergänzt du die Zeile in der Übersicht.

## Auswählen

In Frage kommen die Zeilen der Übersicht, deren Datei es noch gibt, bei bestimmten
Themen nur die, die alle enthalten. Nimm das Blatt, dessen Themen heute am häufigsten
Schwachstellen oder fällig sind, bei Gleichstand das neueste.

## Benutzen

1. Leg `arbeit:uebungsblatt/` neu an, kopiere `skill:vorlagen/ueben/uebungsblatt.cls`,
   `skill:vorlagen/ueben/ohmtools-colors.sty` und `skill:vorlagen/ueben/build.sh` hinein
   und leg das Blatt unverändert als `uebungsblatt.tex` dazu. Nur `\fach` setzt du auf
   `{modulname}`.
2. Übersetze wie in Schritt 7. Klappt das nicht, mach mit den übrigen Rückfragen in
   Schritt 2 weiter wie ohne Vorrat. Lösch das Blatt dann wie in Punkt 3, außer es
   fehlt nur LaTeX oder ein Paket (`not found`).
3. Lösch es aus dem Vorrat, bevor du die PDFs bereitstellst, erst die Zeile in der
   Übersicht, dann die Datei. So bekommt es der Nutzer nie zweimal.
4. Mach mit Schritt 9 weiter, mit den Angaben aus dem Kopf. Prüfen entfällt, das
   Blatt wurde vor dem Speichern geprüft.
