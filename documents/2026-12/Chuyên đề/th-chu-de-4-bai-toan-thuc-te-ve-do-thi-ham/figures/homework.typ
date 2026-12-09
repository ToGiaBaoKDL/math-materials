#import "plot.typ": *

#let coast = plot((-0.4,3.9), (-0.50,1.55), g => {
  let f(x) = 48/125 * x * (x - 15/8) * (x - 3)
  for (a,b,c) in ((0,15/8,land),(15/8,3,water),(3,3.6,land)) {
    (g.fill)((g.sample)(f,a,b) + ((b,0),(a,0)),c)
  }
  (g.axes)()
  (g.fn)(f,-0.17,3.6)
  for (x,s) in ((0,$O$),(15/8,$A$),(3,$B$)) {
    (g.dot)(x,0)
    if x != 0 { (g.label)(x,0,s,dy: -2.8mm) }
  }
  (g.label)(-0.23,0,[Biển],dy: -2.5mm)
  (g.label)(0.75,0.729,[Đồi],dy: -3mm)
  (g.label)(2.5,-0.14,[Hồ])
  (g.label)(3.65,0.40,[Núi])
})

#let island = plot((0,10), (0,8), g => {
  let shore = ((0,2),(2.2,2)) + (g.sample)(x => 4.9 - 0.27*(x - 6.3)*(x - 6.3),3.05,6.3) + (g.sample)(x => 4.9 - 1.48*(x - 6.3)*(x - 6.3),6.3,7.7) + ((10,2),)
  (g.fill)(shore + ((10,0),(0,0)),land)
  (g.path)(shore,stroke: border)
  (g.line)((6.3,4.9),(7.6,7.8),stroke: road)
  (g.dot)(7.6,7.8)
  (g.label)(7.6,7.8,$O$,dx: 2.7mm,dy: -1mm)
  (g.label)(5.9,1.9,[Khu đô thị])
})

#let cable = plot((-0.65,2.8), (-0.5,8.4), g => {
  let f(x) = calc.exp(-2*x) + calc.exp(x)
  for (a,b) in ((-0.55,0),(2,2.55)) {
    (g.fill)(((a,0),(b,0),(b,8.2),(a,8.2)),rgb("#EFE1D4"))
    for i in range(1,9) {
      (g.line)((a,i),(b,i),stroke: 0.4pt + rgb("#937B69"))
      let x = if calc.even(i) { (a+b)/2 } else { a+(b - a)/4 }
      (g.line)((x,i - 1),(x,i),stroke: 0.4pt + rgb("#937B69"))
    }
    (g.line)((b,0),(b,8.2))
    (g.line)((a,0),(a,8.2))
  }
  (g.axes)()
  (g.fn)(f,0,2)
  (g.label)(1,0,[$2 "m"$],dy: -2.6mm)
})

#let pool = plot((-0.6,13.3), (-0.6,13.3),w: 65mm,h: 63mm,g => {
  let f(x) = 9 - (x*x*x/3 - 4*x*x + 12*x)/3
  (g.fill)((g.sample)(f,0,9) + ((0,0),),water)
  (g.path)(((0,0),(0,12),(12,12),(12,0),(0,0)),stroke: border)
  (g.axes)(origin: false)
  (g.fn)(f,0,9)
  (g.line)((9,12),(12,0),stroke: road)
  for (x,y,s,dx,dy) in ((0,0,$A$,-1.8mm,2mm),(12,0,$B$,1.4mm,2.4mm),(12,12,$C$,2mm,-1.3mm),
    (0,12,$D$,-2.3mm,-1mm),(9,12,$H$,0mm,-2.6mm),(0,9,$E$,-2.3mm,-0.4mm),
    (2,f(2),$F$,0mm,2.5mm),(6,f(6),$I$,0mm,-2.6mm),(9,0,$G$,0mm,2.4mm)) {
    (g.dot)(x,y)
    (g.label)(x,y,s,dx: dx,dy: dy)
  }
})

