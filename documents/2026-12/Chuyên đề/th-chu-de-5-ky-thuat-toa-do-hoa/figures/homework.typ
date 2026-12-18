#import "plot.typ": *
#import "/templates/variation-table.typ": variation
#import "/templates/theme.typ": exam-palette, line-style

// BTTL Cau 1: Ho tha beo (VML para 139)
#let ho-tha-beo = canvas((1850, 4480), (-2120, -680), w: 62mm, h: 36mm, pad: 1.5mm, g => {
  // Exact VML coordinates flipped vertically (y -> -y)
  let A = (2160, -2037)
  let B = (2160, -846)
  let C = (4201, -2037)
  let D = (4201, -846)
  let P = (2160, -1176)
  let Q = (3150, -2037)
  // Project the source marker onto PQ so the pole touches the stake.
  let K = (2348.5, P.at(1) + (2348.5 - P.at(0)) * (Q.at(1) - P.at(1)) / (Q.at(0) - P.at(0)))
  let E = (A.at(0), K.at(1))
  let F = (K.at(0), A.at(1))
  (g.poly)((A, B, D, C), fill: fill-water, stroke: 0.9pt + ink)
  (g.line)(K, E, stroke: 0.7pt + ink)
  (g.line)(K, F, stroke: 0.7pt + ink)
  (g.line)(P, Q, stroke: (paint: red, thickness: 1.1pt, dash: "dashed"))
  (g.dot)(..K, r: 0.45mm, fill: red)
  (g.label)(..K, $K$, dx: 2.3mm, dy: -2.0mm)
  (g.label)(..A, $A$, dx: -2.6mm, dy: 0.2mm)
  (g.label)(..C, $C$, dx: 2.5mm, dy: 0.2mm)
  (g.label)(..B, $B$, dx: -2.5mm, dy: 0.2mm)
  (g.label)(..P, $P$, dx: -2.5mm, dy: -0.2mm)
  (g.label)(..Q, $Q$, dx: 1.2mm, dy: -2.5mm)
  (g.label)(..E, $E$, dx: -2.6mm, dy: 0.2mm)
  (g.label)(..F, $F$, dx: 2.2mm, dy: -2.2mm)
})

// BTTL Cau 1: BBT (image247.png)
#let bbt-tha-beo = variation(
  ($8$, $10$, $+infinity$),
  ($+infinity$, $125$, $+infinity$),
  (1, 0, 1),
  ((0.5, $-$), (1.5, $+$)),
  (1,),
  variable: $a$,
  derivative: $f'(a)$,
  function: $f(a)$,
  width: 102mm,
)

// BTTL Cau 2: Cong vien hinh chu nhat (image260.jpeg & image261.png)
#let cong-vien-base(axes: false, w: 72mm, h: 49mm) = canvas(
  if axes { (-24, 126) } else { (-8, 108) },
  if axes { (-10, 98) } else { (-8, 88) },
  w: w,
  h: h,
  pad: 1.5mm,
  g => {
    let f(x) = x * x * x / 2000.0 - 7.0 * x * x / 100.0 + 11.0 * x / 5.0 + 40.0
    if axes {
      for gx in (-20, 0, 20, 40, 60, 80, 100, 120) {
        (g.line)((gx, -10), (gx, 98), stroke: 0.35pt + rgb("#DDE2E6"))
      }
      for gy in (0, 20, 40, 60, 80) {
        (g.line)((-24, gy), (126, gy), stroke: 0.35pt + rgb("#DDE2E6"))
      }
    }
    let curve-pts = (g.sample)(f, 0, 100, n: 120)
    // Shaded H2 below curve (H1 above stays unshaded white)
    (g.poly)(curve-pts + ((100, 0), (0, 0)), fill: fill-rose)
    // Outer rectangle ABCD
    (g.poly)(((0, 0), (100, 0), (100, 80), (0, 80)), stroke: 0.95pt + ink)
    // Dotted lines EF and PQ
    (g.line)((0, 60), (100, 60), stroke: (paint: ink, thickness: 0.75pt, dash: "dotted"))
    (g.line)((20, 0), (20, 60), stroke: (paint: ink, thickness: 0.75pt, dash: "dotted"))
    // Segment MN
    (g.line)((50, 0), (50, 80), stroke: 1.15pt + rgb("#005FE6"))
    // Cubic curve
    (g.path)(curve-pts, stroke: 1.25pt + red)

    if axes {
      (g.arrow)((-24, 0), (125, 0), color: ink, thickness: 0.7pt, tip: 1.65mm)
      (g.arrow)((0, -10), (0, 97), color: ink, thickness: 0.7pt, tip: 1.65mm)
      for tx in (-20, 20, 40, 60, 80, 100) {
        (g.line)((tx, -1.3), (tx, 1.3), stroke: 0.6pt + ink)
      }
      for ty in (20, 40, 60, 80) {
        (g.line)((-1.3, ty), (1.3, ty), stroke: 0.6pt + ink)
      }
      (g.label)(118, 0, $x$, dy: 2.8mm)
      (g.label)(0, 92, $y$, dx: -2.8mm)
    }

    for (x, y, name, dx, dy) in (
      (0, 0, $A$, -2.3mm, 2.5mm),
      (20, 0, $P$, 0mm, 2.6mm),
      (50, 0, $M$, 0mm, 2.6mm),
      (100, 0, $B$, 2.2mm, 2.5mm),
      (0, 40, $H$, -2.9mm, 0.2mm),
      (0, 60, $E$, -2.7mm, 0mm),
      (0, 80, $D$, -2.5mm, -1.8mm),
      (20, 60, $Q$, 0.2mm, -2.8mm),
      (50, 37.5, $I$, 2.5mm, -0.4mm),
      (50, 80, $N$, 0mm, -2.7mm),
      (100, 80, $C$, 1.8mm, -2.2mm),
      (100, 60, $F$, 2.5mm, 0.8mm),
    ) {
      (g.dot)(x, y, r: 0.42mm, fill: red)
      (g.label)(x, y, name, dx: dx, dy: dy, size: 8.6pt)
    }
    (g.label)(65, 52, $H_1$, size: 9pt)
    (g.label)(37, 25, $H_2$, size: 9pt)
  },
)

