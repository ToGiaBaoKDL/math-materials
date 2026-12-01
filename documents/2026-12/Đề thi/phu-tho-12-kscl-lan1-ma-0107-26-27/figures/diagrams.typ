#import "/templates/drawing.typ": path, arrow-line, label, figure-fill
#import "/templates/graphs.typ": graph
#import "/templates/theme.typ": plot-style

#let red = rgb("#B00012")
#let edge = 0.85pt + red
#let dash = (thickness: 0.72pt, paint: red, dash: "dashed")
#let p(x, y) = (x * 1mm, y * 1mm)
#let face(points, shade) = path(points, close: true, fill: figure-fill(rgb(shade)), stroke: edge)
#let vertex(point, name, dx, dy) = {
  place(top + left, dx: point.at(0) - 0.32mm, dy: point.at(1) - 0.32mm,
    circle(radius: 0.32mm, fill: black, stroke: none))
  label(point, name, dx: dx * 1mm, dy: dy * 1mm)
}
#let cubic = graph(x => x*x*x - 3*x, width: 56mm, height: 42mm,
  xrange: (-2.4, 2.5), yrange: (-2.9, 3), xticks: (-1,1), yticks: (-2,2),
  guides: ((-1,2),(1,-2)), points: ((-1,2),(1,-2)), curve-stroke: 1.15pt + red)

// Identical vertex order in the two source drawings; only the parallelepiped leans.
#let solid(cube: false) = box(width: 56mm, height: if cube { 41mm } else { 37mm })[
  #let width = if cube { 25 } else { 30 }
  #let height = if cube { width } else { 19 }
  #let depth-x = if cube { 10.5 } else { 11 }
  #let depth-y = if cube { 7.5 } else { 9 }
  #let lean = if cube { 0 } else { 4 }
  #let left = if cube { (56 - width - depth-x) / 2 } else { 5 }
  #let project(x, y, z) = p(
    left + x * width + y * depth-x + z * lean,
    4 + (1 - y) * depth-y + (1 - z) * height,
  )
  #let B = project(0,0,0); #let C = project(1,0,0); #let A = project(0,1,0); #let D = project(1,1,0)
  #let Bt = project(0,0,1); #let Ct = project(1,0,1)
  #let At = project(0,1,1); #let Dt = project(1,1,1)
  #face((B,C,Ct,Bt),"#FFC3CB")
  #face((C,D,Dt,Ct),"#FF96A8")
  #face((Bt,Ct,Dt,At),"#FFE2E7")
  #path((B,A,D),stroke:dash) #path((A,At),stroke:dash)
  #for (point,name,dx,dy) in (
    (A,[$A$],-2,-1.5),(B,[$B$],-2,2),(C,[$C$],2,2),(D,[$D$],2.3,0.3),
    (At,[$A'$],-1,-2.5),(Bt,[$B'$],-3,0),(Ct,[$C'$],0,-2.6),(Dt,[$D'$],2.5,-1.2),
  ) {vertex(point,name,dx,dy)}
]

#let chandelier = box(width: 58mm, height: 57mm)[
  #let A=p(9,13); #let B=p(43,18); #let C=p(38,6)
  #let G=p(30,37/3); #let S=p(30,39)
  #face((p(2,23),p(51,23),p(57,2),p(8,2)),"#FFE5EA")
  #path((A,B,C,A),stroke:dash) #path((G,S),stroke:dash)
  #for (end,tip) in ((A,p(16,21.67)),(B,p(38.67,25)),(C,p(35.33,17))) {
    path((S,end),stroke:edge)
    arrow-line(S,tip,color:red,thickness:0.95pt)
  }
  #arrow-line(S,p(30,54),color:black,thickness:0.9pt)
  #for (point,name,dx,dy) in ((A,[$A$],-2.5,0),(B,[$B$],3,0),(C,[$C$],1.8,-2),
    (G,[$G$],-0.8,-2.7),(S,[$S$],-2.8,1)) {vertex(point,name,dx,dy)}
  #label(p(16,29),[$arrow(F)_1$]) #label(p(43,31),[$arrow(F)_2$])
  #label(p(32,22),[$arrow(F)_3$],dx:-1.9mm)
  #label(p(34,49),[$arrow(P)$])
]

#let forces = box(width: 58mm, height: 40mm)[
  #let O=p(13,24)
  #face((p(2,36),p(49,36),p(57,11),p(10,11)),"#FFE3E8")
  #arrow-line(O,p(13,2),color:red)
  #arrow-line(O,p(43,31),color:red)
  #arrow-line(O,p(48,15),color:red)
  #path((p(13,20),p(17,20-4*9/35),p(17,24-4*9/35)),stroke:0.55pt+black)
  #path((p(13,21.5),p(15.5,21.5+2.5*7/30),p(15.5,24+2.5*7/30)),stroke:0.55pt+black)
  #path(range(17).map(i => p(13+10*calc.cos((-14.42+27.55*i/16)*1deg),24+10*calc.sin((-14.42+27.55*i/16)*1deg))),stroke:0.65pt+red)
  #label(p(28,24),[$60°$])
  #vertex(O,[$O$],-2.7,2) #label(p(9,5),[$arrow(F)_1$])
  #label(p(47,32),[$arrow(F)_2$]) #label(p(52,15),[$arrow(F)_3$])
]

