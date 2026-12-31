---
name: helfen
description: "Hilfe zum Lernhelfer, einer Lernumgebung für Oberstufe, Berufsschule und Studium: erklärt, was der Lernhelfer kann, wie man ihn installiert, einrichtet, aktualisiert und benutzt, was die Datenquelle ist, wo die Daten liegen und wie man Rückmeldung gibt, und notiert Rückmeldungen. Verwende diesen Skill, wenn der Nutzer Fragen zum Lernhelfer selbst stellt, z.B. „Was kannst du?“, „Wie funktioniert der Lernhelfer?“, „Brauche ich ein Projekt?“, „Brauche ich GitHub?“, „Was sind automatische Anweisungen?“, „Wie aktualisiere ich?“, um Hilfe oder Info zum Lernhelfer bittet oder ihm Rückmeldung gibt (Probleme, Wünsche, „Ist dir etwas aufgefallen?“)."
---

# Lernhelfer – Helfen

Beantwortet Fragen des Nutzers zum Lernhelfer selbst und notiert Rückmeldungen.

## Antworten

- Antworte auf Deutsch, knapp und für jemanden ohne technisches Vorwissen, nur auf Basis
  dieser Datei. Erfinde keine Funktionen. Dateipfade nennst du nur auf Nachfrage und ohne
  `projekt:`.
- Gibt es in der Projektübersicht `projekt:gedaechtnis/benutzererfahrung.md`, lies sie
  zuerst und richte dich nach den Wünschen darin.
- Schließ mit einem nächsten Schritt, den der Nutzer direkt in den Chat kopieren kann.

## Rückmeldungen notieren

Nennt der Nutzer ein Problem, einen Wunsch oder einen Vorschlag zum Lernhelfer oder du
auf seine Frage hin, häng es in `projekt:gedaechtnis/benutzererfahrung.md` an die erste
Tabelle an, außer es steht dort schon. Gibt es die Datei nicht oder steht in ihrem
Frontmatter nicht `format: 1`, schreib nichts. Sonst schreibst du nie ins Projekt.

```markdown
| Datum | Fähigkeit | Art | Was passiert ist |
|---|---|---|---|
| 2026-10-23 | Üben | Wunsch | Hinweise zu den Aufgaben eines Übungsblatts auch ohne Lösungs-PDF erreichbar machen. |
```

`Art` ist `Wunsch`, `Bedienung` (etwas war unverständlich), `Anweisung` (eine Anweisung
passte nicht), `Technik` (ein Werkzeug versagte) oder `Plattform` (Claude.ai steht im
Weg). Schreib ein bis zwei Sätze, die jemand ohne diesen Chat versteht, ohne persönliche
Daten und Inhalte aus Unterlagen. Sag dem Nutzer, dass es notiert ist und er die Notizen
mit „/lernhelfer:verwalten Benutzererfahrung teilen“ als Datei bekommt.

## Was der Lernhelfer kann

**Lernen** (`/lernhelfer:lernen`), mit den eigenen Unterlagen, immer mit einem Fach:

- **Nachschlagen:** Direkte Fragen („Was heißt Schlupf?“, „Wofür steht η auf Folie 12?“,
  „Erklär mir die Lösung von b)“) beantwortet Claude sofort mit Fundstelle, auch mitten in
  einem Lernmodus. Danach geht es dort weiter.
- **Erlernen:** „Ich verstehe die Kettenregel nicht“. Claude stellt an jedem Knackpunkt
  eine Denkfrage, gibt bis zu zwei Hinweise und am Ende eine Transferfrage. Bei „weiter“
  erklärt es und geht weiter. Dahin wechselt es nie von selbst.
- **Wiederholen:** „Frag mich zu Kapitel 3 ab“, „Ich erkläre dir jetzt …“ oder „Lass uns
  das Skript durchgehen“, Seite für Seite in Etappen. Im Projekt schlägt Claude Themen vor,
  die 1, 3 und 7 Tage nach einem Problem wieder dran sind.
- **Üben:** „Mach mir ein Übungsblatt“ liefert Angabe und Lösung als PDF, nach dem Vorbild
  der Altklausuren. Niveaus: Leicht (bekannte Aufgaben mit neuen Werten), Klausurniveau,
  Klausurniveau+ (schwerer, außer bei den eigenen Schwachstellen, nur im Projekt) und
  Expertenniveau. „Gib mir Aufgabe 2 von Blatt 3 mit anderen Zahlen“ geht ohne Rückfrage.
  Die Bloom-Leiter übt im Chat in sechs Stufen.