#let cong-vien = cong-vien-base(axes: false, w: 72mm, h: 49mm)
#let cong-vien-toa-do = cong-vien-base(axes: true, w: 78mm, h: 52mm)

// BTTL Cau 3: Bong ro (image274.png & image275.png)
#let bong-ro-base(axes: false, w: 78mm, h: 52mm) = canvas(
  (-1.35, if axes { 5.95 } else { 5.75 }),
  (-0.55, 4.45),
  w: w,
  h: h,
  pad: 1mm,
  g => {
    let f(x) = -x * x / 4.0 + x + 3.0
    // Place extracted transparent black player silhouettes behind vector lines
    let tl = (g.p)(2.785, 2.654)
    let br = (g.p)(5.181, 0.035)
    place(
      top + left,
      dx: tl.at(0),
      dy: tl.at(1),
      image("bong-ro-nguoi.png", width: br.at(0) - tl.at(0), height: br.at(1) - tl.at(1)),
    )

    // Ground line
    (g.line)((-1.3, 0), (5.05, 0), stroke: 0.85pt + ink)
    // Backboard post and perspective board
    (g.line)((-0.55, 0), (-0.55, 3.0), stroke: 0.75pt + ink)
    (g.line)((-0.55, 3.0), (-0.36, 3.05), stroke: 0.7pt + ink)
    (g.poly)(
      ((-1.02, 2.52), (-0.24, 3.28), (-0.24, 4.22), (-1.02, 3.46)),
      fill: fill-rose,
      stroke: 0.85pt + red.darken(15%),
    )
    // Hoop rim ellipse centered at (0, 3.0)
    let rim = (g.parametric)(t => 0.36 * calc.cos(t), t => 3.0 + 0.19 * calc.sin(t), 0, 2 * calc.pi, n: 60)
    (g.path)(rim, stroke: 0.8pt + ink, close: true)

    // Dashed vertical heights
    (g.line)((0, 0), (0, 3.0), stroke: (paint: rgb("#2C4CA8"), thickness: 0.65pt, dash: "dashed"))
    (g.line)((4, 0), (4, 3.0), stroke: dash-red)
    (g.line)((5, 0), (5, 1.75), stroke: (paint: rgb("#3E7B3A"), thickness: 0.65pt, dash: "dotted"))

    // Parabolic trajectory in red
    (g.fn)(f, 0, 5, stroke: 1.3pt + red)
    // Entry arrow near E
    (g.arrow)((0.42, f(0.42)), (0.04, f(0.04)), color: red, thickness: 1.1pt, tip: 1.4mm)

    if axes {
      (g.arrow)((0, 0), (5.88, 0), color: ink, thickness: 0.7pt, tip: 1.55mm)
      (g.arrow)((0, 0), (0, 4.32), color: ink, thickness: 0.7pt, tip: 1.55mm)
      (g.label)(5.82, 0, $x$, dy: 2.3mm)
      (g.label)(0, 4.22, $y$, dx: 2.2mm)
    }

    // Points & labels
    (g.dot)(0, 0, r: 0.48mm, fill: ink)
    (g.dot)(4, 0, r: 0.48mm, fill: ink)
    (g.dot)(5, 0, r: 0.48mm, fill: ink)
    (g.dot)(0, 3.0, r: 0.5mm, fill: red)
    (g.dot)(4, 3.0, r: 0.45mm, fill: red)
    // Ball ring at C(5, 1.75)
    let ball = (g.parametric)(t => 5.0 + 0.11 * calc.cos(t), t => 1.75 + 0.11 * calc.sin(t), 0, 2 * calc.pi, n: 24)
    (g.path)(ball, stroke: 1.1pt + red, fill: fill-pink, close: true)
    (g.dot)(5, 1.75, r: 0.35mm, fill: ink)

    (g.label)(0, 0, [O], dy: 2.6mm, size: 8.2pt)
    (g.label)(4, 0, [4m], dy: 2.6mm, size: 8.2pt)
    (g.label)(5, 0, [5m], dy: 2.6mm, size: 8.2pt)
    (g.label)(2.0, 0, [*Mặt đất*], dy: 3.1mm, size: 8.4pt)
    (g.label)(0, 3.0, [*E*], dx: 5.9mm, dy: 0.7mm, size: 8.4pt)
    (g.label)(4, 3.0, [*D*], dx: 2.1mm, dy: -1.8mm, size: 8.4pt)
    (g.label)(5, 1.75, [*C*], dx: 2.8mm, dy: 0mm, size: 8.4pt)
    (g.label)(4, 0, [*A*], dx: 1.9mm, dy: -2.0mm, size: 8.2pt)
    (g.label)(5, 0, [*B*], dx: 4.4mm, dy: -2.1mm, size: 8.2pt)
    (g.label)(0.42, 1.55, [3 m], size: 8.0pt)
    (g.label)(4.35, 1.85, [3 m], size: 8.0pt)
    (g.label)(5.64, 0.9, [1,75 m], size: 7.8pt)
  },
)

