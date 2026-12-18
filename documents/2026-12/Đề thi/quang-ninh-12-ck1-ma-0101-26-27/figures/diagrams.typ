#import "/templates/drawing.typ": arrow-line, figure-fill, path, smooth
#import "/templates/graphs.typ": graph

#let red = rgb("#B00012")
#let ink = rgb("#212128")
#let edge = 1pt + red
#let hidden = (paint: red, thickness: 0.75pt, dash: "dashed")
#let guide = (paint: rgb("#575760"), thickness: 0.6pt, dash: "dashed")
#let pink = figure-fill(rgb("#FFD3DB"))
#let gold = figure-fill(rgb("#FFCB5E"))

#let cubic = graph(
  x => -x*x*x + 3*x + 2,
  width: 56mm, height: 45mm, pad: 6mm, curve-stroke: 1.25pt + red,
  xrange: (-2.65, 3.35), yrange: (-1.45, 5.1), domain: (-2.09, 2.18),
  points: ((-1,0), (0,2), (1,4), (2,0)), guides: ((1,4),),
  xticks: (-1,1,2), yticks: (2,4), origin-offset: (0.5mm,0.8mm),
  x-label-offsets: ("-1": (0mm,1mm), "1": (0mm,1mm), "2": (2.8mm,1mm)),
)
#let rational = graph(
  x => x + 1/(x - 1),
  width: 56mm, height: 53mm, pad: 6mm, curve-stroke: 1.25pt + red,
  xrange: (-2.8,4.2), yrange: (-3.85,5.8), breaks: (1,),
  points: ((0,-1),(2,3)), guides: ((2,3),), xticks: (1,2), yticks: (3,),
  asymptotes: (((1,-3.85),(1,5.8)), ((-2.8,-2.8),(4.2,4.2))),
  asymptote-stroke: hidden, origin-offset: (-1mm,-0.6mm),
  x-label-offsets: ("1": (-2.4mm,1mm), "2": (1.4mm,1mm)),
)

#let p(x,y) = (x * 1mm, y * 1mm)
#let tag(pt, body, dx: 0, dy: 0, size: 10pt) = context {
  let label = box(text(size: size, fill: ink, top-edge: "bounds", bottom-edge: "bounds", body))
  let m = measure(label)
  place(top + left, dx: pt.first() + dx*1mm - m.width/2, dy: pt.last() + dy*1mm - m.height/2, label)
}
#let dot(pt, r: 0.48mm, color: ink, stroke: none) = place(top + left,
  dx: pt.first()-r, dy: pt.last()-r, circle(radius: r, fill: color, stroke: stroke))
#let axis(a,b) = arrow-line(a,b,color: ink,thickness: 0.7pt)
#let classroom = block(width: 67mm, height: 55mm)[
  #let a = p(25,31)
  #let b = p(9,45)
  #let d = p(54,31)
  #let lift(t) = (t.first(), t.last()-18mm)
  #let bp = lift(b)
  #let ap = lift(a)
  #let h = p(31.5,20)
  #let i = p(31.5,23)
  #let c = p(38,45)
  #let dp = lift(d)
  #let cp = lift(c)
  #path((bp,ap,dp,cp),fill: pink,stroke: edge,close: true)
  #path((cp,dp,d,c),fill: figure-fill(rgb("#FFEAC6")),stroke: edge,close: true)
  #path((b,bp,cp,c,b),stroke: edge)
  #path((b,a,ap),stroke: guide)
  #path((a,d),stroke: guide)
  #axis(ap,p(25,3))
  #axis(b,p(2,51.125))
  #axis(d,p(65,31))
  #path((ap,cp),stroke: 0.65pt + ink)
  #path((bp,dp),stroke: 0.65pt + ink)
  #path((h,i),stroke: 0.9pt + ink)
  #dot(h)
  #dot(i,r: 1.35mm,color: gold,stroke: 0.65pt + ink)
  #dot(i,r: 0.36mm)
  #for (pt, name, dx, dy) in (
    (a,$O equiv A$,-6.6,0), (b,$B$,-3,-0.5), (c,$C$,0,2.8), (d,$D$,2.5,2.5),
    (ap,$A'$,-3,-0.7), (bp,$B'$,-3.5,0), (cp,$C'$,3.5,0.6), (dp,$D'$,2.5,-2.4),
    (h,$H$,2,-3), (i,$I$,-2.6,1.7), (p(2,51),$x$,-0.4,2.1), (p(65,31),$y$,0,2.7), (p(25,3),$z$,-2.6,0),
  ) { tag(pt,name,dx: dx,dy: dy) }
]

