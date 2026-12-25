#import "/templates/drawing.typ": path, arrow-line, figure-fill
#import "/templates/theme.typ": line-style

#let red = rgb("#b00012")
#let ink = rgb("#26212a")
#let edge = line-style.edge + red
#let axis = 0.65pt + ink
#let guide = (paint: ink, thickness: 0.55pt, dash: "dashed")
#let dashed = (paint: red, thickness: 0.65pt, dash: "dashed")
#let coord(x, y) = (x * 1mm, y * 1mm)
#let plot(w, h, body) = block(width: w * 1mm, height: h * 1mm, above: 0pt, below: 0pt, breakable: false, body)
#let draw(pts, stroke: edge, fill: none, close: false) = path(
  pts.map(p => coord(..p)), stroke: stroke, fill: fill, close: close,
)
#let shape(pts, color, stroke: none) = draw(pts, fill: color, close: true, stroke: stroke)
#let seg(a, b, stroke: edge) = draw((a, b), stroke: stroke)
#let draw-arrow(a, b, color: ink) = arrow-line(coord(..a), coord(..b), color: color, tip: 1.5mm)
#let dimension(a, b) = {
  let mid = ((a.first() + b.first()) / 2, (a.last() + b.last()) / 2)
  draw-arrow(mid, a)
  draw-arrow(mid, b)
}
#let point(x, y, radius: 0.6, color: red, stroke: none) = place(
  top + left, dx: (x - radius) * 1mm, dy: (y - radius) * 1mm,
  circle(radius: radius * 1mm, fill: color, stroke: stroke),
)
#let tag(x, y, body, size: 10.5pt, angle: 0deg) = context {
  let item = box(text(size: size, fill: black, top-edge: "bounds", bottom-edge: "bounds", body))
  let bounds = measure(item)
  place(top + left, dx: x * 1mm - bounds.width / 2, dy: y * 1mm - bounds.height / 2, rotate(angle, item))
}
#let arc(x, y, rx, ry, start, end, stroke: edge, fill: none) = {
  let pts = range(81).map(i => {
    let a = start + (end - start) * i / 80
    (x + rx * calc.cos(a), y + ry * calc.sin(a))
  })
  draw(pts, stroke: stroke, fill: fill)
}
#let blue = rgb("#00688c")
#let water = figure-fill(rgb("#55dce5"))
#let surface = figure-fill(rgb("#bceff6"))
#let shade = figure-fill(rgb("#45b6d0"))
#let rim = line-style.edge + blue
#let rear = (paint: blue, thickness: 0.65pt, dash: "dashed")
#let add(p, v) = (p.first() + v.first(), p.last() + v.last())
#let lerp(a, b, f) = (a.first() * (1 - f) + b.first() * f, a.last() * (1 - f) + b.last() * f)
#let names(items) = {
  for (x, y, name) in items { tag(x, y, name) }
}

// The side of the cone touches the projected rim where sin(a) = depth / height.
#let vessel(x, y, r, depth, h, bottom, f) = {
  let a = calc.asin(depth * (1 - bottom) / h)
  let level(k) = {
    let size = 1 - (1 - bottom) * k
    (x, y + h * k, r * size, depth * size)
  }
  let side(k, sign) = {
    let (u, v, rx, ry) = level(k)
    (u + sign * rx * calc.cos(a), v + ry * calc.sin(a))
  }
  shape((side(f, -1), side(f, 1), side(1, 1), side(1, -1)), water)
  if bottom > 0 {
    arc(..level(1), a, 180deg - a, fill: water)
    arc(..level(1), 180deg - a, 360deg + a, stroke: dashed)
  }
  arc(..level(f), 0deg, 360deg, stroke: none, fill: surface)
  arc(..level(f), a, 180deg - a, stroke: rim)
  arc(..level(f), 180deg - a, 360deg + a, stroke: rear)
  for s in (-1, 1) { seg(side(0, s), side(1, s)) }
  arc(..level(0), 0deg, 360deg)
}