#let bong-ro = bong-ro-base(axes: false, w: 78mm, h: 52mm)
#let bong-ro-toa-do = bong-ro-base(axes: true, w: 84mm, h: 54mm)

// The source image is 636 × 413. Keep its three views and set the small
// dimensions as vector text, anchored to the original dimension lines.
#let oto-corolla(width) = canvas((0, 636), (-413, 0), w: width, h: width * 413 / 636, pad: 0mm, g => {
  place(top + left, image("oto-corolla.png", width: width))
  for (x, y, value, vertical) in (
    (57, 109, [145], true),
    (383, 77, [1455], true),
    (494, 171, [1776], false),
    (323, 374, [2700], false),
    (322, 393, [4639], false),
  ) {
    let label = box(fill: white, inset: (x: 0.6mm, y: 0.2mm), value)
    (g.label)(x, -y, if vertical { rotate(-90deg, reflow: true, label) } else { label }, size: 7.4pt)
  }
})

// Top-view vector car helper
#let draw-car(g, cx, cy, len, wid, vertical: false) = {
  let pt(u, v) = if vertical { (cx + v, cy + u) } else { (cx + u, cy + v) }
  let hl = len / 2
  let hw = wid / 2
  // Outer body polygon
  let body = (
    pt(-hl + 0.35, -hw), pt(hl - 0.35, -hw),
    pt(hl, -hw + 0.22), pt(hl, hw - 0.22),
    pt(hl - 0.35, hw), pt(-hl + 0.35, hw),
    pt(-hl, hw - 0.22), pt(-hl, -hw + 0.22),
  )
  (g.poly)(body, fill: white, stroke: 0.8pt + ink)
  // Windshield & cabin & rear window
  let cabin = (
    pt(-hl * 0.55, -hw * 0.72), pt(hl * 0.42, -hw * 0.72),
    pt(hl * 0.42, hw * 0.72), pt(-hl * 0.55, hw * 0.72),
  )
  (g.poly)(cabin, fill: fill-rose, stroke: 0.55pt + red.darken(10%))
  let front = (
    pt(hl * 0.16, -hw * 0.66), pt(hl * 0.42, -hw * 0.60),
    pt(hl * 0.42, hw * 0.60), pt(hl * 0.16, hw * 0.66),
  )
  (g.poly)(front, fill: fill-pink, stroke: 0.45pt + ink)
  let rear = (
    pt(-hl * 0.55, -hw * 0.60), pt(-hl * 0.34, -hw * 0.66),
    pt(-hl * 0.34, hw * 0.66), pt(-hl * 0.55, hw * 0.60),
  )
  (g.poly)(rear, fill: fill-pink, stroke: 0.45pt + ink)
  // Side mirrors
  (g.poly)((pt(hl * 0.18, -hw), pt(hl * 0.28, -hw), pt(hl * 0.25, -hw - 0.16), pt(hl * 0.16, -hw - 0.16)), fill: ink)
  (g.poly)((pt(hl * 0.18, hw), pt(hl * 0.28, hw), pt(hl * 0.25, hw + 0.16), pt(hl * 0.16, hw + 0.16)), fill: ink)
}

