#import "/templates/drawing.typ": arrow-line, figure-fill
#import "/templates/theme.typ": plot-style

#let ink = rgb("#232128")
#let red = rgb("#B00012")
#let curve-red = 1.35pt + red
#let edge-red = 1.0pt + red
#let edge-ink = 0.8pt + ink
#let guide = (paint: rgb("#5B5660"), thickness: 0.55pt, dash: "dashed")
#let guide-dotted = (paint: rgb("#5B5660"), thickness: 0.7pt, dash: "dotted")
#let dash-red = (paint: red, thickness: 0.75pt, dash: "dashed")

#let fill-pink = figure-fill(rgb("#FFB3C1"))
#let fill-rose = figure-fill(rgb("#FFD9E0"))
#let fill-cream = figure-fill(rgb("#F6E3C5"))
#let fill-water = figure-fill(rgb("#C7E8EF"))
#let fill-wall = figure-fill(rgb("#DFABA7"))
#let fill-ground = figure-fill(rgb("#D5DEC9"))
#let fill-wood = figure-fill(rgb("#E6B87A"))

#let double-arrow(a, b, color: ink, thickness: 0.65pt, tip: 1.45mm) = {
  let mid = ((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2)
  arrow-line(mid, a, color: color, thickness: thickness, tip: tip)
  arrow-line(mid, b, color: color, thickness: thickness, tip: tip)
}

#let right-angle(vertex, p1, p2, size: 2.3mm, stroke: 0.6pt + ink) = {
  let unit(a, b) = {
    let dx = (b.at(0) - a.at(0)) / 1mm
    let dy = (b.at(1) - a.at(1)) / 1mm
    let len = calc.sqrt(dx * dx + dy * dy)
    (dx / len * size, dy / len * size)
  }
  let u = unit(vertex, p1)
  let v = unit(vertex, p2)
  let a = (vertex.at(0) + u.at(0), vertex.at(1) + u.at(1))
  let c = (vertex.at(0) + v.at(0), vertex.at(1) + v.at(1))
  let b = (a.at(0) + v.at(0), a.at(1) + v.at(1))
  place(top + left, curve(curve.move(a), curve.line(b), curve.line(c), stroke: stroke))
}

// Map every plotted object, fill, dot, and label from a single coordinate frame.
#let canvas(xs, ys, draw, w: 72mm, h: 52mm, pad: (left: 4mm, right: 4mm, top: 4mm, bottom: 4mm)) = {
  let pl = if type(pad) == dictionary { pad.at("left", default: 4mm) } else { pad }
  let pr = if type(pad) == dictionary { pad.at("right", default: 4mm) } else { pad }
  let pt = if type(pad) == dictionary { pad.at("top", default: 4mm) } else { pad }
  let pb = if type(pad) == dictionary { pad.at("bottom", default: 4mm) } else { pad }
  let p(x, y) = (
    pl + (x - xs.first()) / (xs.last() - xs.first()) * (w - pl - pr),
    pt + (ys.last() - y) / (ys.last() - ys.first()) * (h - pt - pb),
  )
  let path(pts, stroke: curve-red, fill: none, close: false) = place(
    top + left,
    curve(
      curve.move(p(..pts.first())),
      ..pts.slice(1).map(q => curve.line(p(..q))),
      ..if close { (curve.close(mode: "straight"),) } else { () },
      stroke: stroke,
      fill: fill,
    ),
  )
  let line(a, b, stroke: edge-ink) = path((a, b), stroke: stroke)
  let poly(pts, fill: none, stroke: none) = path(pts, stroke: stroke, fill: fill, close: true)
  let sample(f, a, b, n: 120) = range(n + 1).map(i => {
    let x = a + (b - a) * i / n
    (x, f(x))
  })
  let fn(f, a, b, stroke: curve-red, n: 120) = path(sample(f, a, b, n: n), stroke: stroke)
  let parametric(fx, fy, a, b, n: 120) = range(n + 1).map(i => {
    let t = a + (b - a) * i / n
    (fx(t), fy(t))
  })
  let dot(x, y, r: 0.42mm, fill: ink) = {
    let q = p(x, y)
    place(top + left, dx: q.at(0) - r, dy: q.at(1) - r, circle(radius: r, fill: fill, stroke: none))
  }
  let label(x, y, body, dx: 0mm, dy: 0mm, size: 9.5pt, color: ink) = context {
    let q = p(x, y)
    let item = box(text(size: size, fill: color, top-edge: "bounds", bottom-edge: "bounds", body))
    let bounds = measure(item)
    place(top + left, dx: q.at(0) + dx - bounds.width / 2, dy: q.at(1) + dy - bounds.height / 2, item)
  }
  let arrow(a, b, color: ink, thickness: 0.7pt, tip: 1.55mm, dash: "solid") = {
    arrow-line(p(..a), p(..b), color: color, thickness: thickness, tip: tip, dash: dash)
  }
  let darrow(a, b, color: ink, thickness: 0.65pt, tip: 1.4mm) = {
    double-arrow(p(..a), p(..b), color: color, thickness: thickness, tip: tip)
  }
  let rangle(v, a, b, size: 2.2mm, stroke: 0.55pt + ink) = {
    right-angle(p(..v), p(..a), p(..b), size: size, stroke: stroke)
  }
  let axes(origin: true, o-dx: -2.2mm, o-dy: 2.3mm, x-dx: -0.5mm, x-dy: -2.6mm, y-dx: 2.4mm, y-dy: 0.6mm, o-dot: false, color: ink, thickness: 0.65pt) = {
    arrow((xs.first(), 0), (xs.last(), 0), color: color, thickness: thickness, tip: 1.65mm)
    arrow((0, ys.first()), (0, ys.last()), color: color, thickness: thickness, tip: 1.65mm)
    label(xs.last(), 0, $x$, dx: x-dx, dy: x-dy)
    label(0, ys.last(), $y$, dx: y-dx, dy: y-dy)
    if o-dot { dot(0, 0, fill: color) }
    if origin { label(0, 0, $O$, dx: o-dx, dy: o-dy) }
  }
  block(
    width: w,
    height: h,
    above: 0pt,
    below: 0pt,
    breakable: false,
    draw((
      p: p,
      path: path,
      line: line,
      poly: poly,
      sample: sample,
      fn: fn,
      parametric: parametric,
      dot: dot,
      label: label,
      arrow: arrow,
      darrow: darrow,
      rangle: rangle,
      axes: axes,
    )),
  )
}
