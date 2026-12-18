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
3. **Anlegen:** Merk dir die IDs der vorhandenen Anweisungen dieses Projekts. Leg
   dann alle neu an, in der Reihenfolge der Dateinamen, die erste zur gewählten Zeit,
   jede weitere 30 Minuten später, in der Zeitzone `Europe/Berlin`, wenn der Nutzer
   keine andere nennt. Nimmt das Werkzeug beim Anlegen kein Modell an, setz es danach
   (z.B. `update_trigger`).
4. **Prüfen und alte löschen:** Prüf in der Liste, dass jede neue mit Zeit und Modell
   da ist, und lösch erst dann die alten anhand ihrer ID.
5. **Ergebnis:** Nenn jede Anweisung mit Tag, Uhrzeit und Modell und was sich nicht
   so einstellen ließ. Ändern und ausschalten geht mit „/lernhelfer:verwalten Schalte
   die automatischen Anweisungen aus“.

Geht das Anlegen hier nicht, lösch nichts und gib dem Nutzer pro Anweisung Name,
Zeit, Modell, Benachrichtigung und den Prompt in einem Codeblock, damit er sie auf
der Projektseite selbst anlegt und alte dort löscht.

## Ausschalten

Lösch alle Anweisungen dieses Projekts und prüf in der Liste, dass keine übrig ist.
Vorbereitete Übungsblätter bleiben. Ohne Werkzeug sag dem Nutzer, welche er auf der
Projektseite löschen muss.

## Anzeigen

Nenn die eingeschalteten Anweisungen dieses Projekts mit Zeit und Modell.