// BTTL Cau 4: Ngo hinh chu L (image284.png)
#let ngo-oto = canvas((-2.7, 12.2), (-0.4, 7.6), w: 80mm, h: 46mm, pad: 1.5mm, g => {
  let inner-x = 9.0
  let outer-x = 11.6
  let inner-y = 2.6
  let top-y = 6.9
  // Road surface fill
  (g.poly)(
    ((0, 0), (outer-x, 0), (outer-x, top-y), (inner-x, top-y), (inner-x, inner-y), (0, inner-y)),
    fill: fill-cream,
  )
  // Thick walls
  (g.path)(((-0.3, 0), (outer-x, 0), (outer-x, top-y)), stroke: 1.6pt + ink)
  (g.path)(((0, inner-y), (inner-x, inner-y), (inner-x, top-y)), stroke: 1.6pt + ink)
  // Dimension arrows
  (g.darrow)((0.95, 0), (0.95, inner-y), color: red, thickness: 0.85pt, tip: 1.45mm)
  (g.label)(-1.65, inner-y / 2, [Ngõ], size: 8.6pt)
  (g.label)(0.12, inner-y / 2 - 0.1, [*x (m)*], size: 7.4pt)
  (g.darrow)((inner-x, top-y), (outer-x, top-y), color: red, thickness: 0.85pt, tip: 1.45mm)
  (g.label)((inner-x + outer-x) / 2, top-y + 0.42, [Vào sân], size: 8.5pt)
  (g.label)((inner-x + outer-x) / 2, top-y - 0.42, [*2,6 (m)*], size: 8.0pt)
  // Two cars
  draw-car(g, 3.65, 1.25, 4.1, 1.55, vertical: false)
  draw-car(g, 10.3, 4.2, 4.0, 1.5, vertical: true)
})

// BTTL Cau 4: Loi giai he truc toa do (image294.png)
#let ngo-oto-toa-do = canvas((-8.9, 4.4333), (-1.1, 6.9), w: 78mm, h: 48mm, pad: 1.5mm, g => {
  let h = 3.7
  // Alley walls in red
  (g.line)((-7.4, 0), (0, 0), stroke: 1.1pt + red)
  (g.path)(((-7.2, h), (-2.6, h), (-2.6, 6.3)), stroke: 1.1pt + red)
  // Axes Ox, Oy
  (g.arrow)((0, 0), (2.7, 0), color: ink, thickness: 0.9pt, tip: 1.75mm)
  (g.arrow)((0, 0), (0, 6.6), color: ink, thickness: 0.9pt, tip: 1.75mm)
  (g.label)(2.55, 0, $x$, dy: 2.8mm)
  (g.label)(0, 6.45, $y$, dx: -2.8mm, dy: -0.6mm)
  (g.label)(0, 0, $O$, dy: 2.8mm)
  // Tilted car rectangle ABCD: B(-3,0), A(0,4), length 5, width 1.9 inward-left
  // Unit normal to BA=(3,4) pointing up-left is (-4/5, 3/5)
  let B = (-3.0, 0.0)
  let A = (0.0, 4.0)
  let C = (-3.0 - 1.9 * 0.8, 0.0 + 1.9 * 0.6)
  let D = (0.0 - 1.9 * 0.8, 4.0 + 1.9 * 0.6)
  (g.poly)((B, A, D, C), fill: fill-rose, stroke: 0.95pt + ink)
  (g.label)(..A, $A$, dx: 2.6mm, dy: 0mm)
  (g.label)(..B, $B$, dx: 0mm, dy: 2.7mm)
  (g.label)(..C, $C$, dx: -2.6mm, dy: 0.6mm)
  (g.label)(..D, $D$, dx: 2.0mm, dy: -2.4mm)
  (g.label)(-2.6, h, $M$, dx: -2.6mm, dy: -2.3mm)
  (g.label)(-1.9, 2.25, [5], size: 8.8pt)
  (g.label)(-1.13, 4.02, [1,9], size: 8.8pt)
})

