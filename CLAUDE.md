# Lernhelfer – Hinweise für Claude Code

Ein Plugin mit den Skills `lernen`, `verwalten` und `helfen`. Ihre
Anweisungen („Fähigkeiten“) schreibst du für eine **andere** Claude-Instanz in
Claude.ai (Browser und App). Sie kennt weder dieses Repository noch diese
Datei, nur das Plugin und die Projektdateien.

Das Plugin liegt in `lernhelfer/`, nur diesen Ordner stellt Claude.ai bereit.
Alles andere (diese Datei, `README.md`, `DESIGN.md`, `assets/`) liegt
deshalb außerhalb. Installiert wird es über den Marketplace
[ohmtools/claude-plugins](https://github.com/ohmtools/claude-plugins), dessen
`marketplace.json` per `git-subdir` auf `lernhelfer/` hier zeigt. Bis zum
2026-12-18 lag alles dort, der Verlauf davor steht auch hier.

Pfade gelten ab `lernhelfer/skills/`, Fähigkeiten stehen nur mit Dateinamen
(z.B. `ueben.md`). Lies vor einer Änderung `gemeinsam/grundlagen.md`,
`lernen/SKILL.md`, `verwalten/SKILL.md`, `entwicklung.md` und alle Dateien,
die die Änderung betrifft, vollständig.

| Thema | Datei |
|---|---|
| Gemeinsam für `lernen` und `verwalten`: Pfade, Betriebsart, Nachrichten, Abbruch, Formate, Module, Datenquelle, Gedächtnis, Nutzung zählen | `gemeinsam/grundlagen.md` |
| Token einer Fähigkeit messen, aus dem Transkript des Chats oder den Zahlen von `explain-usage`, dazu das Reasoning-Level | `gemeinsam/nutzung.py` |
| Lernen: Fähigkeiten und Wechsel, Modul, Dateiprüfung, PDF-Dateien, Probleme pflegen, Regeln der Lernmodi | `lernen/SKILL.md` |
| Nachschlagen, Lernmodi, Schwachstellen; Vorrat und Bloom-Leiter als Teile von Üben (`ueben-vorrat.md`, `ueben-bloom-leiter.md`) | `lernen/faehigkeiten/` |
| Übungsblatt-Vorlage (Klasse, Farben, `ANLEITUNG.md` mit Teilen `ANLEITUNG-*.md`, `build.sh`) | `lernen/vorlagen/ueben/` |
| Skript erstellen: Maßstab, Ablauf, Überarbeiten (`skript-erstellen.md`), Prüfen mit Auftrag für den Prüfagenten (`skript-erstellen-pruefen.md`) | `lernen/faehigkeiten/` |
| Skript-Vorlage in Typst („Roter Faden“) mit Anleitung in `README.md`, wird mit dem Skript ausgeliefert | `lernen/vorlagen/skript-erstellen/skript/` |
| Werkzeuge dazu (bauen, Seiten zeigen, Abbildungen ausschneiden, prüfen), nur für Claude | `lernen/vorlagen/skript-erstellen/werkzeug/` |
| Verwalten: Fähigkeiten, Projektstruktur, Dateien der Datenquelle | `verwalten/SKILL.md` |
| Einrichten, Fächer (auch aus dem Modulhandbuch), Hochladen, Indizieren, automatische Anweisungen, Migrationen, Testen | `verwalten/faehigkeiten/` |
| Konventionen für Fähigkeiten, Export | `entwicklung.md` |
| Prompts der automatischen Anweisungen | `verwalten/geplant/` |
| Text der Projektanweisungen | `verwalten/projektanweisung.md` |
| Fragen zum Lernhelfer | `helfen/SKILL.md` |
| Banner fürs README und Vorschaubild für GitHub, PNG und SVG, bewusst ohne Punktzahlen | `assets/` in der Wurzel |

## Regeln

- Die Konventionen in `entwicklung.md` gelten auch für dich. Neue gehören
  dorthin, nicht hierher, denn die Entwicklungsinstanz im Projekt kennt nur
  das Plugin.
- Das Aussehen der Übungsblatt-Vorlage steht in `DESIGN.md` hier (früher der
  Abschnitt „Documents“ von https://github.com/ohmtools/design) und wird
  hier entschieden. Aus dem Design-Repository kommen nur das Farbschema
  (`colors.css`, Farben nur über die Namen dort), keine Großbuchstaben, keine
  scharfen Ecken und das Logo. Lies beide vor jeder sichtbaren Änderung.
- Prüf nach jeder Änderung mit `claude plugin validate lernhelfer`. Gewollt sind die
  Warnung zur fehlenden `version` in `plugin.json` (Regel in `entwicklung.md`)
  und, falls er kommt, der Hinweis auf eine Installationszeile für Claude Code
  im README.
- Trag nach jedem Testlauf die Ergebnisse unter „Testläufe“ ein, pass die
  Fähigkeiten an und nimm bestätigte Tests aus `testen.md` heraus.
- Frag nach, bevor du größere Strukturentscheidungen triffst. Der Nutzer
  entscheidet über Aufbau und Abläufe. Kleine Korrekturen (Tippfehler,
  Konsistenz zwischen Dateien) darfst du direkt machen.
- Halte `README.md` kurz. Was Claude nach dem Setup erklären kann, gehört in
  die Fähigkeiten.
- Committe nicht ohne Freigabe des Nutzers.

### Doppelte Stellen

Seit der Kürzung vom 2026-12-18 steht fast jede Regel nur noch einmal. Diese
Stellen sind bewusst doppelt und müssen übereinstimmen:

- Repository-URL: `plugin.json`, `entwicklung.md`. URL des Marketplace:
  `README.md`, `projektanweisung.md`, `helfen/SKILL.md`.
- Beschreibung des Plugins: `plugin.json` und `marketplace.json` in
  ohmtools/claude-plugins. Lizenz: `LICENSE`, `plugin.json`, `README.md`.
- Fehlermeldung zu `grundlagen.md`: `lernen/SKILL.md`, `verwalten/SKILL.md`.
- Formatnummern: Tabelle „Formate“ und Vorlagen in `grundlagen.md`, Vorlage in
  `initialisieren.md`, dazu `helfen/SKILL.md`, das auch den Aufbau von
  `benutzererfahrung.md` selbst nennt, weil es die Grundlagen nicht liest.
- Arten der Rückmeldungen: `grundlagen.md` („Benutzererfahrung“), `helfen/SKILL.md`, das auch
  nennt, was gezählt wird.
- Arten im Index: `grundlagen.md` („Module“). Darauf verlassen sich
  `wiederholen.md` und `ueben.md`.
- Befehle für die Datenquelle: Vorlage `<art>` in `initialisieren.md`,
  `hochladen.md`, `modul-bearbeiten.md` („Dateien verschieben“). Nach einer
  Änderung wörtlich aus den Dateien gegen ein Repository über `file://` testen.
- Fehlerarten: `korrigieren.md` und
  `lernen/vorlagen/korrigieren/auswertung.html` (`ARTEN`, `NUR_HINWEIS`).
- Niveaus und Transferanteil: `ueben.md`, Prompt „Übungsblätter vorbereiten“,
  `helfen/SKILL.md`. Höchstens zwei Blätter im Vorrat: auch `ueben-vorrat.md` und
  `verwalten/SKILL.md`.
- Kopierbarer Satz zum Indizieren: `lernen/SKILL.md`, `hochladen.md`,
  `modul-bearbeiten.md`.
- Nummern der Schritte von `ueben.md` („Übungsblatt“) in `ueben-vorrat.md`, von
  `hochladen.md` in `modul-bearbeiten.md`.
- Worauf die Prompts in `verwalten/geplant/` verweisen: „Abbruch“ in
  `grundlagen.md`, „Vorrat“ in `ueben.md`, „Dateiprüfung“ in `lernen/SKILL.md`,
  Spalte `Historie`. Die Prompts liegen wörtlich in Claude.ai.
- Übungsblatt-Vorlage: Dateien und Übersetzen in den Köpfen von
  `uebungsblatt.cls`, `uebungsblatt.tex` und `beispiel.tex`, `ANLEITUNG.md`,
  `build.sh`, `ueben.md`, `ueben-vorrat.md`. Schriften in `uebungsblatt.cls` und
  `ANLEITUNG.md` (Kapitel 1). Die Teile der Anleitung nennt `ANLEITUNG.md`
  (Kapitel 12). `ohmtools-colors.sty` hat die hellen Werte aus `colors.css` in
  `ohmtools/design` und wird hier von Hand gepflegt.
- Skript-Vorlage: Farben in `lib.typ` und `ohmtools-colors.sty`. Maße
  des Satzspiegels in `lib.typ`, `pruefen.py` und `DESIGN.md`. `pruefen.py` erkennt
  Übungsseiten an „Üben“, den Anhang an „Anhang A“ und Abschnitte und Fundstellen an ihrer
  Schriftgröße, `abbildungen.py` die
  Abbildungen an `<rf-figure>`, beides aus `lib.typ`. Bausteine: `lib.typ`, `README.md`
  der Vorlage und `chapters/01-beispiel.typ`, das jeden zeigt.

## Stand

- „Entwicklung“ arbeitet mit `kopie:` =
  `arbeit:lernhelfer-entwicklung/lernhelfer/`, passend zum Ordner hier. Die
  übrigen Dateien des Repositorys liegen dort eine Ebene darüber.
- Was `lernen` und `verwalten` beide brauchen, steht nur in
  `gemeinsam/grundlagen.md` (kein Skill). `lernen` arbeitet mit genau einem
  Modul und schreibt nur `probleme.md`, `benutzererfahrung.md` und den
  Vorrat, `verwalten` schreibt überall, `helfen` hängt nur Rückmeldungen an
  `benutzererfahrung.md` an. Zu einer anderen Fähigkeit wechselt
  nur `lernen`, zum anderen Skill keiner, Verweise darauf stehen als
  „/lernhelfer:{skill} {satz}“.
- Alle Formate sind 1, es gibt keine Migration, und das Plugin wird noch
  nicht genutzt. Deshalb gibt es keine Regeln für ältere Dateien, und neue
  Felder kamen ohne neue Formatnummer dazu (`Ursache` in `probleme.md`,
  „Prüfung“ in `info.md`, die Art im Index, Nutzung, Nutzungstage und Speicher in
  `benutzererfahrung.md`).
- Die Datenquelle (freiwillig, zurzeit nur ein GitHub-Repository) gibt es,
  weil `project_read` von Uploads der Projektseite nur extrahierten Text
  liefert, ohne leere Seiten und ohne die PDF. Identifikation ist die
  Git-Objekt-ID aus `ls-tree` eines Klons ohne Dateiinhalte. Seit 2026-10-23
  ist der Klon ein sparse checkout ohne Treffer, damit git dort keine
  Änderungen zeigt (vorher standen alle Dateien als gelöscht im Index, und
  ein Hook forderte zum Committen auf). Ältere Projekte bekommen die neue
  `<art>` mit „Richte dieses Projekt als Lernhelfer ein“.
- Warum es den Index gibt (Messung am 2026-12-18 mit SDS, 2.306 Seiten, Token
  grob geschätzt): Der ganze Index hat etwa 150.000 Token, eine Suche darin
  etwa 1.300, eine Textsuche in allen PDFs etwa 340 und 20 Sekunden. Die
  Textsuche findet 72 % der Skriptseiten aus dem Index, aber nur 17 % der
  Seiten in Altklausuren, denn 39 % aller Seiten sind Scans oder Bilder. Das
  Skript (219 Seiten) ganz zu lesen kostet etwa 230.000 Token. Läufe brachen
  ab, weil sie ganze Indexe ausgaben und zu viel auf einmal lasen.
- Die Lernmodi stammen fachlich aus dem „AI Study Playbook“ des Nutzers.
  Claude in Claude.ai kennt es nicht, alles Nötige steht im Plugin.

### Entscheidungen des Nutzers

Nicht ohne Rückfrage ändern:

- Eigenes Repository für den Lernhelfer, `ohmtools/claude-plugins` ist nur noch
  der Marketplace (2026-12-18).
- „Hochladen“ schreibt über die GitHub-Anbindung von Claude.ai.
- Automatische Anweisungen: Der Prompt kommt wörtlich in Claude.ai, nach
  Updates neu einrichten. Vorhandene an Ort und Stelle ändern und zum Ausschalten
  nur deaktivieren, nie löschen, damit die Chats ihrer Läufe bleiben (2026-12-18,
  vorher umgekehrt). Den Projektnamen
  aus der Projektübersicht nehmen, nicht speichern. Ein Prompt ruft
  Fähigkeiten wie ein Nutzer auf und beschreibt keinen Ablauf.
- Übungsblatt: erst ein Entwurf in Markdown, dann `ANLEITUNG.md` und LaTeX,
  damit die Aufgaben nicht unter vielen Regeln leiden. Es richtet sich nach
  der typischen Klausur, Routineaufgaben fallen nie ganz weg. „Aufgabe mit
  neuen Werten“ ist das Niveau Leicht. Nennt die Anfrage bestimmte Aufgaben,
  gibt es ohne Rückfrage ein Blatt auf Leicht, auch mit nur einer.
- Übungsblatt-Vorlage: keine Nummer, jede Aufgabe auf einer eigenen,
  vertikal zentrierten Seite (am Tablet ohne Scrollen), ohne deutsche
  Trennmuster keine Silbentrennung, Schaltzeichen nach DIN EN 60617, aber
  Spule und Transformator als gefülltes Rechteck.
- Vorrat: höchstens zwei Blätter pro Modul auf Klausurniveau+ (2026-12-18,
  vorher unbegrenzt, 26 lagen ungenutzt), vor dem Speichern geprüft und danach
  nie wieder. Entsteht im Lauf kein übersetzter
  Quelltext, hört er ganz auf und speichert nichts.
- Korrigieren: erst eine wörtliche Abschrift einer angehängten Lösung, auch
  mit den Fehlern. Auch Fehler der Arbeitsweise (Flüchtigkeit, Zeitdruck)
  kommen in `probleme.md`. Zu Üben wechselt es nie. Die Bewertung zeigt pro
  Teilaufgabe einen Ring in der Reihenfolge der Aufgabe, auch für richtige, bei
  mehr als 12 zuerst Ringe für Aufgaben oder Klausurabschnitte, die sich zu den
  einzelnen aufklappen, grün nur bei voller Punktzahl, rot unter der Hälfte, sonst
  gelb, darüber die Gesamtpunktzahl als Balken mit Farbverlauf (rot bis 40 %, gelb
  bis 80 %, dann grün), die deshalb nicht noch einmal im Text steht (2026-12-27);
  beim Antippen stehen Fehlerart und Rückmeldung darunter, der gewählte Ring ist
  markiert und lässt sich nicht zuklappen. Oben rechts bleiben 104 × 48 px frei, dort legt
  die App ihre Knöpfe über die Anzeige (Screenshot vom 2026-12-27). Höchstens eine
  Fehlerart pro Ring, der Stift („nur Kleinigkeiten“) ist davon unabhängig.
  Bei Rechenfehlern steht der richtige Wert sofort da, bei Logikfehlern nur
  ein Hinweis. Stellt der Nutzer zu seiner Lösung ausdrücklich eine Frage,
  gibt es keine Punkte, sonst immer, auch für Unfertiges. Jede neue Fassung
  bekommt eine neue Punktzahl. Die Ursache schätzt Claude selbst ein,
  höchstens eine kurze Frage, wenn das nicht geht. Kein automatischer Wechsel
  zu Erlernen oder Wiederholen. Ablesen aus Diagrammen: Faustregel statt
  Toleranz. Fundstelle ist die Seite der Lösung, nicht der Aufgabe. Dazu bei
  jedem Fehler `Nachlesen:` mit Kapitel und Seite im Skript, die Musterlösung
  allein reicht nicht (2026-12-27). Bewusst
  ohne Regel: fehlerhafte oder unvollständige Musterlösungen, zweispaltige
  Lösungen, zwei Fassungen desselben Blatts (2026-12-18).
- Wiederholen speichert den Fortschritt im Skript nicht, sondern nennt einen
  Satz zum Weitermachen.
- `daten.xml` liegt in der Wurzel und heißt beim Zugriff `/daten.xml`. Ein
  Ordner bräuchte eine Migration.
- Fächer aus dem Modulhandbuch: nur die, die der Nutzer nennt (Namen oder
  z.B. ein Semester), nach einer Rückfrage mit der gefundenen Liste, weil ein
  Handbuch oft Dutzende Module enthält. Fehlt beim Anlegen eines Fachs das
  Modulhandbuch, erst die Frage nach dem Hochladen, dann die nach einer
  Beschreibung. „Indizieren“ und „Hochladen“ verweisen ohne Fächer auf den
  Satz, damit das Handbuch nicht an fehlenden Fächern hängt.
- Bewusst ohne Regel: Dateien, die ein Nutzer über die Projektseite hochlädt.
- Übungsblatt: Auf Klausurniveau Routine und Transfer wie in der Klausur,
  darüber mehr Transfer (Klausurniveau+ mindestens 20 %, Expertenniveau
  mindestens 40 % der Punkte). Keine geschriebenen Hinweise auf dem Blatt
  oder in der Lösung; Hinweise gibt Claude im Chat.
- Lange Dateien aufgeteilt: Vorrat und Bloom-Leiter als Teile von Üben,
  die Übungsblatt-Anleitung als Kern mit Teilen, alles nur bei Bedarf
  gelesen.
- `helfen` hängt Rückmeldungen an `benutzererfahrung.md` an, sonst schreibt
  es nichts.
- Hochladen in ein Fach, das es noch nicht gibt: in dessen künftigen
  Ordner, danach der Hinweis auf „Leg das Fach … an“. Hochladen legt kein
  Modul an.
- „Initialisieren“ ersetzt in einem bestehenden Projekt `<art>` und
  `<identifizieren>` in `daten.xml` durch die aktuelle Vorlage.
- Direkte Fragen und Aufforderungen („Was heißt …?“, „Erkläre XYZ“, „Sag mir,
  wie XYZ funktioniert“) beantwortet „Nachschlagen“ sofort, ohne Rückfragen
  und ohne Knöpfe am Ende, beliebig oft und auch, wenn die Antwort ein Schritt
  einer Aufgabe ist. Erlernen gibt es nur, wenn der Nutzer sagt, dass er etwas
  nicht versteht, nie von selbst. Der Kern bleibt der sokratische Tutor: an jedem
  Knackpunkt eine Denkfrage, so viele, wie das Thema hat, nie kleinschrittig.
  Erst fragen, dann erklären, vorher nur, was man zum Nachdenken braucht. Zwei
  Hinweise, dann auflösen, bei einem Denkfehler dort weiterfragen, am Ende eine
  Transferfrage. Bei „weiter“ geht es weiter (2026-12-18, ersetzt die Regel vom
  2026-11-09).
- Indizieren wird empfohlen, ist aber keine Voraussetzung zum Lernen
  (2026-12-18).
- Indizieren liest jede Seite, nie nur Überschriften. Das ist sein ganzer Sinn.
  Automatische Anweisungen lesen ohne Obergrenze (2026-12-18).
- Code wird immer mit dem echten Compiler geprüft (2026-12-18).
- Was aus einer PDF übernommen wird, wird immer mit dem Bild der Seite
  verglichen. Beim Indizieren reicht bei reinem Fließtext der Text (2026-12-18).
- Verstandene Themen verfallen 14 Tage nach dem letzten Datum in `Historie`,
  nicht verstandene nie (2026-12-18).
- Verworfen (2026-12-18): die automatischen Läufe mehrerer Projekte zeitlich
  verteilen, ein Quiz aus fremden Aufgaben, ein Blatt aus dem Vorrat nur
  ansehen.
- Kein Schlusssatz und keine Aufgabe am Ende einer Session (2026-12-18).
- Skript erstellen (2026-12-23), entstanden aus der Arbeit an einem Vorlesungsskript (387
  Folien, 118 Seiten, sieben Prüfrunden). Ersetzt „Skript verbessern“ (im Verlauf bis
  Commit `e52e14d` unter `archiv/`), dessen Ansatz der Nutzer nicht mochte: neu schreiben
  statt Original mit Ergänzungen, PDF statt Webseite, ein Durchgang statt Etappen.
  Festgelegt hat er:
  - Ziel ist, den Stoff verständlicher und übersichtlicher zu machen, nicht eine leicht
    abgewandelte Fassung in neuem Aussehen. Fest ist der Stoff: alles Behandelte
    wiederzufinden, wenig Unbehandeltes dazu. Frei sind Reihenfolge und Formulierung.
    Altklausuren entscheiden mit, was hineingehört (2026-12-31).
  - Fundstelle klein und grau einmal je Abschnitt, ausdrücklich auch, wenn es keine gibt
    (2026-12-31, vorher nur im Anhang).
  - Aufbau: Inhalt, Herleitungen, Tabellen (Rechenregeln, Konstanten, Korrekturen, Quellen).
    Kurze Herleitungen im Text, bei langen nur Weg und Ergebnis, der Rechenweg im Anhang.
    Keine Formelsammlung (2026-12-31).
  - Alle inhaltlichen Regeln stehen in der Fähigkeit selbst, nicht nur in der README der
    Vorlage, denn dort wurden sie übersehen (2026-12-31). Sie stammen aus 59 Anmerkungen am
    fertigen Skript. Die häufigsten: ein offenes „Warum?“, zu große Schritte, unklar, welche
    Spannung gemeint ist, Fachsprache ohne Erklärung, Bild ohne eindeutige Beschreibung.
  - Leser ohne Vorkenntnisse, bis zu einer Woche zwischen zwei Kapiteln (2026-12-31).
  - Vor dem Schreiben ein Überblick und Fragen.
  - Passiv oder „man“, kein „du“. Direkt, knapp, keine Einleitungen, keine unnötigen
    Analogien, kein Kitsch, den Leser nicht für dumm halten.
  - Name und Einheit aller Größen unter jeder Gleichung, Werte vereinheitlichen, zu jedem
    Bild eine Beschreibung mit Bedeutung, Nebensächliches in graue Felder.
  - Layout: siehe `DESIGN.md`, „The Lernhelfer's script“.
  - Die Fähigkeit hält sich an die Vorlage und beschreibt sie nicht. Bausteine und Aussehen
    stehen nur in deren `README.md`, und was sie von selbst einstellt (Seitengröße,
    Kästchen, Lösungen auf dem Kopf), erwähnt die Fähigkeit nicht.
  - Keine Verweise auf bestimmte Fächer oder andere Projekte.
  - Schaltzeichen nach der aktuellen Norm. Kritik erst prüfen, dann entscheiden.
- `benutzererfahrung.md` liest jeder Skill in jedem Chat, Wünsche darin gehen
  dem Ablauf vor (2026-12-18).
- Nutzung zählen (2026-12-23): in `benutzererfahrung.md`, damit sich zeigt, was sich lohnt,
  auch für eine mögliche Web App. Fähigkeiten, Token und Speicherbedarf hat der Nutzer
  verlangt. Den Speicherbedarf zählt der Lernhelfer selbst, denn niemand soll seine
  Datenquelle mitgeben müssen. Monatszähler statt Protokoll, weil jeder Chat die Datei liest,
  keine Fächer und Dateinamen, weil sie weitergegeben wird.
- Anweisungen kompakt halten: Was Claude selbst einschätzen kann, braucht keine
  Regel. Am 2026-12-18 wurden alle Anweisungen ohne Vorlagen von 267 auf 116
  KB gekürzt. Nachrichten stehen seitdem nur noch wörtlich da, wo es auf den
  Wortlaut ankommt. Wird eine Regel doch gebraucht, steht die lange Fassung im
  Verlauf (`git show a588ff8:archiv/lange-anweisungen.zip > lang.zip`). Den Ordner
  `archiv/` hat der Nutzer am 2026-12-23 entfernen lassen.

## Testläufe

Bisher vom 2026-10-10 bis 2026-10-23 im Browser und in der iPad-App, mit Haiku
5.5 und Opus 5.5, zuletzt „Testen“ und ein Lauf einer
Testanweisung. Was sie bestätigt haben, steht in den Fähigkeiten. Einzelheiten
und frühere Folgen stehen im Verlauf dieser Datei
(`git log -p -- CLAUDE.md`).

### Bestätigt

- Plugin: Claude.ai stellt den Ordner unter
  `/mnt/skills/plugin-files/lernhelfer/` bereit. `Skill` meldet „Base
  directory for this skill: …/skills/{skill}“, daraus ergeben sich `skill:` und
  `plugin:`. In einer geplanten Anweisung liegt es unter
  `/root/.claude/plugins/synced/…/lernhelfer/`, der Skill kommt dort über den
  Befehl im Prompt.
- Claude.ai installiert das Plugin über `git-subdir` aus diesem Repository
  (2026-12-18). Es muss SHA-1 nutzen: Mit SHA-256 las Claude.ai nur die letzten 40
  der 64 Zeichen einer Commit-ID und fand den Commit nicht.
- Verschobene Dateien an der Identifikation erkennen: in der Datenquelle des Nutzers
  63 von 63 eindeutig (2026-12-18). Mehrere Projekte können dieselbe nutzen.
- Werkzeuge: `git` 2.43, `python3` 3.13 mit NumPy und SciPy (SymPy mit
  `pip install sympy`), poppler 24.02, `pypdf`, `pdfplumber`, Node 22, npm 10,
  `zip`, `curl`, `gh`, Websuche, `gcc`, `g++` (mit Sanitizern), `clang`,
  `javac` (2026-12-18). PyMuPDF fehlt. pdfTeX aus TeX Live 2023
  ohne `texlive-fonts-extra` (kein Inter) und `texlive-lang-german`. Manche
  Werkzeuge sind nur nachladbar (`ToolSearch`).
- Projektdateien: Werkzeug `Projects` (`project_info` mit `name`, `docs` und
  `files`, `project_read`, `project_write` mit `content` oder `local_path` nur
  aus `/home/claude`, `project_delete`). Dateien ohne Ordner gehen nur mit
  Schrägstrich davor.
- Chat: Anhänge liegen byte-genau unter `/root/.claude/uploads/…`.
  `AskUserQuestion` nimmt 2 bis 4 Optionen, sonst `InputValidationError`, und
  der Nutzer sieht nichts. `SendUserFile` mit `display: render` zeigt HTML
  im Browser.
- GitHub: `add_repo` gibt git über den Proxy Zugriff, pro Chat. Klon ohne
  Dateiinhalte, `checkout` einer Datei und Push gehen. `api.github.com`,
  Archive über `github.com` und `git push --delete` liefern HTTP 403. Pushes
  melden manchmal `push negotiation failed`, enden aber mit Exit-Code 0.
- Geplante Anweisungen: `create_trigger` kennt weder Modell noch Projekt, das
  Modell setzt `update_trigger`. Ein Lauf ist ein neuer Chat im Projekt des
  anlegenden Chats, mit Plugin, Projektwerkzeugen, `pdflatex` und dessen
  GitHub-Zugriff, aber ohne `add_repo`. `list_triggers` zeigt die Anweisungen
  aller Projekte ohne ihr Projekt, `delete_trigger` löscht auch die Chats der
  Läufe. Startzeiten verschieben sich um einige Minuten.
- `Write` entfernt Leerzeichen am Zeilenende.
- Index: `project_read` gibt ihn ganz im Chat aus, auch mit über 1000 Zeilen
  (2026-12-27). Große Dateien sollen laut Werkzeug als lokale Datei kommen, ab wann,
  ist offen.
  `project_search` mit `n: 3` liefert rund 10 KB und fand in zwei Versuchen alle
  Zeilen des Stichworts. `edits` nimmt höchstens 100 Blöcke pro Aufruf (Bericht
  aus der Nutzung).
- Office-Dateien wandelt `soffice` um (`.docx` und `.ppt` geprüft, 2026-12-18).
- Doppelte Altklausuren in der Datenquelle (2026-12-18): Der Vergleich der Bilder
  erkannte vier von sechs Paaren. SS2010 und SoSe2010 sehen auf drei Seiten
  wirklich verschieden aus, SS2013_mL und SoSe2013_mL sind derselbe Scan, anders
  komprimiert (wird dann doppelt gelesen, harmlos). Der Text war bei drei gleichen
  Paaren verschieden.
- Lokal: Die Übungsblatt-Vorlage übersetzt das Beispiel ohne Overfull-Box
  (18 und 23 Seiten, `build.sh` etwa 20 s). Mit git über `file://` gehen
  Commit und Push aus dem Klon ohne Dateiinhalte, auch in ein leeres
  Repository nach `symbolic-ref`.

- Typst (2026-12-23): `pip install typst` liefert 0.15.2 ohne Kommandozeile, die Pakete zero
  0.7.1, cetz 0.5.3 und zap 0.6.0 lädt es selbst. Das Skript, aus dem die Vorlage
  stammt, baute damit ohne Warnung und mit denselben 118 Seitenumbrüchen, in etwa 25
  Sekunden. Ein kleines Probekapitel Mathematik ging auch.
- Prüfagenten (2026-12-23): Das Werkzeug `Agent` gibt es im Chat. Funde pro Runde (hoch,
  mittel, gering): 0/1/6, 0/2/10, 0/3/8, 0/0/3, 0/0/8, 0/0/7 und nach einer größeren
  Überarbeitung 0/3/16. Davor hatte der eigene Blick auf 131 Abbildungen etwa 50
  Korrekturen ergeben, sechs davon fachliche Fehler, und Kritiken ohne Kenntnis der Folien
  hatten Werte und Aussagen unnötig weit von ihnen entfernt.

- Rückverweise in Typst (2026-12-31): `query(ref.where(target: …))` und
  `query(link.where(dest: …))` finden alle Verweise auf eine Stelle. In einem Skript mit 125
  Seiten kamen so rund 700 interne Links ohne Warnung zusammen.
- Altklausuren als Maßstab (2026-12-31): Ein Skript, das alle Folien abdeckte, ließ in 18
  Klausuren ein Thema offen, das fast jedes Mal drankam, und eine Schaltung beruhte auf einer
  Mitschrift mit einem Fehler, den erst die Musterlösung zeigte.
- Prüfagent nach dieser Überarbeitung (2026-12-31): 30 Funde, 28 davon ganz berechtigt,
  darunter ein kurzgeschlossener Transistor in einem neuen Bild und fünf Lücken gegenüber den
  Klausuren, die beim eigenen Abgleich übersehen wurden.

- Nutzung zählen, nur in Claude Code in der Cloud (2026-12-23): Das Transkript unter
  `~/.claude/projects/*/{CLAUDE_CODE_SESSION_ID}.jsonl` enthält pro Antwort Modell und Token,
  eine Antwort steht in mehreren Zeilen mit derselben ID. `nutzung.py` rechnet mit
  nachgestellten Transkripten richtig, auch verschachtelt und mit Unteragenten. `ls-tree -l`
  liefert Größen im Klon ohne Dateiinhalte nur, indem es alle Dateien nachlädt (`file://`).

- Nutzung zählen in Claude.ai (2026-12-27): In zwei Chats gab es kein Transkript. Unter
  `~/.claude/projects/` lagen höchstens Kopien langer Befehlsausgaben, unter einer anderen
  ID als `CLAUDE_CODE_SESSION_ID`. Der eingebaute Skill `explain-usage` nennt die Token des
  ganzen Chats und bei jedem Aufruf die gewachsene Summe. `nutzung.py` zählt den Zuwachs seit
  der letzten Messung, bei verschachtelten Fähigkeiten also ungenau. Der Aufruf kostet eine
  zusätzliche Antwort. Ohne ihn stehen die Token weder im Kontext noch in
  Umgebungsvariablen oder Dateien. Eingebaute Skills darf der Lernhelfer nutzen, andere, die
  der Nutzer installieren müsste, nicht (Entscheidung des Nutzers).
  Das Reasoning-Level steht in `CLAUDE_EFFORT` und kommt in die Spalte `Modell`, damit das Format 1 bleibt.

### Ungeprüft

- Wie zuverlässig Claude die Nutzung zählt und wie lange „Speicher“ über GitHub dauert.

- „Skript erstellen“ als Ganzes: Vorlage, Werkzeuge und der Ablauf stammen aus einem echten
  Skript, die Anweisung selbst hat noch kein Chat benutzt (2026-12-23).
- Ob Claude.ai neue Commits hier von selbst abgleicht.
- Benutzererfahrung aus der Nutzung (bis 2026-11-09, nicht verifiziert):
  In einer automatischen Anweisung lehnte
  `project_write` `local_path` aus `arbeit:uebungsblatt/` ab („local_path
  must be inside the working directory“), weil das Arbeitsverzeichnis ein
  anderes war. Indizieren von 172 Dateien in einem Lauf schrieb nichts.
- Berichte von Claude aus der Nutzung (2026-10-23, nicht verifiziert):
  Anhänge lagen unter `/mnt/user-data/uploads/` ohne Kennung. Die Antwort
  von `add_repo` enthielt Anweisungen (Repository registrieren, `CLAUDE.md`
  laden, anderer Klonpfad). Ein Hook der Arbeitsumgebung verlangte, alle
  ungespeicherten Änderungen zu committen und zu pushen (vom Nutzer
  bestätigt). Ein Screenshot einer Darstellung ging in Claude.ai, mit
  unbekanntem Weg (`testen.md`, Test 2).
- Der neue Klon der Datenquelle (sparse checkout) über GitHub, nur lokal
  mit git 2.43 über `file://` geprüft (`testen.md`, Test 1).
- „Dateien verschieben“ über GitHub nach den neuen Befehlen, nur lokal mit git
  2.43 über `file://` geprüft (2026-12-18).
- Push großer Dateien (die Antwort von `add_repo` nennt HTTP 413). Zeigt sich
  beim ersten Hochladen eines echten Skripts.
- Push in ein Repository ganz ohne Commit nach `symbolic-ref` (nur lokal).
- Wie viel das Lesen großer Modulhandbücher kostet.
- Wöchentliche Läufe mit `CRON_TZ=Europe/Berlin`, Benachrichtigung per
  E-Mail und `checkout` einer Datei in einem Lauf.
- Warum zwei ältere geplante Anweisungen mit `ended_reason`
  `auto_disabled_install_removed` ausgeschaltet sind. Vermutung: Eine
  Neuinstallation des Plugins schaltet sie aus. Dann sollte `helfen/SKILL.md`
  das Neueinrichten auch dafür nennen.
- Ein Kamerafoto direkt aus der iPad- oder iPhone-App (HEIC?).
- Ob ein Abbruch am Nutzungslimit mitten in einem Aufruf zum Schreiben
  passieren kann.
- Ob Settings > Usage den Reset des Wochenlimits zeigt.
- `show_widget` aus einer Fähigkeit heraus (Ringe in „Korrigieren“,
  `testen.md`, Test 3). Die Vorlage `auswertung.html` ist lokal mit Chrome
  geprüft, hell, dunkel und in 364 px Breite, mit nachgestellten
  CSS-Variablen (2026-12-18).

### Nächster Testlauf

Die gekürzten Anweisungen hat noch kein echter Chat benutzt. Zu prüfen, zuerst im
Projekt mit Datenquelle:

1. „/lernhelfer:verwalten Teste den Lernhelfer“ in der App.
2. „Richte dieses Projekt als Lernhelfer ein“ und „Richte die automatischen
   Anweisungen ein“ in einem bestehenden Projekt (neue `<art>`, vorhandene
   Anweisungen geändert, keine doppelt), danach den ersten wöchentlichen Lauf.
3. „Ist alles indiziert?“, „Indiziere“ mit vielen Dateien, doppelten Altklausuren
   und einer `.docx`, „Lade … hoch“ mit einer schon vorhandenen Datei, „Verschieb
   …“.
4. „Was heißt Schlupf?“ allein und mitten in „Lass uns das Skript durchgehen“, „Ich
   verstehe den Spannungsteiler nicht“, „Frag mich zu Kapitel 3 ab“.
5. „Mach mir ein Übungsblatt“ auf allen Niveaus und aus dem Vorrat (Deckblatt ohne
   `??`, Routineanteil wie in der Altklausur, Fundstellen, keine Hinweise).
6. Foto einer fehlerhaften Lösung (Abschrift, Ringe, Seite der Lösung, `Nachlesen:` mit
   Kapitel und Seite bei jedem Fehler, Ursachen), auch eine ganze Klausur mit mehr als 12
   Teilaufgaben (Ringe gruppiert, aufklappbar),
   dann eine neue Fassung, dann „Wo liegt mein Fehler?“ (keine Punkte).
7. „Leg die Fächer aus dem Modulhandbuch an“ in einem Projekt ohne Fächer.
8. „Erstelle ein Skript aus den Folien“ mit einem kleinen Fach (Überblick und Fragen vor
   dem Schreiben, `stand.md`, abgelesene Kurven, Prüfrunde, Zip und PDF), dann „Mach mit dem
   Skript weiter“ in einem neuen Chat mit der Zip-Datei und eine PDF mit Anmerkungen aus
   Goodnotes.