#let cone(detail: false) = plot(if detail { 58 } else { 42 }, if detail { 56 } else { 44 }, {
  if detail {
    vessel(20, 7, 18, 5, 42, 0, 1/3)
    seg((2, 7), (38, 7), stroke: axis)
    seg((20, 7), (20, 49), stroke: guide)
    seg((20, 21), (32, 21), stroke: axis)
    for i in range(-4, 5) {
      let s = i / 5
      let t = calc.sqrt(1 - s*s)
      seg((20 + 12*s - 2*t, 21 + 3*t), (20 + 12*s + 2*t, 21 - 3*t), stroke: line-style.hatch + blue)
    }
    for p in ((20, 7), (38, 7), (20, 21), (32, 21), (20, 49)) { point(..p) }
    names(((18, 5, $A$), (41, 7, $B$), (28, 5, [13.5]), (17, 15.5, $M$), (35, 20, $N$),
      (16, 30, [30]), (20, 53, $S$), (48, 26, $S_(m n)$)))
    draw-arrow((27, 23), (42, 26), color: red)
  } else {
    vessel(21, 5, 17, 4, 37, 0, 0.52)
  }
})
#let wide-cone = plot(67, 36, {
  vessel(27, 5, 25, 4.5, 29, 0, 0.34)
  seg((27, 5), (52, 5), stroke: axis)
  point(27, 5)
  dimension((55, 5), (55, 34))
  seg((27, 34), (55, 34), stroke: guide)
  names(((24, 5, $O$), (38, 3, [50 cm]), (61, 19, [51 cm])))
})
#let bucket = plot(65, 52, {
  vessel(24, 6, 22, 4.6, 39, 0.5, 0.5)
  seg((24, 6), (24, 45), stroke: guide)
  for (y, x) in ((6, 46), (25.5, 40.5), (45, 35)) {
    seg((24, y), (x, y), stroke: axis)
    point(24, y, radius: 0.45)
    point(x, y, radius: 0.45)
  }
  for (x, y) in ((46, 6), (35, 45)) { seg((x, y), (54, y), stroke: guide) }
  dimension((54, 6), (54, 45))
  names(((20, 6, $O_2$), (21, 25, $M$), (20, 45, $O_1$), (48, 4, $B$), (43, 25, $N$),
    (38.5, 44, $A$), (34, 4, [40 cm]), (29, 49.3, [20 cm]), (30, 23.8, $r = ?$),
    (16, 34, [30 cm]), (60, 26, [60 cm]), (48, 17, $S_(m n)$)))
  draw-arrow((45, 18), (36.5, 24.4), color: red)
})
#let bowl = plot(65, 41, {
  let tilt = calc.asin(0.17)
  let y = 6 + 16.8 * calc.cos(tilt)
  let a = calc.asin(calc.tan(tilt) * 3 / 4)
  let half = calc.acos(0.6 / calc.cos(tilt))
  arc(32, 6, 28, 28, 90deg - half, 90deg + half, stroke: none, fill: water)
  arc(32, y, 22.4, 22.4 * calc.sin(tilt), 0deg, 360deg, stroke: none, fill: surface)
  arc(32, y, 22.4, 22.4 * calc.sin(tilt), 180deg - a, 360deg + a, stroke: rear)
  arc(32, y, 22.4, 22.4 * calc.sin(tilt), a, 180deg - a, stroke: rim)
  arc(32, 6, 28, 28, 0deg, 180deg)
  arc(32, 6, 28, 28 * calc.sin(tilt), 0deg, 360deg)
  seg((32, 6), (32, 34), stroke: guide)
  seg((32, 6), (60, 6), stroke: axis)
  seg((32, y), (54.4, y), stroke: rim)
  seg((32, 6), (54.4, y))
  draw(((32, y - 2), (34, y - 2), (34, y)), stroke: axis)
  for p in ((32, 6), (32, y), (54.4, y), (32, 34)) { point(..p, radius: 0.5) }
  names(((29, 5, $O$), (29, y, $M$), (57, y, $N$), (31, 37.5, $S$),
    (42, 4, [$R = 50$ cm]), (25, 15, [30 cm]), (25, 28, [20 cm]), (41, y - 1.55, $r = ?$)))
  tag(49.5, 15.5, $R=50$, angle: 36deg)
})

#let pool(detail: false) = plot(if detail { 79 } else { 64 }, if detail { 52 } else { 40 }, {
  let offset = if detail { (7, 5) } else { (0, 0) }
  let (l, r, c, a) = ((2, 13), (48, 13), (48, 25), (2, 37)).map(p => add(p, offset))
  let b = lerp(a, l, 0.5)
  let back(p) = add(p, (12, -11))
  if detail {
    let n = lerp(a, c, 0.6)
    let m = (a.first(), n.last())
    shape((a, m, n), water)
    shape((m, n, back(n), back(m)), surface, stroke: rim)
    for k in range(1, 7) {
      let f = k / 7
      seg(lerp(m, n, f), back(lerp(m, n, f)), stroke: line-style.hatch + blue)
    }
    draw((b, back(b), back(c)), stroke: dashed)
    seg(b, c)
    names(((7, 45, $A$), (5, 29, $B$), (58, 33, $C'$), (24, 32.5, $A'$), (17, 20, $B'$),
      (70, 20, $C'$), (5, 35, $M$), (37, 38, $N$), (51, 26, $P$), (24, 22, $Q$),
      (42, 4, [25]), (12, 11, [8]), (73, 13, [1m]), (6, 24, [1])))
  } else {
    shape((l, r, back(r), back(l)), surface)
  }
  draw((l, r, c, a), close: true)
  draw((l, back(l), back(r), r))
  draw((c, back(c), back(r)))
  draw((a, back(a), back(c)), stroke: dashed)
  seg(back(a), back(l), stroke: dashed)
})

