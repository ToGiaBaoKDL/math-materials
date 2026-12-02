#import "/templates/variation-table.typ": variation
#import "/templates/graphs.typ": graph
#import "/templates/drawing.typ": arrow-line, label, path, smooth
#import "/templates/theme.typ": palette

#let peak = ((0.5, $+$), (1.5, $-$))
#let trough = ((0.5, $-$), (1.5, $+$))
#let height-table = variation(($-infinity$, $5/2$, $+infinity$), ($-infinity$, $261/8$, $-infinity$),
  (0, 1, 0), peak, (1,), variable: $t$, function: $h(t)$, derivative: $h'(t)$)

#let position-axis = block(width: 90mm, height: 12mm, breakable: false)[
  #arrow-line((1mm, 4mm), (89mm, 4mm), color: palette.ink)
  #for (x, mark) in ((27mm, $O$), (56mm, $s(t)$)) {
    place(top + left, line(start: (x, 2.8mm), end: (x, 5.2mm), stroke: 0.7pt))
    place(top + left, dx: x - 6mm, dy: 6.2mm, box(width: 12mm, align(center, mark)))
  }
]

#let acceleration-graph = block(width: 46mm, height: 39.4mm, breakable: false)[
  #let p(t, a) = (12mm + t * 7mm, 14mm - a * 7mm)
  #let guide = (paint: palette.ink, thickness: 0.5pt, dash: "dashed")
  #for (t, a) in ((1, 1), (3, -3)) {
    path((p(0, a), p(t, a), p(t, 0)), stroke: guide)
  }
  #arrow-line(p(-1, 0), p(4.2, 0), color: palette.ink, thickness: 0.65pt)
  #arrow-line(p(0, -3.55), p(0, 1.95), color: palette.ink, thickness: 0.65pt)
  #smooth(t => p(t, 1 - (t - 1) * (t - 1)), t => (7mm, 14mm * (t - 1)),
    1, 3, segments: 1, stroke: 0.9pt + palette.ink)
  #for (t, a, body) in (
    (-0.35, -0.38, $O$), (0.42, 1.77, $a$), (4.12, 0.44, $t$),
    (-0.35, 1, $1$), (-0.53, -3, $-3$),
    (1, -0.38, $1$), (1.88, -0.38, $2$), (3.28, -0.38, $3$), (1.97, -1.53, $a(t)$),
  ) { label(p(t, a), body) }
]

#let figures = (
  "dang-1-cau-1": variation(($0$, $4$, $10$), ([], $105$, []),
    (0, 1, 0), peak, (1,), variable: $t$, function: $v(t)$, derivative: $v'(t)$),
  "dang-1-cau-2": variation(([], $2$, []), ([], $2$, []),
    (0, 1, 0), peak, (1,), variable: $t$, function: $v(t)$, derivative: $v'(t)$),
  "dang-1-cau-4": variation(($20$, $80$, $120$), ($E(20)$, $E(80)$, $E(120)$),
    (0, 1, 0), peak, (1,), variable: $v$, function: $E(v)$, derivative: $E'(v)$),
  "truc-so": position-axis,
  "dang-2-cau-10": variation(($0$, $ln 5$, $+infinity$), ($6250/9$, $1250$, $0$),
    (0.48, 1, 0), peak, (1,), variable: $t$, function: $h(t)$, derivative: $h'(t)$),
  "do-thi-nong-do": graph(t => 30*t/(200+t), xrange: (-75, 3300), yrange: (-2, 35),
    domain: (0, 3100), x-axis-label: $t$, yticks: (30,), asymptotes: (((0, 30), (3100, 30)),),
    asymptote-stroke: 0.7pt + palette.primary, width: 85mm, height: 47mm),
  "nong-do-koh": image("nong-do-koh.svg", width: 138mm),
  "tu-luyen-2": variation(($0$, $2$, $8$), ([], $29$, []), (0, 1, 0), peak, (1,),
    variable: $t$, function: $v$, derivative: $v'$, domain: (0, 2)),
  "do-cao": height-table,
  "tu-luyen-5": variation(($-infinity$, $0$, $"46,23"$, $+infinity$),
    ($-infinity$, $23$, $-"41,33"$, $+infinity$), (0, 0.8, 0.19, 1),
    ((0.5, $+$), (1.5, $-$), (2.5, $+$)), (1, 2), variable: $x$, function: $y$, derivative: $y'$),
  "tu-luyen-6": variation(($0$, $10$, $15$), ($0$, $35/2$, $0$), (0, 1, 0), peak, (1,),
    function: $G(x)$, derivative: $G'(x)$),
  "do-thi-gia-toc": acceleration-graph,
  "tu-luyen-7": variation(($1$, $2$, $3$), ([], [], []), (0, 1, 0), peak, (1,),
    variable: $t$, function: $f(t)$, derivative: $f'(t)$),
  "tu-luyen-11": variation(($0$, $+infinity$), ($2$, $26$), (0, 1), ((0.5, $+$),), (),
    variable: $t$, function: $f(t)$, derivative: $f'(t)$),
  "do-thi-dan-so": graph(t => (26*t + 10)/(t+5), xrange: (-2, 51), yrange: (-2, 30),
    domain: (0, 47), x-axis-label: $t$, xticks: (1,), yticks: (2, 6, 26), guides: ((1,6),),
    asymptotes: (((0,26),(47,26)),), asymptote-stroke: 0.7pt + palette.primary,
    width: 84mm, height: 53mm),
  "tu-luyen-13": variation(($0$, $15$, $+infinity$), ($0$, $675$, $-infinity$), (0.4, 1, 0),
    peak, (1,), variable: $t$, function: $G'(t)$, derivative: $G''(t)$),
  "tu-luyen-14": variation(($0$, $7/3$, $10$, $+infinity$), ($11$, $-3$, $171$, $+infinity$),
    (0.4, 0, 0.65, 1), ((0.5, $-$), (2, $+$)), (1,), variable: $t$, function: $v(t)$, derivative: $v'(t)$),
  "tu-luyen-17": variation(($0$, $1/3$, $+infinity$), ($5$, $5/2$, $5$), (1, 0, 1), trough, (1,),
    variable: $t$, function: $y$, derivative: $y'$),
)