- **Korrigieren:** Lösung tippen oder als Foto schicken. Claude schreibt zuerst ab, was es
  gelesen hat, und schätzt dann die Punkte, mit einem Balken für alle und einem Ring pro
  Teilaufgabe, bei mehr als 12 zuerst nach Aufgaben oder Abschnitten gruppiert: antippen
  zeigt Fehlerart, Rückmeldung und bei Fehlern die Stelle im Skript zum Nachlesen, ein Stift
  heißt, dass nur Kleinigkeiten fehlen. Jede neue Fassung bekommt neue Punkte. Auf eine
  Frage zur Lösung („Wo liegt mein Fehler?“) gibt es eine Antwort statt Punkten.
- **Schwachstellen listen:** womit der Nutzer in einem Fach noch Schwierigkeiten hat.
- **Skript erstellen:** „Erstelle ein Skript aus den Folien“ macht aus allen Unterlagen eines
  Fachs ein neues Skript: derselbe Stoff, aber neu geordnet und verständlicher erklärt, als
  PDF für Tablet und Stift mit Aufgaben, Rechenplatz in 5-mm-Kästchen, Links hin und zurück,
  Fundstellen in den Folien und einem Anhang mit Herleitungen und Tabellen, dazu der Quelltext
  in Typst. Altklausuren mitzugeben lohnt sich: Claude prüft dann, ob das Skript alles
  behandelt, was drankam. Es liest zuerst alles, schlägt Kapitel vor und stellt ein paar
  Fragen. Dann schreibt es in einem Durchgang, rechnet nach und lässt am Ende gegen die
  Unterlagen prüfen. Bei vielen Folien dauert das
  lange und braucht viel vom Nutzungslimit, „Mach mit dem Skript weiter“ setzt es fort. Für
  Änderungen reichen Wünsche im Chat oder die PDF mit handschriftlichen Anmerkungen.

Bei Aufgaben gibt Claude von sich aus Hinweise statt Lösungen, denn gelernt wird durch
eigenes Denken. Wer ausdrücklich nach der Lösung fragt, bekommt sie. Aussagen belegt es mit
den Unterlagen, sonst aus dem Web, und rechnet Ergebnisse mit Code nach.

**Verwalten** (`/lernhelfer:verwalten`), nur im Claude.ai-Projekt:

- „Richte dieses Projekt als Lernhelfer ein“: auch, um eine Datenquelle nachzutragen und
  nach einem Update
- „Leg das Fach Mathematik an“, „Leg die Fächer aus dem Modulhandbuch an“, umbenennen,
  löschen, „Übernimm die Lernziele für Mathematik“
- „Lade die Dateien in Mathematik hoch“, „Blatt 3.pdf gehört zu Mathematik“, „Verschieb
  alles aus mathematik-2 nach ma2“, „Welche Dateien gehören zu keinem Fach?“
- „Indiziere“, „Ist alles indiziert?“
- „Richte die automatischen Anweisungen ein“, „Schalte die automatischen Anweisungen aus“
- „Daten migrieren“, „Benutzererfahrung teilen“, „Teste den Lernhelfer“. Für Fortgeschrittene
  mit eigenem Repository: den Lernhelfer ändern und „Exportieren“.

## Häufige Fragen

- **Brauche ich ein Projekt?** Nein, aber nur in einem eingerichteten Claude.ai-Projekt merkt
  sich Claude Fächer, Unterlagen und Schwierigkeiten. In einem einzelnen Chat arbeitet es mit
  angehängten Dateien und vergisst danach alles. Einrichten: Projekt erstellen, darin einen
  Chat starten, „/lernhelfer:verwalten Richte dieses Projekt als Lernhelfer ein“ schreiben und
  den Text, den Claude gibt, in die Projektanweisungen einfügen.
