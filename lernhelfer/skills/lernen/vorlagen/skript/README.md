# Skript in Typst

Vorlage „Roter Faden“ für Vorlesungsskripte, gemacht für Tablet und Stift: A4,
einspaltig, Rechenplatz in 5-mm-Kästchen (2 Kästchen sind 1 cm auf dem Lineal in
Goodnotes) und eine Übersicht, die zu allen Kapiteln verlinkt.

## PDF erzeugen

- **Im Browser, auch auf dem iPad:** auf [typst.app](https://typst.app) ein leeres
  Projekt anlegen, den Inhalt dieses Ordners hochladen und `main.typ` öffnen.
- **Auf dem Rechner:** `typst compile --font-path fonts main.typ`, mit `watch` statt
  `compile` bei jeder Änderung neu.

Nötig ist Typst 0.15 oder neuer. Die Pakete `zero`, `cetz` und `zap` lädt Typst beim
ersten Mal selbst. Beim Drucken „Tatsächliche Größe“ wählen.

## Dateien

| Datei | Inhalt |
|---|---|
| `main.typ` | Titel und Reihenfolge der Kapitel |
| `chapters/` | ein Kapitel je Datei |
| `quantities.typ` | Name und Einheit jeder Größe |
| `symbols.typ` | Kürzel für Formelzeichen mit Index |
| `config.typ` | Adresse der Animationen, Namen und Einheiten ein oder aus |
| `circuits.typ` | Schaltbilder nach IEC 60617 |
| `drawings.typ` | Diagramme und Skizzen |
| `lib.typ` | Design und Bausteine, Farben, Wörter und Maße stehen ganz oben |

Nummern, Übersicht, Kapitelanfänge mit Abschnitten und Zahl der Aufgaben,
Seitenzahlen, Links und Formelsammlung entstehen von selbst.

## Kapitel

```typ
#import "../lib.typ": *
#import "../symbols.typ": *
#import "../circuits.typ" as circuits   // in schematic: import circuits: *
#import "../drawings.typ": *

#chapter(
  "Spannung und Strom",
  needs: (([Ohmsches Gesetz], $U = R dot I$),),  // Voraussetzungen, dritter Wert: @verweis
  goals: ([Messbereiche erweitern],),             // Lernziele
)

== Abschnitt
=== Unterabschnitt
```

Ein neues Kapitel braucht eine Zeile `#include` in `main.typ`. Was nach
`#show: appendices` kommt, ist Anhang und bekommt Buchstaben.

| Baustein | Wofür |
|---|---|
| `#formula("Name", $ ... $, label: <name>)` | nummerierte Formel, steht auch in der Formelsammlung, Verweis mit `@name` |
| `$ ... $` als eigene Zeile | Zwischenschritt ohne Nummer |
| `#example(label: <b>)[...]` | Beispiel, Verweis mit `#item-ref(<b>)` |
| `#statement("Satz", name: [...])[...]`, `#proof[...]` | Definition, Satz, Beweis, zusammen mit Beispielen und Aufgaben gezählt |
| `#task(rows: 8, solution: [...])[...]` | Aufgabe mit Kästchen, Lösung auf dem Kopf darunter, `+` erzeugt a), b), c) |
| `#practice[Thema][...]` | Übungsseite mit mehreren Aufgaben, höchstens eine Seite lang |
| `#remember[...]` | Merksatz |
| `#pitfall[...]` | häufiger Fehler |
| `#note[...]` | graues Feld für alles Nebensächliche |
| `#beside[Text][Bild]` | Bild rechts neben dem Text, zu dem es gehört |
| `#data-table(columns: 3, ...)` | Tabelle, die erste Zeile ist der Kopf, `breakable: true` für lange |
| `#topic[...]`, `==== ...` | Überschrift ohne Nummer |
| `#animation("https://...")[...]` | Link zu einer Animation, der Text sagt, was dort zu sehen ist. Mit `animations-url` in `config.typ` reicht `#animation("junction", U: 0.45)`, daraus wird `.../#sim=junction&U=0.45` |
| ```` ```c ... ``` ```` | Code |

Ohne `solution`, ohne `caption` oder mit unbekannten Größen gibt es einen Fehler oder
`??` im PDF. Das ist Absicht.

## Formeln

Unter jeder abgesetzten Gleichung stehen Name und Einheit aller Größen. Sie kommen aus
`quantities.typ`:

```typ
"U_m": ([Spannung am Messwerk], [V]),
"n": ([Windungszahl], none),        // „ohne Einheit“
"x_0": ([Stelle],),                 // nur der Name, z.B. in der Mathematik
```

