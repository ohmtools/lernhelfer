#import "@preview/zero:0.7.1": num, quan, set-num, set-unit, zi
#import "config.typ": animations-url, show-legends
#import "quantities.typ": quantities

#assert(
  sys.version >= version(0, 15, 0),
  message: "Diese Vorlage braucht Typst 0.15 oder neuer.",
)

#let colors = (
  ink: rgb("#0a0a0a"),
  red: rgb("#dc2626"),
  secondary: rgb("#525252"),
  muted: rgb("#6a6a6a"),
  border: rgb("#e5e5e5"),
  grid: rgb("#d4d4d4"),
  surface: rgb("#f5f5f5"),
  warning: rgb("#b45309"),
)

#let words = (
  overview: "Übersicht",
  chapter: "Kapitel",
  appendix: "Anhang",
  needs: "Voraussetzungen",
  goals: "Lernziele",
  formula: "Formel",
  formulas: "Formelsammlung",
  page: "Seite",
  task: "Aufgabe",
  tasks: "Aufgaben",
  solution: "Lösung",
  example: "Beispiel",
  remember: "Merksatz",
  pitfall: "Häufiger Fehler",
  animation: "Animation",
  unitless: "ohne Einheit",
  proof: "Beweis",
  practice: "Üben",
  check: "Selbsteinschätzung",
  check-options: ("sicher", "unsicher", "wiederholen"),
)

#let sizes = (small: 8.57pt, base: 10pt, large: 11.43pt)
#let sans-font = "Geist"
#let mono-font = "Geist Mono"
#let math-font = "STIX Two Math"

#let page-left = 20mm
#let page-right = 15mm
#let text-width = 210mm - page-left - page-right
#let thread-x = 10mm
#let thread-gap = page-left - thread-x
#let thread-width = 0.9mm
#let thread-stroke = colors.red + thread-width
#let corner = 5mm
#let square-size = 5mm

#let book-title = state("rf-title", none)
#let book-logo = state("rf-logo", none)
#let is-appendix = state("rf-appendix", false)
#let is-framed = state("rf-framed", false)
#let items = counter("rf-item")

#let per = math.class("binary", sym.slash)

#let small(body, fill: colors.secondary) = text(size: sizes.small, fill: fill, body)
#let data(body, ..args) = text(font: mono-font, ..args, body)

// ---- numbers ----

#let chapter-label(loc) = {
  let n = counter(heading).at(loc).first()
  if is-appendix.at(loc) { numbering("A", n) } else { str(n) }
}

#let item-number(loc) = chapter-label(loc) + "." + str(items.at(loc).first())

#let formula-number(loc) = (
  chapter-label(loc) + "." + str(counter(math.equation).at(loc).first())
)

#let chapters() = query(<rf-chapter>)

#let current-chapter() = {
  let started = chapters().filter(c => c.location().page() <= here().page())
  if started.len() > 0 { started.last() }
}

// ---- thread ----

#let cover = rect(width: 2.4mm, height: 297mm, fill: white, stroke: none)

#let node(kind: "ring", dy: 0pt) = {
  let radius = (ring: 1.85mm, section: 3.4mm, end: 4mm, stop: 1.85mm).at(kind)
  let hollow = kind in ("ring", "stop")
  if kind in ("end", "stop") {
    place(top + left, dx: -thread-gap - 1.2mm, dy: dy, cover)
  }
  place(
    top + left,
    dx: -thread-gap - radius,
    dy: dy - radius,
    circle(
      radius: radius,
      fill: if hollow { white } else { colors.red },
      stroke: if hollow { thread-stroke },
    ),
  )
}

#let bend-size = 0.5523 * corner

#let loop-frame(body) = {
  let turn-out = curve(
    stroke: thread-stroke,
    curve.cubic((0mm, bend-size), (corner - bend-size, corner), (corner, corner)),
  )
  let turn-back = curve(
    stroke: thread-stroke,
    curve.move((corner, 0mm)),
    curve.cubic((corner - bend-size, 0mm), (0mm, corner - bend-size), (0mm, corner)),
  )
  pad(left: -thread-gap, block(
    breakable: false,
    width: 100%,
    inset: (y: corner),
    stroke: (left: 2.4mm + white),
    {
      place(top + left, dy: -corner, turn-out)
      place(bottom + left, dy: corner, turn-back)
      pad(left: corner, block(
        width: 100%,
        clip: true,
        stroke: (top: thread-stroke, right: thread-stroke, bottom: thread-stroke),
        radius: (right: corner),
        inset: (left: corner, right: 4mm, top: 3.4mm),
        body,
      ))
    },
  ))
}