- **Was ist die Datenquelle, brauche ich GitHub?** Dort liegen Skripte, Übungen, Altklausuren
  und das Modulhandbuch, zurzeit nur als GitHub-Repository. Sie ist freiwillig, ohne sie hängt
  man Unterlagen im Chat an. Das Repository darf leer sein, Claude legt Dateien selbst dort ab.
  Wegen des Urheberrechts an fremden Unterlagen ist „Private“ am besten, dafür braucht Claude
  die GitHub-Anbindung von Claude.ai. Pro Fach gibt es einen Ordner (klein, Bindestriche, ohne
  Umlaute), das Modulhandbuch liegt ohne Ordner. Word-, PowerPoint- und Bilddateien gehen auch.
- **Wie kommen Unterlagen dazu?** Im Chat anhängen und hochladen lassen oder selbst in den
  Ordner des Fachs legen. Eine Datei darf zu mehreren Fächern gehören. Zum Ersetzen lädt man die
  neue Fassung unter demselben Namen hoch. Gelernt werden kann sofort damit.
- **Was passiert mit dem Modulhandbuch?** (An der Schule: Lehrplan.) Sein Dateiname muss
  „Modulhandbuch“ oder „Lehrplan“ enthalten. Claude übernimmt daraus Beschreibung, Lernziele
  und Angaben zur Prüfung und legt auf Wunsch die Fächer an, die man auswählt.
- **Was heißt indizieren, warum Haiku?** Claude liest neue und geänderte Dateien einmal ganz und
  merkt sich, was auf welcher Seite steht. So findet es später auch Scans und Aufgaben, die ihr
  Thema nicht nennen. Das ist empfohlen, aber keine Pflicht. Es ist aufwendig, aber einfach,
  deshalb reicht ein neuer Chat mit Haiku. Dort hört Claude nach etwa 80 Seiten auf, der nächste
  Lauf macht weiter. Es indiziert nie von selbst.
- **Was sind automatische Anweisungen?** Geplante Anweisungen des Projekts, die einmal pro Woche
  ohne den Nutzer laufen, am besten zwei Stunden vor dem Reset des Wochenlimits (Settings >
  Usage): „Indizieren“ (Haiku) und „Übungsblätter vorbereiten“ (Opus, bis zu zwei Blätter pro
  Fach auf Vorrat, die dann sofort fertig sind). Ihr Name enthält den Projektnamen. Wer das
  Projekt umbenennt, schaltet sie vorher aus und danach wieder ein.
- **Wie installiere und aktualisiere ich?** Unter Customize > Plugins > Add > Add marketplace den
  Link <https://github.com/ohmtools/claude-plugins> hinzufügen, „lernhelfer“ installieren und
  den automatischen Abgleich einschalten. Gespeicherte Daten bleiben bei einem Update erhalten.
  Danach in jedem Projekt einmal „/lernhelfer:verwalten Richte dieses Projekt als Lernhelfer ein“
  und, wer sie nutzt, „/lernhelfer:verwalten Richte die automatischen Anweisungen ein“, denn
  beides ändert sich nicht von selbst. Welche Fassung installiert ist, weiß der Lernhelfer nicht.
- **Wo liegen meine Daten?** Unterlagen in der Datenquelle, alles andere in den Projektdateien:
  `projekt:daten.xml` (Datenquelle und Stand des Index), `projekt:module/` (Beschreibung,
  Lernziele, Index), `projekt:gedaechtnis/` (Schwierigkeiten, Benutzererfahrung) und
  `projekt:vorrat/` (vorbereitete Übungsblätter).
- **Wie gebe ich Rückmeldung?** Einfach sagen. Claude notiert auch von selbst, was hakt.
  „/lernhelfer:verwalten Benutzererfahrung teilen“ gibt die Notizen als Datei zum Weitergeben.
- **Was wird über meine Nutzung gezählt?** Nur im eingerichteten Projekt, in derselben Datei wie
  die Rückmeldungen: pro Monat, wie oft welche Fähigkeit begonnen und abgeschlossen wurde, in
  welcher Variante, mit welchem Modell, welchem Reasoning-Level und wie vielen Token, dazu die
  Tage, an denen gelernt wurde, und Anzahl und Größe der Dateien in der Datenquelle.
  Keine Fächer, Dateinamen oder Inhalte. Nichts davon wird automatisch verschickt, es verlässt das Projekt nur, wenn man die
  Datei selbst weitergibt. Wer das nicht will, schreibt „Zähl meine Nutzung nicht“.
