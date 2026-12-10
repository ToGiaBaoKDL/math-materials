#import "/templates/graphs.typ": graph
#import "/templates/variation-table.typ": variation
#import "/templates/theme.typ": palette

#let variation-four = scale(x: 82%, y: 82%, reflow: true, variation(
  ($-1$, $0$, $2$, $3$), ($0$, $5$, $1$, $4$), (0, 1, 0.2, 0.8),
  ((0.5, $+$), (1.5, $-$), (2.5, $+$)), (1, 2), function: $y$, derivative: $y'$, width: 95mm,
))
#let plot = graph.with(width: 53mm, height: 43mm, pad: 4.8mm, curve-stroke: 1.05pt + palette.heading)
#let choice-scale = if sys.inputs.at("variant", default: "de") == "de-cach" { 0.95 } else { 1 }
#let choice-plot = plot.with(width: 65mm * choice-scale, height: 45mm * choice-scale, pad: 4mm)
#let cubic-touch = choice-plot(x => x*x*x - 3*x - 2, xrange: (-3,4), yrange: (-4.8,4.5),
  xticks: (-1,1), yticks: (-4,-2), guides: ((1,-4),), points: ((-1,0),(0,-2),(1,-4)),
  x-label-offsets: ("-1": (0mm,-1mm),"1": (0mm,-1mm)),
  y-label-offsets: ("-2": (-2mm,0mm)), origin-offset: (0.4mm,-1mm))
#let vertical = choice-plot(x => -1 + 1/(x - 1), xrange: (-4,5.5), yrange: (-4.5,4.5), breaks: (1,),
  xticks: (1,2), yticks: (-2,-1), origin-offset: (-0.5mm,-0.5mm),
  x-label-offsets: ("1": (-1.8mm,-1.7mm), "2": (1.5mm,-0.8mm)),
  y-label-offsets: ("-1": (-3.5mm,-2mm), "-2": (0.8mm,1mm)), asymptotes: (((1,-4.5),(1,4.5)), ((-4,-1),(5.5,-1))),
  asymptote-stroke: (paint: palette.heading, thickness: 0.55pt, dash: "dashed"))
#let increasing = choice-plot(x => -x*x*x + 3*x*x - 2, xrange: (-2,4), yrange: (-3,4.7),
  origin-offset: (0.8mm,-0.6mm), xticks: (2,), yticks: (-2,2), guides: ((2,2),), points: ((0,-2),(2,2)))
#let extrema-graph(width, height) = plot(x => x*x*x - 3*x*x + 2, width: width, height: height,
  xrange: (-2.3,4), yrange: (-3.1,3.5),
  xticks: (-1,1,2,3), yticks: (-2,-1,1,2), guides: ((2,-2),), points: ((0,2),(2,-2)),
  x-label-offsets: ("-1": (-1.8mm,0.8mm), "1": (1.5mm,-1mm), "2": (0mm,-1mm), "3": (1.4mm,0.8mm)),
  y-label-offsets: ("2": (-1.5mm,-1.3mm), "1": (-1.1mm,0mm), "-1": (0.8mm,0mm), "-2": (-1.3mm,0mm)),
  origin-offset: (0.4mm,0.4mm))
#let cubic-extrema = extrema-graph(68mm, 53mm)
#let cubic-extrema-large = extrema-graph(94mm, 77mm)
#let symmetric = plot(x => (x - 1)/(x + 1), width: 72mm, height: 56mm, origin-offset: (0.4mm,-0.5mm), xrange: (-4.7,3.3), yrange: (-2.7,3.8),
  breaks: (-1,), xticks: (-1,1), yticks: (-1,1), points: ((1,0),(0,-1)),
  asymptotes: (((-1,-2.7),(-1,3.8)), ((-4.7,1),(3.3,1))),
  asymptote-stroke: (paint: palette.heading, thickness: 0.55pt, dash: "dashed"))