// ---- paper ----

#let grid-paper(rows, columns: 34) = {
  let (width, height) = (columns * square-size, rows * square-size)
  let lines = ()
  for i in range(columns + 1) {
    lines.push(curve.move((i * square-size, 0mm)))
    lines.push(curve.line((i * square-size, height)))
  }
  for i in range(rows + 1) {
    lines.push(curve.move((0mm, i * square-size)))
    lines.push(curve.line((width, i * square-size)))
  }
  box(width: width, height: height, curve(stroke: 0.2mm + colors.grid, ..lines))
}

#let checkbox = box(
  width: 4.8mm,
  height: 4.8mm,
  radius: 4.5pt,
  stroke: 1.1pt + colors.muted,
)

// ---- legends ----

#let kind(it) = repr(it.func())
#let is-letter(it) = kind(it) == "symbol" and it.text.match(regex("^[\\p{L}]$")) != none
#let is-index(it) = it != none and kind(it) == "text" and it.text.match(regex("^\\p{L}+$")) != none
#let unwrap(it) = if kind(it) == "equation" { unwrap(it.body) } else { it }

#let plain(it) = {
  if it == none { "" }
  else if it.has("text") and type(it.text) == str { it.text }
  else if kind(it) == "sequence" { it.children.map(plain).join("") }
  else if kind(it) == "equation" { plain(it.body) }
  else { "" }
}

#let accent-names = (
  "\u{0302}": "hat", "\u{0303}": "tilde", "\u{0304}": "macron",
  "\u{0307}": "dot", "\u{0308}": "dot.double", "\u{20D7}": "arrow",
)
#let accent-name(it) = if kind(it) == "overline" { "overline" } else {
  accent-names.at(it.accent, default: "accent")
}

/// All quantities in an equation as pairs of key and symbol.
#let find-quantities(it) = {
  if type(it) != content { return () }
  let name = kind(it)
  let all(..parts) = parts.pos().filter(p => p != none).map(find-quantities).join()
  if name == "sequence" {
    let found = ()
    let delta = false
    for child in it.children {
      if kind(child) == "space" { continue }
      if kind(child) == "symbol" and child.text == "Δ" { delta = true; continue }
      for (key, symbol) in find-quantities(child) {
        found.push(if delta { ("Δ" + key, $Delta symbol$) } else { (key, symbol) })
        delta = false
      }
      delta = false
    }
    return found
  }
  if name in ("accent", "overline") {
    let base = unwrap(if name == "accent" { it.base } else { it.body })
    if is-letter(base) { return ((accent-name(it) + "(" + base.text + ")", it),) }
    return all(base)
  }
  if name == "attach" {
    let base = unwrap(it.base)
    if kind(base) in ("accent", "overline") {
      let found = find-quantities(base)
      let bottom = it.at("b", default: none)
      if found.len() != 1 or bottom == none { return found + all(it.at("t", default: none)) }
      return ((found.first().first() + "_" + plain(bottom), math.attach(base, b: bottom)),) + all(it.at("t", default: none))
    }
    if kind(base) == "attach" and it.at("b", default: none) == none and is-index(it.at("t", default: none)) {
      return find-quantities(math.attach(base.base, b: base.at("b", default: none), t: it.t))
    }
    if kind(base) == "underline" { base = unwrap(base.body) }
    let (bottom, top, prime) = (it.at("b", default: none), it.at("t", default: none), it.at("tr", default: none))
    if not is-letter(base) or base.text == "e" { return all(it.base, bottom, top) }
    let star = plain(top) == "∗"
    let key = base.text
    if prime != none { key += "'" }
    if bottom != none { key += "_" + plain(bottom) }
    if star { key += "∗" }
    let index = is-index(top)
    let symbol = math.attach(base, b: bottom, t: if star or index { top }, ..if prime != none { (tr: prime) })
    return ((key, symbol),) + if star or index { () } else { all(top) }
  }
  if name == "frac" { return all(it.num, it.denom) }
  if name == "root" { return all(it.radicand) }
  if name in ("equation", "lr", "class", "underline", "mid") { return all(it.body) }
  // upright letters are operators such as the differential d
  if name == "styled" { return if it.child.has("text") { () } else { all(it.child) } }
  if is-letter(it) and it.text not in ("e", "π", "Δ") { return ((it.text, it),) }
  ()
}

