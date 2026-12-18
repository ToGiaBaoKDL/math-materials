#import "plot.typ": *
#import "/templates/variation-table.typ": variation

// Cau 1: Hanh lang chu L (image110.emf & image111.emf)
#let hanh-lang-base(solution: false, w: 74mm, h: 52mm) = canvas(
  (-0.9, 10.6),
  (-0.4, 7.6),
  w: w,
  h: h,
  pad: 2mm,
  g => {
    // Coordinates with top-left corner at (0, 6.9), C at (3, 4.9), y pointing up
    let top-y = 6.9
    let a = 3.0
    let b = 2.0
    let cy = top-y - b
    let right-x = 9.8
    let bot-y = 0.0
    // Corridor fill
    (g.poly)(
      ((0, bot-y), (0, top-y), (right-x, top-y), (right-x, cy), (a, cy), (a, bot-y)),
      fill: fill-rose,
    )
    // AB passes through the inside corner C.
    let ay = 3.15
    let bx = a * (top-y - ay) / (cy - ay)
    let A = (0, ay)
    let B = (bx, top-y)
    let C = (a, cy)
    let H = (0, cy)
    let K = (a, top-y)

    if solution {
      // Shaded angle sector at A between AH (up) and AC
      let ang-ac = calc.atan2(C.at(0) - A.at(0), C.at(1) - A.at(1)) / 1rad
      let r-sec = 0.72
      let sector = (A,) + (g.parametric)(
        t => A.at(0) + r-sec * calc.cos(t),
        t => A.at(1) + r-sec * calc.sin(t),
        ang-ac,
        calc.pi / 2,
        n: 20,
      )
      (g.poly)(sector, fill: fill-pink, stroke: 0.6pt + red)
      (g.line)(H, C, stroke: 0.75pt + ink)
      (g.line)(K, C, stroke: 0.75pt + ink)
    }

    // Walls
    (g.line)((0, bot-y), (0, top-y), stroke: 1.05pt + ink)
    (g.line)((0, top-y), (right-x, top-y), stroke: 1.05pt + ink)
    (g.line)((a, bot-y), (a, cy), stroke: 1.05pt + ink)
    (g.line)((a, cy), (right-x, cy), stroke: 1.05pt + ink)
    (g.rangle)((0, top-y), (1, top-y), (0, top-y - 1), size: 2.3mm)

    // Pole AB in red
    (g.line)(A, B, stroke: 1.35pt + red)

    // Dimension arrows a and b
    (g.darrow)((0, 0.6), (a, 0.6), color: ink, thickness: 0.65pt)
    (g.label)(a / 2, 0.6, $a$, dy: -2.5mm)
    (g.darrow)((right-x - 0.55, cy), (right-x - 0.55, top-y), color: ink, thickness: 0.65pt)
    (g.label)(right-x - 0.55, (cy + top-y) / 2, $b$, dx: 2.4mm)

    // Wall labels
    (g.label)(0, 2.05, $(T_1)$, dx: -4.2mm, size: 8.8pt)
    (g.label)(4.35, top-y, $(T_2)$, dy: -2.8mm, size: 8.8pt)
    (g.label)(a, 1.9, $(T_3)$, dx: 4.2mm, size: 8.8pt)
    (g.label)(7.75, cy, $(T_4)$, dy: 3.0mm, size: 8.8pt)

    // Points
    (g.dot)(..A, fill: red)
    (g.dot)(..B, fill: red)
    (g.dot)(..C, fill: red)
    (g.label)(..A, $A$, dx: -2.6mm, dy: -1.6mm)
    (g.label)(..B, $B$, dx: 0.2mm, dy: -2.7mm)
    (g.label)(..C, $C$, dx: 2.4mm, dy: 2.2mm)

    if solution {
      (g.dot)(..H, fill: ink)
      (g.dot)(..K, fill: ink)
      (g.label)(..H, $H$, dx: -2.7mm, dy: -0.6mm)
      (g.label)(..K, $K$, dx: -0.2mm, dy: -2.7mm)
      (g.label)(0.42, 4.18, $x$, size: 9pt)
    } else {
      (g.label)(2.65, 5.75, [thanh sào], size: 8.8pt)
    }
  },
)

#let hanh-lang = hanh-lang-base(solution: false)
#let hanh-lang-giai = hanh-lang-base(solution: true)

