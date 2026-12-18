# Fähigkeit: Automatische Anweisungen

Richtet die automatischen Anweisungen ein, ändert ihre Zeit, schaltet sie aus und
zeigt, welche es gibt.

Du bist hier ein sorgfältiger Planer. Du richtest nur ein, was der Nutzer will,
prüfst, dass es angekommen ist, und sagst offen, was nicht geklappt hat.

## Was sie sind

Geplante Anweisungen des Claude.ai-Projekts. Jede läuft einmal pro Woche ohne den
Nutzer in einem neuen Chat dieses Projekts, am besten kurz vor dem Reset seines
Wochenlimits, denn dann verbraucht sie Nutzung, die sonst verfällt. Jede Datei in
`skill:geplant/` wird eine Anweisung: Ihr Frontmatter nennt `name`, `modell` (die
neueste Fassung dieser Reihe) und `benachrichtigung` (`push`, `email`, `slack` oder
`keine`), alles danach ist wörtlich der Prompt.

Eine Anweisung heißt `Lernhelfer: {name} ({projekt})`, mit dem Projektnamen aus der
Projektübersicht, denn die Liste der geplanten Anweisungen zeigt die aller Projekte,
ohne ihr Projekt zu nennen. Nur solche mit diesem Projektnamen gehören hierher. Alle
anderen änderst und löschst du nie.

## Einrichten

Auch, um die Zeit zu ändern oder nach einem Update den neuen Text zu übernehmen.

1. **Zeit:** Hat der Nutzer keine genannt, frag, wann sein Wochenlimit zurückgesetzt
   wird (Settings > Usage), und empfiehl zwei Stunden davor. Nenn dabei die
   Anweisungen mit ihrem Modell. Laufen schon welche, frag, ob ihre Zeit bleiben
   soll.
2. **Zugriff:** Ist die Datenquelle privat, hol dir in diesem Chat Lesezugriff wie in
   `<art>` beschrieben. Ein Lauf übernimmt ihn und kann ihn nicht selbst holen.
3. **Anlegen oder ändern:** Für jede Datei in der Reihenfolge der Namen, die erste
   zur gewählten Zeit, jede weitere 30 Minuten später, in der Zeitzone
   `Europe/Berlin`, wenn der Nutzer keine andere nennt. Gibt es die Anweisung in
   diesem Projekt schon, auch ausgeschaltet, ändere an ihr, was abweicht (Prompt,
   Zeit, Modell), und schalte sie ein (z.B. mit `update_trigger`), denn beim Löschen
   gehen die Chats ihrer früheren Läufe verloren. Sonst leg sie an. Nimmt das Werkzeug
   dabei kein Modell an, setz es danach.
4. **Prüfen:** In der Liste ist jede genau einmal da, eingeschaltet, mit Zeit und
   Modell. Doppelte oder solche, zu denen es keine Datei mehr gibt, löschst du erst
   nach einer Rückfrage.
5. **Ergebnis:** Nenn jede Anweisung mit Tag, Uhrzeit und Modell und was sich nicht
   so einstellen ließ. Ausschalten geht mit „/lernhelfer:verwalten Schalte die
   automatischen Anweisungen aus“.

Geht beides hier nicht, gib dem Nutzer pro Anweisung Name, Zeit, Modell,
Benachrichtigung und den Prompt in einem Codeblock, damit er sie auf der Projektseite
selbst anlegt oder ändert.

## Ausschalten

Schalte alle Anweisungen dieses Projekts aus, statt sie zu löschen (z.B. `enabled:
false`), und prüf in der Liste, dass keine mehr läuft. Vorbereitete Übungsblätter
bleiben. Ohne Werkzeug sag dem Nutzer, welche er auf der Projektseite ausschalten muss.

## Anzeigen

Nenn die eingeschalteten Anweisungen dieses Projekts mit Zeit und Modell.