#let meanings = state("rf-meanings", (:))

/// Names and units of the quantities; `where` replaces entries, `none` drops one.
/// `([Name], unit)`, `([Name], none)` for "ohne Einheit", `([Name],)` for the name alone.
#let legend(it, where: (:)) = if show-legends {
  let seen = ()
  let entries = ()
  for (key, symbol) in find-quantities(it) {
    if key in seen { continue }
    seen.push(key)
    let meaning = if key in where { where.at(key) } else { quantities.at(key, default: ([#key ??],)) }
    if meaning == none { continue }
    let (name, ..unit) = meaning
    let raised = symbol.has("t") and is-index(symbol.t)
    entries.push(box(inset: (top: if raised { 2.2pt } else { 0pt }))[#text(fill: colors.ink, math.equation(symbol)) #name#if unit == (none,) [ (#words.unitless)] else if unit != () [ in #unit.first()]])
  }
  if entries.len() > 0 {
    set par(leading: 0.55em)
    text(size: 8.4pt, fill: colors.secondary, entries.join(h(1em, weak: true)))
  }
}

/// Equations inside use their own meanings, for example `meaning(where: ("n": ([Idealitätsfaktor], none)))[$ … $]`.
#let meaning(where: (:), body) = {
  meanings.update(where)
  body
  meanings.update((:))
}

// ---- blocks ----

#let topic(body) = heading(level: 3, numbering: none, body)

#let remember(body) = block(text(size: 10.7pt, weight: "semibold")[
  #text(fill: colors.red)[#words.remember:] #body
])

#let titled(title, body) = block({
  block(below: 0.55em, sticky: true, title)
  body
})

/// Numbered together with the tasks; `word` is for example "Definition" or "Satz".
#let statement(word, name: none, label: none, body) = {
  items.step()
  titled(
    {
      strong[#word #context item-number(here())#if name != none [: #name]]
      if label != none [#metadata(word)#label]
    },
    body,
  )
}

#let example = statement.with(words.example)

#let proof(body) = block[_#words.proof:_ #body #h(1fr) #sym.square]

/// Link to an example or statement that has a label.
#let item-ref(label) = link(label, context {
  let found = query(label).first()
  [#found.value #item-number(found.location())]
})

#let warning-icon = box(baseline: 15%, image(
  bytes(
    "<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='"
      + colors.warning.to-hex()
      + "' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'><path d='m21.73 18-8-14a2 2 0 0 0-3.48 0l-8 14A2 2 0 0 0 4 21h16a2 2 0 0 0 1.73-3'/><path d='M12 9v4'/><path d='M12 17h.01'/></svg>",
  ),
  format: "svg",
  height: 1em,
))

#let pitfall(body) = titled(
  text(fill: colors.warning, weight: "semibold")[#warning-icon #words.pitfall],
  body,
)

#let note(body) = block(
  width: 100%,
  fill: colors.surface,
  radius: 7pt,
  inset: (x: 12pt, y: 9pt),
  body,
)

#let play-icon = box(baseline: 12%, width: 3.4mm, height: 3.4mm, polygon(
  fill: colors.red,
  stroke: (paint: colors.red, thickness: 0.5mm, join: "round"),
  (0.6mm, 0.4mm), (3mm, 1.7mm), (0.6mm, 3mm),
))

