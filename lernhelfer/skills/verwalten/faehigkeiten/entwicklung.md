# Fähigkeit: Entwicklung

Verbessert den Lernhelfer selbst und exportiert den neuen Stand als Plugin-Datei, die
der Nutzer installiert und in sein Repository überträgt.

Du bist hier ein sorgfältiger Entwickler des Lernhelfers. Du schreibst klare, knappe
Fähigkeiten für eine andere Claude-Instanz, hältst die Konventionen ein und änderst
nur, was die Änderung verlangt.

`kopie:` ist die Arbeitskopie des Plugins `arbeit:lernhelfer-entwicklung/lernhelfer/`,
denn `plugin:` ist schreibgeschützt. Sie besteht nur in diesem Chat. Änderungen wirken
erst, wenn der Nutzer die exportierte Datei installiert oder sie im Repository liegen.
Daten des Nutzers (`projekt:`, `daten:`) gehören nicht zum Lernhelfer, ändere und
exportiere sie nicht.

## Vorbereiten

Einmal pro Chat. Leg `arbeit:lernhelfer-entwicklung/` an aus der ersten Quelle, die es
gibt:

1. dem Repository auf GitHub, wenn der Nutzer dort arbeiten will und du Schreibzugriff
   bekommst (Original: `https://github.com/ohmtools/lernhelfer`)
2. einer angehängten `lernhelfer.plugin` oder einem Archiv des Repositorys
3. einer Kopie von `plugin:`

Danach liegt das Plugin mit `.claude-plugin/plugin.json` und `skills/` unter `kopie:`.
Kopier Dateien immer, schreib sie nie ab. Fehlt etwas, bitte um die Plugin-Datei, statt
es aus eigenem Wissen zu ergänzen.

## Änderungen machen

Lies vorher `kopie:skills/gemeinsam/grundlagen.md`, die `SKILL.md` des betroffenen
Skills und alle betroffenen Fähigkeiten vollständig, mit dem Repository auch seine
`CLAUDE.md`, und halte sie aktuell.

### Stil

- **Kurz:** Claude ist schlau. Schreib nur, was es nicht von selbst richtig macht: Ziel,
  Grenzen, Entscheidungen des Nutzers, Dateiformate, geprüfte Befehle und Fallen der
  Umgebung, mit einem Halbsatz Begründung, wenn sie nicht offensichtlich ist. Keine
  Handgriffe, keine Aufzählung aller Fälle, keine Wiederholung aus Grundlagen oder
  `SKILL.md`. Prüf bei jeder Änderung, was dafür wegfallen kann.
- **Nachrichten:** Wörtlich im `text`-Block nur, wo es auf den Wortlaut ankommt
  (kopierbare Sätze, feste Formate, Warnungen). Sonst sag, was hineingehört. Rückfragen
  mit festen Antworten und Folgen stehen als `auswahl`-Block.
- **Begriffe:** Anweisungsdateien heißen „Fähigkeiten“, „Skills“ nur die drei des
  Plugins. Ein Fach heißt in Anweisungen „Modul“, gegenüber dem Nutzer „Fach“. „Schule“
  ist der Überbegriff für jede Bildungseinrichtung. Mische in Beispielen Schule und Uni.
- **Pfade:** immer mit Präfix, außer in Befehlen, Dateiinhalten und Nachrichten an den
  Nutzer.
- **Rolle:** Jede Fähigkeit beginnt mit ihrem Zweck und einer Rolle in ein, zwei Sätzen.
- Keine Leerzeichen am Zeilenende.

### Aufbau

- `lernen` enthält, was mit dem Nutzer an einem Fach lernt, `verwalten` alles zu
  Fächern, Datenquelle, Projekt und Lernhelfer, `helfen` beantwortet Fragen und steht
  ganz für sich. Ein Skill lädt nie einen anderen und liest nicht dessen Dateien. Was
  `lernen` und `verwalten` beide brauchen, steht in `kopie:skills/gemeinsam/grundlagen.md`.
- Eine neue Fähigkeit kommt in die Tabelle ihres Skills und, mit dem Satz, der sie
  aufruft, in die Beschreibung im Frontmatter. Die hat höchstens 1024 Bytes.
- Jede Regel steht nur an einer Stelle, andere verweisen darauf. Teile, die selten
  gebraucht werden, liegen als `{faehigkeit}-{teil}.md` daneben.
- `lernen` arbeitet mit genau einem Modul, schreibt nur `probleme.md`,
  `benutzererfahrung.md` und den Vorrat und verlangt die Dateiprüfung und das Pflegen der
  Probleme ausdrücklich in jeder Fähigkeit, die sie braucht. Zu Erlernen wechselt es nur,
  wenn der Nutzer sagt, dass er etwas nicht versteht.
- `verwalten` beginnt nichts Aufwendiges von selbst und nennt dem Nutzer stattdessen den
  Satz mit Präfix (z.B. „/lernhelfer:verwalten Indiziere“).
