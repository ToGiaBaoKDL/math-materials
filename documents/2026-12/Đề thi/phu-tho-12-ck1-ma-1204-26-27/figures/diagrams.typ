#import "/templates/drawing.typ": arrow-line, figure-fill, path, smooth
#import "/templates/variation-table.typ": variation
#import "/templates/theme.typ": exam-lesson-palette as palette

#let red = palette.primary
#let ink = palette.ink
#let edge = 0.95pt + red
#let graph = 1.25pt + red
#let hidden = (paint: red, thickness: 0.75pt, dash: "dashed")
#let guide = (paint: rgb("#55555C"), thickness: 0.65pt, dash: "dashed")
#let pink = figure-fill(rgb("#FFD3DB"))
#let p(x,y) = (x * 1mm, y * 1mm)
#let tag(pt, body, dx: 0, dy: 0, size: 10pt, angle: 0deg) = context {
  let label = box(text(size: size, fill: ink, top-edge: "bounds", bottom-edge: "bounds", body))
  let m = measure(label)
  place(top + left, dx: pt.first() + dx*1mm - m.width/2,
    dy: pt.last() + dy*1mm - m.height/2, rotate(angle, label))
}
#let dot(pt, color: red, r: 0.5mm) = place(top + left,
  dx: pt.first()-r, dy: pt.last()-r, circle(radius: r, fill: color))
#let axis(a,b) = arrow-line(a,b,color: ink,thickness: 0.7pt)
#let axes(at, xmin, xmax, ymin, ymax, origin: (2.3,2.4), side: -1) = {
  axis(at(xmin,0), at(xmax,0))
  axis(at(0,ymin), at(0,ymax))
  tag(at(xmax,0), $x$, dx: -0.8, dy: 2.2)
  tag(at(0,ymax), $y$, dx: 2.4*side, dy: 1)
  tag(at(0,0), $O$, dx: origin.first(), dy: origin.last())
}
#let vertices(..points) = {
  for (pt,name,x,y) in points.pos() {
    dot(pt, r: 0.45mm)
    tag(pt,name,dx: x,dy: y)
  }
}

#let decreasing-cubic = block(width: 49mm, height: 40mm)[
  #let at(x,y) = p(24+8*x,27-6*y)
  #axes(at,-2.8,2.9,-2,4.35)
  #for (x,y) in ((-1,-1),(1,3)) {
    path((at(x,0),at(x,y),at(0,y)),stroke: guide)
    dot(at(x,y))
  }
  #tag(at(-1,0),$-1$,dy: -2.5)
  #tag(at(1,0),$1$,dy: 2.5)
  #tag(at(0,-1),$-1$,dx: 3.5)
  #tag(at(0,3),$3$,dx: -2.2)
  #smooth(x => at(x,-x*x*x+3*x+1), x => p(8,18*(x*x - 1)), -2.10,2.07,stroke: graph)
]

#let cube = block(width: 44mm, height: 39mm)[
  #let (a,b,c,d) = (p(14,28),p(6,36),p(29,36),p(37,28))
  #let (e,f,g,h) = (a,b,c,d).map(pt => (pt.first(),pt.last()-23mm))
  #path((e,f,g,h),stroke: edge,fill: pink,close: true)
  #path((g,h,d,c),stroke: edge,fill: pink.darken(5%),close: true)
  #path((f,b,c),stroke: edge)
  #path((b,a,d),stroke: hidden)
  #path((a,e),stroke: hidden)
  #arrow-line(a,c,color: red,thickness: 1pt,dash: "dashed",tip: 2.3mm)
  #arrow-line(e,h,color: red,thickness: 1pt,tip: 2.3mm)
  #vertices((a,$A$,-2.2,-1.5),(b,$B$,-2.6,0.4),(c,$C$,2.2,1),(d,$D$,2.5,1),
    (e,$E$,-1.7,-2.1),(f,$F$,-2.6,0),(g,$G$,2.3,1.3),(h,$H$,2.6,-1.2))
]

#let variation-table = scale(80%, reflow: true, variation(
  ($-infinity$,$-1$,$1$,$+infinity$), ($-infinity$,$0$,$-4$,$+infinity$),
  (0,1,0,1), ((0.5,$+$),(1.5,$-$),(2.5,$+$)), (1,2), width: 100mm,
))