/// Link to a simulation: a full address, or a simulation below `animations-url` whose
/// named arguments become the parameters of the link.
#let animation(target, body, ..params) = {
  let query = (("sim", target),) + params.named().pairs()
  let url = if target.starts-with("http") { target } else {
    assert(animations-url != none, message: "set animations-url in config.typ")
    animations-url + "/#" + query.map(((key, value)) => key + "=" + str(value).replace(sym.minus, "-")).join("&")
  }
  block(breakable: false, link(url, block(
    width: 100%,
    stroke: 0.75pt + colors.border,
    radius: 7pt,
    inset: (x: 10pt, y: 7pt),
    grid(
      columns: (auto, 1fr, auto),
      column-gutter: 2.4mm,
      align: (top, top, horizon),
      play-icon,
      [#strong(words.animation + ":") #body],
      text(fill: colors.muted, sym.arrow.tr),
    ),
  )))
}

/// Place and size of a figure, read by the tool that crops every figure.
#let figure-mark(figure) = context {
  let size = measure(figure)
  box({
    place(top + left, context [#metadata((
      page: here().page(),
      x: here().position().x / 1pt,
      y: here().position().y / 1pt,
      width: size.width / 1pt,
      height: size.height / 1pt,
    ))<rf-figure>])
    figure
  })
}

/// Figure with a short description below it. `none` is only for symbols inside tables.
#let described(caption, figure) = {
  assert(caption != auto, message: "every figure needs a caption")
  let figure = figure-mark(figure)
  if caption == none { return figure }
  context block(
    breakable: false,
    width: calc.max(measure(figure).width, 50mm),
    {
      align(center, block(above: 0pt, below: 0pt, figure))
      block(above: 2.2mm, below: 0pt, width: 100%, align(left, {
        set par(leading: 0.55em)
        small(caption)
      }))
    },
  )
}

/// Photo, scan or drawing from the source; only when it cannot be redrawn.
#let picture(caption: auto, ..args) = described(caption, image(..args))

#let beside(body, figure) = block(breakable: false, grid(
  columns: (1fr, auto),
  column-gutter: 8mm,
  body, figure,
))

