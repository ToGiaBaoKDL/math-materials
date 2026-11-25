#import "/templates/drawing.typ": path, label, arrow-line, figure-fill
#import "/templates/theme.typ": figure-style
#let red = rgb("#B00012")
#let pt(p) = (p.at(0)*1mm,p.at(1)*1mm)
#let seg(..ps, dashed:false, color:red) = path(ps.pos().map(pt),stroke:if dashed { (paint:color, thickness:0.8pt,dash:"dashed") } else {0.8pt+color})
#let face(ps, shade:0) = path(ps.map(pt),stroke:none,close:true,fill:figure-fill((rgb("#FFDFE5"),rgb("#FFB1C1"),rgb("#FF91A4")).at(shade)))
#let lab(p,t,dx:0,dy:0) = label(pt(p),text(size:12pt,t),dx:dx*1mm,dy:dy*1mm,width:16mm)
#let dot(p) = place(top+left,dx:p.at(0)*1mm-0.6mm,dy:p.at(1)*1mm-0.6mm,circle(radius:0.6mm,fill:black,stroke:none))
#let arr(a,b,color:black) = arrow-line(pt(a),pt(b),color:color,thickness:0.55pt)
#let cube() = box(width:76mm,height:62mm)[
 #let A=(20,44);#let B=(65,44);#let C=(52,57);#let D=(7,57)
 #let Ap=(20,7);#let Bp=(65,7);#let Cp=(52,20);#let Dp=(7,20)
 #face((Ap,Bp,Cp,Dp)) #face((Dp,Cp,C,D),shade:1) #face((Cp,Bp,B,C),shade:2)
 #seg(A,Ap,dashed:true) #seg(A,B,dashed:true) #seg(A,D,dashed:true)
 #seg(D,Dp,Ap,Bp,B,C,D) #seg(Dp,Cp,Bp) #seg(Cp,C)
 #for (p,t,dx,dy) in ((A,[$A$],-3,-1),(B,[$B$],3,-1),(C,[$C$],1,4),(D,[$D$],-2,4),(Ap,[$A'$],0,-4),(Bp,[$B'$],2,-4),(Cp,[$C'$],3,2),(Dp,[$D'$],-3,-2)) {dot(p); lab(p,t,dx:dx,dy:dy)}
]

#import "/templates/graphs.typ": variation, graph as plot
#let diagram(name, wide:false) = image("../figures/"+name+".svg",width:if wide {110mm}else{68mm})
#let cubic() = plot(x => -x*x*x+3*x+1, xrange:(-2.25,2.3), yrange:(-1.6,3.9), xticks:(-2,-1,1,2), yticks:(-1,3), guides:((-2,3),(-1,-1),(1,3)), points:((-2,3),(-1,-1),(1,3)), curve-stroke:1.2pt+red)
#let profit() = variation(([$1$],[$10$],[$18$]),("+","−"),([$-258$],[$1200$],[$-1040$]),(0,1,0))
#let coaster() = image("../figures/tau-luon.svg", width: 84mm)
