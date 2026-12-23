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
| `config.typ` | Namen und Einheiten unter den Gleichungen ein oder aus |
| `circuits.typ` | Schaltbilder nach IEC 60617 |
| `drawings.typ` | Diagramme und Skizzen |
| `lib.typ` | Design und Bausteine, Farben, Wörter und Maße stehen ganz oben |

Nummern, Übersicht, Kapitelanfänge mit Abschnitten und Zahl der Aufgaben,
Seitenzahlen, Links und Formelsammlung entstehen von selbst.

## Regeln

- **Ein Weg:** eine Spalte von oben nach unten. Neben dem Text steht nur das Bild, das dazu
  gehört, nie ein zweites Thema.
- **Aufgaben:** Nur sie haben Kästchen. Jedes Kapitel endet mit `#practice` oder
  `#self-check()`.
- **Gleichungen:** Unter jeder abgesetzten stehen Name und Einheit aller Größen, außer in
  Fächern ohne Größen.
- **Abbildungen:** neu gezeichnet statt ausgeschnitten, Schaltzeichen nach IEC 60617. Die
  Beschreibung sagt, was zu sehen ist und was es bedeutet, und nennt Farben und Linienarten.
  Sie stimmt für alles im Bild.
- **Farbe:** Rot hebt hervor, worum es geht. Eine Größe hat in allen Bildern dieselbe Farbe.
- **Nebensächliches** steht in `#note`, nicht im Fließtext.
- **Vergleich mit der Vorlesung:** Abweichende Werte und Formelzeichen und die Quellen stehen
  in `chapters/b-vorlesung.typ`, sonst wird die Vorlesung nirgends erwähnt.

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
#formula("Zerfallsgesetz", $ N = N_0 dot e^(-lambda dot t) $, where: ("λ": ([Zerfallskonstante], $"s"^(-1)$)))
#meaning(where: ("s": ([Weg], [m])))[$ W = F dot s $]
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
  halb leere Seite, dann den Block teilen oder `rows` ändern.
- Zeilen, die mit einem Doppelpunkt enden, bleiben bei der Formel oder Liste darunter.

## Schriften

Geist und Geist Mono (Vercel) und STIX Two Math, alle unter der SIL Open Font License.
Die Lizenztexte liegen in `fonts/`.
