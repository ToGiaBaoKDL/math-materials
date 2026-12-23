#import "/templates/drawing.typ": path, arrow-line, figure-fill
#import "/templates/theme.typ": line-style

#let red = rgb("#b00012")
#let ink = rgb("#26212a")
#let blush = figure-fill(rgb("#ffd9df"))
#let rose = figure-fill(rgb("#ffb3bd"))
#let sand = figure-fill(rgb("#f6d89d"))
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
#let ground(x, y, w) = {
  for i in range(2, w, step: 3) {
    seg((x + i, y), (x + i - 1.5, y + 1.5), stroke: line-style.hatch + ink)
  }
  seg((x, y), (x + w, y), stroke: axis)
}

// The contact angle of a generator with the projected circular rim.
#let cone(x, y, r, depth, height, color, inverted: false, full: false) = {
  let a = calc.asin(depth / height) * if inverted { 1 } else { -1 }
  let dx = r * calc.cos(a)
  let dy = depth * calc.sin(a)
  let apex = (x, y + if inverted { height } else { -height })
  draw(((x - dx, y + dy), apex, (x + dx, y + dy)), fill: color)
  arc(x, y, r, depth, a, 180deg - a, fill: color)
  arc(x, y, r, depth, 180deg - a, 360deg + a, stroke: if full { edge } else { dashed })
}

#let gravel = plot(56, 49, {
  cone(36, 43, 18, 4.2, 32, sand)
  seg((36, 11), (36, 43), stroke: guide)
  seg((18, 43), (54, 43), stroke: guide)
  for d in (-0.4, 0.4) {
    seg((34.8, 27 + d), (37.2, 27 + d), stroke: axis)
    seg((45 + d, 41.8), (45 + d, 44.2), stroke: axis)
  }
  shape(((1, 21), (31, 2), (34, 6), (1, 27)), blush, stroke: edge)
  point(32, 4.1, radius: 2.5, color: rose, stroke: edge)
  point(32, 4.1, radius: 1.2, color: white, stroke: axis)
  for i in range(7) {
    let x = 2 + 4.2 * i
    let y = 21 - (x - 1) * 19 / 30
    draw(((x, y), (x - 0.8, y - 1.3), (x + 0.7, y - 2.25)), stroke: axis)
    point(x + 1.2, y - 1.7, radius: 0.8, color: rgb("#bf8a44"))
    point(x + 2.4, y - 2.1, radius: 0.55, color: rgb("#e1ad65"))
  }
  for p in ((34, 2), (35, 3.4), (36, 4.5), (35.5, 6.1), (36.5, 7.6), (36, 9.4)) {
    point(..p, radius: 0.6, color: rgb("#bf8a44"))
  }
})

#let spotlight = plot(60, 48, {
  shape(((1, 23), (59, 23), (59, 47), (1, 47)), rgb("#f7edef"))
  shape(((3, 45), (39, 2), (47, 5), (53, 11), (57, 23)), rgb("#fff1c4"))
  seg((1, 23), (59, 23), stroke: axis)
  draw(((13, 23), (3, 45), (44, 23)))
  draw(((12.35, 24.45), (14.4, 24.45), (15.1, 23)), stroke: axis)
  arc(3, 45, 7, 7, -65.55deg, -28.22deg, stroke: axis)
  tag(10.2, 37.5, $θ$, size: 12pt)
  tag(5, 33, $15$, size: 12pt)
  tag(28, 20, $x$, size: 12pt)
  shape(((1, 45), (3, 42), (5, 45), (4, 47)), ink)
  seg((3, 42), (5, 45), stroke: 1.5pt + red)
  // Walking figure, with the feet on the road.
  draw(((44, 13), (42, 18.5), (40, 22.5), (41.5, 22.5)), stroke: 1.25pt + ink)
  draw(((44, 13), (45, 18), (47, 22.5), (49, 22.5)), stroke: 1.4pt + ink)
  shape(((42, 8), (45, 7.5), (46, 11), (45.2, 15), (42, 15)), red)
  draw(((43, 9), (41, 12), (40.3, 15)), stroke: 1.15pt + red)
  draw(((44.5, 9), (46, 12), (48.8, 11.3)), stroke: 1.15pt + red)
  point(44.4, 6.1, radius: 1.6, color: sand, stroke: axis)
  arc(44.4, 6.1, 1.6, 1.6, 170deg, 345deg, stroke: 1.2pt + ink, fill: ink)
})

