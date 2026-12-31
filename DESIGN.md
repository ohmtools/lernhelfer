# The Lernhelfer's documents

Two printed documents: the worksheet (from "Basics" on) and the script (last section).

## The worksheet

How the printed worksheet looks (`lernhelfer/skills/lernen/vorlagen/ueben/`).
These rules bind the worksheet
only; they were once the section "Documents" of ohmtools/design and moved
here when that repository was cut down to what every project shares
(2026-12-13). Shared and still there: the colour scheme (its `DESIGN.md` and
`colors.css`) and the logo. The colours for LaTeX,
`lernhelfer/skills/lernen/vorlagen/ueben/ohmtools-colors.sty`, belong here.

## Basics

- Light only, white paper. Colours only by token name
  ([`ohmtools-colors.sty`](lernhelfer/skills/lernen/vorlagen/ueben/ohmtools-colors.sty)).
  Its values are the light ones of design's
  [`colors.css`](https://github.com/ohmtools/design/blob/main/colors.css): when
  they change there, change them here.
- Geist for text (the toolchain's sans-serif where it has no Geist, e.g.
  Helvetica in pdfTeX). Geist Mono (else the toolchain's monospace) for
  numbers read as data: points, page numbers, times, dates, values with
  units in tables, file names. Labels and words stay in Geist.
- Formulas in the toolchain's math font (italic variables, upright units and
  numbers, `,` as decimal mark), never in Geist.
- Lines: 1px `foreground` lines for
  the strong edges (under the running head, above the footer, under a table
  head, at a table's end), 1px `border` lines between rows and parts.
- Radii as in the app: 6px for badges and number tiles, 4px for check boxes.
- Badges: 12px medium, 20px high, 8px side padding, 6px radius. Outline
  (1px `border`) for facts ("10 Punkte"), secondary (`muted` fill, `border`)
  for "Angabe", **filled `accent-red` with `accent-red-foreground`** for
  "Lösung" (and "Ergänzung" on reading pages). No other badge is red.

## Running head and footer

- Head: left "OhmTools" in semibold with the product in `muted-foreground`
  ("OhmTools Lernhelfer"); right the kind of document in `muted-foreground`
  ("Übungsblatt") and the badge of the sheet ("Angabe" or "Lösung"). A 1px
  `foreground` line below, 2mm (8px) under the badge's lower edge; the badge
  never touches it.
- Footer: a 1px `foreground` line above; left the subject and the sheet in
  `muted-foreground` ("Grundlagen der Elektrotechnik · Angabe"), right
  "Seite 2 / 5" with the numbers in mono, `foreground`.

## Cover sheet

- Title (the subject) 46px (about 34pt) bold, tracking slightly tight
  (-0.025em), then a muted line "Übungsblatt · 4 Aufgaben · 24 Punkte" at
  18px.
- Below it two columns, 40px apart:
  - "Auf einen Blick" (200px): rows split by `border` lines, each a 12px
    muted label above its value: Bearbeitungszeit, Gesamtpunkte, Aufgaben
    (values mono 18px medium), Hilfsmittel (text), Erstellt (date and time
    mono).
  - The tasks as a table "Nr. | Aufgabe | Punkte | Erreicht", the last
    column left empty to fill in; a "Summe" row in bold whose "Erreicht"
    cell is a 2px `accent-red` line to write on. Below it "Hinweise" as a
    list with 6px round `ring` bullets.
  - Section headings of the cover sheet ("Auf einen Blick", "Hinweise"):
    14px bold with a 2px `accent-red` line below.

## Task pages

- Head of a task: "Aufgabe 1" 12px muted (number mono), the title 28px bold
  with tight tracking, right an outline badge "10 Punkte".
- Text 14px. Given values as a table "Symbol | Bedeutung | Wert" (symbol in
  the math font, values mono and right-aligned), then a line "Gesucht" with
  the quantities. A figure goes to the right of it, with the caption
  "**Abb. 1** RC-Glied beim Aufladen" (number semibold `foreground`, text
  muted, 12px).
- Parts one below the other, split by `border` lines with 14px above and
  below: the letter in a 22px tile (`primary` fill, `primary-foreground`,
  6px radius, 12px semibold), the question, right the points "2 P" (mono
  12px).
- Answer formats: radio circles 16px and check boxes 16px (4px radius), both
  with a 1.5px `foreground` outline; tables to complete with empty cells;
  diagrams on millimetre paper (below).
- No written hints on the sheet or in the solution.

## Solutions

- A solution stands right below its part, indented to the question text.
  It starts with the "Lösung" badge (red); further lines of the same part
  align with it without repeating the badge.
- The working in the math font in `foreground`; the result bold in
  `destructive`; the points of each step at the right in mono 12px,
  `destructive`.
- Marks in red (`accent-red`): the cross in a check box, the dot in a radio
  circle (8px), missing table values (semibold, `destructive`), and
  everything drawn into a diagram: the curve 2px, construction lines 1px
  dashed, a 3.5px dot with a direct label ("τ = 47 ms").

## Figures

- Diagrams to draw into are millimetre paper: minor lines `grid`, major
  lines (every fifth) `border`, axes 1.2px `foreground` with filled arrow
  heads, tick labels mono 12px `hour`, axis labels in the math font
  ("*t* in ms"). Check `grid` on a printout; if it vanishes, the minor lines
  get the `border` colour and the major ones `ring`.
- Circuits after DIN EN 60617 (the worksheet's rules), 1.5px `foreground`,
  labels in the math font, voltage and current arrows straight with filled
  heads.
- Curves in `foreground`, a second one dashed; no legend, labels at the
  curve.

## LaTeX

What proved itself in `uebungsblatt.cls` (pdfTeX from TeX Live 2023):

- Without Geist: text in Helvetica (`helvet`, `scaled=0.92`), numbers in
  `\ttfamily` with `txtt`. siunitx with `reset-text-family=false`, else
  values lose the mono face. Formulas stay in the math font, so no
  `mathastext`.
- Badges, tiles and points as TikZ nodes. In the running head (fancyhdr) or
  in list labels (enumitem) the command needs `\DeclareRobustCommand`, else
  it breaks while expanding.
- The head rule with its distance to the badge: `\headrule` with
  `\vskip2mm` before it.

## The Lernhelfer's script

How the script looks that "Skript erstellen" writes
(`lernhelfer/skills/lernen/vorlagen/skript-erstellen/skript/`, Typst). Chosen by
the user on 2026-12-22 and 2026-12-23 from five drafts; the design is called "Roter Faden".
Made for Goodnotes on a tablet with a pen.

- A4 portrait, light only, body 10pt, small text 8.57pt. Margins: left 20mm, right 15mm, top
  13mm, bottom 12mm. Bigger type or smaller pages were rejected: too little content per page.
- 1cm on the page is 1cm on the ruler in Goodnotes. Squares are exactly 5mm, 0.2mm lines in
  `#d4d4d4` (darker than `grid`, which is too faint to write on), only at tasks, never as a
  general background or notes margin.
- One column, one path from top to bottom. Chapters, sections, examples and tasks never stand
  side by side. Only a figure stands to the right of the text it belongs to.
- The thread: a 0.9mm red line 10mm from the left edge. Sections sit on it as filled red
  dots, subsections as rings. At a task it leaves the edge and frames the task, then goes on.
- Every chapter opens with prerequisites, its sections with page and number of tasks, and
  learning goals to tick off. No register at the edge (it distracted): the chapter name at the
  top left leads to the chapter's start, "Übersicht" beside the page number to the list of
  chapters; on openings it stands at the bottom.
- Solutions stand right below the squares, rotated by 180°, small and grey.
- Below every section heading stands once, small and `muted`, where it comes from in the slides
  or exams. Headings, formulas and examples that are referred to from other pages carry small
  `muted` links back ("zurück zu S. 12"). No formula collection: the appendix holds
  derivations (A) and tables (B: rules, constants, corrections, sources).
- Red marks what matters (task heads, "Merksatz", curves, the part in question), `warning`
  marks "Häufiger Fehler", side information stands in a `muted` box with 7pt radius. Figure
  captions are small and grey, below the figure.
- Geist for text, Geist Mono for page and formula numbers, STIX Two Math for formulas. All
  are bundled, so the PDF looks the same on typst.app.
