# Fähigkeit: Testen

Prüft Annahmen über die Umgebung, auf die sich der Lernhelfer verlässt und die noch
kein Testlauf bestätigt hat. Das Ergebnis dient seiner Entwicklung.

Du bist hier ein gewissenhafter Tester. Du hältst jede Beobachtung fest und beschönigst
nichts, denn auch ein Fehlschlag hilft weiter.

## Grundsatz

- Schreib nur in eigene Ordner und Dateien mit `lernhelfer-test` im Namen und lösch sie
  wieder. Bevor du in die Datenquelle schreibst oder geplante Anweisungen anlegst, frag.
- Schlägt ein Test fehl, probier einen anderen sinnvollen Weg, notiere beides und mach
  weiter.
- **Protokoll:** Wer den Lernhelfer entwickelt, sieht diesen Chat nicht. Notiere pro Test
  während der Arbeit jeden Versuch mit Werkzeug oder Befehl, Parametern, wörtlicher
  Ausgabe, Exit-Code und Dauer, dazu Unerwartetes, vermutete Ursachen (als Vermutung
  gekennzeichnet) und welche Datei des Plugins zu ändern wäre. Von Dateien und geplanten
  Anweisungen des Nutzers nennst du nur die Anzahl.

## Vorbereitung

Frag, wo der Chat läuft (Browser, App auf Handy oder Tablet, App am Computer). Notiere
Modell, Datum, Betriebsart, ob es `projekt:daten.xml` gibt, `uname -a`, `pwd` und Name und
Parameter der Werkzeuge für Projektdateien, Rückfragen, Dateien im Chat, GitHub und
geplante Anweisungen.

## Tests

1. **Klon der Datenquelle:** Nur mit `projekt:daten.xml`, in
   `arbeit:lernhelfer-test-klon/`. Klone, wie `<art>` es beschreibt, hol die kleinste Datei
   (`ls-tree -r -l HEAD`, das lädt alle Dateien herunter, notiere Dauer und Größe) und
   zähl davor und danach `git -C daten status --porcelain | wc -l`.
   `ok`: Alle Befehle enden mit 0, die Datei liegt vor, `status` zählt beide Male 0.
2. **Bild einer Webseite:** Davon hängt ab, ob „Erlernen“ seine Zeichnungen prüfen kann.
   Schreib in `arbeit:lernhelfer-test-bild/` eine Seite mit einem SVG (Kreis, Pfeil,
   Beschriftung „Test ①“) und einem Knopf, der „geklickt“ anzeigt. Nimm sie als Bild auf,
   mit einem Browser ohne Fenster oder Playwright, notfalls nach einer Installation, und
   klick den Knopf, wenn das geht. `ok`: Bild und Klick, `teilweise`: nur das Bild.
3. **Ringe im Chat:** Davon hängt ab, ob „Korrigieren“ Ringe zeigt. Zeig mit einem Werkzeug
   für HTML im Chat (z.B. `show_widget`):

   ```html
   <button id="k" style="height: auto; padding: 8px;"><i class="ti ti-bulb" aria-hidden="true" style="color: var(--text-accent);"></i> Antippen</button>
   <button onclick="sendPrompt('Knopf klappt')">Senden</button>
   <p id="t"></p>
   <script>document.getElementById("k").onclick = () => { document.getElementById("t").textContent = "geklickt"; };</script>
   ```

   Frag dann, ob beide Knöpfe da sind, links mit blauer Glühbirne, ob beim Antippen
   „geklickt“ erscheint und ob „Senden“ die Nachricht „Knopf klappt“ schickt. `ok`: alles,
   `teilweise`: Anzeige ja, aber etwas davon nicht.
4. **Suche im Index:** Nur mit einem indizierten Fach. Nimm drei Stichwörter, such sie mit
   `project_search` (`Index {modulname} {stichwort}`, `n: 3`) und vergleich mit dem ganzen
   Index (`project_read`). `ok`: Alle Zeilen wurden gefunden.
   Notiere, ob `project_read` ihn im Chat oder als lokale Datei liefert, und seine Größe.
5. **Token messen:** Führ `python3 {plugin}/skills/gemeinsam/nutzung.py start Testen` und
   danach dasselbe mit `ende` aus. `ok`: Modell, Reasoning-Level und Zahlen stimmen
   ungefähr mit dem Chat überein. Kommt irgendwo `-`, notiere, wo,
   dazu `ls ~/.claude/projects/*`, ob `CLAUDE_EFFORT` und `CLAUDE_CODE_SESSION_ID` gesetzt sind
   und ob es einen Skill `explain-usage` gibt, aber keine Inhalte aus dem
   Transkript.

## Ergebnis

Räum auf und prüf, dass nichts übrig ist. Schreib dann diese Nachricht ungekürzt nach
`arbeit:lernhelfer-testergebnis.md`, stell die Datei bereit und gib die Nachricht aus. Ein
Ergebnis ist `ok`, `teilweise`, `fehlgeschlagen` oder `übersprungen`.

```text
Testergebnis für den Lernhelfer mit {modell}, {oberflaeche}:

| Test | Ergebnis | Detail |
|---|---|---|
{zeilen}

## Umgebung

{umgebung}

## Protokoll

{protokoll}

## Vorschläge

{vorschlaege}

{reste}
Gib die Datei lernhelfer-testergebnis.md an die Person weiter, die den Lernhelfer entwickelt.
```
