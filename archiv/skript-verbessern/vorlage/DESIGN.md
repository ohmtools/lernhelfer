# lernhelfer-skript's look

Web pages that are read rather than worked in: one chapter per page,
original text plus what the Lernhelfer adds. These rules bind this project
only; they were once the section "Reading pages" of ohmtools/design and
moved here when that repository was cut down to what every project shares
(2026-12-13).

What every ohmtools project shares (the colour scheme, the app shell's
element groups, spacing, the logo) is in
[ohmtools/design](https://github.com/ohmtools/design): its `DESIGN.md`, and the shared components
at length in its `specs/app-shell.md`. "App shell", "Which group" and
"Motion" below refer to those files, "documents" to the worksheet's rules
([claude-plugins](https://github.com/ohmtools/claude-plugins/blob/main/DESIGN.md)). Type sizes,
surfaces and spacing of the shell around the content are zeiteisen's
([its DESIGN.md](https://github.com/ohmtools/zeiteisen/blob/main/DESIGN.md)).

## Shell

- The parts are the app shell's groups ("Which group"), so nothing shows up
  twice (user decision, 2026-10-25, as in faltung): "Mit Ergänzungen | Nur
  Original" is a view (tabs in the header, on phones in the bar at the
  bottom, never in the settings), "Inhalt" and "Auf dieser Seite" are
  panels, the settings an area.
- Header (56px, 48px on `short:` screens): the title of the script (16px
  semibold), an outline badge "Kapitel 2 / 3", then on the right the view's
  tabs "Mit Ergänzungen | Nur Original" (`TabsList`) and the icon buttons
  "Inhalt" (compact and narrow), "Auf dieser Seite" (compact and wide) and
  "Einstellungen" (settings last, an open panel's button filled `accent`).
  The questions page has no sections and so no "Auf dieser Seite" button.
- The three steps of the app shell (user decision, 2026-10-25: the canvas
  shows only wide and narrow):
  - Compact: one column, the header row as above with everything in it, no
    bottom bar. "Inhalt" (search and chapter list as on phones) and "Auf
    dieser Seite" are panels, a 380px sheet from the right; the page at most
    720px wide with 24px side padding. Below `md:` (768px) the chapter
    badge stays in the page's meta line, as on phones, so the title keeps
    room (at 568px the tabs and buttons leave it about 140px).
- Wide: three columns, each scrolling for itself.
  - Left, 280px, `border` line right: a search `Input` in a top section,
    then the chapter list as sidebar buttons (32px, 8px radius, active
    `accent` fill and medium): chapter numbers mono 12px muted, sections
    indented 24px without numbers, the questions page with a red "Ergänzung"
    badge at the right. A muted 12px group label "Kapitel" above.
  - Middle: the page, at most 720px wide with 56px side padding, left
    aligned.
  - Right, 280px: "Auf dieser Seite" (14px medium) over a list with a 1px
    `border` line on its left; the current entry `foreground` and medium with
    a 1px `foreground` line, the others muted; Ergänzungen indented with a
    6px `accent-red` dot; closable like an app's sidebar.
- Narrow: header with the title and the icon buttons "Inhalt" and
  "Einstellungen"; content; the bar at the bottom (`BottomBar`) with the
  view's tabs "Mit Ergänzungen | Nur Original" (`TabsList`, 40px, full
  width). "Inhalt" is a page of its own (back arrow): the search (16px
  input) with its hits and the chapter list (44px rows), its sections under
  the current chapter, so phones need no "Auf dieser Seite".
- Settings are the app's settings ("App shell"; user decision, 2026-10-25,
  instead of the canvas's 340px panel): the dialog on wide screens, the page
  of sections on compact screens and phones. One section, "Über dieses
  Skript" (a table: Original with the file name in mono, Umfang, Erstellt
  in mono; muted "Hell oder dunkel folgt dem Gerät."; an outline link
  button "Vorlage auf GitHub" with an external-link icon). The view is not
  a setting: it has its tabs.
  No language and no version: the page is German only and a document.

## Type

shadcn's typography, for the content only:

| Use | Wide | Narrow |
| --- | --- | --- |
| Chapter heading (h2), 1px `border` line below, 8px gap | 30/36px semibold, tracking -0.025em | 26/32px |
| Section heading (h3) | 24/32px semibold, tracking -0.025em | 20/28px |
| Body text | 16/28px | 16/26px |
| Lead (intro of a page) | 18/28px muted | 16/26px muted |
| Tables, questions' controls, Ergänzung headers | 14/20px | 14/20px |
| Meta lines, captions | 12/20px muted | 12/20px muted |

- Display formulas centred, the equation number right-aligned in mono 12px
  muted ("(2.1)").
- A page break of the original is a meta line "Seite 4 im Original" (number
  mono) followed by a 1px `border` line to the right edge.

## Original and Ergänzung

- Original text and original figures stay unmarked, word for word. A figure
  of the original keeps its look (a scan is inverted in dark mode) and gets
  the caption "**Abb. 2.2** …" (14px, number semibold `foreground`, text
  muted, units mono).
- **Every Ergänzung is a block in the text flow**, never beside it in a
  margin, 24px from the text around it:
  - Header row: the badge "Ergänzung" (`accent-red` fill,
    `accent-red-foreground`), the title in 14px semibold ("Variablen in
    Gleichung 2.1", "Woher die 63 % kommen", "Zur Abbildung 2.2"), at the
    right optionally an outline badge for the kind ("Interaktiv", "Grafik").
    Below it a 2px `accent-red` line, 8px under the text.
  - Content: tables 14/20px, prose 16/28px, a question 16/24px medium.
    "Antwort zeigen" is an outline button (32px).
  - End row, 16px under the content: a 2px `accent-red` line filling the
    width, then "Ende der Ergänzung" (12/20px muted) at the right, 12px
    from the line. Why: readers could not tell where an Ergänzung ended and
    the original went on (user decision, 2026-10-25). Red marks it as the
    Ergänzung's end, apart from a page break's grey line; the words make
    sure colour is not the only sign.
- An annotation of a single word: the word gets a 1.5px dotted `accent-red`
  underline and is a button; it opens a popover (`popover`, ring, shadow,
  8px radius, 280px) headed by the "Ergänzung" badge and "Anmerkung".
- "Nur Original" removes every Ergänzung and annotation; the page then shows
  the original alone.

## Questions page

- At the end of every chapter, one page "Wiederholungsfragen": above the
  heading a meta line with the "Ergänzung" badge and "Zu Kapitel 2 · Das
  RC-Glied", the lead "Antworte erst selbst, dann vergleiche."
- Each question: header row with the number (mono 14px semibold) and an
  outline badge for its kind ("Rechnen", "Erklären", "Auswahl"), the 2px
  `accent-red` line below, the question 16/24px medium.
- Rechnen: an `Input` (mono, 140px) with the unit, a primary button
  "Prüfen". Right: a check icon and "Richtig: 1000 Hz. …" in `foreground`.
  Wrong: the input border `destructive`, an x icon and "Noch nicht. …" in
  `destructive`.
- Erklären: a `Textarea` "Deine Antwort", an outline button "Antwort
  zeigen" / "Antwort verbergen", the answer below with a 2px `border` line on
  its left.
- Auswahl: radio rows split by `border` lines; after a choice an outline
  badge "richtig" with a check at the right answer, a badge "falsch" with an
  x (`destructive` text, `destructive` border at 30%) at a wrong choice, and
  that option's explanation muted below it; the general explanation after
  the list.
- At the end of every page: an outline button back (chevron left, the
  previous page's name) and a primary button forward (the next one's name,
  chevron right), after a 1px `border` line.

## Interactive parts and graphs

- Controls are the app's: `Slider`, `ToggleGroup` (outline) for a switch
  ("offen | geschlossen"), a parameter table "Parameter | Wert" with the
  sliders in it and the values in mono, the computed value (τ = RC) in the
  last row in semibold.
- Graphs on millimetre paper as in documents; the curve `chart-3` (light) /
  `chart-2` (dark) 2.5px, reference lines (63 %) `muted-foreground` dashed
  with a mono label at their end, a marked point as a dot in the curve's
  colour with a direct label (τ). No legend.
- Search hits: the section as a 12px muted line (with the red "Ergänzung"
  badge when the hit lies in one), then the sentence with the term bold and
  underlined.

## Motion

"Motion" above, applied to reading:

- The next page (forward, a later chapter) comes in from the right, the
  previous one from the left; pages of their own ("Inhalt" on phones, the
  settings) come in from the right and go back to it.
- "Mit Ergänzungen | Nur Original" fades the page in again, without moving
  it.
- "Auf dieser Seite" (wide) slides in from the right and out to the right;
  the page takes its new width at once. Panels on compact screens are
  sheets, the settings a page, both as in apps.
- What is revealed fades and zooms in a little: an answer, the verdicts and
  explanations of a choice, the feedback of "Prüfen", the sections under a
  chapter just opened in the chapter list.
- A section of the page shown scrolls into view smoothly; a section of
  another page is jumped to and held (see "Motion").