#let increasing-cubic = block(width: 55mm, height: 39mm)[
  #let at(x,y) = p(19+8.5*x,20-5.65*y)
  #axes(at,-2,4.1,-3.25,3.4,origin: (-2.4,2.4))
  #path((at(2,0),at(2,-2),at(0,-2)),stroke: guide)
  #tag(at(0,2),$2$,dx: -2.7,dy: -1.7)
  #tag(at(2,0),$2$,dy: -2.45)
  #tag(at(0,-2),$-2$,dx: -3)
  #smooth(x => at(x,x*x*x - 3*x*x + 2), x => p(8.5,5.65*(6*x - 3*x*x)), -1.105,3.105,stroke: graph)
  #for pt in (at(0,2),at(2,-2)) { dot(pt) }
]

#let parallelepiped = block(width: 56mm, height: 35mm)[
  #let (a,b,c,d) = (p(21,23),p(13,31),p(39,31),p(47,23))
  #let (ap,bp,cp,dp) = (a,b,c,d).map(pt => (pt.first()-8mm,pt.last()-18mm))
  #path((ap,bp,cp,dp),stroke: edge,fill: pink,close: true)
  #path((cp,dp,d,c),stroke: edge,fill: pink.darken(5%),close: true)
  #path((ap,a,d),stroke: hidden)
  #arrow-line(b,a,color: red,thickness: 1pt,dash: "dashed",tip: 2.3mm)
  #for end in (bp,c) { arrow-line(b,end,color: red,thickness: 1pt,tip: 2.3mm) }
  #vertices((a,$A$,-2.7,-0.6),(b,$B$,-2.6,0.6),(c,$C$,2.4,1),(d,$D$,2.9,0.6),
    (ap,$A'$,0,-2.6),(bp,$B'$,-3,0),(cp,$C'$,3.3,0.8),(dp,$D'$,3.6,-0.6))
]

#let horizontal-asymptote = block(width: 62mm, height: 40mm)[
  #let at(x,y) = p(21+5*x,25-5*y)
  #axes(at,-4,8,-2.8,4.8,origin: (2.8,2.1))
  #path((at(-4,1),at(8,1)),stroke: 0.75pt + ink)
  #path((at(2,-2.8),at(2,4.8)),stroke: 0.75pt + ink)
  #tag(at(2,0),$2$,dx: 1.9,dy: 2.5)
  #tag(at(0,1),$1$,dx: -1.9,dy: -1.9)
  #for (a,b) in ((-4,1.2),(2.8,8)) {
    smooth(x => at(x,1+3/(x - 2)),x => p(5,15/calc.pow(x - 2,2)),a,b,stroke: graph)
  }
]

#let extrema = block(width: 68mm, height: 44mm)[
  #let at(x,y) = p(32+6.6*x,23-5.9*y)
  #axes(at,-4.9,5.23,-3.45,3.75,origin: (-2.4,2.3))
  #let pts = ((-4,-2),(-2,3),(1,-1),(3,1),(4,-3))
  #for (x,y) in pts { path((at(x,0),at(x,y),at(0,y)),stroke: guide) }
  #place(top + left,curve(
    curve.move(at(-4,-2)),
    curve.cubic(at(-3.6,-0.4),at(-2.88,3),at(-2,3)),
    curve.cubic(at(-1.3,3),at(-0.59,0.85),at(0,0)),
    curve.cubic(at(0.36,-0.52),at(0.63,-1),at(1,-1)),
    curve.cubic(at(1.76,-1),at(2.35,1),at(3,1)),
    curve.cubic(at(3.56,1),at(3.85,-1.48),at(4,-3)),
    stroke: graph))
  #for (x,y) in pts {
    dot(at(x,y))
    tag(at(x,0),$#x$,dy: if y < 0 { -2.5 } else { 2.6 })
    tag(at(0,y),$#y$,dx: if x < 0 { if y < 0 { 3.2 } else { 2.3 } } else { if y < 0 { -3.2 } else { 1.9 } },dy: if y == 1 { -2.1 } else { 0 })
  }
]