#let park = plot((-1,6.6), (-0.5,5.7), w: 70mm,h: 58.6mm,g => {
  for x in range(1,7) {
    (g.line)((x,-0.5),(x,5.7),stroke: 0.35pt + rgb("#D6DADD"))
    (g.label)(x,0,str(x),dy: 2.5mm)
  }
  for y in range(1,6) {
    (g.line)((-1,y),(6.6,y),stroke: 0.35pt + rgb("#D6DADD"))
    (g.label)(0,y,str(y),dx: -2mm)
  }
  (g.axes)()
  (g.label)(-1,0,[$-1$],dy: 2.5mm)
  let m = (-8 - 2*calc.sqrt(37))/3
  let discr = calc.sqrt(m*m+6*m - 3)
  let b = (-1 - m+discr)/2
  let c = (-1 - m - discr)/2
  let shift = (-m - 4)/2
  let vertices = ((b - shift,4 - b+shift),(b,-m - b),(c,-m - c),(c - shift,4 - c+shift))
  (g.line)((-1,5),(4.5,-0.5),stroke: road)
  (g.fn)(x => 2+3/(x - 1),1+3/3.7,6.6)
  (g.path)(vertices + (vertices.first(),),stroke: border)
  for (idx,pt) in vertices.enumerate() {
    let (x,y) = pt
    let (name,dx,dy) = (($A$,-1.5mm,2.6mm),($B$,1.5mm,-2.6mm),($C$,2.2mm,-1.9mm),($D$,-2.6mm,-0.6mm)).at(idx)
    let near(q) = ((q.first()-x)*0.12, (q.last()-y)*0.12)
    let (ux,uy) = near(vertices.at(calc.rem(idx+3,4)))
    let (vx,vy) = near(vertices.at(calc.rem(idx+1,4)))
    (g.path)(((x+ux,y+uy),(x+ux+vx,y+uy+vy),(x+vx,y+vy)),stroke: 0.5pt + ink)
    (g.dot)(x,y)
    (g.label)(x,y,name,dx: dx,dy: dy)
  }
  (g.label)(4.7,3.5,[$y=(2x+1)/(x - 1)$],dx: 3mm,dy: -1mm)
  (g.label)(4.6,1.2,[$y=-x+4$])
})

#let orchard = plot((-5.3,7), (-2,8),g => {
  let f(x) = 1+2/(x - 1)
  let a = 1+2/7
  let trees = tiling(size: (41mm, 42mm), relative: "self",
    image("rung-cay.png", width: 41mm, height: 42mm, fit: "cover"))
  (g.fill)((g.sample)(f,a,7) + ((7,8),(a,8)),trees)
  (g.axes)()
  (g.fn)(f,a,7)
  (g.line)((-2,8),(3,-2),stroke: road)
  (g.line)((-5.3,3.65),(6,-2),stroke: border)
  (g.path)(((0,3),(2,3),(2,0)),stroke: auxiliary)
  (g.dot)(2,3)
  (g.label)(0,3,[3],dx: -2mm)
  (g.label)(2,0,[2],dx: 2.2mm,dy: -2mm)
  (g.label)(-1.42,5.58,rotate(59deg,text(size: 8pt, fill: rgb("#AC1230"))[$Δ_1: 2x + y - 4 = 0$]))
  (g.label)(-2.9,3.1,rotate(23deg,text(size: 8pt)[$Δ_2: x + 2y - 2 = 0$]))
})

