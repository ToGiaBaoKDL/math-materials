#import "plot.typ": *

// 1.a: Vecto phap tuyen cua duong thang (image4.png)
#let vtpt = canvas((-1.1, 4.1), (-1.2, 4.2), w: 48mm, h: 49.54mm, g => {
  (g.axes)(o-dx: -2.2mm, o-dy: -2.1mm, x-dx: -1.8mm, x-dy: -2.5mm, y-dx: 2.3mm, y-dy: 0.8mm, o-dot: true)
  // Line Delta: y = 0.55 x - 0.62
  let m = 0.55
  let c = -0.62
  (g.fn)(x => m * x + c, -0.75, 3.45, stroke: 1.2pt + red, n: 2)
  (g.label)(3.35, m * 3.35 + c, $Delta$, dx: -0.6mm, dy: -2.8mm)
  // Perpendicular dashed line through (0, 2.85): y = -x/m + 2.85
  let y0 = 2.85
  let ix = (y0 - c) / (m + 1 / m)
  let iy = m * ix + c
  (g.line)((0, y0), (ix + 0.68, iy - 0.68 / m), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // Vector n along perpendicular pointing up-left from (ix, iy) partway to (0, y0)
  let t = 0.58
  let tip = (ix * (1 - t), iy + (y0 - iy) * t)
  (g.arrow)((ix, iy), tip, color: red, thickness: 1.25pt, tip: 1.85mm)
  (g.label)(tip.at(0), tip.at(1), $arrow(n)$, dx: 3.1mm, dy: 0.8mm)
  (g.dot)(0, y0)
  (g.dot)(ix, iy, fill: red)
})

// 1.c: Vecto chi phuong cua duong thang (image20.png)
#let vtcp = canvas((-1.3, 3.9), (-1.1, 4.0), w: 50mm, h: 46mm, g => {
  (g.axes)(o-dx: -2.2mm, o-dy: -2.1mm, x-dx: -1.6mm, x-dy: -2.5mm, y-dx: 2.3mm, y-dy: 0.8mm, o-dot: true)
  // Line Delta: y = 0.52 x + 1.45
  let m = 0.52
  (g.fn)(x => m * x + 1.45, -1.35, 2.6, stroke: 1.2pt + red, n: 2)
  (g.label)(2.55, m * 2.55 + 1.45, $Delta$, dx: -0.5mm, dy: 3.1mm)
  // Parallel dashed line: y = 0.52 x - 0.55
  (g.line)((-0.75, -0.75 * m - 0.55), (3.35, 3.35 * m - 0.55), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
  // Vector u along dashed line in quadrant I
  let a = (1.15, 1.15 * m - 0.55)
  let b = (2.55, 2.55 * m - 0.55)
  (g.arrow)(a, b, color: red, thickness: 1.25pt, tip: 1.85mm)
  (g.label)((a.at(0) + b.at(0)) / 2, (a.at(1) + b.at(1)) / 2, $arrow(u)$, dx: -1.4mm, dy: -2.9mm)
})