// Cau 2: Cai thang 3-panel vector diagram (image140.png)
#let cai-thang = block(width: 152mm, height: 59mm, above: 0pt, below: 0pt, breakable: false)[
  // Panel 1: Left 2D elevation (x: 0..64mm)
  #place(top + left, canvas((0, 64), (0, 59), w: 64mm, h: 59mm, pad: 0mm, g => {
    // Ground and wall
    (g.poly)(((5.5, 11.5), (62, 11.5), (62, 15.8), (5.5, 15.8)), fill: fill-ground, stroke: 0.75pt + ink)
    (g.poly)(((8.2, 15.8), (11.0, 15.8), (11.0, 56.0), (8.2, 56.0)), fill: fill-wall, stroke: 0.75pt + ink)
    // Support post
    (g.poly)(((14.2, 15.8), (15.4, 15.8), (15.4, 41.2), (14.2, 41.2)), fill: fill-wood, stroke: 0.65pt + ink)
    // Angled ladder resting against wall (11.0, 44.3) down to ground (47.5, 15.8)
    let x1 = 11.2
    let y1 = 44.3
    let x2 = 47.4
    let y2 = 15.8
    let dx = x2 - x1
    let dy = y2 - y1
    let len = calc.sqrt(dx * dx + dy * dy)
    let nx = -dy / len * 2.5
    let ny = dx / len * 2.5
    (g.poly)(
      ((x1, y1), (x2, y2), (x2 + nx, y2 + ny), (x1 + nx, y1 + ny)),
      fill: fill-cream,
      stroke: 0.9pt + red,
    )
    // Ladder rungs (rectangular cutouts)
    let steps = 16
    for i in range(steps) {
      let t0 = (i + 0.18) / steps
      let t1 = (i + 0.76) / steps
      let p0 = (x1 + dx * t0, y1 + dy * t0)
      let p1 = (x1 + dx * t1, y1 + dy * t1)
      let m0 = 0.25
      let m1 = 0.75
      (g.poly)(
        (
          (p0.at(0) + nx * m0, p0.at(1) + ny * m0),
          (p1.at(0) + nx * m0, p1.at(1) + ny * m0),
          (p1.at(0) + nx * m1, p1.at(1) + ny * m1),
          (p0.at(0) + nx * m1, p0.at(1) + ny * m1),
        ),
        fill: white,
        stroke: 0.45pt + ink,
      )
    }
    // Distance 1/2 m ticks
    (g.line)((11.0, 11.5), (11.0, 6.2), stroke: guide)
    (g.line)((14.2, 11.5), (14.2, 6.2), stroke: guide)
    (g.arrow)((8.0, 7.6), (11.0, 7.6), color: ink, thickness: 0.55pt, tip: 1.05mm)
    (g.arrow)((17.2, 7.6), (14.2, 7.6), color: ink, thickness: 0.55pt, tip: 1.05mm)
    (g.line)((11.0, 7.6), (14.2, 7.6), stroke: 0.55pt + ink)
    (g.label)(12.6, 3.3, $frac(1, 2) "m"$, size: 7.5pt)
    // Text labels
    (g.label)(4.0, 38.0, [Tường], size: 7.5pt)
    (g.label)(19.8, 30.8, align(center)[Cột đỡ \ 4m], size: 7.2pt)
    (g.label)(33.0, 36.2, [Thang], size: 7.5pt)
    (g.label)(57.8, 17.8, [Mặt đất], size: 7.2pt)
  }))
  // Panel 2: Middle 3D sketch (x: 65..91mm)
  #place(top + left, dx: 65mm, canvas((0, 26), (0, 59), w: 26mm, h: 59mm, pad: 0mm, g => {
    // Shaded wall parallelogram
    (g.poly)(((2.0, 8.0), (14.5, 22.0), (14.5, 55.5), (2.0, 41.5)), fill: fill-wall, stroke: 0.7pt + ink)
    // 3D ladder rails
    let l1 = (6.6, 36.8)
    let l2 = (14.2, 11.2)
    let r1 = (10.3, 40.9)
    let r2 = (17.9, 15.3)
    (g.line)(l1, l2, stroke: 0.9pt + red)
    (g.line)(r1, r2, stroke: 0.9pt + red)
    for i in range(1, 7) {
      let t = i / 7
      let a = (l1.at(0) + (l2.at(0) - l1.at(0)) * t, l1.at(1) + (l2.at(1) - l1.at(1)) * t)
      let b = (r1.at(0) + (r2.at(0) - r1.at(0)) * t, r1.at(1) + (r2.at(1) - r1.at(1)) * t)
      (g.line)(a, b, stroke: 0.65pt + ink)
    }
    // Support posts and horizontal braces
    (g.line)((7.2, 31.0), (7.2, 16.5), stroke: 0.7pt + ink)
    (g.line)((10.9, 35.1), (10.9, 20.6), stroke: 0.7pt + ink)
    (g.line)((7.2, 31.0), (10.9, 35.1), stroke: 0.6pt + ink)
    // Label "Tuong" + arrow toward right triangle
    (g.label)(19.6, 44.5, [Tường], size: 8.5pt)
    (g.arrow)((19.0, 41.5), (25.5, 31.5), color: ink, thickness: 1.2pt, tip: 1.9mm)
  }))
  // Panel 3: Right geometric triangle ABC (x: 91..152mm)
  #place(top + left, dx: 91mm, canvas((0, 61), (0, 59), w: 61mm, h: 59mm, pad: 0mm, g => {
    let B = (5.0, 12.0)
    let A = (5.0, 52.0)
    let C = (57.5, 12.0)
    let H = (9.5, 12.0)
    let M = (9.5, 52.0 - (52.0 - 12.0) * (9.5 - 5.0) / (57.5 - 5.0))
    let K = (5.0, M.at(1))
    // Shaded angle wedge at C
    let ang-ca = calc.atan2(A.at(0) - C.at(0), A.at(1) - C.at(1)) / 1rad
    let rw = 5.4
    let wedge = (C,) + (g.parametric)(
      t => C.at(0) + rw * calc.cos(t),
      t => C.at(1) + rw * calc.sin(t),
      ang-ca,
      calc.pi,
      n: 20,
    )
    (g.poly)((B, A, C), fill: fill-rose)
    (g.poly)(wedge, fill: ink.lighten(35%), stroke: 0.5pt + ink)
    // Triangle & internal lines
    (g.line)(B, A, stroke: 0.9pt + ink)
    (g.line)(B, C, stroke: 0.9pt + ink)
    (g.line)(A, C, stroke: 1.3pt + red)
    (g.line)(K, M, stroke: 0.7pt + ink)
    (g.line)(H, M, stroke: 1.05pt + red)
    // Labels
    (g.label)(..A, [A], dx: -1.8mm, dy: -2.0mm, size: 8.5pt)
    (g.label)(..K, [K], dx: -2.0mm, dy: -0.2mm, size: 8.5pt)
    (g.label)(..M, [M], dx: 1.8mm, dy: -2.1mm, size: 8.5pt)
    (g.label)(..B, [B], dx: -2.0mm, dy: -0.6mm, size: 8.5pt)
    (g.label)(..H, [H], dx: 1.8mm, dy: -1.8mm, size: 8.5pt)
    (g.label)(..C, [C], dx: 1.4mm, dy: 2.3mm, size: 8.5pt)
    (g.label)(7.2, 9.4, [0,5 m], size: 7.5pt)
    (g.label)(12.8, 30.5, [4 m], size: 7.8pt)
    (g.label)(30.5, 14.4, [x = ?], size: 8pt)
    (g.label)(32.5, 42.0, [Thang], size: 8.2pt)
    (g.arrow)((32.5, 39.2), (32.5, 33.8), color: ink, thickness: 1.1pt, tip: 1.8mm)
  }))
]

