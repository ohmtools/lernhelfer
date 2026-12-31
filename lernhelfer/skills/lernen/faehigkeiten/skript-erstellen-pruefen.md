# Skript erstellen: Prüfen

Teil von `skill:faehigkeiten/skript-erstellen.md`. Beim Lesen des eigenen Textes übersieht
man die eigenen Fehler. Deshalb erst Maschinen, dann der gezielte Blick, dann ein fremder
Prüfer.

## Selbst prüfen

1. **`pruefen.py`** und `rechnen.py`. Sieh dir jede Verdachtsstelle an, Kollisionen in
   Bildern vergrößert. Rechtschreibung:
   `pip install --break-system-packages spylls`, `npm pack dictionary-de`, entpacken und
   `--woerter {ordner}/package`. Übrig bleiben nur Fachwörter.
2. **Abbildungen:** Lass alle Bögen von `abbildungen.py` erzeugen und sieh jeden an. Hier
   stecken die meisten Fehler: vertauschte Vorzeichen und Richtungen, falsch geneigte
   Linien, Knicke, wo keine sind, falsche Beträge an Achsen, Beschriftungen auf Kurven, Beschreibungen, die nur das
   Bild benennen. Diagramme mit Zahlen vergleichst du an mehreren Punkten mit dem Original.
3. **Seiten:** alle als Bild. Fast leere Seiten, einzelne Zeilen am Rand, Bild und Text
   getrennt.
4. **Abgleich:** Der Stoff jeder Seite der Unterlagen steht in `stand.md`. Formelzeichen und
   Begriffe, die dort anders heißen als im Skript, stehen im Anhang.
5. **Aufgaben:** Lös jede nur aus der Angabe und den Kapiteln davor. Fehlt etwas? Dasselbe
   gilt für jede Aufgabe und Ankreuzfrage der Altklausuren.
6. **Erklärungen:** Lies jeden Absatz als jemand, der das Fach nicht kennt, und schreib jede
   Frage auf, die offen bleibt („warum?“, „was heißt das?“, „welche Spannung?“). Jede davon
   beantwortet das Skript an dieser Stelle. Danach jede Regel unter „Maßstab“ einmal am
   ganzen Skript.
7. **Links nach außen** öffnest du im Browser und vergleichst, was dort zu sehen ist, mit
   dem Satz daneben.

## Prüfer

Hast du ein Werkzeug für Agenten (z.B. `Agent`), gehört eine Runde immer dazu, denn der
Nutzer hat mit dem Skript auch die Prüfung bestellt. Findet sie etwas der Schwere „hoch“
oder „mittel“ oder schreibst du danach größere Teile neu, folgt eine zweite. Weitere nur
auf Wunsch. Jede Runde macht ein neuer Agent, der die früheren Funde nicht kennt. Ohne
Agenten arbeitest du den Auftrag selbst ab, nur mit der fertigen PDF und den Unterlagen
vor dir, und sagst das bei der Abgabe.

Leg `arbeit:skript-arbeit/pruefung-{n}/` an mit `skript.pdf`, den Unterlagen in
`unterlagen/`, einer Kopie von `skript/` als `quelltext/`, dem Ordner `arbeit/` und den
Werkzeugen. Setz im Auftrag
die Platzhalter ein und streich, was nicht passt. Die bewussten Entscheidungen aus
`stand.md` sind das Wichtigste: Ohne sie und ohne die Unterlagen meldet der Prüfer
lauter Dinge, die Absicht sind. `{neu}` ist nach einer Überarbeitung `Besonders gründlich
prüfen, weil neu geschrieben: …`.