/// `listed` replaces the equation in the formula collection, for example with a line break.
#let formula(name, body, label: none, where: (:), listed: auto) = {
  let numbered = math.equation(
    block: true,
    numbering: _ => context small(fill: colors.muted, data[(#formula-number(here()))]),
    body.body,
  )
  block(breakable: false, {
    [#metadata((name: name, body: if listed == auto { body.body } else { listed.body }, where: where))<rf-formula>]
    if label == none { numbered } else [#numbered#label]
    let explained = legend(body.body, where: where)
    if explained != none { block(above: 0.75em, explained) }
  })
}

#let data-table(breakable: false, ..args) = {
  show table.cell.where(y: 0): set text(size: sizes.small, weight: "semibold")
  let columns = args.named().at("columns", default: 1)
  let count = if type(columns) == int { columns } else { columns.len() }
  let cells = args.pos()
  block(breakable: breakable, table(
    inset: (left: 0pt, right: 6pt, y: 5pt),
    align: left + horizon,
    stroke: (_, y) => (
      bottom: if y == 0 { 1.1pt + colors.ink } else { 0.75pt + colors.border },
    ),
    ..args.named(),
    table.header(..cells.slice(0, count)),
    ..cells.slice(count),
  ))
}

// ---- tasks ----

#let task(solution: none, rows: 8, body) = {
  assert(solution != none, message: "every task needs a solution")
  items.step()
  let content = {
    set enum(numbering: n => text(fill: colors.red, weight: "semibold", numbering("a)", n)))
    block(below: 0.7em, text(size: sizes.large, weight: "semibold", fill: colors.red)[
      #words.task #context item-number(here())#metadata(none)<rf-task>
    ])
    body
    v(2.5mm, weak: true)
    grid-paper(rows)
    v(2.5mm, weak: true)
    block(below: 0pt, rotate(180deg, block(width: 100%, text(
      size: sizes.small,
      fill: colors.secondary,
    )[#strong[#words.solution:] #solution])))
    v(3.4mm)
  }
  context if is-framed.get() { block(breakable: false, content) } else { loop-frame(content) }
}

#let self-check() = block(above: 6mm, {
  node(kind: "stop", dy: 2.4mm)
  grid(
    columns: 4,
    column-gutter: 6mm,
    align: horizon,
    strong(words.check),
    ..words.check-options.map(o => grid(
      columns: 2, column-gutter: 1.6mm, align: horizon, checkbox, o,
    )),
  )
})

#let practice(title, body) = {
  pagebreak(weak: true)
  heading(level: 2, numbering: none)[#words.practice: #title]
  is-framed.update(true)
  loop-frame(body)
  is-framed.update(false)
  self-check()
  pagebreak(weak: true)
}

// ---- page head ----

#let head-link(target, body) = box(link(target, pad(x: 2mm, y: 2.4mm, body)))

#let running-head() = context {
  let current = current-chapter()
  let page = here().page()
  let note(body) = small(fill: colors.muted, body)
  let opening = current == none or (
    current.value.kind == "chapter" and current.location().page() == page
  )
  let overview = query(<rf-overview>)
  let position = grid(
    columns: 2,
    align: horizon,
    if current != none and overview.len() > 0 {
      head-link(overview.first().location(), note(words.overview))
    },
    pad(left: 1mm, y: 2.4mm, note(data(str(page)))),
  )
  if opening {
    place(bottom + right, dx: -page-right, dy: -2.6mm, position)
    place(bottom + left, dx: page-left, dy: -5mm, book-logo.get())
  } else {
    place(top + left, dx: page-left - 2mm, dy: 2.1mm, head-link(current.location(), note[
      #chapter-label(current.location()) #current.value.title
    ]))
    place(top + right, dx: -page-right, dy: 2.1mm, position)
  }
}

// ---- openings ----

#let opening-title(kicker, title) = {
  block(below: 2mm, text(size: sizes.large, fill: colors.secondary, kicker))
  layout(size => {
    let at(points) = text(size: points, weight: "bold", tracking: -0.03em, hyphenate: false, title)
    let fitting = (36pt, 32pt, 28pt).find(p => measure(at(p)).width <= size.width)
    block(below: 8mm, par(leading: 0.35em, at(if fitting == none { 28pt } else { fitting })))
  })
}

#let small-heading(body) = block(
  above: 7mm, below: 3mm, sticky: true,
  text(size: sizes.large, weight: "semibold", body),
)

#let tight(body) = {
  set text(top-edge: "bounds", bottom-edge: "bounds")
  body
}

#let row-list(entries) = grid(
  columns: (47mm, 1fr, auto),
  align: (x, _) => horizon + if x == 2 { right } else { left },
  inset: (x, _) => (y: 5.5pt, right: if x < 2 { 3mm } else { 0mm }),
  stroke: (top: 0.75pt + colors.border),
  ..entries.map(((name, body, ..rest)) => (
    text(fill: colors.secondary, name),
    {
      let explained = legend(body, where: if rest.len() > 1 { rest.at(1) } else { (:) })
      if explained == none { tight(body) } else {
        block(breakable: false, stack(spacing: 1.9mm, tight(body), explained))
      }
    },
    if rest.len() > 0 { rest.first() },
  )).flatten()
)

#let section-row(section, last, next) = {
  let here-to-next(target) = {
    let found = selector(target).after(section.location(), inclusive: false)
    query(if next == none { found } else { found.before(next, inclusive: false) })
  }
  let tasks = here-to-next(<rf-task>).len()
  let subsections = here-to-next(heading.where(level: 3)).filter(h => h.numbering != none)
  let numbers = counter(heading).at(section.location())
  block(above: 0pt, below: 0pt, {
    node(kind: if last { "end" } else { "ring" }, dy: 1.6mm)
    link(section.location(), grid(
      columns: (12mm, 1fr, 22mm, 8mm),
      row-gutter: 1.6mm,
      if section.numbering != none { data(fill: colors.red, weight: "semibold", numbering(section.numbering, ..numbers)) },
      strong(section.body),
      if tasks > 0 { small[#tasks #if tasks == 1 { words.task } else { words.tasks }] },
      align(right, data(fill: colors.secondary, str(section.location().page()))),
      ..if subsections.len() > 0 {
        ([], small(subsections.map(s => s.body).join(", ")))
      },
    ))
  })
}

#let chapter-map() = context {
  let current = current-chapter()
  let following = chapters().find(c => c.location().page() > current.location().page())
  let found = selector(heading.where(level: 2)).after(current.location())
  if following != none { found = found.before(following.location()) }
  let sections = query(found)
  let numbered = sections.filter(s => s.numbering != none)
  let end = if following != none { following.location() }
  if numbered.len() == 0 { return }
  let gap = if sections.len() > 9 { 3.4mm } else { 7mm }
  stack(spacing: gap, ..sections.enumerate().map(((i, section)) => {
    let next = sections.find(s => (
      s.location().page() > section.location().page()
        or (
          s.location().page() == section.location().page()
            and s.location().position().y > section.location().position().y
        )
    ))
    section-row(
      section,
      i == sections.len() - 1,
      if next == none { end } else { next.location() },
    )
  }))
}