// Cau 2: BBT (image155.png)
#let bbt-thang = variation(
  ($0$, $2$, $+infinity$),
  ([], $f(2)$, []),
  (1, 0, 1),
  ((0.5, $-$), (1.5, $+$)),
  (1,),
  variable: $x$,
  derivative: $f'(x)$,
  function: $f(x)$,
  width: 102mm,
)

// Cau 3: Mat cat go tren he truc Oxy (image161.png)
#let mat-cat-go = canvas((-26.0, 30.5), (-5.0, 24.5), w: 88mm, h: 47.86mm, pad: 2mm, g => {
  let r = 20.0
  let y-ab = 10.0 * calc.sqrt(2)
  let x-ab = 10.0 * calc.sqrt(2)
  let a = 10.0
  let b = calc.sqrt(r * r - a * a)
  // Clipped circle arc for y >= -4.6
  let ang0 = calc.asin(-4.6 / r) / 1rad
  let ang1 = calc.pi - ang0
  let arc = (g.parametric)(t => r * calc.cos(t), t => r * calc.sin(t), ang0, ang1, n: 160)
  // Rectangle MNPQ
  (g.poly)(((-a, y-ab), (a, y-ab), (a, b), (-a, b)), fill: fill-rose, stroke: 1.15pt + red)
  (g.path)(arc, stroke: 1.1pt + ink)
  // Axes
  (g.axes)(o-dx: -2.1mm, o-dy: 2.4mm, x-dx: -2.0mm, x-dy: -2.3mm, y-dx: 2.2mm, y-dy: 0.8mm)
  // Radii OA, OB and chord AB
  (g.line)((0, 0), (-x-ab, y-ab), stroke: 0.85pt + ink)
  (g.line)((0, 0), (x-ab, y-ab), stroke: 0.85pt + ink)
  (g.line)((-x-ab, y-ab), (x-ab, y-ab), stroke: 0.85pt + ink)
  (g.line)((0, 0), (0, y-ab), stroke: (paint: red, thickness: 0.9pt, dash: "dashed"))
  // Dots & labels
  for (x, y, name, dx, dy) in (
    (-x-ab, y-ab, $A$, -2.6mm, -1.6mm),
    (x-ab, y-ab, $B$, 2.6mm, -1.6mm),
    (-a, y-ab, $M$, 0mm, 2.7mm),
    (a, y-ab, $Q$, 0mm, 2.7mm),
    (-a, b, $N$, -1.2mm, -2.5mm),
    (a, b, $P(a ";" b)$, 5.2mm, -2.4mm),
    (0, y-ab, $H$, 2.2mm, 2.6mm),
  ) {
    (g.dot)(x, y, r: 0.35mm, fill: if name in ($M$, $N$, $Q$) { red } else { ink })
    (g.label)(x, y, name, dx: dx, dy: dy, size: 8.8pt)
  }
  (g.label)(-9.5, 5.5, $20 "cm"$, size: 8.2pt)
  (g.label)(4.3, 9.6, $10 sqrt(2) "cm"$, size: 8.2pt)
})