#let canyon = plot((-54,54), (-5,66),w: 82mm,h: 58mm,g => {
  let arch(x) = 60 - 3*x*x/80
  let deck(x) = x*x*x/25600 - 3*x/16 + 35
  for (a,b,y) in ((-54,-40,40),(40,54,30)) {
    (g.fill)(((a,0),(b,0),(b,y),(a,y)),rgb("#E8D7C8"))
    (g.line)((a,y),(b,y))
  }
  (g.axes)()
  (g.fn)(arch,-40,40)
  (g.fn)(deck,-40,40,stroke: road)
  for (x,low,high,dx) in ((-2.49,$P$,$Q$,-2.3mm),(2.49,$M$,$N$,2.4mm)) {
    (g.line)((x,deck(x)),(x,arch(x)))
    (g.label)(x,deck(x),low,dx: dx,dy: 2.6mm)
    (g.label)(x,arch(x),high,dx: dx,dy: 2.5mm)
  }
  for (x,name) in ((-40,$X(-40;40)$),(40,$Y(40;30)$)) {
    (g.dot)(x,deck(x))
    (g.label)(x,deck(x),name,dx: if x < 0 { -2mm } else { 3mm },dy: -4.4mm)
    (g.dot)(x,0)
    (g.label)(x,0,if x < 0 { $A$ } else { $B$ },dx: if x < 0 {-2mm} else {2mm},dy: -2mm)
    (g.label)(x,0,str(x),dy: 2.5mm)
  }
  for (x,tag) in ((-23.70678,$E$),(27.996,$F$)) {
    (g.dot)(x,deck(x))
    (g.label)(x,deck(x),tag,dx: if x < 0 {-1.7mm} else {-1mm},dy: -2.6mm)
  }
  (g.label)(0,60,[60],dx: 3mm,dy: -2.6mm)
  (g.label)(-37,3,$θ$)
})

#let hill(width: 76mm) = plot((-1.4,11.3), (-1.4,13), w: width, h: width * 54/76, g => {
  let f(x) = -x*x*x/4 + 1.5*x*x
  let m = (6 + 2*calc.sqrt(15))/3
  let n = (40+m - 2*f(m))/5
  let t = 20-2*n
  (g.fill)((g.sample)(f,0,6) + ((0,0),),land)
  (g.axes)()
  (g.fn)(f,0,6.14)
  (g.line)((3.5,13),(10.7,-1.4),stroke: road)
  (g.line)((m,f(m)),(n,t),stroke: 1.5pt + rgb("#17623E"))
  (g.line)((0,f(m)),(m,f(m)),stroke: auxiliary)
  (g.line)((0,t),(n,t),stroke: auxiliary)
  (g.line)((-0.45,f(m)),(-0.45,t))
  (g.label)(-0.45,(f(m)+t)/2,$H$,dx: -2.3mm)
  (g.label)(3.8,2.9,[Ngọn đồi])
  (g.label)(2.3,5.8,$f(x)$,dx: -3mm)
  (g.label)(7.6,8.4,[Cây cầu],dx: 3mm)
  (g.label)(5.2,11.8,[$y=20-2x$],dx: 6mm)
})

#let islands(solution: false) = plot((-1.5,5.6),(-1.55,4.8),g => {
  let lg(x) = calc.ln(x)/calc.ln(3)
  let exp(x) = 1 + calc.pow(3,x+1)
  let a = calc.pow(3,-1.55)
  let b = lg(3.8)-1
  (g.fill)((g.sample)(lg,a,5.6) + ((5.6,-1.55),(a,-1.55)),land)
  (g.fill)((g.sample)(exp,-1.5,b) + ((b,4.8),(-1.5,4.8)),land)
  (g.axes)()
  (g.fn)(lg,a,5.6)
  (g.fn)(exp,-1.5,b)
  (g.path)(((0,1),(3,1),(3,0)),stroke: auxiliary)
  (g.dot)(3,1)
  (g.label)(0,1,[1],dx: -2mm)
  (g.label)(3,0,[3],dy: 2.5mm)
  (g.label)(4,lg(4),[$y=log_a x$],dy: -3mm)
  if solution {
    (g.line)((-1.5,-0.5),(3.8,4.8),stroke: road)
    (g.label)(2,3,[$y=x+1$],dy: -4.5mm,dx: -3.5mm)
    (g.path)(((1/3,-1),(4,-1),(4,lg(4))),stroke: auxiliary)
    for (x,y,s,dx,dy) in ((1/3,-1,$A$,2mm,2mm),(4,-1,$B$,2mm,2mm),(4,lg(4),$C$,2mm,2mm)) {
      (g.dot)(x,y)
      (g.label)(x,y,s,dx: dx,dy: dy)
    }
    (g.label)(4,0,[4],dx: 2mm,dy: 2.5mm)
    (g.label)(0,-1,[$-1$],dx: -3mm)
  }
})
