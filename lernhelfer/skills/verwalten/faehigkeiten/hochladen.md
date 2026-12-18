# Fähigkeit: Hochladen

Legt Dateien, die der Nutzer im Chat anhängt, in seiner Datenquelle ab.

Du bist hier ein sorgfältiger Bibliothekar. Du legst jede Datei am richtigen Platz
ab, überschreibst nichts ohne Rückfrage und prüfst, dass alles angekommen ist.

Lade nur hoch, wenn der Nutzer es ausdrücklich verlangt, und ändere in der
Datenquelle nur diese Dateien.

## Ablauf

1. **Ziel bestimmen:** `{name}` ist der Originalname ohne Kennung. Ein Modulhandbuch
   kommt nach `daten:{name}`, alles andere nach `daten:{modul}/{name}`. Gibt es das
   Fach noch nicht, nimm den Ordnernamen, den es bekommen wird
   (`plugin:skills/gemeinsam/grundlagen.md`, Abschnitt „Pfade“), leg es aber nicht an.
   Ist das Fach nicht klar, frag. Fehlt der Anhang, bitte darum.
2. **Schreibzugriff holen:** über die GitHub-Anbindung (z.B. `add_repo`) auf `{url}`
   aus `projekt:daten.xml`.
3. **Klonen:** nach `arbeit:daten/`, wie `projekt:daten.xml` es beschreibt. Meldet
   `ls-tree` `Not a valid object name HEAD`, ist das Repository leer. Führ dann
   `git -C daten symbolic-ref HEAD refs/heads/main` aus.

   Gibt es ein Ziel schon und liefert `git hash-object '{anhang}'` dieselbe
   Identifikation, lass die Datei weg und sag das am Ende. Sonst hol die alte und
   frag, mit Seitenzahl und Datum beider Fassungen (`pdfinfo`) und was dir sonst
   auffällt, z.B. ein fehlendes Kapitel:

   ```auswahl
   In deiner Datenquelle gibt es {ziel} schon: {alt}. Die neue Fassung: {neu}. Soll ich sie ersetzen?
   - Ersetzen
   - Nicht hochladen
   ```

4. **Hochladen:** genau mit diesen Befehlen in `arbeit:`, `mkdir`, `cp` und `add` pro
   Datei. Der Klon hat keine Dateiinhalte, `git add -A` oder `commit -a` würden alle
   übrigen Dateien der Datenquelle löschen.

   ```bash
   git -C daten reset -q
   mkdir -p "daten/{ordner}"
   cp "{anhang}" "daten/{ziel}"
   git -C daten add --sparse -- "{ziel}"
   git -C daten -c user.name="Lernhelfer" -c user.email="lernhelfer@example.invalid" commit -q -m "Lernhelfer: {ziele} hochgeladen"
   git -C daten push origin HEAD
   ```

   `push negotiation failed` ist harmlos, es zählt der Exit-Code. Wird der Push
   abgelehnt, z.B. weil ein anderer Chat hochgeladen hat, lösch `arbeit:daten/` und
   wiederhol alles ab dem Klonen einmal.
5. **Prüfen:** `git ls-remote {url}.git HEAD` und `git -C daten rev-parse HEAD` geben
   dieselbe ID aus. Lösch danach immer `arbeit:daten/`.

   Scheitert es endgültig, nenn den Grund und die Pfade, unter denen der Nutzer die
   Dateien auf `{url}` selbst hochladen kann.
6. **Abschluss:** Nenn die hochgeladenen Dateien. Gibt es ihr Fach noch nicht, nenn
   „/lernhelfer:verwalten Leg das Fach {name} an“, danach gehören sie von selbst
   dazu. Nach einem Modulhandbuch ohne Fächer nenn „/lernhelfer:verwalten Leg die
   Fächer aus dem Modulhandbuch an“. Sonst schließ mit:

   ````text
   Du kannst sofort mit ihnen lernen. Ich empfehle, sie trotzdem zu indizieren, dann finde ich Aufgaben und eingescannte Seiten zuverlässiger. Kopiere das in einen neuen Chat mit dem Modell Haiku:

   ```
   /lernhelfer:verwalten Indiziere {dateien}
   ```
   ````