// BTTL Cau 4: BBT with double bar under 0 in f'(a) row (image315.png)
#let bbt-ngo-oto = block(width: 102mm, height: 42mm, above: 0pt, below: 0pt, breakable: false)[
  #let w = 102mm
  #let h = 42mm
  #let lc = 16mm
  #let r1 = 10mm
  #let r2 = 19mm
  #let x0 = 26mm
  #let xm = 58mm
  #let x1 = 91mm
  #let y-bot = 36mm
  #let y-top = 24.5mm
  #let y-mid = 33.5mm
  #let put(cx, cy, body, color: ink) = context {
    let it = text(size: 10.5pt, fill: color, top-edge: "bounds", bottom-edge: "bounds", body)
    let sz = measure(it)
    place(top + left, dx: cx - sz.width / 2, dy: cy - sz.height / 2, it)
  }
  #place(top + left, rect(width: w, height: r1, fill: plot-style.variation-fill, stroke: none))
  #place(top + left, rect(width: lc, height: h, fill: plot-style.variation-fill, stroke: none))
  #place(top + left, rect(width: w, height: h, stroke: plot-style.table-stroke))
  #place(top + left, line(start: (lc, 0mm), end: (lc, h), stroke: plot-style.table-stroke))
  #place(top + left, line(start: (0mm, r1), end: (w, r1), stroke: plot-style.table-stroke))
  #place(top + left, line(start: (0mm, r2), end: (w, r2), stroke: plot-style.table-stroke))
  // Double vertical bar under 0 in f'(a) row
  #for dx in (-0.4mm, 0.4mm) {
    place(top + left, line(start: (x0 + dx, r1), end: (x0 + dx, r2), stroke: plot-style.table-stroke))
  }
  #put(lc / 2, r1 / 2, $a$, color: exam-palette.primary)
  #put(lc / 2, (r1 + r2) / 2, $f'(a)$, color: exam-palette.primary)
  #put(lc / 2, (r2 + h) / 2, $f(a)$, color: exam-palette.primary)
  #put(x0, r1 / 2, $0$)
  #put(xm, r1 / 2, $3$)
  #put(x1, r1 / 2, $5$)
  #put((x0 + xm) / 2, (r1 + r2) / 2, $+$)
  #put(xm, (r1 + r2) / 2, $0$)
  #put((xm + x1) / 2, (r1 + r2) / 2, $-$)
  #put(x0, y-bot, $-infinity$)
  #put(xm, y-top, $frac(37, 10)$)
  #put(x1, y-mid, $frac(19, 10)$)
  #arrow-line((x0 + 6mm, y-bot - 2mm), (xm - 5mm, y-top + 1.5mm), color: exam-palette.primary, thickness: 0.7pt, tip: 1.5mm)
  #arrow-line((xm + 5mm, y-top + 1.5mm), (x1 - 5mm, y-mid - 1.5mm), color: exam-palette.primary, thickness: 0.7pt, tip: 1.5mm)
]

