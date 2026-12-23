#import "/templates/drawing.typ": arrow-line, figure-fill, path, smooth
#import "/templates/variation-table.typ": variation

#let red = rgb("#B00012")
#let ink = rgb("#212128")
#let edge = 1pt + red
#let hidden = (paint: red, thickness: 0.75pt, dash: "dashed")
#let guide = (paint: rgb("#575760"), thickness: 0.6pt, dash: "dashed")
#let pink = figure-fill(rgb("#FFD3DB"))
#let p(x,y) = (x * 1mm, y * 1mm)
#let tag(pt, body, dx: 0, dy: 0, size: 10pt) = context {
  let label = box(text(size: size, fill: ink, top-edge: "bounds", bottom-edge: "bounds", body))
  let m = measure(label)
  place(top + left, dx: pt.first() + dx*1mm - m.width/2, dy: pt.last() + dy*1mm - m.height/2, label)
}
#let dot(pt, r: 0.48mm, color: ink, stroke: none) = place(top + left,
  dx: pt.first()-r, dy: pt.last()-r, circle(radius: r, fill: color, stroke: stroke))
#let axis(a,b) = arrow-line(a,b,color: ink,thickness: 0.7pt)

#let first-variation = variation(
  ($-infinity$, $1$, $3$, $+infinity$), ($-infinity$, $0$, $-2$, $+infinity$),
  (0, 1, 0, 1), ((0.5, $+$), (1.5, $-$), (2.5, $+$)), (1, 2),
  function: $y$, derivative: $y'$, width: 97mm,
)

#let second-variation = variation(
  ($-infinity$, $1$, $2$, $+infinity$), ($+infinity$, $-1$, $2$, $-infinity$),
  (1, 0, 1, 0), ((0.5, $-$), (1.5, $+$), (2.5, $-$)), (1, 2),
  function: $y$, derivative: $y'$, width: 97mm,
)

// Match the labelled points and the corner at the origin in I.5.
#let extrema = block(width: 74mm, height: 46mm)[
  #let at(x,y) = p(31 + 10*x, 38 - 7.6*y)
  #axis(at(-3,0), at(4,0))
  #axis(at(0,-0.95), at(0,4.9))
  #tag(at(4,0), $x$, dy: 2.2)
  #tag(at(0,4.9), $y$, dx: 2.3, dy: 1)
  #let points = ((-2,2),(-1,4),(1,2),(2,1),(3,3))
  #for (x,y) in points {
    path((at(x,0), at(x,y), at(0,y)), stroke: guide)
    tag(at(x,0), $#x$, dy: 2.6, size: 9pt)
  }
  #for y in range(1,5) { tag(at(0,y), $#y$, dx: if y == 1 { 1.6 } else { -1.8 }, dy: -1.5, size: 9pt) }
  #place(top + left, curve(
    curve.move(at(-2.62,1.05)),
    curve.cubic(at(-2.39,1.08),at(-2.20,1.52),at(-2,2)),
    curve.cubic(at(-1.70,2.72),at(-1.52,4),at(-1,4)),
    curve.cubic(at(-0.53,4),at(-0.27,0.55),at(0,0)),
    curve.cubic(at(0.27,0.74),at(0.53,2),at(1,2)),
    curve.cubic(at(1.36,2),at(1.66,1),at(2,1)),
    curve.cubic(at(2.47,1),at(2.83,2.3),at(3,3)),
    curve.cubic(at(3.14,3.58),at(3.27,4.07),at(3.44,4.56)),
    stroke: 1.25pt + red,
  ))
  #for (x,y) in points + ((0,0),) { dot(at(x,y), color: red) }
  #let coord(x,y,dx,dy) = tag(at(x,y), $(#x ; #y)$, dx: dx, dy: dy, size: 9pt)
  #coord(-2,2,-6.1,-1.5)
  #coord(-1,4,0,-2.8)
  #coord(0,0,4.8,2.6)
  #coord(1,2,0,-2.7)
  #coord(2,1,0,-4.2)
  #coord(3,3,5.5,-0.3)
]

#let cubic = block(width: 54mm, height: 43mm)[
  #let at(x,y) = p(19 + 9*x, 11 - 5.9*y)
  #axis(at(-1.95,0), at(3.65,0))
  #axis(at(0,-5.15), at(0,1.73))
  #tag(at(3.65,0), $x$, dy: 2.3)
  #tag(at(0,1.73), $y$, dx: -2.4, dy: 0.9)
  #tag(at(0,0), $O$, dx: -2.6, dy: 2.6)
  #tag(at(-1,0), $-1$, dx: -3.2, dy: 2.6)
  #tag(at(2,0), $2$, dy: -2.6)
  #tag(at(0,-4), $-4$, dx: -3.4, dy: 2.2)
  #let point(x) = at(x, -x*x*x + 3*x*x - 4)
  #smooth(point, x => p(9, 5.9*(3*x*x - 6*x)), -1.135, 3.085, stroke: 1.2pt + red)
  #arrow-line(point(3.07),point(3.13), color: red, thickness: 1.2pt, tip: 2mm)
  #for x in (-1,0,2) { dot(point(x), color: red) }
]

#let parallelepiped = block(width: 55mm, height: 42mm)[
  #let a = p(5,37)
  #let b = p(16,26)
  #let c = p(50,26)
  #let d = p(39,37)
  #let lift(pt) = (pt.first(), pt.last() - 21mm)
  #let (ap,bp,cp,dp) = (a,b,c,d).map(lift)
  #path((ap,bp,cp,dp), stroke: edge, fill: pink, close: true)
  #path((dp,cp,c,d), stroke: edge, fill: pink.darken(4%), close: true)
  #path((ap,a,d), stroke: edge)
  #path((a,b,c), stroke: hidden)
  #path((b,bp,d), stroke: hidden)
  #for (pt,name,x,y) in (
    (a,$A$,-2,2), (b,$B$,-3,-1), (c,$C$,2.6,0.6), (d,$D$,2,2.4),
    (ap,$A'$,-2.9,0), (bp,$B'$,-1,-2.6), (cp,$C'$,2.6,-0.9), (dp,$D'$,3,1.7),
  ) { tag(pt, name, dx: x, dy: y) }
]
