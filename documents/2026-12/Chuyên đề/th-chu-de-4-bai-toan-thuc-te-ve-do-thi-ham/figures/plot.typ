#import "/templates/theme.typ": plot-style
#import "/templates/drawing.typ": arrow-line

#let ink = rgb("#232128")
#let road = 0.85pt + rgb("#AC1230")
#let auxiliary = plot-style.guide
#let land = rgb("#D9EEE0")
#let water = rgb("#CDECF3")
#let border = 0.75pt + ink

// Map every plotted object, including projections and filled regions, from the
// same coordinates. Labels have paper-sized offsets independent of axis scale.
#let plot(xs, ys, draw, w: 76mm, h: 54mm) = {
  let pad = 4mm
  let p(x, y) = (
    pad + (x - xs.first()) / (xs.last() - xs.first()) * (w - 2 * pad),
    pad + (ys.last() - y) / (ys.last() - ys.first()) * (h - 2 * pad),
  )
  let path(pts, stroke: plot-style.curve) = place(top + left, curve(
    curve.move(p(..pts.first())),
    ..pts.slice(1).map(q => curve.line(p(..q))),
    stroke: stroke,
  ))
  let line(a, b, stroke: border) = path((a, b), stroke: stroke)
  let fill(pts, color) = place(top + left, polygon(..pts.map(q => p(..q)), fill: color, stroke: none))
  let sample(f, a, b) = range(121).map(i => {
    let x = a + (b - a) * i / 120
    (x, f(x))
  })
  let fn(f, a, b, stroke: plot-style.curve) = path(sample(f, a, b), stroke: stroke)
  let dot(x, y) = {
    let q = p(x, y)
    place(top + left, dx: q.first() - 0.36mm, dy: q.last() - 0.36mm,
      circle(radius: 0.36mm, fill: ink, stroke: none))
  }
  let label(x, y, body, dx: 0mm, dy: 0mm) = context {
    let q = p(x, y)
    let item = box(text(size: 9.5pt, fill: ink, top-edge: "bounds", bottom-edge: "bounds", body))
    let bounds = measure(item)
    place(top + left, dx: q.first() + dx - bounds.width / 2, dy: q.last() + dy - bounds.height / 2, item)
  }
  let arrow(a, b) = arrow-line(p(..a), p(..b), color: rgb("#426B48"), thickness: 0.65pt, tip: 1.35mm)
  let axes(origin: true) = {
    arrow-line(p(xs.first(), 0), p(xs.last(), 0), color: ink, thickness: 0.6pt)
    arrow-line(p(0, ys.first()), p(0, ys.last()), color: ink, thickness: 0.6pt)
    label(xs.last(), 0, $x$, dx: 1.8mm, dy: 2mm)
    label(0, ys.last(), $y$, dx: -2mm, dy: -1mm)
    if origin { label(0, 0, $O$, dx: -2.1mm, dy: 2.4mm) }
  }
  block(width: w, height: h, above: 0pt, below: 0pt, breakable: false,
    draw((path: path, line: line, fill: fill, sample: sample, fn: fn, dot: dot, label: label, axes: axes, arrow: arrow)))
}