// BTTL Cau 5: Ao ABCDE va choi (image320.png & image338.png)
#let ao-choi-base(axes: false, w: 60mm, h: 60mm) = canvas(
  if axes { (-7, 78) } else { (-6, 68) },
  if axes { (-6, 76) } else { (-6, 68) },
  w: w,
  h: h,
  pad: 1.5mm,
  g => {
    let f(x) = 40.0 - x * x / 10.0
    let ix = 40.0
    let iy = 30.0
    let r = 10.0
    let px = 13.92
    let py = f(px)
    let dx = ix - px
    let dy = iy - py
    let dist = calc.sqrt(dx * dx + dy * dy)
    let qx = ix - dx / dist * r
    let qy = iy - dy / dist * r
    let nx = -dy / dist * 0.75
    let ny = dx / dist * 0.75

    // Pond dotted fill
    let dots-pat = tiling(size: (2.2mm, 2.2mm), [
      #rect(width: 2.2mm, height: 2.2mm, fill: white, stroke: none)
      #place(center + horizon, circle(radius: 0.22mm, fill: rgb("#5C9E72"), stroke: none))
    ])
    let arc = (g.sample)(f, 0, 20, n: 80)
    (g.poly)(arc + ((62, 0), (62, 62), (0, 62)), fill: dots-pat)

    // Dashed extensions and projections
    (g.line)((0, 0), (0, 40), stroke: guide)
    (g.line)((0, 0), (20, 0), stroke: guide)
    (g.line)((0, iy), (ix, iy), stroke: guide)
    (g.line)((ix, 0), (ix, iy), stroke: guide)

    // Double-line bridge
    (g.poly)(
      ((px + nx, py + ny), (qx + nx, qy + ny), (qx - nx, qy - ny), (px - nx, py - ny)),
      fill: white,
      stroke: 0.75pt + ink,
    )

    // Pavilion circle
    let circ = (g.parametric)(t => ix + r * calc.cos(t), t => iy + r * calc.sin(t), 0, 2 * calc.pi, n: 90)
    (g.poly)(circ, fill: fill-pink, stroke: 0.95pt + red)

    // Solid pond borders
    (g.fn)(f, 0, 20, stroke: 1.1pt + red)
    (g.path)(((20, 0), (62, 0), (62, 62), (0, 62), (0, 40)), stroke: 0.85pt + ink)

    if axes {
      (g.arrow)((0, 0), (76, 0), color: rgb("#3A86C8"), thickness: 1.05pt, tip: 1.85mm)
      (g.arrow)((0, 0), (0, 74), color: rgb("#3A86C8"), thickness: 1.05pt, tip: 1.85mm)
      (g.label)(74.5, 0, $x$, dy: -2.6mm)
      (g.label)(0, 72.5, $y$, dx: 2.6mm)
      (g.label)(0, iy, [3], dx: -2.6mm, size: 8.8pt)
    }

    (g.dot)(ix, iy, r: 0.45mm, fill: red)
    for (x, y, name, dx, dy) in (
      (0, 0, $O$, -2.4mm, 1.4mm),
      (0, 40, $A$, -2.6mm, 0mm),
      (0, 62, $E$, -2.5mm, -0.4mm),
      (62, 62, $D$, 2.4mm, -0.2mm),
      (62, 0, $C$, 1.4mm, 2.5mm),
      (20, 0, $B$, 0.2mm, 2.7mm),
      (ix, iy, $I$, 2.1mm, 0.4mm),
    ) {
      (g.label)(x, y, name, dx: dx, dy: dy)
    }
    (g.label)(10, 0, [20m], dy: -2.2mm, size: 8.2pt)
    (g.label)(20, iy, [40m], dy: -2.2mm, size: 8.2pt)
    (g.label)(2.6, 20, rotate(90deg, [40m]), size: 8.2pt)
    (g.label)(ix + 3.2, 13, rotate(90deg, [30m]), size: 8.2pt)
  },
)

#let ao-choi = ao-choi-base(axes: false, w: 60mm, h: 60mm)
#let ao-choi-toa-do = ao-choi-base(axes: true, w: 68mm, h: 65.7mm)