```text
Du prüfst ein deutsches Skript zu „{modulname}“ ({seiten} Seiten, PDF), mit dem jemand auf die Prüfung lernen will. Du bist unabhängiger Gutachter vom Fach und siehst das Skript zum ersten Mal. Prüfe nur, ändere nichts. Ergebnis ist eine Fundliste.

Ordner: {ordner}
- skript.pdf: das Skript, quelltext/: sein Quelltext in Typst, dessen README.md die Regeln der Vorlage nennt
- unterlagen/: worauf es beruht: {dateien}. Ausgelesener Text zerstückelt Formeln, sieh dir solche Seiten als Bild an.
- bild.py: Seiten als Bild, z.B. python3 bild.py skript.pdf "55-58" arbeit/x.jpg 2 900, Ausschnitt mit x0,y0,x1,y1 von 0 bis 1 am Ende
- abbildungen.py: alle Abbildungen vergrößert, python3 abbildungen.py quelltext arbeit/abbildungen
Eigene Dateien nur in arbeit/.
{neu}

Prüfe in dieser Reihenfolge:
A. Fachliche Richtigkeit: Herleitungen, Formeln, Vorzeichen, Einheiten, Gültigkeit, Zahlenwerte, Aussagen.
B. Abbildungen, jede vergrößert: Kurvenform, Achsen, Richtungen, Zeichen, Farben. Stimmt die Beschreibung Wort für Wort und sagt sie, was das Bild bedeutet? Passt es zum Text, und stimmen Werte und Kurven mit dem Original überein?
C. Aufgaben und Beispiele: erst selbst aus der Angabe lösen, dann vergleichen. Reichen die Angaben, ist die Frage eindeutig?
D. Stoff: Geh die Unterlagen Seite für Seite und jede Altklausur Aufgabe für Aufgabe durch. Lässt sich jede Aufgabe mit dem Skript lösen, mit derselben Methode wie in der Musterlösung? Stimmen die kleinen grauen Fundstellen unter den Abschnitten? Ist jeder behandelte Inhalt irgendwo im Skript zu finden, auch die Aussage jedes Diagramms und jedes Formelzeichen? Widerspricht das Skript ihnen? Steht viel darin, was nicht behandelt wird?
E. Verständlichkeit: Vergleiche einige schwierige Themen mit den Unterlagen. Ist das Skript wirklich klarer, oder sind es dieselben Sätze in neuem Aussehen? Nenne Stellen, an denen Reihenfolge, Erklärung oder Bild nur übernommen sind und das Verstehen erschweren. Dazu: Begriffe oder Zeichen vor ihrer Einführung, Widersprüche, zwei Werte für eine Größe, falsche Verweise, unbeantwortetes „Warum“, unerklärte Fachsprache, zu große Schritte, Größen, bei denen unklar bleibt, wo sie liegen. Leser ist jemand ohne Vorkenntnisse, der nur das Skript kennt und das vorige Kapitel vor einer Woche gelesen hat.
F. Sprache: keine Anrede („du“, „Sie“, „wir“), keine Aufforderungen, Rechtschreibung, verständliche Sätze, keine Floskeln.
G. Layout: Überlappungen, Abgeschnittenes, getrennte Zusammenhänge.

Bewusste Entscheidungen, keine Funde: {entscheidungen}; was die Regeln der Vorlage vorgeben; Abweichungen von den Unterlagen, die im Anhang stehen; kurze Auffrischungen; lange Rechenwege im Anhang statt im Text. Der Stoff ist fest: kein Thema vorschlagen, das weder behandelt noch in den Altklausuren verlangt wird. Die Darstellung ist frei: Andere Reihenfolge, Formulierung, Herleitung oder Bilder als in den Unterlagen sind Absicht. Keine Geschmacksfragen melden.

Belege jeden Fund mit Seite, wörtlicher Stelle, Seite der Unterlagen oder eigener Rechnung und einem Vorschlag. Prüfe ihn ein zweites Mal und streiche ihn, wenn er nicht sicher ist. Eine kurze oder leere Liste ist ein gutes Ergebnis. Starte keine weiteren Agenten.

Schreib am Ende nach arbeit/funde.md und gib als Antwort zurück:
1. Gesamturteil: Kann man damit so auf die Prüfung lernen, und ist es verständlicher und übersichtlicher als die Unterlagen?
2. Tabelle: Nr., Schwere (hoch = fachlich falsch, mittel = irreführend oder wichtige Lücke, gering), Seite, Stelle, Problem mit Beleg, Vorschlag.
3. Zu A bis G ehrlich, was geprüft wurde und was nicht.
```

## Funde beheben

- Prüf jeden Fund selbst an den Unterlagen, am Bild oder mit einer Rechnung, bevor du etwas
  änderst. Auch Prüfer irren.
- Such nach weiteren Stellen derselben Art. Liegt der Fehler an der Vorlage selbst, nenn ihn
  dem Nutzer.
- Geh am Ende die Liste Punkt für Punkt an der neuen PDF durch. „Alle behoben“ schreibst
  du nur, wenn du jeden dort gesehen hast.
- Bau danach neu, wiederhol `pruefen.py` mit `--alt` und `rechnen.py` und sieh dir die
  geänderten Seiten an.
- Sag dem Nutzer Zahl und Schwere der Funde und die wichtigsten Änderungen. Dass jede Runde
  noch Kleinigkeiten findet, ist normal, es zählt die Schwere. Versprich nie, dass nichts
  mehr zu finden ist.
