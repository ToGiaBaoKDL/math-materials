#import "/templates/graphs.typ": graph
#import "/templates/variation-table.typ": variation
#import "/templates/theme.typ": palette

#let plot = graph.with(curve-stroke: 1pt + palette.heading, pad: 4mm)
#let extrema(w) = {
  let r = calc.sqrt(2)
  let h = w * 0.79
  let g = plot(x => 4 * x*x - calc.pow(x, 4), width: w, height: h,
    xrange: (-2.6, 2.6), yrange: (-1.1, 5.1), guides: ((-r, 4), (r, 4)), yticks: (4,), xticks: (-2, 2),
    x-label-offsets: ("-2": (-2.6mm, -0.4mm), "2": (2.1mm, -0.4mm)), origin-offset: (0.3mm, 0.5mm))
  box(width: w)[
    #g
    #for (v, s) in ((-r, $-sqrt(2)$), (r, $sqrt(2)$)) {
      let x = 4mm + (v + 2.6) / 5.2 * (w - 8mm)
      place(top + left, dx: x - 3mm, dy: 4mm + 5.1/6.2 * (h - 8mm) + 1mm, text(size: 8pt, s))
    }
  ]
}

#let hyperbola(w) = plot(x => 1 + 2 / (x - 1), width: w, height: w * 0.60,
  xrange: (-3.8, 4.5), yrange: (-3.4, 4.8), breaks: (1,), xticks: (1,), yticks: (1,),
  x-label-offsets: ("1": (1.3mm, 0.5mm)), origin-offset: (0.9mm, 0.8mm),
  y-label-offsets: ("1": (-1mm, -2.2mm)),
  asymptotes: (((1,-3.4),(1,4.8)), ((-3.8,1),(4.5,1))))

#let trend(w) = variation(($-1$, $0$, $2$, $3$), ($0$, $5$, $1$, $4$),
  (0, 1, 0.18, 0.85), ((0.5, $+$), (1.5, $-$), (2.5, $+$)), (1, 2),
  derivative: $y'$, function: $y$, width: w)

#let quartic(w) = plot(x => {
  let t = calc.abs(x - 1)
  if t <= 2 { 1 - 2*t*t + t*t*t*t/4 } else { -3 + 6*(t - 2)*(t - 2) }
}, width: w, height: w * 0.68, xrange: (-2.5, 5), yrange: (-3.8, 4.1),
  guides: ((-1,-3),(1,1),(3,-3),(4,3)), xticks: (-1,1,3,4), yticks: (-3,1,3),
  x-label-offsets: ("-1": (-1mm, 0.3mm), "3": (-1mm, 0.3mm), "4": (1mm, 0.3mm)))

#let oblique(w) = plot(x => x + 1 - 1/x, width: w, height: w * 0.84,
  xrange: (-4.2,4.5), yrange: (-3.3,4.6), breaks: (0,), xticks: (-1,), yticks: (1,),
  asymptotes: (((-4.2,-3.2),(3.6,4.6)),), x-label-offsets: ("-1": (0mm, 2.4mm)),
  origin-offset: (-0.1mm, 0.5mm), y-label-offsets: ("1": (-1mm, -1.7mm)))