// 2: Phuong trinh duong tron (image48.png)
#let duong-tron = canvas((-1.2, 5.4), (-1.0, 4.9), w: 48mm, h: 43.76mm, g => {
  (g.axes)(o-dx: -2.2mm, o-dy: -2.1mm, x-dx: -1.6mm, x-dy: -2.5mm, y-dx: 2.3mm, y-dy: 0.8mm, o-dot: true)
  let cx = 2.65
  let cy = 2.55
  let r = 1.65
  let circ = (g.parametric)(t => cx + r * calc.cos(t), t => cy + r * calc.sin(t), 0, 2 * calc.pi, n: 120)
  (g.path)(circ, stroke: 1.2pt + red, close: true)
  (g.line)((cx, 0), (cx, cy), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  (g.line)((0, cy), (cx, cy), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  let ang = 42deg
  let mx = cx + r * calc.cos(ang)
  let my = cy + r * calc.sin(ang)
  (g.line)((cx, cy), (mx, my), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  (g.dot)(cx, 0)
  (g.dot)(0, cy)
  (g.dot)(cx, cy, fill: red)
  (g.dot)(mx, my, fill: red)
  (g.label)(cx, 0, $a$, dy: 2.6mm)
  (g.label)(0, cy, $b$, dx: -2.5mm)
  (g.label)(cx, cy, $I$, dx: -2.0mm, dy: 2.5mm)
  (g.label)((cx + mx) / 2, (cy + my) / 2, $R$, dx: 2.3mm, dy: 1.8mm)
  (g.label)(mx, my, $M(x ";" y)$, dx: 7.4mm, dy: -2.4mm)
})

// 3: Phuong trinh Elip (image57.png)
#let elip = canvas((-4.1, 4.3), (-2.6, 3.2), w: 59mm, h: 43.21mm, g => {
  (g.axes)(o-dx: -2.3mm, o-dy: 2.4mm, x-dx: 0mm, x-dy: 2.6mm, y-dx: 2.4mm, y-dy: -0.6mm)
  let a = 3.25
  let b = 1.9
  let c = calc.sqrt(a * a - b * b)
  let pts = (g.parametric)(t => a * calc.cos(t), t => b * calc.sin(t), 0, 2 * calc.pi, n: 120)
  (g.path)(pts, stroke: 1.25pt + red, close: true)
  let ang = 59deg
  let mx = a * calc.cos(ang)
  let my = b * calc.sin(ang)
  (g.line)((-c, 0), (mx, my), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  (g.line)((c, 0), (mx, my), stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
  for (x, y, name, dx, dy) in (
    (-a, 0, $A_1$, -2.7mm, -2.5mm),
    (a, 0, $A_2$, 2.8mm, -2.5mm),
    (0, -b, $B_1$, 2.8mm, 2.6mm),
    (0, b, $B_2$, 2.8mm, -2.6mm),
    (-c, 0, $F_1$, 0mm, 3.0mm),
    (c, 0, $F_2$, 0mm, 3.0mm),
    (mx, my, $M$, 2.4mm, -2.4mm),
  ) {
    (g.dot)(x, y, fill: if name in ($M$, $F_1$, $F_2$) { red } else { ink })
    (g.label)(x, y, name, dx: dx, dy: dy)
  }
})

// 4: Phuong trinh Hypebol (image81.png)
#let hypebol = canvas((-4.3, 4.3), (-3.1, 3.2), w: 66mm, h: 50.49mm, g => {
  (g.axes)(o-dx: -1.7mm, o-dy: 3.6mm, x-dx: -0.2mm, x-dy: -2.5mm, y-dx: -2.4mm, y-dy: 0.6mm, o-dot: true)
  let a = 1.8
  let b = 1.5
  let c = calc.sqrt(a * a + b * b)
  // Fundamental rectangle and asymptotes (dashed)
  (g.poly)(((-a, -b), (a, -b), (a, b), (-a, b)), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  let xlim = 3.5
  (g.line)((-xlim, -xlim * b / a), (xlim, xlim * b / a), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  (g.line)((-xlim, xlim * b / a), (xlim, -xlim * b / a), stroke: (paint: ink, thickness: 0.65pt, dash: "dashed"))
  // Hyperbola branches: x = +-a cosh(t), y = b sinh(t)
  let tmax = 1.38
  let right-branch = (g.parametric)(t => a * calc.cosh(t), t => b * calc.sinh(t), -tmax, tmax, n: 100)
  let left-branch = (g.parametric)(t => -a * calc.cosh(t), t => b * calc.sinh(t), -tmax, tmax, n: 100)
  (g.path)(right-branch, stroke: 1.25pt + red)
  (g.path)(left-branch, stroke: 1.25pt + red)
  for (x, y, name, dx, dy) in (
    (-c, 0, $F_1$, -0.2mm, 3.1mm),
    (-a, 0, $A_1$, 2.8mm, 3.1mm),
    (a, 0, $A_2$, -2.9mm, 3.1mm),
    (c, 0, $F_2$, 0.2mm, 3.1mm),
    (0, -b, $B_1$, 2.9mm, 2.7mm),
    (0, b, $B_2$, 2.9mm, -2.7mm),
    (a, b, $P$, 0.2mm, -2.9mm),
  ) {
    (g.dot)(x, y, fill: if name in ($F_1$, $F_2$, $P$) { red } else { ink })
    (g.label)(x, y, name, dx: dx, dy: dy)
  }
})
