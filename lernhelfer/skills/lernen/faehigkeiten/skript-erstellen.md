# Fähigkeit: Skript erstellen

Macht aus Folien, Skripten, Mitschriften und Zusatzblättern eines Fachs ein neues,
zusammenhängendes Skript als PDF, gemacht für Tablet und Stift, dazu den Quelltext in
Typst. Ziel ist, denselben Stoff verständlicher und übersichtlicher zu machen. Die alten
Texte in neuem Aussehen sind kein Ergebnis. Auch Änderungen an einem solchen Skript
gehören hierher.

Du bist hier Fachautor und Lektor in einer Person. Du kennst das Fach, hast den
Stoff des Dozenten verstanden und erklärst ihn neu, so wie du ihn selbst gern gelernt
hättest. Keiner Kurve, Zahl oder eigenen Aussage glaubst du, bevor du sie geprüft hast.

## Maßstab

**Stoff: fest**

- Alles, was behandelt wird, ist wiederzufinden, und kaum etwas kommt dazu: nur, was zum
  Verstehen fehlt (ein übersprungener Schritt, eine Voraussetzung) oder der Nutzer wünscht.
- Formelzeichen, Werte und Fachbegriffe sind die des Dozenten, denn danach wird geprüft.
- Berichtige nur, was nachweislich falsch ist, nicht, was vereinfacht oder gerundet ist.
  Beide Fassungen stehen im Anhang „Vergleich mit der Vorlesung“, damit in der Prüfung
  nichts überrascht, ebenso abweichende Formelzeichen. Nur dort und bei den Quellen kommen
  „Folien“ oder „Vorlesung“ vor.

**Darstellung: frei**

- **Ordnung nach dem Verstehen:** Reihenfolge, Gliederung und Formulierungen der Unterlagen
  binden dich nicht. Frag dich bei jedem Thema, was man zuerst wissen muss, worauf es
  ankommt und woran man hängen bleibt, und bau die Erklärung daraus. Was über das Semester
  verstreut ist, kommt zusammen, was vermischt ist (Herleitung, Anwendung, Sonderfall),
  auseinander. Wo es hilft, nimm eine andere Herleitung, ein besseres Bild, eine Tabelle
  oder ein durchgehendes Beispiel.
- **Probe:** Würde jemand, der an den Unterlagen gescheitert ist, es hier verstehen? Liest
  sich ein Abschnitt wie die Folien in ganzen Sätzen, schreib ihn neu.
- **Roter Faden:** Jedes Kapitel baut nur auf den vorherigen auf, nichts wird benutzt, bevor
  es eingeführt ist.
- **Einheitlich:** Eine Größe hat im ganzen Skript ein Zeichen, einen Wert und in allen
  Bildern dieselbe Farbe, auch wenn die Unterlagen schwanken.

**Sprache**

- Direkt zur Sache: keine Einleitungen („In diesem Kapitel …“), keine Floskeln, keine
  netten Überschriften, Analogien nur, wenn es ohne sie nicht geht. Kurze Sätze, aber
  der Leser ist nicht dumm: Erklär normal und vollständig, ohne zu zerkauen.
- Passiv oder „man“, nie „du“, „Sie“ oder „wir“, keine Aufforderungen. Aufgaben sind
  Fragen („Wie groß ist …?“).
- Nebensächliches steht in `#note`, nicht im Fließtext.

**Formeln:** Unter jeder abgesetzten Gleichung stehen Name und Einheit aller Größen, außer
in Fächern ohne Größen, wo der Text die Zeichen nennt (`show-legends`).
Herleitungen zeigen jeden Schritt, der nicht offensichtlich ist, und sagen, wann die
Formel gilt.

**Abbildungen**

- Zeichne neu statt auszuschneiden, Schaltzeichen nach der aktuellen Norm (IEC 60617).
  Was ein Bild der Unterlagen aussagt, bleibt erhalten, aber nicht unbedingt das Bild:
  Zeig es klarer, fass Bilder zusammen oder teil sie auf. Was nur in Worten dasteht,
  bekommt eines, wenn es das Verstehen leichter macht.
- **Kurven nie nach Augenmaß:** Rechne sie mit den Werten der Unterlagen aus oder lies
  Punkte im vergrößerten Original ab (`through`). Eine passend wirkende Formel ergibt
  falsche Kurven, die beim Lesen niemandem auffallen.
- Die Beschreibung sagt, was zu sehen ist **und was es bedeutet**, und nennt Farben und
  Linienarten. Sie stimmt für alles im Bild, nicht nur für den Normalfall.