#let pulley = plot(77, 36, {
  ground(1, 31, 75)
  ground(1, 1, 75)
  for (x, name) in ((6, $B$), (60, $A$)) {
    shape(((x, 31), (x, 25), (x + 6, 25), (x + 6, 31)), blush, stroke: 1.2pt + red)
    tag(x + 3, 22, name)
  }
  let p = (46, 4)
  seg((46, 1), p, stroke: axis)
  draw(((12, 31), p, (60, 31)), stroke: 1pt + red)
  seg(p, (46, 31), stroke: guide)
  draw(((46, 29), (48, 29), (48, 31)), stroke: axis)
  point(..p, radius: 1.1, color: white, stroke: axis)
  for x in (12, 46, 60) { point(x, 31, color: white, stroke: axis) }
  tag(42.2, 4.6, $P$)
  tag(43, 28.2, $Q$)
  tag(41.8, 18, $4 thin "m"$)
  tag(29, 28.5, $y$)
  tag(53, 28.5, $x$)
  tag(26, 16.5, [dây], size: 9pt)
  tag(56, 15, [dây], size: 9pt)
  draw-arrow((66, 28), (72, 28))
  tag(74, 28, $arrow(F)$)
})

#let plane(x, y, k: 1) = {
  let at(a, b) = (x + a * k, y + b * k)
  shape(((3, 0), (0, -4.7), (1.5, -4.7), (7, 0)).map(p => at(..p)), red)
  shape(((-7, 0), (-9, -3.7), (-7.5, -3.7), (-4, -1), (6, -1), (8, 0), (9, 0.8),
    (7, 1.3), (-4.5, 1.3), (-8.5, 0.6)).map(p => at(..p)), blush, stroke: 0.6pt + red)
  shape(((-4, 4.7), (-2.4, 4.7), (4.8, 0.5), (1.2, 0.5)).map(p => at(..p)), red)
  for n in range(-3, 6) { point(..at(n, 0), radius: 0.26 * k, color: ink) }
}
#let axes(y) = {
  draw-arrow((11, y + 1.5), (11, y - 31))
  draw-arrow((8, y), (63, y))
  tag(8, y - 30, $y$)
  tag(62, y - 2.8, $x$)
}
#let aircraft-scene = plot(65, 36, {
  axes(32)
  dimension((3.6, 8), (3.6, 32))
  tag(4.2, 20, box(fill: white, inset: 0.5mm)[$10 thin "km"$], size: 9pt)
  draw(((11, 8), (42, 8), (11, 32)), stroke: dashed)
  tag(26, 5.5, $x$)
  tag(28.5, 22, $s$)
  for r in (4, 7, 10, 13) { arc(11, 32, r, r, -90deg, 0deg, stroke: 0.55pt + red) }
  shape(((9, 35), (11, 31), (13, 35)), ink)
  point(11, 32)
  plane(50, 7.5, k: 1.25)

})
#let aircraft-model = plot(65, 36, {
  axes(32)
  draw(((11, 8), (42, 8), (11, 32)))
  for p in ((11, 32), (11, 8), (42, 8)) { point(..p) }
  tag(7.6, 34, $O$)
  tag(8, 7, $A$)
  tag(45, 6, $B$)
  tag(26, 5, $x(t)$)
  tag(23, 17, $s(t)$)
  tag(7, 20, $10$)
})

#let aircraft = grid(columns: (65mm, 65mm), gutter: 10mm, aircraft-scene, aircraft-model)

#let reservoir = plot(62, 56, {
  // Both levels have the same vertex and use the same projection.
  cone(31, 13, 20, 3.2, 40, blush, inverted: true, full: true)
  let k = 4 / 6
  cone(31, 53 - 40 * k, 20 * k, 3.2 * k, 40 * k, rose, inverted: true)
  for (y, r, name) in ((13, 20, $R = 3 thin "m"$), (53 - 40 * k, 20 * k, $r$)) {
    seg((31, y), (31 + r, y), stroke: guide)
    draw(((31, y + 1.6), (32.6, y + 1.6), (32.6, y)), stroke: axis)
    tag(31 + r / 2, if y == 13 { 7.5 } else { y - 4.4 }, name, size: 9pt)
  }
  seg((31, 5), (31, 53), stroke: guide)
  dimension((7, 13), (7, 53))
  dimension((55, 53 - 40 * k), (55, 53))
  tag(3.6, 33, $6 thin "m"$, size: 9pt)
  tag(59, 40, $h$)
  for (a, b) in (((6, 13), (11, 13)), ((6, 53), (56, 53)), ((44.3, 26.33), (56, 26.33))) {
    seg(a, b, stroke: (thickness: 0.4pt, paint: ink, dash: "dotted"))
  }
  draw(((29, 1), (29, 5), (33, 5), (33, 1)), stroke: axis)
  draw-arrow((31, 5), (31, 19), color: red)
  tag(46, 2, $V'(t) = 2 thin "m"^3"/phút"$, size: 9pt)
})