#let oblique-asymptote = block(width: 46mm, height: 44mm)[
  #let at(x,y) = p(26+4*x,26-4*y)
  #axes(at,-6,4,-4.25,6.3,side: 1)
  #path((at(-1,-4.25),at(-1,6.3)),stroke: 0.75pt + ink)
  #path((at(-6,-4),at(4,6)),stroke: 0.75pt + ink)
  #for (a,b) in ((-5.95,-1.2),(-0.8,4)) {
    smooth(x => at(x,x+2+1/(x+1)),x => p(4,4*(1/calc.pow(x+1,2) - 1)),a,b,stroke: graph)
  }
]

// A is the origin. AB, AD and AA' lie along the positive coordinate axes.
#let house = block(width: 79mm, height: 54mm)[
  #let at(x,y,z) = p(24 - 2.5*x + 5.3*y, 37 + 1.65*x - 7.7*z)
  #let (a,b,c,d) = (at(0,0,0),at(6,0,0),at(6,8,0),at(0,8,0))
  #let (ap,bp,cp,dp) = (at(0,0,3),at(6,0,3),at(6,8,3),at(0,8,3))
  #let (s,i) = (at(3,4,4),at(3,4,3))
  #path((c,d,dp,cp),stroke: edge,fill: pink.lighten(50%),close: true)
  #path((b,bp,cp,c),stroke: edge,close: true)
  #path((bp,ap,s),stroke: edge,fill: pink.lighten(32%),close: true)
  #path((bp,s,cp),stroke: edge,fill: pink,close: true)
  #path((cp,s,dp),stroke: edge,fill: pink.darken(6%),close: true)
  #path((b,a,d),stroke: hidden)
  #path((a,ap,dp),stroke: hidden)
  #for start in (ap,bp,cp,dp,s) { path((start,i),stroke: guide) }
  #axis(b,at(8.2,0,0))
  #axis(d,at(0,10,0))
  #axis(ap,at(0,0,4.6))
  #tag(at(8.2,0,0),$x$,dx: -1.1,dy: -2.1)
  #tag(at(0,10,0),$y$,dx: -1,dy: 2.5)
  #tag(at(0,0,4.6),$z$,dx: -2,dy: 0.3)
  #vertices((a,$A equiv O$,4,2.7),(b,$B$,-2.6,-1),(c,$C$,2.5,1.2),(d,$D$,2,2.6),
    (ap,$A'$,-3.2,-0.9),(bp,$B'$,-3.5,-0.7),(cp,$C'$,3.5,1),(dp,$D'$,3.6,0),
    (s,$S$,0,-2.7),(i,$I$,0,2.8))
  #tag(at(3,0,0),$6 thin "m"$,dx: -2.5,dy: -2,angle: -33deg)
  #tag(at(0,4,0),$8 thin "m"$,dy: -2.5)
  #tag(at(0,0,0.8),$3 thin "m"$,dx: 4.6)
]

#let river = block(width: 69mm, height: 49mm)[
  #let (a,ap,b,bp,m) = (p(11,13),p(11,29),p(59,5),p(59,29),p(27,29))
  #path((ap,bp,p(59,38),p(11,38)),fill: pink.lighten(35%),stroke: edge,close: true)
  #path((ap,a,m,b,bp),stroke: graph)
  #path((p(11,26),p(14,26),p(14,29)),stroke: 0.7pt + ink)
  #path((p(56,29),p(56,26),p(59,26)),stroke: 0.7pt + ink)
  #vertices((a,$A$,-2.5,-1.4),(ap,$A'$,-3.5,0.5),(b,$B$,2.6,-1),(bp,$B'$,3.5,0.5),(m,$M$,0,3.4))
  #tag(p(44,33.5),[Sông Đà])
  #tag(p(5,21),$2 thin "km"$)
  #tag(p(65,17),$3 thin "km"$)
  #for x in (11,59) {
    path((p(x,38),p(x,43)),stroke: guide)
    arrow-line(p(35,42),p(x,42),color: ink,thickness: 0.65pt)
  }
  #tag(p(35,45.5),$6 thin "km"$)
]
