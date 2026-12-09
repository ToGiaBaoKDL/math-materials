#import "plot.typ": *

#let roller = plot((-6, 94), (-4, 47), w: 78mm, h: 45mm, g => {
  let f(x) = 30 - x * (x - 50) * (x - 80) / 1500
  for x in (20, 50, 200/3, 80) { (g.line)((x, 0), (x, f(x)), stroke: auxiliary) }
  for (x, y) in ((20, 6), (80, 30)) { (g.line)((0, y), (x, y), stroke: auxiliary) }
  (g.axes)()
  (g.fn)(f, 0, 89.8)
  for (x, y, name, dx, dy) in ((0, 30, $A$, 2mm, -2mm), (50, 30, $C$, -1mm, -2.6mm),
      (80, 30, $D$, 2.5mm, -2mm)) {
    (g.dot)(x,y)
    (g.label)(x,y,name,dx: dx,dy: dy)
  }
  for x in (50, 80) { (g.label)(x, 0, str(x), dy: 2.6mm) }
  for y in (6, 30) { (g.label)(0, y, str(y), dx: -3mm) }
  for x in (20, 200/3) { (g.dot)(x, f(x)) }
})

#let flight = plot((-1, 12.6), (-2.2, 9.5), g => {
  let slant(x) = 10.5 - x
  let dashed = (paint: ink, thickness: 0.75pt, dash: "dashed")
  (g.line)((2,-2.2),(2,9.5),stroke: dashed)
  (g.line)((1,slant(1)),(12.6,slant(12.6)),stroke: dashed)
  (g.axes)()
  (g.fn)(x => slant(x) - 4/(x - 2), 2.39, 12.3)
  for (x,y,name,dx,dy) in ((2.5,0,$A$,2.4mm,2.5mm),(4,4.5,$B$,0mm,-2.6mm),
      (10,0,$C$,-2mm,2.5mm),(10.5,0,$G$,1.8mm,-2.6mm)) {
    (g.dot)(x,y)
    (g.label)(x,y,name,dx: dx,dy: dy)
  }
})

#let cost = plot((-0.8,8), (-0.4,6.4), g => {
  (g.axes)()
  (g.fn)(x => x/3 + 1 + 3.25/(x+1), -0.39, 8)
  (g.line)((-0.8,1-0.8/3),(8,1+8/3),stroke: auxiliary)
})

#let toll = plot((-3.3,6.5), (-1.5,6.5), g => {
  let note(body) = box(fill: rgb("#EDF5E9"), stroke: 0.45pt + rgb("#83A77B"), radius: 1mm,
    inset: (x: 1mm, y: 0.6mm), align(center, text(size: 8pt, body)))
  (g.line)((2,-1.5),(2,6.5),stroke: road)
  (g.line)((-3.3,2),(6.5,2),stroke: 0.85pt + rgb("#6554B0"))
  (g.axes)()
  let f(x) = 2 + 1/(x - 2)
  (g.fn)(f,-3.3,2-1/3.5)
  (g.fn)(f,2+1/4.5,6.5)

  // The two faces and roof meet above the point occupied by the booth.
  let pane(pts, color) = {
    (g.fill)(pts, rgb(color))
    (g.path)(pts + (pts.first(),), stroke: 0.55pt + white)
  }
  pane(((2.65,3.92),(3.03,4.16),(3.4,3.96),(3.03,3.72)), "#65BBF0")
  pane(((2.65,3.92),(3.03,3.72),(3.03,2.95),(2.65,3.15)), "#147CC4")
  pane(((3.03,3.72),(3.4,3.96),(3.4,3.19),(3.03,2.95)), "#254B9B")
  pane(((2.72,3.78),(2.94,3.67),(2.94,3.39),(2.72,3.5)), "#D8F3FD")
  pane(((3.10,3.67),(3.33,3.82),(3.33,3.51),(3.10,3.37)), "#82C6F6")
  pane(((2.62,3.29),(3.03,3.06),(3.44,3.32),(3.44,3.16),(3.03,2.89),(2.62,3.12)), "#176BA9")
  (g.arrow)((-0.66,5.47),(2,4.66))
  (g.arrow)((-1.73,2.86),(-0.91,2))
  (g.arrow)((4.22,5.05),(3.19,4.14))
  (g.label)(-1.45,5.90,note([Đường giao \ thông QLA1]))
  (g.label)(-1.84,3.52,note([Đường giao \ thông QLB1]))
  (g.label)(4.66,5.39,note([Quầy thu vé]))
})

#let communes = plot((-3.3,6.1), (-3.3,9), g => {
  let f(x) = x + 1 + 1/(x - 2)
  let left-end = (-2.3 + calc.sqrt(2.3*2.3 + 4*7.6))/2
  let right-start = (10 - calc.sqrt(32))/2
  let lower = (g.sample)(f, -3.3, left-end)
  let upper = (g.sample)(f, right-start, 6.1)
  (g.fill)(lower + ((left-end,-3.3),(-3.3,-3.3)),land)
  (g.fill)(upper + ((6.1,9),(right-start,9)),land)
  (g.axes)()
  (g.path)(lower)
  (g.path)(upper)
  (g.line)((1,0),(1,1),stroke: auxiliary)
  (g.line)((0,1),(1,1),stroke: auxiliary)
  (g.dot)(1,1)
  (g.label)(1,0,[$1$],dy: 2.4mm)
  (g.label)(0,1,[$1$],dx: -2mm)
})

#let flowers = plot((-0.6,14), (-0.6,12), g => {
  let f(x) = -x*x*x/10 + 21*x*x/20 - 3*x + 8
  (g.fill)((g.sample)(f,0,8) + ((0,0),),land)
  (g.axes)()
  (g.fn)(f,0,8)
  (g.line)((61/13,12),(13.4,-13/9*0.4),stroke: road)
  (g.label)(6.2,10.6,$d$,dx: 2mm)
  for (x,y,name,num,dx,dy) in ((0,8,$A$,[8],2.8mm,-1.6mm),(2,5.4,$B$,[5,4],0mm,-2.6mm),
      (5,6.75,$K$,[6,75],0mm,-2.6mm),(8,0,$H$,[],2mm,-2mm)) {
    if x*y != 0 {
      (g.line)((0,y),(x,y),stroke: auxiliary)
      (g.line)((x,0),(x,y),stroke: auxiliary)
    }
    if y != 0 { (g.label)(0,y,num,dx: -3.7mm) }
    if x != 0 { (g.label)(x,0,str(x),dy: 2.6mm) }
    (g.dot)(x,y)
    (g.label)(x,y,name,dx: dx,dy: dy)
  }
  (g.label)(13,0,[13],dx: -1mm,dy: 3.3mm)
  (g.label)(7.4,3.6,[$(C)$],dx: 3mm)
})