// Cau 4: Cai ao ABCDE va vuon hoa (image178.jpeg)
#let ao-vuon-hoa = canvas((-5, 75), (-5, 74), w: 58mm, h: 57.325mm, pad: 2mm, g => {
  let f(x) = 48.0 - 3.0 / 25.0 * x * x
  let ix = 48.0
  let iy = 30.0
  let r = 9.0
  // The normal to the parabola at the bridge passes through I.
  let px = 15.03711
  let py = f(px)
  let dx = ix - px
  let dy = iy - py
  let dist = calc.sqrt(dx * dx + dy * dy)
  let qx = ix - dx / dist * r
  let qy = iy - dy / dist * r
  let nx = -dy / dist * 1.1
  let ny = dx / dist * 1.1

  // Dashed extensions OA, OB and projections of I
  (g.line)((0, 0), (0, 48), stroke: guide)
  (g.line)((0, 0), (20, 0), stroke: guide)
  (g.line)((0, iy), (ix, iy), stroke: guide)
  (g.line)((ix, 0), (ix, iy), stroke: guide)

  // Bridge band
  (g.poly)(
    ((px + nx, py + ny), (qx + nx, qy + ny), (qx - nx, qy - ny), (px - nx, py - ny)),
    fill: ink.lighten(35%),
    stroke: none,
  )

  // Flower garden circle
  let circ = (g.parametric)(t => ix + r * calc.cos(t), t => iy + r * calc.sin(t), 0, 2 * calc.pi, n: 90)
  (g.poly)(circ, fill: fill-pink, stroke: 0.9pt + red)

  // Solid pond borders
  (g.fn)(f, 0, 20, stroke: 1.15pt + red)
  (g.path)(((20, 0), (70, 0), (70, 68), (0, 68), (0, 48)), stroke: 0.85pt + ink)

  // Dots & labels
  for (x, y, name, dx, dy) in (
    (0, 0, $O$, -2.4mm, 0.8mm),
    (0, 48, $A$, -2.5mm, -0.6mm),
    (0, 68, $E$, -2.5mm, 0mm),
    (70, 68, $D$, 2.5mm, 0mm),
    (70, 0, $C$, 2.5mm, 0.6mm),
    (20, 0, $B$, 2.3mm, -1.2mm),
    (ix, iy, $I$, 2.3mm, -2.5mm),
  ) {
    (g.dot)(x, y, r: 0.4mm, fill: if name == $I$ { red } else { ink })
    (g.label)(x, y, name, dx: dx, dy: dy)
  }
})

