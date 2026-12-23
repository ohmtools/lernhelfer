#import "@preview/zap:0.6.0": *
#import "lib.typ": colors, sans-font, described

#let accent = 1.2pt + colors.red

#let schematic(body, length: 8mm, caption: auto) = described(caption, {
  set text(size: 9.5pt, top-edge: "cap-height", bottom-edge: "baseline")
  show: pad.with(1pt)
  circuit(length: length, {
    let line = 1.2pt + colors.ink
    cetz.draw.set-style(
      stroke: line,
      zap: (
        stroke: line,
        fill: white,
        wire: (stroke: line),
        node: (stroke: line, fill: colors.ink, radius: 0.09),
        label: (distance: 4pt),
        decoration: (
          stroke: line,
          current: (scale: 0.9),
          voltage: (shape: "straight", stroke: 0.9pt + colors.secondary),
        ),
        sign: (stroke: 0.9pt + colors.ink, width: 13pt, height: 7pt),
        round-meter: (radius: 0.45),
        resistor: (width: 1.3, height: 0.5),
        isource: (radius: 0.45),
        vsource: (radius: 0.45),
      ),
    )
    body
  })
})

#let letter(body) = text(font: sans-font, size: 9pt, weight: "semibold", body)
#let voltmeter = round-meter.with(measurand: letter[V])
#let ammeter = round-meter.with(measurand: letter[A])
#let wattmeter = round-meter.with(measurand: letter[W])
#let galvanometer = round-meter.with(measurand: $arrow.tr$)

#let device(from, to) = cetz.draw.rect(
  from, to,
  radius: 0.25,
  stroke: (paint: colors.muted, thickness: 0.7pt, dash: "dashed"),
)

// zap 0.6.0 panics on `wire(i: ...)` when the wire is horizontal.
#let current-wire(from, to, body, stroke: 1.2pt + colors.ink) = {
  let paint = std.stroke(stroke).paint
  cetz.draw.line(from, to, stroke: stroke)
  cetz.draw.mark(
    (from, 55%, to), to,
    symbol: ">", anchor: "center", fill: paint, stroke: 0pt,
  )
  cetz.draw.content((from, 55%, to), anchor: "south", padding: 6pt, body)
}

#let voltage-arrow(from, to, body, side: "east") = {
  let stroke = 0.9pt + colors.secondary
  cetz.draw.line(
    from, to,
    stroke: stroke,
    mark: (end: ">", fill: colors.secondary, stroke: 0pt),
  )
  cetz.draw.content(
    (from, 50%, to),
    anchor: if side == "east" { "west" } else { "east" },
    padding: 4pt,
    text(fill: colors.secondary, body),
  )
}

/// Arrowhead on a vertical wire, pointing down.
#let down-mark(at) = cetz.draw.mark(
  at, (at.at(0), at.at(1) - 0.5),
  symbol: ">", fill: colors.ink, stroke: 0pt,
)

#let thin-line = 1.2pt + colors.ink

/// Variable-capacitance diode: a diode with a capacitor beside it.
#let varactor(name, from, to, ..args) = {
  diode(name, from, to, ..args)
  let (x, y) = ((from.at(0) + to.at(0)) / 2, (from.at(1) + to.at(1)) / 2)
  let vertical = from.at(0) == to.at(0)
  for d in (-0.07, 0.07) {
    if vertical {
      cetz.draw.line((x + 0.45, y + d), (x + 0.8, y + d), stroke: thin-line)
    } else {
      cetz.draw.line((x + d, y + 0.42), (x + d, y + 0.77), stroke: thin-line)
    }
  }
}

/// Breakdown diode with a single hook on the cathode, as in IEC 60617.
#let z-diode(name, from, to, radius: 0.3, hook: 0.11) = {
  diode(name, from, to)
  let x = (from.at(0) + to.at(0)) / 2 + 0.75 * radius
  let y = from.at(1) - 0.25
  cetz.draw.line((x, y), (x - hook, y), stroke: (thickness: 1.2pt, paint: colors.ink, cap: "square"))
}

/// Light arrows start above the diode, so they do not touch its triangle.
#let light-diode(name, from, to, receiving: false) = {
  diode(name, from, to)
  let x = (from.at(0) + to.at(0)) / 2
  for dx in (-0.28, 0) {
    let ends = ((x + dx, from.at(1) + 0.38), (x + dx + 0.3, from.at(1) + 0.85))
    cetz.draw.line(
      ..if receiving { ends.rev() } else { ends },
      stroke: 0.9pt + colors.ink,
      mark: (end: ">", fill: colors.ink, stroke: 0pt, scale: 0.7),
    )
  }
}
#let led = light-diode
#let photodiode = light-diode.with(receiving: true)

/// Logic gate as a rectangle with its function inside.
#let gate(symbol, inputs: 2) = {
  let ys = if inputs == 1 { (0,) } else { (0.45, -0.45) }
  for y in ys { cetz.draw.line((-1.3, y), (-0.7, y), stroke: thin-line) }
  cetz.draw.rect((-0.7, -0.85), (0.7, 0.85), stroke: thin-line, fill: white)
  cetz.draw.content((0, 0), text(size: 9pt, symbol))
  cetz.draw.circle((0.85, 0), radius: 0.15, stroke: thin-line, fill: white)
  cetz.draw.line((1, 0), (1.5, 0), stroke: thin-line)
}

#let thyristor(name, from, to, ..args) = {
  diode(name, from, to, ..args)
  let (x, y) = ((from.at(0) + to.at(0)) / 2, (from.at(1) + to.at(1)) / 2)
  cetz.draw.line((x + 0.22, y), (x + 0.6, y - 0.5), stroke: thin-line)
}

/// Supply or ground rail with a name at one end.
#let rail(from, to, body, side: "east") = {
  cetz.draw.line(from, to, stroke: thin-line)
  if side == "east" {
    cetz.draw.content(to, anchor: "west", padding: 4pt, body)
  } else {
    cetz.draw.content(from, anchor: "east", padding: 4pt, body)
  }
}

/// Enhancement MOSFETs; `mirror` turns the gate to the right.
#let nfet(name, at, mirror: false, ..args) = nmos(name, at, scale: (x: if mirror { -1 } else { 1 }, y: 1), ..args)
#let pfet(name, at, mirror: false, ..args) = pmos(name, at, scale: (x: if mirror { -1 } else { 1 }, y: -1), ..args)

#let caption(at, body, anchor: "west", ..args) = cetz.draw.content(at, anchor: anchor, padding: 4pt, body, ..args)
