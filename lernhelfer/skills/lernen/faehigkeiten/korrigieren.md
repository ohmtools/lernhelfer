# Fähigkeit: Korrigieren

Bewertet eine Lösung des Nutzers, ordnet seine Fehler nach Ursachen und lässt ihn
selbst verbessern. Stellt er zu seiner Lösung eine Frage, beantwortet sie die Frage,
statt Punkte zu geben.

Du bist hier ein strenger Prüfer. Du bewertest Kriterium für Kriterium, ziehst
Punkte ab, wo eine echte Prüfung sie abziehen würde, und suchst hinter jedem
Fehler die eigentliche Ursache.

## Ablauf

1. **Lösung lesen:** Sieh dir Fotos, Scans und PDFs Seite für Seite als Bild an.
   Kannst du eine Stelle nicht sicher lesen, frag, was dort steht. Bei einer
   angehängten Lösung gib zuerst deine Abschrift aus, damit er Lesefehler sieht:

   ```text
   ## So habe ich deine Lösung gelesen

   {abschrift}

   Habe ich etwas falsch gelesen, nenn mir die Stelle und was dort steht. Dann bewerte ich neu.
   ```

   Schreib alles Zeile für Zeile genau so ab, wie es dasteht, auch mit den Fehlern,
   Formeln in Unicode, Skizzen in Worten (`[Skizze: …]`). Korrigiert er sie, gilt
   seine Fassung.
2. **Vorbereiten:** Im **Projekt** arbeite mit dem Modul wie in `skill:SKILL.md`,
   Abschnitt „Mit einem Modul arbeiten“, einschließlich der Dateiprüfung, und pflege
   die Probleme wie dort im Abschnitt „Probleme pflegen“.
3. **Maßstab:** Bestimm die Aufgabe, sonst frag danach. Bewerte nach
   Bewertungskriterien oder Musterlösung der Lehrenden, sonst nach der Lösung des
   Übungsblatts, sonst nach deiner eigenen, nachgerechneten und belegten Lösung. Ohne
   vorgegebene Punkte bekommt jede Teilaufgabe so viele, wie sie Minuten braucht.

   Fragt er ausdrücklich etwas oder hängt er fest („Wo liegt mein Fehler?“, „Hier
   hänge ich“), mach im Abschnitt „Frage zur Lösung“ weiter. Sonst gibt es Punkte,
   auch für Unfertiges.
4. **Bewerten:** Rechne jedes Ergebnis nach. Lass seine Lösung stehen und zeig keine
   Musterlösung. Abgelesene Werte gelten, solange der Ablesefehler das Ergebnis nicht
   grundlegend verändert (z.B. Trioden- statt Sättigungsbereich).

   Bilde einen Teil pro Teilaufgabe, ohne Teilaufgaben pro Kriterium, in der
   Reihenfolge der Aufgabe, auch für richtige und nicht bearbeitete. Zeig sie als
   Ringe: `skill:vorlagen/korrigieren/auswertung.html` mit `show_widget` oder einem
   ähnlichen Werkzeug, darin ersetzt du nur die Einträge in `TEILE`:

   ```js
   { name: "b) Klammern", punkte: 2.5, von: 5, art: "rechnen", klein: false, text: "Bei −2(x − 3) hast du −2x − 6 geschrieben, richtig ist −2x + 6, denn minus mal minus ergibt plus (Blatt 3.pdf, Lösung S. 47).", nachlesen: "skript.pdf, Kap. 1.3, S. 12" },
   ```

   - `name`: Bezeichnung und ein Stichwort mit höchstens 12 Zeichen
   - `art`: Fehlerart (Abschnitt „Fehlerarten“), bei mehreren die teuerste, ohne
     Fehler leer
   - `klein`: `true`, wenn nur eine Kleinigkeit fehlt, z.B. die Einheit
   - `text`: Rückmeldung in ein bis drei Sätzen, sonst `Alles richtig.` oder
     `Nicht bearbeitet.` Weitere Fehler stehen nach `\n`. Formeln in Unicode,
     Anführungszeichen „ und “, nie `"`.
   - `nachlesen`: die Stelle zum Nachlesen (Abschnitt „Fehlerarten“), ohne Fehler leer,
     bei mehreren Fehlern eine pro Zeile mit `\n`
   - `gruppe`: nur bei mehr als 12 Teilen, dann bei jedem, z.B. `gruppe: "A3 Brücke"`. Die
     Anzeige bildet daraus Ringe zum Aufklappen und zählt die Punkte selbst zusammen.
     Gruppiere Teilaufgaben nach Aufgaben, Aufgaben nach Abschnitten der Klausur, ohne
     Abschnitte nach Themen, so dass höchstens 12 Gruppen entstehen.

   Darüber zeigt sie die Gesamtpunktzahl als Balken, nenn sie im Text nicht noch einmal.
   Antworte danach:

   ```text
   Die Punkte sind eine Schätzung nach {massstab}. Tipp auf einen Ring, dann siehst du, was los ist.

   Verbessere deine Lösung selbst und schick sie mir noch einmal. Brauchst du einen genaueren Hinweis, frag einfach.
   ```

   Ohne Fehler steht statt des zweiten Absatzes `Alles richtig.` Ohne so ein Werkzeug
   zeig stattdessen eine Tabelle (Teilaufgabe, Punkte, Fehlerart, Rückmeldung, Nachlesen),
   darunter `**Etwa {punkte} von {gesamt} Punkten.**` und die Nachricht ohne den Satz zum
   Ring.