#let radar = plot(64, 49, {
  ground(1, 41, 62)
  draw(((10, 11), (10, 41), (50, 11)))
  seg((6, 11), (63, 11), stroke: guide)
  draw(((10, 13), (12, 13), (12, 11)), stroke: axis)
  arc(10, 41, 8, 8, -90deg, -36.87deg)
  tag(16, 31, $θ$)
  tag(6.5, 26, $1200 thin "m"$, angle: -90deg)
  dimension((10, 4), (50, 4))
  tag(30, 1.5, $x$)
  plane(50, 10.5, k: 0.83)
  draw-arrow((57.5, 11), (63, 11), color: red)
  tag(53, 18, $v = 150 thin "m/s"$, size: 9pt)
  point(10, 41, radius: 0.85, color: ink)
  arc(10, 41, 3, 3, -35deg, 145deg, stroke: axis, fill: blush)
  tag(11, 47, [Trạm radar], size: 9pt)
})

#let ladder = plot(59, 52, {
  ground(7, 46, 51)
  seg((7, 1), (7, 46), stroke: axis)
  for y in range(3, 46, step: 3) { seg((7, y), (5.5, y + 1.5), stroke: line-style.hatch + ink) }
  draw(((7, 43), (10, 43), (10, 46)), stroke: axis)
  seg((7, 6), (37, 46), stroke: 2.8pt + red)
  for i in range(1, 7) { point(7 + 30 * i / 7, 6 + 40 * i / 7, radius: 0.63, color: white) }
  draw-arrow((13, 5), (13, 12), color: red)
  draw-arrow((39, 42), (49, 42), color: red)
  tag(21, 7.5, $y'(t) = ?$)
  tag(46, 38, $x'(t) = "0,6" thin "m/s"$, size: 9.5pt)
  tag(4, 49, $"O"$)
  tag(3, 26, $y$)
  tag(22, 49, $x$)
  tag(25, 23, $5 thin "m"$, angle: 53.13deg)
})

#let balloon = plot(64, 56, {
  ground(1, 48, 62)
  let base = (8, 48)
  let basket = (42, 14)
  seg(base, basket)
  seg(basket, (42, 48), stroke: guide)
  draw(((39.5, 48), (39.5, 45.5), (42, 45.5)), stroke: axis)
  arc(8, 48, 8, 8, -45deg, 0deg, stroke: axis)
  tag(19, 43, $θ$)
  tag(45, 31, $h$)
  point(8, 48, color: ink, radius: 0.8)
  tag(6, 43, [Camera], size: 9pt)
  dimension((8, 52), (42, 52))
  tag(25, 54.5, $100 thin "m"$, size: 9.5pt)
  point(42, 6.5, radius: 5.2, color: rose, stroke: edge)
  arc(42, 6.5, 2.4, 5.2, 0deg, 360deg, fill: blush)
  shape(((40.7, 11.8), (43.3, 11.8), (43, 14), (41, 14)), ink)
  draw-arrow((50, 12), (50, 2), color: red)
  tag(54, 17, $h'(t) = 5 thin "m/s"$, size: 9pt)
})

#let triangle = plot(38, 46, {
  shape(((6, 5), (6, 40), (32, 40)), blush, stroke: edge)
  draw(((6, 37), (9, 37), (9, 40)), stroke: axis)
  for p in ((6, 5), (6, 40), (32, 40)) { point(..p) }
  tag(6, 2, $A$)
  tag(34.5, 42, $B$)
  tag(3.5, 42, $C$)
  tag(2.7, 22.5, $y$)
  tag(19, 43, $x$)
  tag(22.5, 21, $9$)
})