// Cau 5: Mat cat cong parabol (image192.png)
#let cong-parabol = canvas((-3.7, 4.7), (-0.9, 9.6), w: 53mm, h: 58mm, pad: 2mm, g => {
  let f(x) = 9.0 - x * x
  let a = 1.62
  let y-top = f(a)
  // Parabola slightly below ground
  (g.fn)(f, -3.11, 3.11, stroke: 1.0pt + ink)
  // Ground line and flatbed
  (g.line)((-3.45, 0), (3.45, 0), stroke: 0.85pt + ink)
  (g.line)((-a - 0.35, 1.0), (a + 0.35, 1.0), stroke: 0.75pt + ink)
  // Two oval wheels
  for wx in (-0.82, 0.82) {
    let wh = (g.parametric)(t => wx + 0.23 * calc.cos(t), t => 0.5 + 0.48 * calc.sin(t), 0, 2 * calc.pi, n: 40)
    (g.poly)(wh, fill: rgb("#3E6CB5"), stroke: 0.7pt + ink)
  }
  // Cargo rectangle
  (g.poly)(((-a, 1.0), (a, 1.0), (a, y-top), (-a, y-top)), fill: fill-rose, stroke: 1.0pt + red)
  // Double arrow 1 m
  (g.darrow)((3.55, 0), (3.55, 1.0), color: red, thickness: 0.75pt, tip: 1.15mm)
  (g.label)(4.12, 0.5, [*1 m*], size: 8pt)
})

// Cau 5: Loi giai he truc toa do (image194.png)
#let cong-parabol-toa-do = canvas((-3.8, 5.4), (-1.1, 10.6), w: 53mm, h: 58mm, pad: 2mm, g => {
  let f(x) = 9.0 - x * x
  let a = 1.633
  let y-top = f(a)
  (g.axes)(o-dx: 2.0mm, o-dy: 2.3mm, x-dx: 0mm, x-dy: 2.5mm, y-dx: 2.4mm, y-dy: 0.6mm)
  (g.fn)(f, -3.14, 3.14, stroke: 1.15pt + red)
  (g.poly)(((-a, 1.0), (a, 1.0), (a, y-top), (-a, y-top)), fill: fill-rose, stroke: 0.85pt + ink)
  (g.line)((a, 1.0), (a, 0), stroke: guide)
  for (x, y, name, dx, dy) in (
    (-3, 0, $-3$, -2.6mm, -2.2mm),
    (3, 0, $3$, 2.2mm, -2.2mm),
    (0, 9, $9$, -2.2mm, -2.0mm),
    (0, 1, $1$, -2.0mm, -2.2mm),
    (-a, 1, $M$, -2.8mm, 0mm),
    (a, 1, $N$, 2.6mm, 0mm),
    (a, y-top, $P$, 2.5mm, 0mm),
    (-a, y-top, $Q$, -2.6mm, 0mm),
    (a, 0, $a$, 0mm, 2.5mm),
  ) {
    (g.dot)(x, y, r: 0.36mm, fill: if name in ($M$, $N$, $P$, $Q$) { red } else { ink })
    (g.label)(x, y, name, dx: dx, dy: dy)
  }
})

// Cau 5: BBT (image205.png) -- PRESERVE exact source signs (- 0 +) with up/down arrows!
#let bbt-cong = variation(
  ($0$, $frac(2 sqrt(6), 3)$, $3$),
  ([], $S lr(( frac(2 sqrt(6), 3) ))$, []),
  (0, 1, 0),
  ((0.5, $-$), (1.5, $+$)),
  (1,),
  variable: $a$,
  derivative: $S'(a)$,
  function: $S(a)$,
  width: 108mm,
)