// Extrude a trapezoid. Interpolate both sides at the same water level.
#let tank(a, b, c, d, shift, level, section: false) = {
  let back(p) = add(p, shift)
  let l = lerp(d, a, level)
  let r = lerp(c, b, level)
  shape((l, r, c, d), water)
  if not section {
    shape((c, r, back(r), back(c)), shade)
    shape((l, r, back(r), back(l)), surface)
    draw((l, back(l), back(r)), stroke: rear)
    seg(back(r), r, stroke: rim)
    draw((d, back(d), back(c)), stroke: dashed)
    seg(back(d), back(a), stroke: dashed)
    draw((a, back(a), back(b), b))
    draw((c, back(c), back(b)))
  }
  seg(l, r, stroke: rim)
  draw((a, b, c, d), close: true)
}
#let tank-view(section: false) = plot(if section { 70 } else { 79 }, 49, {
  let y = if section { 11 } else { 13 }
  let base = y + 24
  tank((2, y), (54, y), (41, base), (15, base), (15, -8), 0.6, section: section)
  for x in (2, 15, 41, 54) {
    seg((x, if x in (2, 54) { y } else { base }), (x, base + 8), stroke: guide)
  }
  for (x, u, name) in ((2, 15, [6m]), (15, 41, [12m]), (41, 54, [6m])) {
    dimension((x, base + 8), (u, base + 8))
    tag((x + u) / 2, base + 5.4, name)
  }
  tag(28, y - 2.7, [24m])
  let shift = if section { 0 } else { 15 }
  let dy = if section { 0 } else { -8 }
  let x = 58 + shift
  let h = 49 + shift
  let top = y + dy
  let bottom = base + dy
  let middle = bottom - 14.4
  seg((41 + shift, bottom), (x, bottom), stroke: guide)
  seg((46.4 + shift, middle), (h, middle), stroke: guide)
  dimension((h, middle), (h, bottom))
  dimension((x, top), (x, bottom))
  tag(h + 2.3, bottom - 7, $h$)
  tag(x + 4, top + 12, [6m])
  if not section {
    tag(8, 7, [15m], angle: -28deg)
    tag(49, 35.0, [15m], angle: -28deg)
    for x in (9, 14) { seg((x, 13 - (x - 2)*8/15), (x + 13, 37 - (x - 2)*8/15), stroke: guide) }
  }
})
#let tank-pair = grid(columns: (79mm, 70mm), gutter: 3mm, align: horizon, tank-view(), tank-view(section: true))

#let square-tank = plot(65, 51, {
  let top = ((4, 14), (40, 14), (54, 4), (18, 4))
  let base = ((16.5, 44), (34.5, 44), (41.5, 39), (23.5, 39))
  let (a, b, c, d) = base
  let (l, r, p, q) = range(4).map(i => lerp(base.at(i), top.at(i), 0.5))
  shape((l, r, b, a), water)
  shape((r, p, c, b), shade)
  shape((l, r, p, q), surface)
  draw((l, r, p), stroke: rim)
  draw((l, q, p), stroke: rear)
  draw(top, close: true)
  draw((a, b, c))
  draw((c, d, a), stroke: dashed)
  for i in range(4) { seg(base.at(i), top.at(i), stroke: if i == 3 { dashed } else { edge }) }
  seg((40, 14), (57, 14), stroke: guide)
  seg(b, (57, 44), stroke: guide)
  dimension((57, 14), (57, 44))
  dimension((26, 29), (26, 44))
  names(((14, 46, $A$), (37, 46, $B$), (44, 39, $C$), (21, 38, $D$),
    (2, 12, $A'$), (43, 15.7, $B'$), (57, 3, $C'$), (16, 2.6, $D'$),
    (25, 11.5, [4 m]), (26, 47.5, [2 m]), (61, 29, [3 m]), (27, 26.5, $x = ?$)))
  tag(31, 35, [1,5 m], size: 9pt)
})
#let trough = plot(70, 40, {
  tank((10, 15), (44, 15), (33.8, 35), (20.2, 35), (23, -12), 0.5)
  dimension((8, 15), (8, 35))
  seg((8, 35), (20.2, 35), stroke: guide)
  dimension((24.5, 25), (24.5, 35))
  tag(4, 25, [40 cm], angle: -90deg)
  tag(29.8, 32.5, [20 cm], size: 8.5pt)
  tag(50, 7.8, [200 cm (2 m)], size: 8.5pt, angle: -27.5deg)
  names(((24, 12, [100 cm]), (27, 37.5, [40 cm]), (26, 22, $x = ?$), (50, 16, $S_(m n)$)))
  draw-arrow((46, 16), (37, 20), color: red)
})
#let prism = plot(70, 44, {
  tank((4, 24), (34, 24), (19, 40), (4, 40), (31, -20), 0.5)
  names(((2, 22, $A$), (30.3, 21.5, $B$), (67, 3, $C$), (34, 2, $D$),
    (2, 42, $E$), (19, 42, $F$), (52, 21, $G$), (38, 17.6, $H$),
    (33, 10, $I$), (22.1, 34.4, $J$), (60, 12, $K$), (2, 32, $L$)))
})

