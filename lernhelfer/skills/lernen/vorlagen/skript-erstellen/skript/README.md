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
| `chapters/` | ein Kapitel je Datei, dazu `a-herleitungen.typ` und `b-tabellen.typ` für den Anhang |
| `quantities.typ` | Name und Einheit jeder Größe |
| `symbols.typ` | Kürzel für Formelzeichen mit Index |
| `config.typ` | Namen und Einheiten unter den Gleichungen ein oder aus |
| `circuits.typ` | Schaltbilder nach IEC 60617 |
| `drawings.typ` | Diagramme und Skizzen |
| `lib.typ` | Design und Bausteine, Farben, Wörter und Maße stehen ganz oben |

Nummern, Übersicht, Kapitelanfänge mit Abschnitten und Zahl der Aufgaben, Seitenzahlen
und Links entstehen von selbst, ebenso die Rückwege: Was einen Namen hat (`<name>`), nennt
klein und grau die Seiten, die darauf verweisen („zurück zu S. 12“).

## Regeln

- **Ein Weg:** eine Spalte von oben nach unten. Neben dem Text steht nur das Bild, das dazu
  gehört, nie ein zweites Thema.
- **Aufgaben:** Nur sie haben Kästchen. Jedes Kapitel endet mit `#practice` oder
  `#self-check()`.
- **Farbe:** Rot hebt hervor, worum es geht. Eine Größe hat in allen Bildern dieselbe Farbe.
- **Nebensächliches** steht in `#note`, nicht im Fließtext.
- **Fundstellen:** `#source[...]` steht direkt unter jedem `==`, einmal je Abschnitt, nicht im
  Fließtext. Abweichungen und Quellen stehen in `chapters/b-tabellen.typ`.
- **Abbildungen** sind neu gezeichnet statt ausgeschnitten.

`chapters/01-beispiel.typ` zeigt jeden Baustein im Einsatz und wird danach gelöscht, samt
seiner Zeile in `main.typ` und seinen Einträgen in `quantities.typ` und `symbols.typ`.

## Kapitel

```typ
#import "../lib.typ": *
#import "../symbols.typ": *
#import "../circuits.typ" as circuits   // in schematic: import circuits: *
#import "../drawings.typ": *

#chapter(
  "Spannung und Strom",
  label: <kap-strom>,                             // für #chapter-ref(<kap-strom>)
  needs: (([Ohmsches Gesetz], $U = R dot I$, [@ohm]),),  // Voraussetzungen mit Verweis
  goals: ([Messbereiche erweitern],),             // Lernziele
)

== Abschnitt
#source[Folien 12–15]
=== Unterabschnitt <name>
```

Ein neues Kapitel braucht eine Zeile `#include` in `main.typ`. Was nach
`#show: appendices` kommt, ist Anhang und bekommt Buchstaben.

| Baustein | Wofür |
|---|---|
| `#formula($ ... $, label: <name>)` | nummerierte Formel, Verweis mit `@name` |
| `$ ... $` als eigene Zeile | Zwischenschritt ohne Nummer |
| `underbrace(..., "Name")` in der Formel | Bedeutung eines Teils |
| `#source[...]` | Fundstelle des Abschnitts, klein und grau |
| `@herl-name`, `#chapter-ref(<kap-name>)` | Verweis auf eine Herleitung im Anhang oder ein Kapitel |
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
| `#animation("https://...")[...]` | Link zu einer Animation, der Text sagt, was dort zu sehen ist. Vorher selbst öffnen |
| ```` ```c ... ``` ```` | Code |

Ohne `solution`, ohne `caption` oder mit unbekannten Größen gibt es einen Fehler oder
`??` im PDF. Das ist Absicht.

## Formeln

Name und Einheit unter den Gleichungen kommen aus `quantities.typ`. Am besten wird die Datei
vor dem Schreiben gefüllt, dann stimmen Zeichen und Einheiten von Anfang an:

```typ
"U_m": ([Spannung am Messwerk], [V]),
"n": ([Windungszahl], none),        // „ohne Einheit“
"x_0": ([Stelle],),                 // nur der Name, z.B. in der Mathematik
```

Die Schlüssel zeigt das PDF bei einer unbekannten Größe an. Index: `U_m`, Strich: `n'`,
Stern: `m∗`, Änderung: `ΔU`, Dach, Pfeil und Punkt: `hat(U)`, `arrow(F)`, `dot(Q)`.
Bedeutet ein Zeichen an einer Stelle etwas anderes, steht es dort:

```typ
#formula($ N = N_0 dot e^(-lambda dot t) $, where: ("λ": ([Zerfallskonstante], $"s"^(-1)$)))
#meaning(where: ("s": ([Weg], [m])))[$ W = F dot s $]
```

`none` statt des Paars lässt eine Größe weg, `show-legends = false` in `config.typ` alle
(z.B. in der Mathematik, wenn der Text die Zeichen schon nennt). Größen in `bold(...)` erkennt
die Legende nicht, `arrow(...)` schon.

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
#drawing(caption: [Abkühlung einer Tasse Tee. Nahe der Raumtemperatur (gestrichelt) geht es immer langsamer.], plot(
  size: (8, 5), x: (0, 60), y: (0, 100),
  x-label: [$t$ in min], y-label: [$T$ in °C], x-ticks: (15, 30, 45, 60), y-ticks: (20, 85),
  at => {
    draw.line(at(0, 20), at(60, 20), stroke: dashed-line)
    trace(at, through(((0, 85), (15, 49), (30, 33), (60, 22.5))))
    marked(at(15, 49))
    label(at(15, 49), anchor: "south-west", [nach einer Viertelstunde])
  },
))
```

- `drawing` zeichnet mit [CeTZ](https://typst.app/universe/package/cetz), eine Einheit
  ist ein Kästchen (5 mm). `plot` gibt Achsen, mit `x-log` oder `y-log` logarithmisch,
  `at(x, y)` rechnet Werte in Punkte um.
- Kurven werden nie nach Augenmaß gezeichnet: `through(punkte)` legt eine glatte Kurve durch
  abgelesene Punkte, `sample(f, von, bis)` und `sample-log` zeichnen eine bekannte Funktion. `trace(at, punkte, stroke: ...)`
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
  halb leere Seite. Dann hilft: zwei Bilder auf zwei `beside` aufteilen, Text unter den Block
  statt daneben setzen oder `rows` ändern.
- Zeilen, die mit einem Doppelpunkt enden, bleiben bei der Formel oder Liste darunter.

## Schriften

Geist und Geist Mono (Vercel) und STIX Two Math, alle unter der SIL Open Font License.
Die Lizenztexte liegen in `fonts/`.