#let pyramid = box(width: 54mm, height: 44mm)[
  #let A=p(18,30); #let B=p(4,40); #let C=p(35,40); #let D=p(49,30)
  #let H=p(11,35); #let S=p(11,4)
  #face((S,B,C),"#FFC4CE") #face((S,C,D),"#FFE1E7")
  #path((B,A,D),stroke:dash) #path((A,S),stroke:dash) #path((H,S),stroke:dash)
  #for (point,name,dx,dy) in ((A,[$A$],1,-2.5),(B,[$B$],-2,1),(C,[$C$],1.5,2),(D,[$D$],2.3,0),
    (H,[$H$],2,1.7),(S,[$S$],0,-2.5)) { vertex(point,name,dx,dy) }
]

#let squares(n, named: false) = {
  if not named {
    let rule = 1.4pt
    let opening = 8mm - rule
    return box(fill: red, inset: rule, grid(
      columns: (opening,) * n, rows: (opening, opening), gutter: rule,
      ..range(2 * n).map(_ => rect(width: opening, height: opening, fill: white, stroke: none)),
    ))
  }
  let side = 9mm
  let cells = ()
  for row in (1,2) {
    cells.push(align(right,text(size:10pt)[Hàng #row #h(1mm)]))
    for col in range(n) { cells.push(rect(width:side,height:side,stroke:none)) }
  }
  cells.push([])
  for col in range(1,n+1) { cells.push(pad(top:1.4mm,text(size:9pt)[Cột #col])) }
  table(columns: (auto,)+(side,)*n,
    align:center+horizon, inset:0pt, row-gutter:0pt,
    stroke:(x,y) => if x==0 or y==2 {none} else {edge},
    ..cells)
}

// One-sided limits in I.10 occupy separate cells either side of the double rule.
#let variations(rational: false) = {
  let width = if rational {114} else {98}
  let xs = if rational {((19,[$-infinity$]),(41,[$0$]),(63,[$1$]),(85,[$2$]),(106,[$+infinity$]))}
    else {((20,[$-2$]),(43,[$0$]),(66,[$2$]),(90,[$3$]))}
  let signs = if rational {((30,[$+$]),(41,[$0$]),(52,[$-$]),(74,[$-$]),(85,[$0$]),(96,[$+$]))}
    else {((31.5,[$-$]),(43,[$0$]),(54.5,[$+$]),(66,[$0$]),(78,[$-$]))}
  let values = if rational {((19,30,[$-infinity$]),(41,18,[$1$]),(57,30,[$-infinity$]),(69,18,[$+infinity$]),(85,30,[$5$]),(106,18,[$+infinity$]))}
    else {((20,21,[$2$]),(43,30,[$-3$]),(66,18,[$4$]),(90,26.5,[$-1$]))}
  let mark(x,y,body) = context {
    let t = text(size:10pt,top-edge:"bounds",bottom-edge:"bounds",body)
    let size=measure(t)
    place(top+left,dx:x*1mm - size.width/2,dy:y*1mm - size.height/2,t)
  }
  block(width:width*1mm,height:34mm,breakable:false)[
    #place(top+left,rect(width:width*1mm,height:7mm,fill:plot-style.variation-fill,stroke:none))
    #place(top+left,rect(width:13mm,height:34mm,fill:plot-style.variation-fill,stroke:none))
    #place(top+left,rect(width:width*1mm,height:34mm,stroke:plot-style.table-stroke))
    #for y in (7,14) {path((p(0,y),p(width,y)),stroke:plot-style.table-stroke)}
    #path((p(13,0),p(13,34)),stroke:plot-style.table-stroke)
    #if rational {for x in (62.6,63.4) {path((p(x,7),p(x,34)),stroke:plot-style.table-stroke)}}
    #mark(6.5,3.5,[$x$]) #mark(6.5,10.5,if rational {[$y'$]} else {[$f'(x)$]})
    #mark(6.5,24,if rational {[$y$]} else {[$f(x)$]})
    #for (x,t) in xs {mark(x,3.5,t)}
    #for (x,t) in signs {mark(x,10.5,t)}
    #for (x,y,t) in values {mark(x,y,t)}
    #for i in range(values.len() - 1) {
      if rational and i==2 {continue}
      let (x,y,_)=values.at(i)
      let (xx,yy,_)=values.at(i+1)
      let offset=(yy - y)*4/(xx - x)
      arrow-line(p(x+4,y+offset),p(xx - 4,yy - offset),color:red,thickness:0.65pt)
    }
  ]
}
