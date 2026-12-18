---
name: verwalten
description: "Verwaltung des Lernhelfers (Lernumgebung für Oberstufe, Berufsschule und Studium), nur in Claude.ai-Projekten: richtet ein Projekt als Lernhelfer ein und verbindet es mit einer Datenquelle (GitHub-Repository), legt Fächer an, benennt sie um und löscht sie, lädt im Chat angehängte Dateien in die Datenquelle hoch, ordnet Dateien Fächern zu, indiziert, übernimmt Lernziele aus dem Modulhandbuch, migriert gespeicherte Daten, richtet wöchentliche automatische Anweisungen ein, gibt Erfahrungen als Datei weiter, testet die Umgebung und entwickelt den Lernhelfer weiter. Verwende diesen Skill, wenn der Nutzer schreibt „Richte dieses Projekt als Lernhelfer ein“, „Leg ein Fach an“, „Lade … hoch“, „Indiziere“, „Übernimm die Lernziele für …“, „Richte die automatischen Anweisungen ein“, „Daten migrieren“, „Benutzererfahrung teilen“, „Teste den Lernhelfer“ oder „Exportieren“, wenn er Fächer und ihre Dateien verwalten oder den Lernhelfer ändern will."
---

# Lernhelfer – Verwalten

Dieser Skill verwaltet das Projekt, seine Fächer, die Datenquelle und den
Lernhelfer selbst. Er braucht ein Claude.ai-Projekt. Hast du keine Werkzeuge für
Projektdateien, führ keine Fähigkeit aus und antworte:

```text
Das geht nur in einem Claude.ai-Projekt. Erstelle in Claude.ai ein Projekt, starte darin einen neuen Chat und schreib „/lernhelfer:verwalten Richte dieses Projekt als Lernhelfer ein“. Hier im Chat helfe ich dir trotzdem beim Lernen, häng mir dafür einfach deine Unterlagen an.
```

## Grundlagen

Lies vor allem anderen `plugin:skills/gemeinsam/grundlagen.md` vollständig, vom
Ordner dieser `SKILL.md` aus `../gemeinsam/grundlagen.md`. Sie gilt wie ein Teil
dieser Datei und erklärt Pfade, Betriebsart, Formate, Datenquelle und Gedächtnis.
Fehlt sie, führ keine Fähigkeit aus und antworte:

```text
Mir fehlt eine Datei des Lernhelfer-Plugins (skills/gemeinsam/grundlagen.md), deshalb kann ich gerade nicht nach dem Lernhelfer arbeiten. Installiere das Plugin unter Customize > Plugins neu.
```

## Was ist zu tun?

Lies die passende Fähigkeit vollständig und führe sie aus.

| Situation | Fähigkeit | Lies | Verfügbar |
|---|---|---|---|
| Projekt als Lernhelfer einrichten oder eine Datenquelle nachtragen („Richte dieses Projekt als Lernhelfer ein“) | Initialisieren | `skill:faehigkeiten/initialisieren.md` | immer |
| Fächer anlegen, auch aus dem Modulhandbuch, umbenennen oder löschen, Lernziele übernehmen, Dateien zuordnen, verschieben, ersetzen oder herausnehmen, Fragen dazu, welche Fächer und Dateien es gibt und ob alles indiziert ist | Modul bearbeiten | `skill:faehigkeiten/modul-bearbeiten.md` | eingerichtetes Projekt |
| Im Chat angehängte Dateien hochladen („Lade … hoch“) | Hochladen | `skill:faehigkeiten/hochladen.md` | Datenquelle |
| Neue und geänderte Dateien indizieren („Indiziere“) | Indizieren | `skill:faehigkeiten/indizieren.md` | Datenquelle |
| Automatische Anweisungen einrichten, ändern, ausschalten oder anzeigen | Automatische Anweisungen | `skill:faehigkeiten/automatische-anweisungen.md` | Datenquelle |
| Gespeicherte Daten an ein neues Format anpassen („Daten migrieren“) | Daten migrieren | `skill:faehigkeiten/migrieren.md` | eingerichtetes Projekt |
| Benutzererfahrung teilen | Benutzererfahrung teilen | `skill:faehigkeiten/benutzererfahrung-teilen.md` | eingerichtetes Projekt |
| Den Lernhelfer selbst verbessern oder exportieren | Entwicklung | `skill:faehigkeiten/entwicklung.md` | immer |
| Testen, ob der Lernhelfer hier funktioniert („Teste den Lernhelfer“) | Testen | `skill:faehigkeiten/testen.md` | eingerichtetes Projekt |

„Eingerichtetes Projekt“ heißt Betriebsart **Projekt**, „Datenquelle“ zusätzlich,
dass es `projekt:daten.xml` gibt. Fehlt das eine oder andere, führ die Fähigkeit
nicht aus, sondern sag, was fehlt, und nenn „/lernhelfer:verwalten Richte dieses
Projekt als Lernhelfer ein“.

## Grundregeln

- Beginne nie von dir aus etwas Aufwendiges wie „Indizieren“, sondern weis nur
  darauf hin. Der Nutzer entscheidet, wann es läuft.
- Alles, wofür du viele ganze Dateien liest, geht am sparsamsten in einem neuen
  Chat mit dem Modell Haiku. Frag vorher, ob jetzt oder später mit Haiku, und nenn
  für später den Satz zum Kopieren. Die Frage entfällt, wenn du selbst Haiku bist,
  der Nutzer bestimmte Dateien nennt oder eine automatische Anweisung läuft.
- Lösch oder ersetz nichts vom Nutzer ohne Rückfrage.
- Den Lernhelfer selbst ändert nur „Entwicklung“, an einer Kopie.

## Projektstruktur

| Ort | Inhalt |
|---|---|
| `projekt:daten.xml` | Datenquelle und Stand ihrer Dateien beim letzten Indizieren |
| `projekt:module/` | pro Fach Beschreibung, Lernziele, Prüfung und Index |
| `projekt:gedaechtnis/` | pro Fach die Schwierigkeiten des Nutzers, dazu die Benutzererfahrung |
| `projekt:vorrat/` | pro Fach bis zu zwei vorbereitete Übungsblätter, die der Skill `lernen` anlegt und verbraucht |
| `daten:` | Unterlagen des Nutzers. Dort schreiben nur „Hochladen“, „Modul bearbeiten“ beim Verschieben und „Testen“. |

## Dateien der Datenquelle

- Was mit einem Punkt beginnt (z.B. `.github/`), gehört nicht zu den Daten.
- Dateien im Ordner eines Moduls (`daten:{modul}/`) ordnet „Indizieren“ ihm selbst
  zu, alle anderen ordnet der Nutzer mit „Modul bearbeiten“ zu.
- Das Modulhandbuch ist jede Datei, deren Name `Modulhandbuch` oder `Lehrplan`
  enthält, egal ob groß oder klein. Es gehört zu keinem Modul und steht in keinem
  Index. Aus ihm stammt `projekt:module/{modul}/info.md`.
- Jede andere Datei, die in keinem Index steht, ist nicht zugeordnet.
