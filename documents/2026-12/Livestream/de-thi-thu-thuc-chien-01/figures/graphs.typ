#import "/templates/variation-table.typ": variation
#import "/templates/graphs.typ": graph
#import "/templates/theme.typ": palette

#let variations(width) = scale(x: 85%, y: 85%, reflow: true, variation(
  ($-infinity$, $-3$, $0$, $3$, $+infinity$),
  ($+infinity$, $-1$, $1$, $-1$, $+infinity$),
  (1, 0, 0.73, 0, 1),
  ((0.5, $-$), (1.5, $+$), (2.5, $-$), (3.5, $+$)), (1, 2, 3),
  width: width / 0.85,
))

#let cubic(width) = graph(x => x*x*x - 3*x,
  width: width, height: (width - 6mm) * 0.94, pad: 3.3mm,
  xrange: (-2.4, 2.4), yrange: (-2.25, 2.25), domain: (-2.03, 2.03),
  curve-stroke: 1.15pt + palette.heading,
)

// The source fixes both asymptotes and the ordering of the intercepts.
#let rational(width) = graph(x => 1 + 1 / (x + 1),
  width: width, height: (width - 8mm) * 0.89, pad: 3.5mm, breaks: (-1,),
  xrange: (-5, 4), yrange: (-4, 5), xticks: (-1,), yticks: (1,),
  x-label-offsets: ("-1": (-1.5mm, 0.8mm)), y-label-offsets: ("1": (0.6mm, -1.4mm)),
  origin-offset: (0.6mm, 0.6mm),
  asymptotes: (((-1,-4),(-1,5)), ((-5,1),(4,1))),
  asymptote-stroke: (thickness: 0.65pt, paint: palette.heading, dash: "dashed"),
  curve-stroke: 1.15pt + palette.heading,
)
