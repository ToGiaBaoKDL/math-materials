#import "/templates/drawing.typ": arrow-line, figure-fill, path
#import "/templates/graphs.typ": graph
#import "/templates/theme.typ": plot-style, exam-lesson-palette as palette

#let red = palette.primary
#let edge = 1.05pt + red
#let hidden = (paint: red, thickness: 0.75pt, dash: "dashed")
#let rose = figure-fill(rgb("#FFD1D9"))
#let light = figure-fill(rgb("#FFEDF0"))
#let gold = figure-fill(rgb("#FFE2A9"))
#let plot = graph.with(curve-stroke: 1.25pt + red, asymptote-stroke: hidden, pad: 6mm)

#let cubic = plot(
  x => x*x*x - 3*x,
  xrange: (-2.65, 2.65), yrange: (-2.9, 2.9), width: 55mm, height: 52mm,
  xticks: (-1,1), yticks: (-2,2), guides: ((-1,2),(1,-2)),
  points: ((-1,2),(1,-2)), origin-offset: (-0.6mm,0.6mm),
  x-label-offsets: ("-1": (0mm,1mm), "1": (0mm,-1mm)),
  y-label-offsets: ("2": (1.3mm,0mm), "-2": (-1.3mm,0mm)),
)
#let minimum = plot(
  x => -x*x*x + 3*x*x - 1,
  xrange: (-1.8, 4.1), yrange: (-2, 4.6), width: 56mm, height: 54mm,
  xticks: (-1,2), yticks: (-1,3), guides: ((-1,3),(2,3)),
  points: ((-1,3),(0,-1),(2,3)), origin-offset: (0.4mm,-0.4mm),
  x-label-offsets: ("-1": (-2.8mm,-0.5mm), "2": (-1.9mm,-0.5mm)),
  y-label-offsets: ("3": (0.6mm,-2mm), "-1": (-0.4mm,2.4mm)),
)
#let hyperbola = plot(
  x => 2 + 1/(x - 1),
  xrange: (-2.15,4.6), yrange: (-0.85,5.05), width: 60mm, height: 52mm,
  breaks: (1,), asymptotes: (((1,-0.8),(1,4.95)), ((-2.1,2),(4.4,2))),
  origin-offset: (-0.8mm,-0.7mm), xticks: (1,), yticks: (2,),
  x-label-offsets: ("1": (2.3mm,-0.7mm)), y-label-offsets: ("2": (-1mm,-2mm)),
)
#let oblique = plot(
  x => x + 1/(x - 1),
  xrange: (-2.3,3.65), yrange: (-2.7,4.45), width: 63mm, height: 73mm,
  breaks: (1,), asymptotes: (((1,-2.7),(1,4.45)),((-2.2,-2.2),(3.58,3.58))),
  origin-offset: (-0.6mm,-0.5mm), xticks: (1,), yticks: (-1,), points: ((1,1),),
  x-label-offsets: ("1": (2.2mm,0.8mm)), y-label-offsets: ("-1": (0.4mm,-2mm)),
)

#let p(x,y) = (x*1mm,y*1mm)
#let tag(pos,body,dx: 0,dy: 0,color: black) = context {
  let label = box(text(size: 11pt, fill: color, top-edge: "bounds", bottom-edge: "bounds", body))
  let m = measure(label)
  place(top + left, dx: pos.first()+dx*1mm - m.width/2, dy: pos.last()+dy*1mm - m.height/2, label)
}
#let dot(v) = place(top + left, dx: v.first() - 0.5mm, dy: v.last() - 0.5mm, circle(radius: 0.5mm, fill: black))
#let prism = block(width: 54mm, height: 53mm)[
  #let a = p(13,5)
  #let b = p(24,12)
  #let c = p(46,5)
  #let lower(v) = (v.first() - 5mm,v.last()+35mm)
  #let (ap,bp,cp) = (lower(a),lower(b),lower(c))
  #path((a,b,bp,ap), stroke: edge, fill: rose, close: true)
  #path((b,c,cp,bp), stroke: edge, fill: light, close: true)
  #path((a,b,c), stroke: edge, fill: gold, close: true)
  #path((ap,cp),stroke: hidden)
  #for (v,name,dx,dy) in (
    (a,$A$,-2,-2.5),(b,$B$,0,-2.8),(c,$C$,2.4,-2.2),
    (ap,$A'$,-3,2.2),(bp,$B'$,1.7,3.1),(cp,$C'$,3.2,2.2),
  ) {
    dot(v)
    tag(v,name,dx: dx,dy: dy)
  }
]