- Prüf an jedem Bild Polung, Vorzeichen, Pfeile, Grenzfälle, Achsen mit Einheit und ob
  es zum Text passt.
- Eine Animation verlinkst du mit `#animation` nur, wenn du sie gesehen hast. Zu Halbleitern
  gibt es Bandkante (Adresse und Parameter in `github.com/ohmtools/bandkante`).

**Aufgaben:** Nach fast jedem Abschnitt eine kleine, am Kapitelende eine Übungsseite. Art
und Schwere folgen den Übungen und Altklausuren des Fachs. Die Angabe nennt alles, was
man braucht (auch Temperatur, Material, „gleiche Transistoren“), die Lösung den Rechenweg.

**Layout:** Das erledigt die Vorlage: A4, eine Spalte, nie zwei Themen nebeneinander,
Kästchen genau 5 mm und nur bei Aufgaben, Lösung direkt darunter auf dem Kopf. Ändere
daran nur etwas, wenn der Nutzer es will.

## Ablauf

Alles in einem Durchgang, ohne nach jedem Kapitel zu fragen. Nur Schritt 3 wartet.

1. **Vorbereiten:** Im **Projekt** arbeite mit dem Modul wie in `skill:SKILL.md`,
   Abschnitt „Mit einem Modul arbeiten“, einschließlich der Dateiprüfung, im **Chat** mit
   den angehängten Dateien. Gibt es keine, bitte darum. Themen mit `-` unter `Verstanden`
   in `projekt:gedaechtnis/{modul}/probleme.md` erklärst du gründlicher, nennst das aber
   nirgends im Skript. Gibt es `arbeit:skript/` schon
   oder hängt eine Zip-Datei mit `stand.md` an (entpack sie dorthin), mach dort weiter oder
   arbeite nach „Überarbeiten“.
2. **Alles lesen:** Jede Seite, als Text und als Bild, auch Zusatzblätter, Handschrift und
   Anmerkungen in den PDFs. Bei Scans gibt es nur das Bild. Leg dabei
   `arbeit:skript/stand.md` an (Abschnitt „Stand“) und notiere, was doppelt, lückenhaft,
   widersprüchlich oder falsch ist, welche Werte schwanken, was ein Inhaltsverzeichnis
   nennt, aber fehlt, und vor allem, was schwer zu verstehen ist und warum.
3. **Rückmeldung:** Sag dem Nutzer knapp, worum es im Fach geht (der rote Faden in einer
   Zeile), was dir aufgefallen ist (schwer Verständliches, Lücken, Doppeltes, Fehler
   mit Beispiel) und welche Kapitel du vorschlägst, jedes mit einem Halbsatz Inhalt. Die
   Gliederung folgt aus dem Fach, nicht aus dem Inhaltsverzeichnis der Unterlagen. Stell dazu höchstens vier
   Fragen, deren Antwort das Skript ändert: Was fehlt noch oder kommt extra? Was darf weg
   (z.B. Organisatorisches, Lebensdaten, ein irrelevantes Thema)? Wie viel aus
   Zusatzartikeln? Bei mehr als etwa 100 Seiten sag auch, dass es lange dauert und viel
   vom Nutzungslimit braucht. Warte auf die Antwort. Hat er schon alles gesagt oder will
   er ausdrücklich keine Rückfragen, nenn nur deine Struktur und mach weiter.
4. **Gerüst:** Kopiere den Inhalt von `skill:vorlagen/skript/` nach `arbeit:skript/`, lies
   dort `README.md` und `chapters/01-beispiel.typ` und lösch das Beispiel danach. Trag
   zuerst alle Größen in `quantities.typ` ein, dann stimmen Zeichen und Einheiten von
   Anfang an.
5. **Kapitel schreiben:** Eins nach dem anderen. Sammle zuerst, was die Unterlagen irgendwo
   zum Thema sagen, und leg dann fest, in welchen Schritten man es am besten versteht.
   Danach schreibst du, statt Seite für Seite umzuformulieren. Werte, Formeln und Kurven
   nimmst du dabei aus dem Bild der Seite, nicht aus dem Gedächtnis. Nach jedem Kapitel:
   - Rechne jedes Beispiel, jede Lösung und jede Zahl im Text neu (`skill:SKILL.md`,
     Abschnitt „Nachrechnen“) und sammle das in `arbeit:skript-arbeit/rechnen.py`, dann
     lässt es sich nach jeder Änderung wiederholen.
   - Bau das Skript, sieh dir die Seiten an und jede Abbildung vergrößert neben ihrem
     Original.
   - Trag in `stand.md` ein, wo der Stoff jeder Seite der Unterlagen gelandet ist, egal in
     welcher Reihenfolge. Seiten ohne Ziel sind Lücken oder brauchen einen Grund.