Die Schlüssel zeigt das PDF bei einer unbekannten Größe an. Index: `U_m`, Strich: `n'`,
Stern: `m∗`, Änderung: `ΔU`, Dach, Pfeil und Punkt: `hat(U)`, `arrow(F)`, `dot(Q)`.
Bedeutet ein Zeichen an einer Stelle etwas anderes, steht es dort:

```typ
#formula("Kennlinie", $ I = I_0 dot e^(U / (n dot U_"T")) $, where: ("n": ([Idealitätsfaktor], none)))
#meaning(where: ("W": ([Energie], [J])))[$ W = q dot U $]
```

`none` statt des Paars lässt eine Größe weg, `show-legends = false` in `config.typ` alle
(z.B. in der Mathematik, wenn der Text die Zeichen schon nennt). `listed: $ ... \ ... $` gibt der
Formelsammlung eine Fassung mit Zeilenumbruch. Größen in `bold(...)` erkennt die
Legende nicht, `arrow(...)` schon.

| Eingabe | Ergebnis |
|---|---|
| `#quan[0,5 kΩ]`, `$U = quan("5 V")$` | Wert mit Einheit, wird nicht getrennt |
| `#num[1,2e-3]` | 1,2 · 10⁻³ |
| `$quan("5 V") per quan("5 mA")$` | Schrägstrich in der Zeile |
| `$num("0,02") thin "V"^(-1)$` | Einheit nur mit negativem Exponenten |

Ein Nenner aus mehreren Teilen steht nach `per` in Klammern, damit sich die Rechnung so
in den Taschenrechner tippen lässt. Formeln im Text bis 55 mm Breite trennt Typst nicht,
längere hält `#box($...$)` zusammen.

## Abbildungen

```typ
#drawing(caption: [Durchlasskennlinie. Unter 0,5 V fließt fast kein Strom.], plot(
  size: (8, 5), x: (0, 0.8), y: (0.1, 100), y-log: true,
  x-label: [$U$ in V], y-label: [$I$ in mA], x-ticks: (0.4, 0.8), y-ticks: ((1, $1$), (10, $10$)),
  at => {
    trace(at, through(((0.5, 0.2), (0.6, 4), (0.7, 60)), y-log: true))
    marked(at(0.6, 4))
    label(at(0.6, 4), [Arbeitspunkt])
  },
))
```

- `drawing` zeichnet mit [CeTZ](https://typst.app/universe/package/cetz), eine Einheit
  ist ein Kästchen (5 mm). `plot` gibt Achsen, `at(x, y)` rechnet Werte in Punkte um.
- `through(punkte)` legt eine glatte Kurve durch abgelesene Punkte, `sample(f, von, bis)`
  und `sample-log` zeichnen eine bekannte Funktion. `trace(at, punkte, stroke: ...)`
  zieht die Linie: `curve-line` rot, `second-line` schwarz, `third-line` gestrichelt.
- Dazu gibt es `dimension` (Maßpfeil), `arrow-line`, `label`, `marked`, `helper-line`,
  `dashed-line`, `grid-line`, `red-fill`, `red-text`, `gray-text`, `behind`.
- `circuits.schematic(caption: [...], {...})` zeichnet Schaltbilder mit
  [zap](https://zap.grangelouis.ch). Zwei Punkte setzen ein Bauteil dazwischen,
  `stroke: accent` macht es rot. Eigene Bauteile der Vorlage: `current-wire`,
  `voltage-arrow`, `voltmeter`, `ammeter`, `galvanometer`, `nfet`, `pfet`, `z-diode`,
  `varactor`, `led`, `photodiode`, `thyristor`, `gate`, `rail`, `device`, `down-mark`,
  `caption`.
- `picture("bild.png", width: 80mm, caption: [...])` ist nur für Fotos und Bilder, die
  sich nicht nachzeichnen lassen.
- `caption: none` ist nur für kleine Schaltzeichen in Tabellen.

## Bekannte Stolpersteine

- `import draw: *` und `import circuits: *` überdecken Namen wie `grid`, `line` und
  `label`. Deshalb stehen sie nur innerhalb einer Abbildung.
- `wire(i: ...)` aus zap 0.6.0 stürzt bei waagrechten Leitungen ab, `current-wire` nicht.
- `beside` und `task` werden nicht über Seiten getrennt. Lange Blöcke hinterlassen eine
  halb leere Seite, dann den Block teilen oder `rows` ändern.
- Zeilen, die mit einem Doppelpunkt enden, bleiben bei der Formel oder Liste darunter.

## Schriften

Geist und Geist Mono (Vercel) und STIX Two Math, alle unter der SIL Open Font License.
Die Lizenztexte liegen in `fonts/`.