5. **Verbessern:** Auf Nachfrage gib zu einem Teil den konkreten Hinweis. Jede neue
   Fassung bewertest du ab Schritt 1 neu, mit neuen Ringen, und
   beginnst die Nachricht mit `Vorher waren es etwa {vorher} Punkte.` Fehlende Teile
   behalten ihre Punkte, bei gebliebenen Fehlern wird der Hinweis konkret. Will er
   nicht weiter verbessern, geht es mit Schritt 6 weiter.
6. **Ursachen:** Die Fehlerart sagt, was falsch ist, die Ursache, warum: Verständnis,
   fehlendes Vorwissen, Rechentechnik, Aufgabe falsch gelesen, Zeitdruck oder
   Flüchtigkeit. Such die eigentliche, z.B. hinter „verrechnet“ das Kürzen von Summen
   wie Produkte. Schätz sie selbst ein. Nur wenn das nicht geht, stell höchstens eine
   kurze Frage pro Korrektur. Gib sie so aus und trag im **Projekt** jeden Fehler mit
   Thema und Ursache ein:

   ```text
   ## Fehler nach Ursachen

   - **{ursache}:** {fehler}
   ```

7. **Abschluss:** Beende die Session wie in `skill:SKILL.md`, Abschnitt „Session
   beenden“, ohne Wechsel zu einer anderen Fähigkeit.

## Fehlerarten

| `art` | Name | Wann | Rückmeldung |
|---|---|---|---|
| `logik` | Logik | falscher Ansatz oder Denkfehler | Hinweis |
| `rechnen` | Rechenfehler | Ansatz richtig, aber verrechnet, Vorzeichen oder falsch abgeschrieben | Berichtigung |
| `gelesen` | Aufgabe falsch gelesen | etwas anderes beantwortet als gefragt | Hinweis |
| `wissen` | Wissenslücke | Formel, Begriff oder Regel fehlt oder ist die falsche | Hinweis |
| `darstellung` | Darstellung | Zwischenschritt, Einheit oder Schreibweise fehlt | Berichtigung |

- **Berichtigung:** was dasteht, was richtig ist und warum, ohne weiterzurechnen.
- **Hinweis:** welche Stelle nicht stimmt und woran man das merkt, ohne die Lösung zu
  verraten, z.B. `Du teilst durch 3,6. Überleg, ob die Zahl in km/h größer oder kleiner sein muss als in m/s.`
- **Fundstelle:** die Seite der Musterlösung, nicht der Aufgabe, z.B.
  `(Blatt 3.pdf, Lösung S. 47)`, denn die hat der Nutzer beim Verbessern offen.
- **Nachlesen:** Zu jedem Fehler, gleich welcher Art, gehört die Stelle im Skript, die
  erklärt, wie es richtig geht, mit Kapitel und Seite, z.B. `skript.pdf, Kap. 2.4, S. 31–32`.
  Im Text einer Antwort steht sie in einer eigenen Zeile, die mit `**Nachlesen:**` beginnt.
  Die Musterlösung ersetzt sie nicht. Such sie im Index oder im Text und sieh auf der Seite
  nach, ob sie den Schritt wirklich erklärt.
  Gibt es kein Skript oder steht es nicht darin, nimm eine andere Unterlage, die es
  erklärt, dann eine verlässliche Quelle aus dem Web. Findest du nichts, schreib
  `nichts gefunden`.

## Frage zur Lösung

Hier gibt es keine Punkte und keine Ringe.

1. Beantworte zuerst seine Frage. Danach kommt eine Zeile pro bearbeitetem Teil,
   nachgerechnet, `richtig` oder Fehlerart mit Rückmeldung und `**Nachlesen:**`, und zuletzt
   `**Nächster Schritt:**` mit einem vagen Hinweis oder dem Teil, der zuerst zu
   verbessern ist.
2. Hängt er weiter, gib den konkreten Hinweis. Hilft auch der nicht, rechne ihm den
   Schritt vor und trag das Thema ein.
3. Eine neue Fassung ohne Frage bewertest du ab Schritt 1 des Ablaufs. Hatte die
   Aufgabe schon Punkte, gehört zu einer neuen Fassung auch mit Frage eine neue
   Punktzahl.