// BTTL Cau 6: San van dong (image383.emf, image385.emf, image386.emf)
#let san-van-dong-base(mode: 0, w: 58mm, h: 50mm) = canvas(
  (-14, 110),
  (-10, 93),
  w: w,
  h: h,
  pad: 1.5mm,
  g => {
    let A = (0.0, 80.0)
    let B = (100.0, 80.0)
    let C = (100.0, 0.0)
    let D = (0.0, 0.0)
    let O = (50.0, 40.0)
    let R = 25.0
    let E = (80.0, 80.0)
    // General M on right arc
    let M1 = (50 + calc.sqrt(R * R - 5.8 * 5.8), 45.8)
    let G = (65.0, 60.0)
    let H = (57.5, 50.0)
    let I = (50.0, 80.0)
    let K = (57.5, 80.0)
    // Optimal M2 = (O) \cap DH
    let dh2 = H.at(0) * H.at(0) + H.at(1) * H.at(1)
    let dot = O.at(0) * H.at(0) + O.at(1) * H.at(1)
    let t = (dot - calc.sqrt(dot * dot - dh2 * (50 * 50 + 40 * 40 - R * R))) / dh2
    let M2 = (H.at(0) * t, H.at(1) * t)

    // Rectangle ABCD & circle (O, 25)
    (g.poly)((A, B, C, D), stroke: 1.0pt + ink)
    let circ = (g.parametric)(t => O.at(0) + R * calc.cos(t), t => O.at(1) + R * calc.sin(t), 0, 2 * calc.pi, n: 100)
    (g.poly)(circ, fill: fill-rose, stroke: 0.95pt + ink)

    // Horizontal radius 25m
    (g.line)((25.0, 40.0), O, stroke: 0.85pt + ink)
    (g.dot)(25.0, 40.0, r: 0.36mm, fill: ink)

    // General path D-M1-E
    (g.line)(D, M1, stroke: 0.95pt + ink)
    (g.line)(M1, E, stroke: 0.95pt + ink)

    if mode >= 1 {
      (g.line)(O, E, stroke: 0.9pt + ink)
      (g.line)(O, M1, stroke: 0.85pt + ink)
      (g.line)(H, M1, stroke: 0.85pt + ink)
      // Angle arc at O between OM1 and OE
      let a1 = calc.atan2(M1.at(0) - O.at(0), M1.at(1) - O.at(1)) / 1rad
      let a2 = calc.atan2(E.at(0) - O.at(0), E.at(1) - O.at(1)) / 1rad
      let arc = (g.parametric)(t => O.at(0) + 6.5 * calc.cos(t), t => O.at(1) + 6.5 * calc.sin(t), a1, a2, n: 16)
      (g.path)(arc, stroke: 0.65pt + ink)
      (g.dot)(..G, r: 0.38mm, fill: ink)
      (g.dot)(..H, r: 0.38mm, fill: ink)
      (g.label)(..G, $G$, dx: if mode == 1 { -2.8mm } else { 3.0mm }, dy: if mode == 1 { -2.6mm } else { 0.5mm }, size: 8.2pt)
      (g.label)(..H, $H$, dx: if mode == 1 { -2.6mm } else { 3.2mm }, dy: -1.4mm, size: 8.2pt)
    }

    if mode >= 2 {
      (g.line)(O, I, stroke: 0.55pt + ink)
      (g.line)(H, K, stroke: 0.55pt + ink)
      (g.line)(M2, H, stroke: 0.6pt + ink)
      // Highlighted optimal red segments D-M2 and M2-E
      (g.line)(D, M2, stroke: 1.3pt + red)
      (g.line)(M2, E, stroke: 1.3pt + red)
      (g.dot)(..I, r: 0.36mm, fill: ink)
      (g.dot)(..K, r: 0.36mm, fill: ink)
      (g.dot)(..M2, r: 0.42mm, fill: red)
      (g.label)(..I, $I$, dy: -2.5mm, size: 8.2pt)
      (g.label)(..K, $K$, dy: -2.5mm, size: 8.2pt)
      (g.label)(..M2, $M$, dx: -2.7mm, dy: -0.6mm, size: 8.2pt)
    }

    for (pt, name, dx, dy) in (
      (A, $A$, -2.2mm, -2.0mm),
      (B, $B$, 2.2mm, -2.0mm),
      (C, $C$, 2.2mm, 1.8mm),
      (D, $D$, -2.2mm, 1.8mm),
      (O, $O$, -1.4mm, 2.5mm),
      (E, $E$, 0mm, -2.5mm),
      (M1, $M$, 2.4mm, -1.0mm),
    ) {
      (g.dot)(..pt, r: 0.38mm, fill: if name == $M$ { red } else { ink })
      (g.label)(..pt, name, dx: dx, dy: dy, size: 8.4pt)
    }
    (g.label)(90, 80, [20m], dy: 2.3mm, size: 7.4pt)
    (g.label)(37, 40, [25m], dy: -2.2mm, size: 7.4pt)
    (g.label)(0, 40, [80m], dx: -4.6mm, size: 7.8pt)
    (g.label)(50, 0, [100m], dy: 2.5mm, size: 7.8pt)
  },
)

#let san-van-dong = san-van-dong-base(mode: 0, w: 62mm, h: 52mm)
#let san-van-dong-1 = san-van-dong-base(mode: 1, w: 60mm, h: 50.35mm)
#let san-van-dong-2 = san-van-dong-base(mode: 2, w: 60mm, h: 50.35mm)