#let coordinates = block(width: 76mm, height: 60mm)[
  #let a = p(27,39)
  #let b = p(11,52)
  #let c = p(59,39)
  #let upper(v) = (v.first(),v.last() - 28mm)
  #let (ap,bp,cp) = (upper(a),upper(b),upper(c))
  #path((b,c,cp,bp),stroke: edge,fill: light,close: true)
  #path((ap,bp,cp),stroke: edge,fill: gold,close: true)
  #for v in (b,c,ap) { path((a,v),stroke: hidden) }
  #for (v,end) in ((b,p(3,58.5)),(c,p(73,39)),(ap,p(27,1))) {
    arrow-line(v,end,color: black,thickness: 0.75pt)
  }
  #for (v,name,dx,dy) in (
    (a,$A$,-2.4,-1.8),(b,$B$,-2.9,-1.3),(c,$C$,2.4,-2.3),
    (ap,$A'$,2.5,-2.6),(bp,$B'$,-3.3,-0.7),(cp,$C'$,3,-1.5),
    (p(4,55),$x$,0,0),(p(71,36),$y$,0,0),(p(24,2),$z$,0,0),
    (p(17,43),$6$,0,0),(p(44,36.5),$3$,0,0),(p(29.6,25),$3$,0,0),
  ) { tag(v,name,dx: dx,dy: dy) }
]

// The small square and large square have parallel sides in the ratio 1:3.
#let frustum = block(width: 78mm, height: 53mm)[
  #let a = p(4,51)
  #let b = p(55,51)
  #let c = p(73,33)
  #let d = p(22,33)
  #let top-point(v) = (26mm + (v.first() - 4mm)/3, 9mm + (v.last() - 51mm)/3)
  #let (e,f,g,h) = (top-point(a),top-point(b),top-point(c),top-point(d))
  #path((a,b,f,e),fill: light,stroke: edge,close: true)
  #path((b,c,g,f),fill: rose,stroke: edge,close: true)
  #path((e,f,g,h),fill: gold,stroke: edge,close: true)
  #for v in (a,c,h) { path((d,v),stroke: hidden) }
  #for v in (a,b,c,d,e,f,g,h) { dot(v) }
]

// Separate one-sided limits, with a double rule at x = -1.
#let variations = block(width: 139mm, height: 41mm)[
  #let rule = plot-style.table-stroke
  #place(top+left,rect(width: 139mm,height: 9mm,fill: plot-style.variation-fill,stroke: none))
  #place(top+left,rect(width: 16mm,height: 41mm,fill: plot-style.variation-fill,stroke: none))
  #place(top+left,rect(width: 139mm,height: 41mm,stroke: rule))
  #path((p(16,0),p(16,41)),stroke: rule)
  #for y in (9,17) { path((p(0,y),p(139,y)),stroke: rule) }
  #for x in (77,78) { path((p(x,9),p(x,41)),stroke: rule) }
  #for (y,t) in ((4.5,$x$),(13,$f'(x)$),(29,$f(x)$)) { tag(p(8,y),t,color: red) }
  #for (x,t) in ((25,$-infinity$),(51,$-3$),(77.5,$-1$),(104,$1$),(130,$+infinity$)) { tag(p(x,4.5),t) }
  #for (x,t) in ((38,$+$),(51,$0$),(64,$-$),(91,$-$),(104,$0$),(117,$+$)) { tag(p(x,13),t) }
  #for (x,y,t) in ((25,36,$-infinity$),(51,22,$-5$),(71,36,$-infinity$),(84,22,$+infinity$),(104,36,$3$),(130,22,$+infinity$)) {
    tag(p(x,y),t)
  }
  #for (a,b) in ((p(30,35),p(47,23)),(p(55,23),p(66,34)),(p(89,23),p(101,35)),(p(107,35),p(125,23))) {
    arrow-line(a,b,color: red,thickness: 0.85pt)
  }
]