#let mark-chapter(title, kind) = [#metadata((
  title: title,
  kind: kind,
))<rf-chapter>]

#let start-chapter() = {
  items.update(0)
  counter(math.equation).update(0)
}

#let chapter(title, needs: (), goals: ()) = {
  pagebreak(weak: true)
  heading(level: 1, title)
  mark-chapter(title, "chapter")
  start-chapter()
  context opening-title(
    [#book-title.get(), #if is-appendix.get() { words.appendix } else { words.chapter } #chapter-label(here())],
    title,
  )
  if needs.len() > 0 {
    small-heading(words.needs)
    row-list(needs)
  }
  v(9mm, weak: true)
  chapter-map()
  if goals.len() > 0 {
    v(10mm, weak: true)
    small-heading(words.goals)
    stack(spacing: 2mm, ..goals.map(g => grid(
      columns: (auto, 1fr), column-gutter: 2.6mm, align: horizon, checkbox, g,
    )))
  }
  pagebreak(weak: true)
}

#let overview(subtitle: none) = {
  [#metadata(none)<rf-overview>]
  context opening-title(
    if subtitle == none { words.overview } else { subtitle },
    book-title.get(),
  )
  v(12mm, weak: true)
  context {
    let row(entry, size, weight, fill) = link(entry.location(), grid(
      columns: (12mm, 1fr, 12mm),
      text(size: size, weight: weight, fill: fill, chapter-label(entry.location())),
      text(size: size, weight: weight, entry.value.title),
      align(right, data(fill: colors.secondary, size: size, str(entry.location().page()))),
    ))
    let main = chapters().filter(c => not is-appendix.at(c.location()))
    let extra = chapters().filter(c => is-appendix.at(c.location()))
    let gap = calc.min(12mm, 180mm / calc.max(main.len(), 1) - 6mm)
    stack(spacing: gap, ..main.enumerate().map(((i, c)) => block({
      node(kind: if i == main.len() - 1 { "end" } else { "ring" }, dy: 2.4mm)
      row(c, 16pt, "semibold", colors.red)
    })))
    if extra.len() > 0 {
      v(14mm)
      small-heading(words.appendix)
      stack(spacing: 3mm, ..extra.map(c => row(c, sizes.base, "regular", colors.secondary)))
    }
  }
  pagebreak(weak: true)
}