// BTTL Cau 7: Elip chua hinh tru (image406.png & image409.png)
#let elip-tru-base(axes: false, w: 48mm, h: 33mm) = canvas(
  if axes { (-7.0, 8.2) } else { (-6.4, 6.4) },
  if axes { (-4.9, 5.9) } else { (-4.4, 4.4) },
  w: w,
  h: h,
  pad: 1mm,
  g => {
    let a = 6.0
    let b = 4.0
    let hh = 4.1 // Half-width of the inscribed cylinder in the source diagram
    let r = b * calc.sqrt(1.0 - (hh * hh) / (a * a))
    let rx = 0.32

    // Soft pink cylinder body fill
    let cyl-fill = (
      ((-hh, r), (hh, r))
      + (g.parametric)(t => hh + rx * calc.cos(t), t => r * calc.sin(t), calc.pi / 2, -calc.pi / 2, n: 30)
      + ((hh, -r), (-hh, -r))
      + (g.parametric)(t => -hh + rx * calc.cos(t), t => r * calc.sin(t), -calc.pi / 2, calc.pi / 2, n: 30)
    )
    (g.poly)(cyl-fill, fill: fill-rose)

    // Horizontal dashed generators
    (g.line)((-hh, r), (hh, r), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))
    (g.line)((-hh, -r), (hh, -r), stroke: (paint: ink, thickness: 0.75pt, dash: "dashed"))

    // Two vertical end-ellipses: left half dashed, right half solid
    for cx in (-hh, hh) {
      let left-half = (g.parametric)(t => cx + rx * calc.cos(t), t => r * calc.sin(t), calc.pi / 2, 3 * calc.pi / 2, n: 40)
      let right-half = (g.parametric)(t => cx + rx * calc.cos(t), t => r * calc.sin(t), -calc.pi / 2, calc.pi / 2, n: 40)
      (g.path)(left-half, stroke: (paint: ink, thickness: 0.7pt, dash: "dashed"))
      (g.path)(right-half, stroke: 0.9pt + ink)
    }

    // Outer ellipse in red
    let outer = (g.parametric)(t => a * calc.cos(t), t => b * calc.sin(t), 0, 2 * calc.pi, n: 120)
    (g.path)(outer, stroke: 1.2pt + red, close: true)

    if axes {
      // Solid outside, dashed inside [-6,6] and [-4,4]
      (g.line)((-6.9, 0), (-a, 0), stroke: 0.75pt + ink)
      (g.line)((-a, 0), (a, 0), stroke: guide)
      (g.arrow)((a, 0), (7.9, 0), color: ink, thickness: 0.75pt, tip: 1.55mm)
      (g.line)((0, -4.8), (0, -b), stroke: 0.75pt + ink)
      (g.line)((0, -b), (0, b), stroke: guide)
      (g.arrow)((0, b), (0, 5.7), color: ink, thickness: 0.75pt, tip: 1.55mm)
      (g.label)(7.65, 0, $x$, dy: 2.3mm, size: 8.8pt)
      (g.label)(0, 5.45, $y$, dx: -2.2mm, size: 8.8pt)
      (g.label)(-a, 0, $-6$, dx: -2.2mm, dy: 2.2mm, size: 8.2pt)
      (g.label)(a, 0, $6$, dx: 1.8mm, dy: 2.2mm, size: 8.2pt)
      (g.label)(0, b, $4$, dx: -1.8mm, dy: -2.1mm, size: 8.2pt)
      (g.label)(0, -b, $-4$, dx: -2.5mm, dy: 1.8mm, size: 8.2pt)
      (g.dot)(0, 0, r: 0.36mm, fill: ink)
      (g.label)(0, 0, $O$, dx: -2.0mm, dy: 2.2mm, size: 8.5pt)
      // M(hh, r) and vertical dashed radius r
      (g.line)((hh, r), (hh, 0), stroke: guide)
      (g.dot)(hh, r, r: 0.42mm, fill: red)
      (g.dot)(hh, 0, r: 0.38mm, fill: ink)
      (g.label)(hh, r, $M$, dx: 2.2mm, dy: -2.2mm, size: 8.8pt)
      (g.label)(hh, r / 2, $r$, dx: -2.2mm, size: 8.6pt)
      // Label h below [0, hh] matching image409.png verbatim
      (g.label)(hh / 2, 0, $h$, dy: 2.3mm, size: 8.6pt)
    }
  },
)

#let elip-tru = elip-tru-base(axes: false, w: 46mm, h: 31mm)
#let elip-tru-toa-do = elip-tru-base(axes: true, w: 54mm, h: 39mm)