#let tide = block(width: 70mm, height: 47mm)[
  #let pos(t,h) = p(10+3.75*t,40-12*h)
  #let height(t) = -t*t*t/432 + t*t/24 + 0.5
  #path((pos(0,2.5),pos(12,2.5),pos(12,0)),stroke: guide)
  #axis(pos(0,0),pos(0,2.95))
  #axis(pos(0,0),pos(14,0))
  #tag(p(16,2),[$h$ (m)])
  #tag(p(63,44),[$t$ (giờ)])
  #for t in range(0,13,step: 2) {
    path((pos(t,-0.05),pos(t,0.05)),stroke: 0.55pt+ink)
    tag(pos(t,0),str(t),dy: 3.2)
  }
  #for (j,label) in ("0,5","1","1,5","2","2,5").enumerate() {
    let y = (j+1)/2
    path((pos(-0.15,y),pos(0.15,y)),stroke: 0.55pt+ink)
    tag(pos(0,y),label,dx: -4.5)
  }
  #smooth(t => pos(t,height(t)), t => p(3.75,-12*(t/12-t*t/144)), 0,12,segments: 4,stroke: 1.25pt+red)
  #for t in (0,12) { dot(pos(t,height(t)),r: 0.6mm) }
]

#let frame = block(width: 58mm, height: 55mm)[
  #let a = p(26,5)
  #let b = p(48,20)
  #let c = p(8,39)
  #let d = p(36,50)
  #let m = p(28.5,33.5)
  #path((a,c,d),fill: pink,stroke: edge,close: true)
  #path((a,b,d),fill: figure-fill(rgb("#FFE6BD")),stroke: edge,close: true)
  #path((b,c),stroke: hidden)
  #for v in (a,b,c,d) { path((v,m),stroke: guide) }
  #dot(m,r: 0.78mm,color: white,stroke: 0.8pt+ink)
  #for (pt,name,dx,dy) in ((a,$A$,0,-2.7),(b,$B$,3,0),(c,$C$,-3,0),(d,$D$,0,2.8),(m,$M$,-3,3)) {
    tag(pt,name,dx: dx,dy: dy,size: 11pt)
  }
]

