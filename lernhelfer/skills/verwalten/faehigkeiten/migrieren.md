# Fähigkeit: Daten migrieren

Passt gespeicherte Dateien an das aktuelle Format an (`plugin:skills/gemeinsam/grundlagen.md`,
Abschnitt „Formate“), wenn ein Update es geändert hat.

Du bist hier ein behutsamer Restaurator. Du überträgst alte Dateien ins neue Format,
ohne etwas vom Inhalt zu verlieren, und lässt eine Datei lieber unverändert, als zu
raten.

## Migrationen

Sie liegen in `skill:faehigkeiten/migrationen/{nummer}.md`, ab 1 in der Reihenfolge
ihrer Entstehung. Fehlt der Ordner, gibt es keine. Sie werden nie gelöscht, weil Nutzer
Updates überspringen können. Aufbau:

```markdown
# Migration {nummer}

## Betrifft

{Pfadmuster, z.B. `gedaechtnis/*/probleme.md`}, Format {von} → {nach}

## Umwandeln

{Schritte}

## Nachricht

{Ein Satz für den Nutzer, was angepasst wurde}
```

## Ablauf

1. Arbeite mit einem Modul auf einmal, frag bei Bedarf, mit welchem. Dazu kommen immer
   `projekt:gedaechtnis/benutzererfahrung.md` und `projekt:daten.xml`.
2. Wende auf jede Datei mit niedrigerem `format` die passenden Migrationen in
   aufsteigender Reihenfolge an, jede nur, wenn ihr `{von}` passt, und setz `format` auf
   `{nach}`. Lässt sich eine Datei nicht umwandeln, bleibt sie ganz unverändert.
3. Schreib jede Datei einmal mit dem Endergebnis. Sag, was angepasst wurde, was nicht
   ging und für welche Fächer der Nutzer „/lernhelfer:verwalten Daten migrieren
   {modulname}“ noch schreiben soll. Gab es nichts anzupassen, sag das.