#let pot(tap: false) = plot(if tap { 60 } else { 44 }, if tap { 43 } else { 47 }, {
  let center = if tap { 30 } else { 22 }
  let w = center - 2
  let y = if tap { 16 } else { 17 }
  let ratio = if tap { 2/5 } else { 1/3 }
  let radius = ratio * w
  let (l, r, p) = ((2, y), (center + w, y), (center, 2))
  let bottom = if tap { 41 } else { 45 }
  let (a, b, c) = ((center - radius, bottom), (center + radius, bottom), (center, bottom - ratio * (y - 2)))
  shape((l, p, r), figure-fill(if tap { rgb("#edab67") } else { rgb("#ffe3ac") }), stroke: edge)
  shape((l, r, b, a), figure-fill(if tap { rgb("#5697c7") } else { rgb("#ff91a4") }), stroke: edge)
  if tap {
    seg(p, (center, y))
    let pipe = (cap: "round", join: "round")
    let points = ((57, 6), (49, 6), (47, 7), (46, 9))
    draw(points, stroke: pipe + (paint: ink, thickness: 3.3mm))
    draw(points, stroke: pipe + (paint: rgb("#bf7834"), thickness: 2.7mm))
    for x in (51, 57) { seg((x, 4), (x, 8), stroke: 1.3mm + ink) }
    seg((51, 2), (51, 5), stroke: 1mm + ink)
    seg((48, 2), (54, 2), stroke: 1.2mm + ink)
    for x in (45.5, 46.4) { seg((x, 10), (x - 1, 15.7), stroke: 1.4pt + blue) }
  } else {
    draw((a, c, b), stroke: dashed)
    seg(p, c, stroke: dashed)
  }
})

// The three sections are homothetic about their vertical axis.
#let triangle-solution = plot(84, 58, {
  let triangle(y, k) = ((42 - 37*k, y - 5*k), (42 + 37*k, y - 5*k), (42 - 10*k, y + 10*k))
  let top = triangle(10, 1)
  let base = triangle(49, 0.4)
  let level = triangle(29.5, 0.7)
  let (a, b, c) = top
  let (d, e, f) = level
  let (l, r, p) = base
  let u = 42 - 10/3
  let v = 42 - 4/3
  let w = (u + v)/2
  shape((d, e, f), surface)
  shape((d, f, p, l), water)
  shape((f, e, r, p), shade)
  draw((d, f, e), stroke: rim)
  seg(d, e, stroke: rear)
  draw(top, close: true)
  draw((a, l, p, r, b))
  seg(c, p)
  seg(l, r, stroke: dashed)
  let h = (v - 14.8, 8)
  let k = lerp(h, l, 0.5)
  draw((a, (u, 10), (v, 49), l, h), stroke: guide)
  seg(d, (w, 29.5), stroke: guide)
  for t in (h, k, (u, 10), (v, 49), (w, 29.5)) { point(..t, radius: 0.5) }
  names(((3, 3, $A$), (81, 3, $B$), (35, 22, $C$), (13.5, 24, $D$), (70, 25, $E$), (31, 37.5, $F$),
    (24, 48, $A'$), (60, 48, $B'$), (38, 55.5, $C'$), (40, 7.5, $O$), (44, 49, $O'$),
    (42, 31, $I$), (25, 11, $H$), (24.8, 28.8, $K$)))
})