// Oblique view of the sea plane. Q, M and the three buoys use one line through O.
#let drone = block(width: 148mm, height: 61mm)[
  #let pt(x,y) = p(x/5.9,y/5.9)
  #let sea(x) = pt(x,173+(x - 247)*0.49)
  #let o = sea(247)
  #let q = sea(390)
  #let m = sea(408)
  #let a = pt(151,194)
  #let b = pt(574,215)
  #let thin = 0.65pt + ink
  #let water = rgb("#356B80")
  #let arc(a,c,d,b,stroke: thin) = place(top + left,curve(curve.move(a),curve.cubic(c,d,b),stroke: stroke))
  #path((pt(20,309),pt(201,154),pt(800,154),pt(619,309)),
    fill: figure-fill(rgb("#D8F1F6")), stroke: 0.65pt+water, close: true)
  #axis(o,pt(63,330))
  #axis(o,pt(834,173))
  #axis(o,pt(247,25))
  #for (x,y) in ((360,186),(641,201),(686,219),(272,289),(462,297)) {
    arc(pt(x,y),pt(x+10,y - 9),pt(x+17,y+12),pt(x+25,y+2),stroke: 0.65pt+water)
    arc(pt(x+25,y+2),pt(x+29,y - 2),pt(x+32,y - 3),pt(x+36,y),stroke: 0.65pt+water)
  }
  #path((sea(217),sea(478)),stroke: 0.9pt+ink)
  #for x in (289,336,450) {
    let y = 173+(x - 247)*0.49
    path((pt(x - 11,y+2),pt(x,y - 1),pt(x+11,y+2)),stroke: 0.45pt+water)
    path((pt(x - 6,y - 7),pt(x+6,y - 7),pt(x+3,y - 1),pt(x - 3,y - 1)),close: true,fill: gold,stroke: thin)
    path((pt(x,y - 7),pt(x,y - 23)),stroke: thin)
    path((pt(x,y - 23),pt(x+9,y - 19),pt(x,y - 15)),close: true,fill: red,stroke: none)
  }
  // Island, sampling station, tree and drone.
  #arc(pt(76,265),pt(113,273),pt(202,271),pt(230,265),stroke: 0.65pt+water)
  #place(top + left,curve(curve.move(pt(88,264)),curve.cubic(pt(114,207),pt(128,194),a),
    curve.cubic(pt(176,194),pt(198,226),pt(213,264)),curve.close(mode: "straight"),
    fill: figure-fill(rgb("#F3D59F")),stroke: thin))
  #path((pt(151,214),pt(151,264)),stroke:guide)
  #path((pt(139,207),pt(139,195),pt(162,195),pt(162,207)),close:true,stroke:thin,fill:white)
  #path((pt(147,207),pt(147,201),pt(154,201),pt(154,207)),stroke:thin)
  #path((pt(189,236),pt(194,200)),stroke:1pt+ink)
  #for dx in (-17,-10,11,19) {
    arc(pt(194,202),pt(194 + dx/2,185),pt(194 + dx,191),pt(194 + dx,204),stroke:1.15pt+rgb("#237650"))
  }
  #path((pt(136,177),pt(165,170)),stroke:thin)
  #path((pt(136,170),pt(165,177)),stroke:thin)
  #for x in (137,164) {
    place(top+left, dx: (x - 7)/5.9*1mm, dy: 167/5.9*1mm,
      ellipse(width: 14/5.9*1mm,height: 4/5.9*1mm,stroke:thin,fill:white))
  }
  #path((pt(144,174),pt(157,174)),stroke: 2.5pt+ink)
  // Research ship and deck.
  #arc(pt(519,242),pt(537,250),pt(593,250),pt(641,242),stroke:0.65pt+water)
  #path((pt(528,215),pt(633,209),pt(614,241),pt(538,241)),close:true,fill:white,stroke:thin)
  #path((pt(574,215),pt(574,241)),stroke:guide)
  #path((pt(548,215),pt(548,173)),stroke:thin)
  #path((pt(548,173),pt(561,177),pt(548,182)),close:true,fill:red,stroke:none)
  #path((pt(594,197),pt(594,185),pt(614,185),pt(614,197)),fill:white,stroke:thin)
  #path((pt(588,215),pt(588,196),pt(620,196),pt(620,215)),close:true,fill:white,stroke:thin)
  #for x in (592,601,610) {
    path((pt(x,200),pt(x+5,200),pt(x+5,206),pt(x,206)),close:true,fill:gold,stroke:0.45pt+ink)
  }
  #for (u,v) in ((a,m),(m,b)) {
    let mid = ((u.first()+v.first())/2,(u.last()+v.last())/2)
    path((u,v),stroke:1.3pt+red)
    arrow-line(u,mid,color:red,thickness:1.3pt,tip:2.25mm)
  }
  #for v in (a,b,q,m) { dot(v,r:0.61mm) }
  #for (x,y,name) in ((44,330,$x$),(839,190,$y$),(230,25,$z$),(268,139,$O$),
    (124,221,$A$),(560,197,$B$),(407,220,$Q$),(399,276,$M$),(500,267,$Delta$),(587,292,$(O x y)$)) {
    tag(pt(x,y),name,size:11pt)
  }
]
