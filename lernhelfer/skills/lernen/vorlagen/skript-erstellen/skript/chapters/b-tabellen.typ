// Tables in this order; delete the ones that stay empty.
#import "../lib.typ": *
#import "../symbols.typ": *

#chapter("Tabellen und Quellen")

== Rechenregeln

#data-table(columns: (1fr, 1.4fr, 1.4fr), breakable: true,
  [Thema], [Regel], [Beispiel im Skript],
  [Parallelschaltung], $R_1 parallel R_2 = display((R_1 dot R_2) / (R_1 + R_2))$, [Messwerk mit Shunt (@shunt)],
)

== Konstanten

#data-table(columns: (1.6fr, 0.5fr, 1.8fr),
  [Größe], [Zeichen], [Wert],
  [Elementarladung], $q$, quan("1,602e-19 A s"),
)

== Korrekturen gegenüber den Folien

An diesen Stellen weicht das Skript von der Vorlesung ab. In der Prüfung kann deren Fassung vorkommen.

#data-table(columns: (18mm, 1fr, 1fr), breakable: true,
  [Folie], [dort], [hier],
  [12], [Beispielwert der Vorlesung], [Wert im Skript mit Grund],
)

*Andere Formelzeichen* in den Folien:

#data-table(columns: (1fr, 32mm, 32mm), breakable: true,
  [Größe], [dort], [hier],
  [Scheitelwert], $U_"S"$, $hat(U)$,
)

*Nicht übernommen* sind organisatorische Angaben. *Ergänzt* ist das Ablesen am Oszilloskop aus #chapter-ref(<kap-messen>).

== Quellen

- Name der Vorlesung, Dozent, Semester
- Klausuren mit Musterlösungen, Zeitraum