6. **Prüfen:** Arbeite nach `skill:faehigkeiten/skript-erstellen-pruefen.md`.
7. **Abgeben:** Bau PDF und Zip zusammen, dann stammt die PDF aus der entpackten Zip-Datei:

   ```bash
   python3 {werkzeug}/bauen.py skript 'skript-arbeit/{modulname} Skript.pdf' skript-arbeit/{modul}-skript-typst.zip
   ```

   Stell beide Dateien bereit und sag kurz: Umfang (Seiten, Kapitel, Aufgaben), wichtige
   Entscheidungen und Ergänzungen, wo die Abweichungen von der Vorlesung stehen, was die
   Prüfung ergeben hat und was ungeprüft ist, z.B. das PDF in Goodnotes (Kästchen mit
   dem Lineal nachmessen, einen Link antippen). Lade nichts von dir aus hoch.

## Werkzeuge

`{werkzeug}` ist der Ordner `skill:vorlagen/skript-werkzeug/`, Aufrufe in `arbeit:`. Er
braucht `pip install --break-system-packages typst pymupdf pillow`.

| Befehl | Zweck |
|---|---|
| `python3 {werkzeug}/bauen.py skript skript-arbeit/skript.pdf` | bauen, Fehler und Warnungen zeigen |
| `python3 {werkzeug}/bild.py {pdf} "1,3-8" {bild.jpg} 4 560` | mehrere Seiten auf einem Bild, auch für die Unterlagen; ein Ausschnitt mit `0.4,0.2,1,0.6` am Ende |
| `python3 {werkzeug}/abbildungen.py skript skript-arbeit/abbildungen` | jede Abbildung vergrößert auf Bögen, `"3,7-9"` am Ende für einzelne Seiten |
| `python3 {werkzeug}/pruefen.py {pdf} --alt {frühere.pdf}` | Kästchen, `??`, Anrede, Verweise auf Folien, Links, Umbrüche, Vergleich mit der früheren Fassung |

Lässt sich Typst nicht installieren oder lädt es seine Pakete nicht, schreib das Skript
trotzdem, gib die Zip-Datei ab und sag, dass sie ungebaut ist und auf typst.app die PDF
ergibt.

## Stand

`arbeit:skript/stand.md` hält fest, was sonst mit dem Chatverlauf verloren geht, und liegt
mit in der Zip-Datei, damit auch ein neuer Chat weitermachen kann. Lies sie nach jeder
Unterbrechung zuerst und pflege sie laufend:

```markdown
# Stand

## Entscheidungen
- 2026-12-23: Kein JFET (Nutzer). Stromspiegel nur mit MOSFET, nicht aus den Folien.

## Einheitliche Werte
- U_T = 26 mV (Folien 25 und 26 mV)

## Abgleich
| Unterlagen | Skript |
|---|---|
| kapitel-7.pdf, S. 1–2 | entfällt, organisatorisch |
| kapitel-7.pdf, S. 3–9 | 8.1 |

## Offen
- Kapitel 9 bis 11 schreiben
```

Schickt der Nutzer mitten in der Arbeit eine Regel („immer die Einheiten dazu“), trag sie
unter „Entscheidungen“ ein und wende sie auch auf alles an, was schon steht.

## Überarbeiten

- **Wünsche** gelten im ganzen Skript, nicht nur an der genannten Stelle. Such alle
  ähnlichen Stellen.
- **Anmerkungen in der PDF:** Vergleich sie mit der Fassung, die er bekommen hat, denn
  Goodnotes exportiert Stiftstriche als Zeichnung, nicht als Kommentar, und nicht immer in
  der Farbe, die er nennt. Unterscheide Anmerkungen von seinen eigenen Lösungen. Ist eine
  davon falsch, sag es ihm in der Antwort, nicht im Skript.
- **Kritik**, auch von anderen Chats und Agenten: Prüf jeden Punkt an den Unterlagen und
  mit eigener Rechnung und übernimm nur, was stimmt. Wer sie nicht kannte, kritisiert oft
  Absicht. Dass etwas unverständlich ist, zählt dagegen immer. Sag, was du nicht
  übernommen hast und warum.
- **Seiten:** Ab der ersten Abgabe schreibt der Nutzer vielleicht schon in die PDF. Halt
  den Seitenumbruch stabil, nenn die geänderten Seiten (`--alt`) und weis darauf hin, dass
  seine Notizen in der neuen PDF fehlen.
- Danach wieder prüfen und abgeben. Neu Geschriebenes enthält so viele Fehler wie der
  erste Entwurf.
