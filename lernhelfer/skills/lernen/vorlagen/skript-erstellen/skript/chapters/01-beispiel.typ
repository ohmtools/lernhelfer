// Shows every building block; delete this chapter.
#import "../lib.typ": *
#import "../symbols.typ": *
#import "../circuits.typ" as circuits
#import "../drawings.typ": *

#chapter(
  "Messen mit Zeiger und Oszilloskop",
  label: <kap-messen>,
  needs: (
    ([Ohmsches Gesetz], $U = R dot I$),
    ([Frequenz], $f = 1 / T$),
  ),
  goals: (
    [Den Messbereich eines Messwerks für Ströme erweitern],
    [Scheitelwert und Frequenz einer Spannung ablesen],
  ),
)

== Ströme messen

#source[Folien 12–15, Zusatzblatt „Shunt“]

=== Messwerk mit Shunt <shunt>

#beside[
  Ein *Shunt* $Rp$ liegt parallel zum Messwerk. Durch das Messwerk fließt weiterhin höchstens $I_"m"$, der restliche Strom $I - I_"m"$ fließt am Messwerk vorbei. An beiden Widerständen liegt dieselbe Spannung, daraus folgt (Rechenweg in @herl-shunt):

  #formula($ Rp = Rm dot I_"m" / (I - I_"m") $, label: <shunt-formel>, where: ("I": ([größter Strom, der gemessen werden soll], [A])))
][
  #circuits.schematic(caption: [Messwerk mit Shunt (rot). Der größte Teil des Stroms fließt durch den Shunt.], {
    import circuits: *
    wire((0, 0), (8, 0))
    wire((2, 0), (2, -1.8), (6, -1.8), (6, 0), stroke: accent)
    current-wire((0, 0), (2, 0), $I$)
    current-wire((2, 0), (3.4, 0), $I_"m"$)
    galvanometer("meter", (4, 0), label: $Rm$)
    resistor("shunt", (4, -1.8), stroke: accent, label: $Rp$)
    node("a", (0, 0), fill: false)
    node("b", (8, 0), fill: false)
    node("c", (2, 0))
    node("d", (6, 0))
  })
]

Der ganze Strom teilt sich auf zwei Zweige auf:

$ I = underbrace(I_"m", "Messwerk") + underbrace(U_"m" / Rp, "Shunt") $

#remember[Je größer der Messbereich, desto kleiner der Shunt.]

#example(label: <beispiel-shunt>)[
  Ein Messwerk mit $Rm = quan("1 kΩ")$ und $I_"m" = quan("100 µA")$ soll Ströme bis $I = quan("10 mA")$ messen: \ $Rp = quan("1 kΩ") dot quan("0,1 mA") per quan("9,9 mA") approx quan("10,1 Ω")$.
]

#pitfall[Wird der Shunt im Betrieb gelöst, fließt der ganze Strom durch das Messwerk und kann es zerstören.]

#task(
  rows: 5,
  solution: [a) $quan("1 kΩ") dot quan("0,1 mA") per quan("99,9 mA") approx quan("1,0 Ω")$, b) kleiner, denn es fließt mehr Strom am Messwerk vorbei],
)[
  Das Messwerk aus #item-ref(<beispiel-shunt>) soll Ströme bis #quan[100 mA] messen.
  + Wie groß muss der Shunt nach @shunt-formel sein?
  + Ist er größer oder kleiner als im Beispiel, und warum?
]

== Spannungen ablesen

#source[Ergänzt, kommt in Klausur WS 2021/22, Aufgabe 2 vor]

=== Sinusspannung

#beside[
  Eine Periode ist $n_"x"$ Skalenteile breit, der Scheitelwert $n_"y"$ Skalenteile hoch. $A_"x"$ und $A_"y"$ sind am Gerät eingestellt.

  #formula($ T = n_"x" dot A_"x" $, where: ("n_x": ([Breite einer Periode in Skalenteilen], none), "A_x": ([Zeitablenkung], [s])))
  #formula($ hat(U) = n_"y" dot A_"y" $, where: ("n_y": ([Höhe in Skalenteilen], none), "A_y": ([Vertikalablenkung], [V])))
][
  #drawing(caption: [Bild einer Sinusspannung. Waagrecht wird die Periodendauer abgelesen, senkrecht der Scheitelwert.], plot(
    size: (10, 6), x: (0, 10), y: (-4, 4), x-label: [$t$ in Skalenteilen], y-label: $u$,
    x-ticks: range(2, 11, step: 2), y-ticks: (-4, -2, 0, 2), grid: true,
    at => {
      import draw: line
      trace(at, sample(x => 3 * calc.sin(x * calc.pi / 2), 0, 10))
      dimension(at(1, 3.4), at(5, 3.4), $T$, anchor: "south")
      line(at(0, 0), at(10, 0), stroke: helper-line)
      dimension(at(3, 0), at(3, -3), none)
      label(at(3, 0.9), anchor: "center", text(fill: colors.secondary, $hat(U)$))
    },
  ))
]

=== Kurve aus Messpunkten

#beside[
  Kurven aus den Unterlagen werden Punkt für Punkt abgelesen und mit `through` verbunden, nie nach Augenmaß gezeichnet.

  #note[Nebeninformationen stehen in einem grauen Feld.]

  #data-table(columns: 3,
    [Spannung in V], [0,2], [0,5],
    [Strom in mA], [10], [320],
  )
][
  #drawing(caption: [Strom über der Spannung mit logarithmischer Achse. Rot sind die abgelesenen Punkte.], plot(
    size: (8, 5), x: (0, 0.6), y: (1, 1000), y-log: true,
    x-label: [$U$ in V], y-label: [$I$ in mA], x-ticks: (0.2, 0.4), y-ticks: ((10, $10$), (100, $100$)),
    at => {
      let points = ((0.1, 2), (0.2, 10), (0.35, 80), (0.5, 320))
      trace(at, through(points, y-log: true), stroke: second-line)
      for (x, y) in points { marked(at(x, y)) }
    },
  ))
]

#statement("Definition", name: [Stetigkeit])[
  $f$ ist in $x_0$ stetig, wenn $lim_(x -> x_0) f(x) = f(x_0)$ gilt.
]

#animation("https://example.org")[Bei größerer Frequenz rücken die Nulldurchgänge zusammen.]

```c
int main(void) { return 0; }
```

#practice[Ablesen][
  #task(rows: 6, solution: [$T = 5 dot quan("20 µs") = quan("100 µs")$, also $f = quan("10 kHz")$])[
    Eine Periode ist 5 Skalenteile breit, eingestellt sind #quan[20 µs] je Skalenteil. Wie groß ist die Frequenz?
  ]
  #task(rows: 6, solution: [$hat(U) = num("2,5") dot quan("1 V") = quan("2,5 V")$])[
    Der Scheitelwert ist 2,5 Skalenteile hoch, eingestellt ist #quan[1 V] je Skalenteil. Wie groß ist er?
  ]
]
