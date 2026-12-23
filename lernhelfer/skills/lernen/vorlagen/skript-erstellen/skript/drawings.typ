#import "@preview/cetz:0.5.3": canvas, draw
#import "lib.typ": colors, square-size, described

#let drawing(body, length: square-size, caption: auto) = described(caption, {
  set text(size: 9.5pt, top-edge: "cap-height", bottom-edge: "baseline")
  show: pad.with(1pt)
  canvas(length: length, {
    draw.set-style(
      stroke: 1.2pt + colors.ink,
      mark: (fill: colors.ink, stroke: 0pt, scale: 0.8),
      content: (padding: 4pt),
    )
    body
  })
})

#let helper-line = 0.6pt + colors.muted
#let dashed-line = (paint: colors.muted, thickness: 0.8pt, dash: "dashed")
#let grid-line = 0.5pt + colors.grid
#let curve-line = 1.8pt + colors.red
#let second-line = 1.5pt + colors.ink
#let third-line = (paint: colors.ink, thickness: 1.3pt, dash: "dashed")
#let red-fill = rgb("#fef2f2")
#let red-text(body) = text(fill: colors.red, body)
#let gray-text(body) = text(fill: colors.secondary, size: 8.57pt, body)

/// Draws coloured areas behind the axes.
#let behind(body) = draw.on-layer(-1, body)

#let arrow-line(from, to, stroke: 0.9pt + colors.secondary, ..args) = draw.line(
  from, to,
  stroke: stroke,
  mark: (end: ">", fill: std.stroke(stroke).paint, stroke: 0pt),
  ..args,
)

#let dimension(from, to, body, anchor: "north") = {
  draw.line(
    from, to,
    stroke: 0.9pt + colors.secondary,
    mark: (start: ">", end: ">", fill: colors.secondary),
  )
  draw.content(
    (from, 50%, to), anchor: anchor, text(fill: colors.secondary, body),
  )
}

// ---- curves ----

#let sample(f, from, to, count: 160) = range(count + 1).map(i => {
  let x = from + (to - from) * i / count
  (x, f(x))
})

#let sample-log(f, from, to, count: 120) = range(count + 1).map(i => {
  let x = calc.pow(10.0, calc.log(from) + (calc.log(to) - calc.log(from)) * i / count)
  (x, f(x))
})

/// Smooth curve through points read from a diagram, without overshoot.
#let through(points, x-log: false, y-log: false, steps: 12) = {
  let scale(v, log) = if log { calc.log(v) } else { float(v) }
  let back(v, log) = if log { calc.pow(10.0, v) } else { v }
  let xs = points.map(p => scale(p.at(0), x-log))
  let ys = points.map(p => scale(p.at(1), y-log))
  let last = points.len() - 1
  let slopes = range(last).map(i => (ys.at(i + 1) - ys.at(i)) / (xs.at(i + 1) - xs.at(i)))
  let tangents = range(last + 1).map(i => if i == 0 { slopes.first() } else if i == last { slopes.last() } else {
    let (a, b) = (slopes.at(i - 1), slopes.at(i))
    let (left, right) = (xs.at(i) - xs.at(i - 1), xs.at(i + 1) - xs.at(i))
    let mean = (a * right + b * left) / (left + right)
    let limit = 3 * calc.min(calc.abs(a), calc.abs(b))
    if a * b <= 0 { 0 } else { calc.clamp(mean, -limit, limit) }
  })
  let curve = range(last).map(i => range(steps).map(j => {
    let t = j / steps
    let h = xs.at(i + 1) - xs.at(i)
    let y = (
      (2 * t * t * t - 3 * t * t + 1) * ys.at(i) + (t * t * t - 2 * t * t + t) * h * tangents.at(i)
        + (3 * t * t - 2 * t * t * t) * ys.at(i + 1) + (t * t * t - t * t) * h * tangents.at(i + 1)
    )
    (back(xs.at(i) + t * h, x-log), back(y, y-log))
  })).join()
  curve + (points.last(),)
}

/// `body` receives `at(x, y)`, which maps values to the canvas.
#let plot(
  size: (10, 7),
  x: (0, 1),
  y: (0, 1),
  x-log: false,
  y-log: false,
  x-label: none,
  y-label: none,
  x-ticks: (),
  y-ticks: (),
  grid: false,
  cross: (auto, auto),
  overhang: 0.7,
  body,
) = {
  let (width, height) = size
  let share(v, range, log) = if log {
    (calc.log(v) - calc.log(range.at(0))) / (calc.log(range.at(1)) - calc.log(range.at(0)))
  } else {
    (v - range.at(0)) / (range.at(1) - range.at(0))
  }
  let at(a, b) = (share(a, x, x-log) * width, share(b, y, y-log) * height)
  let origin = (
    if cross.at(0) == auto { 0 } else { share(cross.at(0), x, x-log) * width },
    if cross.at(1) == auto { 0 } else { share(cross.at(1), y, y-log) * height },
  )
  let pair(t) = if type(t) == array { t } else { (t, str(t).replace(".", ",")) }
  for t in x-ticks {
    let (v, label) = pair(t)
    let px = share(v, x, x-log) * width
    if grid { draw.line((px, 0), (px, height), stroke: grid-line) }
    draw.line((px, origin.at(1) - 0.15), (px, origin.at(1) + 0.15), stroke: helper-line)
    draw.content((px, origin.at(1) - 0.15), anchor: "north", padding: 2.5pt, gray-text(label))
  }
  for t in y-ticks {
    let (v, label) = pair(t)
    let py = share(v, y, y-log) * height
    if grid { draw.line((0, py), (width, py), stroke: grid-line) }
    draw.line((origin.at(0) - 0.15, py), (origin.at(0) + 0.15, py), stroke: helper-line)
    draw.content((origin.at(0) - 0.15, py), anchor: "east", padding: 2.5pt, gray-text(label))
  }
  let axis = 0.9pt + colors.ink
  let tip = (end: ">", fill: colors.ink, stroke: 0pt)
  draw.line((0, origin.at(1)), (width + overhang, origin.at(1)), stroke: axis, mark: tip)
  draw.line((origin.at(0), 0), (origin.at(0), height + 0.7), stroke: axis, mark: tip)
  if x-label != none { draw.content((width + overhang, origin.at(1)), anchor: "west", padding: 3pt, x-label) }
  if y-label != none { draw.content((origin.at(0), height + 0.7), anchor: "south", padding: 3pt, y-label) }
  body(at)
}

/// Draws only the points inside the y range.
#let trace(at, points, y: none, stroke: curve-line) = {
  let kept = if y == none { points } else {
    points.filter(p => p.at(1) >= y.at(0) and p.at(1) <= y.at(1))
  }
  draw.line(..kept.map(p => at(p.at(0), p.at(1))), stroke: stroke)
}

#let marked(at, fill: colors.red) = draw.circle(at, radius: 0.17, fill: fill, stroke: none)

#let label(at, body, anchor: "west", ..args) = draw.content(at, anchor: anchor, body, ..args)
