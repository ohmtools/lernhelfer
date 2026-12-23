<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/banner-dark.png">
  <img src="assets/banner-light.png" alt="Lernhelfer: Lernen mit Claude und deinen eigenen Unterlagen">
</picture>

# Lernhelfer

Plugin für Claude.ai, das Claude zur Lernumgebung für Oberstufe, Berufsschule
und Studium macht, mit deinen eigenen Skripten, Übungen und Altklausuren:

- **Erklären:** direkte Fragen sofort beantworten, bei schwierigen Themen mit
  Denkfragen an den Knackpunkten
- **Üben:** Übungsblätter als PDF, vom bekannten Aufgabentyp bis über
  Klausurniveau
- **Korrigieren:** Foto der Lösung schicken, Punkte und Fehlerart pro
  Teilaufgabe bekommen
- **Wiederholen:** abfragen lassen oder selbst erklären
- **Skript erstellen:** den Stoff der Folien neu ordnen und verständlicher erklären, mit
  Aufgaben, als PDF für Tablet und Stift

## Einrichten

1. Öffne in Claude.ai Customize > Plugins, füge über Add > Add marketplace den
   Link `https://github.com/ohmtools/claude-plugins` hinzu und installiere
   „lernhelfer“.
2. Erstelle in Claude.ai ein Projekt, starte darin einen Chat und sende
   `/lernhelfer:verwalten Richte dieses Projekt als Lernhelfer ein`.
3. Claude fragt nach deiner Datenquelle (freiwillig: ein GitHub-Repository für
   deine Unterlagen, gern noch leer) und gibt dir einen Text für die
   Projektanweisungen.

Ohne Projekt hilft der Lernhelfer auch, merkt sich dann aber nichts. Fragen
beantwortet er selbst, z.B. `/lernhelfer:helfen Was kannst du?`.

## Aufbau

```text
lernhelfer/                    das Plugin
lernhelfer/skills/lernen/      Lernen mit dem Nutzer
lernhelfer/skills/verwalten/   Projekt, Fächer, Datenquelle, Entwicklung
lernhelfer/skills/helfen/      Antworten auf Fragen zum Lernhelfer
archiv/                        frühere, längere Fassung der Anweisungen
assets/                        Banner und Vorschaubild
CLAUDE.md, DESIGN.md           Hinweise für die Entwicklung
```

> Dieses Projekt ist größtenteils mit KI entstanden, mit
> [Claude Code](https://claude.com/claude-code).

## Lizenz

BSD-3-Clause, siehe [LICENSE](LICENSE).
