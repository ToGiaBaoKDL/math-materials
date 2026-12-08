#import "/templates/graphs.typ": graph
#import "/templates/variation-table.typ": variation
#import "/templates/theme.typ": palette, plot-style

#let plot = graph.with(curve-stroke: 1pt + palette.heading, pad: 4mm)
#let signs = table(columns: (13mm,) + (8mm,) * 9, align: center + horizon,
  stroke: (x, y) => (top: plot-style.table-stroke, bottom: plot-style.table-stroke,
    left: if x <= 1 { plot-style.table-stroke }, right: if x == 9 { plot-style.table-stroke }),
  inset: (x: 0pt, y: 1.6mm), fill: (x,y) => if y == 0 or x == 0 { plot-style.variation-fill },
  $x$, $-infinity$, [], $-1$, [], $0$, [], $1$, [], $+infinity$,
  $y'$, [], $-$, $0$, $+$, $0$, $-$, $0$, $+$, [],
)

#let trend-min(w) = variation(($-infinity$, $-1$, $2$, $+infinity$), ($-infinity$, $1$, $-2$, $+infinity$),
  (0, 0.85, 0.12, 1), ((0.5, $+$), (1.5, $-$), (2.5, $+$)), (1, 2), function: $y$, derivative: $y'$, width: w)

#let trend-max(w) = variation(($-infinity$, $-2$, $2$, $+infinity$), ($+infinity$, $-1$, $3$, $-infinity$),
  (1, 0.15, 0.88, 0), ((0.5, $-$), (1.5, $+$), (2.5, $-$)), (1, 2), width: w)

#let slant(w) = plot(x => x + 1/x, width: w, height: w * 0.70, breaks: (0,), origin-offset: (0.6mm, 0.8mm),
  xrange: (-4,4), yrange: (-4.5,4.5), guides: ((-1,-2),(1,2)), asymptotes: (((-4,-4),(4,4)),))

#let hyperbola(w) = plot(x => 2 + 3 / (x - 1), width: w, height: w * 0.68, breaks: (1,), origin-offset: (0.8mm, 0.45mm),
  y-label-offsets: ("2": (-1.3mm, -2.0mm)),
  xrange: (-4,5), yrange: (-2.8,5), xticks: (1,), yticks: (2,), x-label-offsets: ("1": (2mm, 0.6mm)),
  asymptotes: (((1,-2.8),(1,5)), ((-4,2),(5,2))))

#let cubic(w) = plot(x => -x*x*x + 3*x*x - 4, width: w, height: w * 0.83,
  xrange: (-2,3.6), yrange: (-5,1.4), xticks: (-1,2), yticks: (-4,), origin-offset: (0.5mm, -0.4mm),
  x-label-offsets: ("-1": (-2mm, 0.2mm), "2": (0.7mm,-0.6mm)), y-label-side: left)