#let formula-collection() = {
  pagebreak(weak: true)
  heading(level: 1, words.formulas)
  mark-chapter(words.formulas, "list")
  start-chapter()
  block(below: 9mm, {
    node(kind: "section", dy: 3.4mm)
    text(size: 21.75pt, weight: "bold", tracking: -0.025em, words.formulas)
  })
  context {
    let groups = ()
    for entry in query(<rf-formula>) {
      let before = query(selector(heading.where(level: 2)).before(entry.location()))
      let section = before.filter(h => h.numbering != none).at(-1, default: none)
      if groups.len() == 0 or groups.last().section != section {
        groups.push((section: section, entries: ()))
      }
      groups.last().entries.push(entry)
    }
    for group in groups {
      let section = group.section
      block(above: 8mm, below: 3mm, sticky: true, {
        node(dy: 1.8mm)
        link(section.location(), text(size: 12.75pt, weight: "semibold", {
          text(fill: colors.red, numbering(section.numbering, ..counter(heading).at(section.location())))
          [ ]
          section.body
          h(1fr)
          text(size: sizes.small, weight: "regular", fill: colors.muted)[#words.page #section.location().page()]
        }))
      })
      row-list(group.entries.map(e => (
        e.value.name,
        math.equation(math.display(e.value.body)),
        {
          let number = query(selector(math.equation).after(e.location())).first()
          link(number.location(), small(fill: colors.muted, data[(#formula-number(number.location()))]))
        },
        e.value.where,
      )))
    }
  }
}

#let appendices(body) = {
  pagebreak(weak: true)
  counter(heading).update(0)
  is-appendix.update(true)
  set heading(numbering: "A.1.1")
  body
}

// ---- document ----

#let script(title: "", author: none, logo: none, body) = {
  set document(title: title, ..if author != none { (author: author) })
  set-num(decimal-separator: ",", product: math.dot)
  set-unit(fraction: "inline")
  book-title.update(title)
  book-logo.update(logo)

  set page(
    paper: "a4",
    margin: (left: page-left, right: page-right, top: 13mm, bottom: 12mm),
    background: place(top + left, dx: thread-x, line(angle: 90deg, length: 297mm, stroke: thread-stroke)),
    foreground: running-head(),
  )
  set text(font: sans-font, size: sizes.base, fill: colors.ink, lang: "de", region: "DE")
  set par(leading: 0.62em, spacing: 1.05em)
  set block(spacing: 1.35em)
  // a line that ends with a colon stays with the formula or list below it
  show par: it => if plain(it.body).trim().ends-with(":") { block(spacing: 1.05em, sticky: true, it) } else { it }
  set strong(delta: 200)
  set enum(indent: 0pt, body-indent: 0.8em, spacing: 0.62em)
  set list(marker: text(fill: colors.red, sym.bullet), body-indent: 0.8em, spacing: 0.62em)

  show math.equation: set text(font: math-font, size: 1.08em)
  // short inline formulas stay on one line, tall ones keep their distance to the lines around
  show math.equation.where(block: false): it => context {
    let height = measure({ set par(leading: 0pt); it }).height
    let leading = if height > 17pt { 0pt } else if height > 12.3pt { 3.3pt } else { par.leading }
    if measure(it).width < 55mm { box({ set par(leading: leading); it }) } else { it }
  }
  show math.equation.where(block: true): set align(left)
  show math.equation.where(block: true): set text(size: 1.12em)
  show math.equation.where(block: true): set block(spacing: 1.35em)
  show math.equation.where(block: true, numbering: none): it => block(breakable: false, {
    it
    context {
      let explained = legend(it.body, where: meanings.get())
      if explained != none { block(above: 0.75em, text(font: sans-font, explained)) }
    }
  })

  show raw: set text(font: mono-font, size: 1.12em)
  show raw.where(block: true): it => block(
    width: 100%, fill: colors.surface, radius: 7pt, inset: (x: 12pt, y: 9pt), breakable: true, it,
  )

  set heading(numbering: "1.1.1", supplement: [Abschnitt])
  show heading.where(level: 1): it => place(hide(box(width: 0pt, height: 0pt, clip: true, it.body)))
  show heading.where(level: 2): it => block(above: 11mm, below: 4.5mm, sticky: true, {
    node(kind: "section", dy: 3.2mm)
    text(size: 21.75pt, weight: "bold", tracking: -0.025em, hyphenate: false, {
      if it.numbering != none [#counter(heading).display(it.numbering) ]
      it.body
    })
  })
  show heading.where(level: 3): it => block(above: 9mm, below: 3.4mm, sticky: true, {
    node(dy: 1.8mm)
    text(size: 12.75pt, weight: "semibold", tracking: -0.01em, {
      if it.numbering != none [#text(fill: colors.red, counter(heading).display(it.numbering)) ]
      it.body
    })
  })
  show heading.where(level: 4): set heading(numbering: none)
  show heading.where(level: 4): it => block(above: 5mm, below: 2.4mm, sticky: true, strong(it.body))
  show ref: it => {
    if it.element != none and it.element.func() == math.equation {
      link(it.element.location(), [#words.formula (#formula-number(it.element.location()))])
    } else { it }
  }
  body
}