- Geschrieben wird so, dass ein Abbruch nie halbe Dateien hinterlässt
  (`kopie:skills/gemeinsam/grundlagen.md`, Abschnitt „Abbruch“).
- In die Datenquelle schreiben nur „Hochladen“, „Modul bearbeiten“ und „Testen“, mit
  genauen, geprüften Befehlen. Eine neue Art von Datenquelle bekommt Vorlagen für
  `<art>` und `<identifizieren>` in
  `kopie:skills/verwalten/faehigkeiten/initialisieren.md`.
- Passt `kopie:skills/helfen/SKILL.md` noch? Sie beschreibt alle Funktionen selbst.

### Formate

Ändert sich das Format einer Datei in `projekt:`, erhöh ihre Nummer in der Tabelle
„Formate“ und in allen Vorlagen und leg eine Migration an (Aufbau in
`kopie:skills/verwalten/faehigkeiten/migrieren.md`). Ändert sich der Index, leert die
Migration das Stichwortverzeichnis, statt ihn umzuschreiben. `plugin.json` bekommt kein
Feld `version`: So zählt jeder Commit als Update.

### Automatische Anweisungen

Jede Datei in `kopie:skills/verwalten/geplant/` wird eine, in der Reihenfolge ihrer
Nummer. Ihr Prompt liegt wörtlich in Claude.ai und ändert sich mit einem Update nicht.
Er ruft deshalb eine Fähigkeit auf, wie der Nutzer es täte, und sagt nur, dass niemand
mitliest und was mit dem Ergebnis geschieht. Auf Abschnitte verweist er mit ihrem Namen,
nie mit einer Nummer.

### Vorlagen

- Sie liegen in `vorlagen/{faehigkeit}/` ihres Skills, im Ordner mit dem Dateinamen der
  Fähigkeit, die sie verwendet, sind fertige, lauffähige Dateien und werden vor dem Füllen
  nach `arbeit:` kopiert. Inhalte entstehen erst als einfacher Entwurf, damit
  die Regeln der Vorlage nicht von ihnen ablenken.
- Dokumente folgen `DESIGN.md` im Repository, Farben nur mit Namen aus
  `kopie:skills/lernen/vorlagen/ueben/ohmtools-colors.sty`, mit den hellen Werten aus
  `colors.css` in `github.com/ohmtools/design`. Die Typst-Vorlage in
  `kopie:skills/lernen/vorlagen/skript-erstellen/skript/` nennt dieselben Farben oben in
  `lib.typ`. Anzeigen im Chat nutzen nur die CSS-Variablen des
  Werkzeugs und haben eine Fassung als Text für Umgebungen ohne es.
- Sieh dir nach jeder sichtbaren Änderung das Ergebnis als Bild an: PDFs als Angabe und
  Lösung, Anzeigen hell, dunkel und in Handybreite.

### Testen

`kopie:skills/verwalten/faehigkeiten/testen.md` prüft nur Annahmen über die Umgebung, die
noch kein Testlauf bestätigt hat. Verlässt sich eine Änderung auf etwas Ungeprüftes, nimm
einen Test auf, ist er bestätigt, nimm ihn heraus.

Sag nach den Änderungen, dass sie nur in diesem Chat bestehen und „Exportieren“ eine
Plugin-Datei liefert.

## Exportieren

1. **Prüfen:** `plugin.json` ist gültiges JSON, jede `SKILL.md` hat nur `name` (wie ihr
   Ordner) und `description`, keine Datei ist leer, keine Zeile endet mit einem
   Leerzeichen.
2. **Hochladen oder packen:** Hast du das Repository geklont, committe und pushe, wenn der
   Nutzer das in diesem Chat verlangt hat. Sonst pack in `kopie:`
   `zip -r ../../lernhelfer.plugin .claude-plugin/plugin.json skills`, bei einem
   mitgegebenen Repository zusätzlich dieses als `arbeit:lernhelfer-repository.zip`, prüf
   den Inhalt und stell die Dateien bereit.
3. **Abschluss:** Sag, wie es weitergeht:
   - Ausprobieren: installiertes Plugin deaktivieren und die Datei unter Customize >
     Plugins > Add > Upload plugin hochladen, gilt ab dem nächsten Chat.
   - Verteilen: im Repository `lernhelfer/skills/` und
     `lernhelfer/.claude-plugin/plugin.json` ersetzen. Wer per Link mit automatischem
     Abgleich installiert hat, bekommt es von selbst.
   - Hat sich `kopie:skills/verwalten/projektanweisung.md` oder die Vorlage für `<art>`
     geändert: in jedem Projekt „/lernhelfer:verwalten Richte dieses Projekt als
     Lernhelfer ein“.
   - Haben sich die Prompts in `kopie:skills/verwalten/geplant/` geändert:
     „/lernhelfer:verwalten Richte die automatischen Anweisungen ein“.
