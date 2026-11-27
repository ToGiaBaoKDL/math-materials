#import "/templates/theme.typ": exam-palette as palette, plot-style, line-style
#import "/templates/drawing.typ": arrow-line

// Levels run from 0 (bottom) to 1 (top). The selected interval is
// indexed by the same columns as the ticks, labels and arrows.
#let variation(xs, values, levels, signs, zeros, function: $f(x)$, derivative: $f'(x)$,
               variable: $x$, domain: none, width: 138mm) = context {
  let label-col = 16mm
  let margin = 12mm
  let header = 12mm
  let values-top = header + if derivative == none { 0mm } else { 8mm }
  let height = values-top + 22mm
  let step = (width - label-col - 2 * margin) / (xs.len() - 1)
  let x(i) = label-col + margin + i * step
  let y(i) = height - 4mm - levels.at(i) * 14mm
  let first = if domain == none { 0 } else { domain.first() }
  let last = if domain == none { xs.len() - 1 } else { domain.last() }
  let rule(a, b) = place(top + left, line(start: a, end: b, stroke: plot-style.table-stroke))
  let ink(body, color) = text(size: 11pt, fill: color, top-edge: "bounds", bottom-edge: "bounds", body)
  let label(cx, cy, body, color: black, background: none) = {
    let item = box(fill: background, inset: (x: 0.6mm), ink(body, color))
    let size = measure(item)
    place(top + left, dx: cx - size.width / 2, dy: cy - size.height / 2, item)
  }
  let hatching(left-edge, right-edge, ascending: true) = {
    let w = right-edge - left-edge
    let h = height - header
    place(top + left, dx: left-edge, dy: header,
      block(width: w, height: h, clip: true)[
        #for i in range(calc.ceil((w + h) / 3mm)) {
          let start = i * 3mm - h
          place(top + left, line(
            start: (start, if ascending { h } else { 0mm }),
            end: (start + h, if ascending { 0mm } else { h }),
            stroke: line-style.hatch + palette.ink.lighten(40%),
          ))
        }
      ])
  }
  let pad(i) = 1.5mm + measure(ink(values.at(i), black)).width / 2
  block(width: width, height: height, breakable: false)[
    #place(top + left, rect(width: width, height: header, fill: plot-style.variation-fill, stroke: none))
    #place(top + left, rect(width: label-col, height: height, fill: plot-style.variation-fill, stroke: none))
    #if domain != none {
      hatching(label-col, x(first))
      hatching(x(last), width, ascending: domain.first() == 0)
      for edge in (x(first), x(last)) { rule((edge, header), (edge, height)) }
    }
    #place(top + left, rect(width: width, height: height, stroke: plot-style.table-stroke))
    #rule((label-col, 0mm), (label-col, height))
    #rule((0mm, header), (width, header))
    #label(label-col / 2, header / 2, variable, color: palette.primary)
    #if derivative != none {
      rule((0mm, values-top), (label-col, values-top))
      rule((if domain == none { label-col } else { x(first) }, values-top),
           (if domain == none { width } else { x(last) }, values-top))
      label(label-col / 2, header + 4mm, derivative, color: palette.primary)
      for i in zeros {
        label(x(i), header + 4mm, $0$, background: if i < first or i > last { white })
      }
      for (i, sign) in signs {
        label(x(i), header + 4mm, sign)
      }
    }
    #label(label-col / 2, values-top + 11mm, function, color: palette.primary)
    #for (i, mark) in xs.enumerate() { label(x(i), header / 2, mark) }
    #for i in range(first, last + 1) {
      label(x(i), y(i), values.at(i))
      if i < last {
        arrow-line((x(i) + pad(i), y(i)), (x(i+1) - pad(i+1), y(i+1)), color: palette.primary)
      }
    }
  ]
}

#let up-down = ((0.5, $+$), (1.5, $-$))
#let down-up = ((0.5, $-$), (1.5, $+$))
#let tables = (
  "minh-hoa-2": variation(
    ($-infinity$, $1$, $1000/3$, $500$, $1000$, $+infinity$),
    ([], [], [], [], [], []), (0, 0, 1, 0, 0, 0),
    ((1.5, $+$), (2.5, $-$)), (2, 4), domain: (1, 3), width: 154mm,
  ),
  "minh-hoa-3": variation(($0$, $5$, $+infinity$), ($20000$, $22500$, $-infinity$),
    (0.45, 1, 0), up-down, (1,), function: $Q(x)$, derivative: $Q'(x)$),
  "minh-hoa-4": variation(($-20$, $-6$, $+infinity$), ($6000$, $f(-6)$, $-infinity$),
    (0.45, 1, 0), up-down, (1,)),
  "tu-luyen-7": variation(($0$, $16$, $+infinity$), ([], $6400$, []),
    (1, 0, 1), down-up, (1,), function: $P(x)$, derivative: $P'(x)$),
  "tu-luyen-8": variation(($1$, $52$, $300$), ([], $38416$, []),
    (0, 1, 0), up-down, (1,), function: $h(x)$, derivative: $h'(x)$),
  "tu-luyen-9a": variation(($0$, $"196,98"$, $200$), ([], $"79,834" dot 10^6$, []),
    (0, 1, 0), up-down, (1,), domain: (0, 2)),
  "tu-luyen-9b": variation(($200$, $"253,11"$, $400$), ([], $"83,894" dot 10^6$, []),
    (0, 1, 0), up-down, (1,), domain: (0, 2)),
  "tu-luyen-10": variation(($0$, $10 thin 000$, $30 thin 000$),
    ($+infinity$, $f(10 thin 000)$, $f(30 thin 000)$), (1, 0, 0.8), down-up, (1,)),
  "tu-luyen-13a": variation(($0$, $(560-t)/4$, $2000$), ([], [Max], []), (0, 1, 0), up-down, (1,)),
  "tu-luyen-13b": variation(($0$, $280$, $300$), ([], [Max], []), (0, 1, 0), (), (),
    variable: $t$, function: $g(t)$, derivative: none),
  "tu-luyen-18": variation(($0$, $14$, $44/3$, $15$, $16$),
    ($0$, $6300$, $f(44/3)$, $"6307,5"$, []), (0, 0.52, 1, 0.57, 0.16),
    ((1, $+$), (3, $-$)), (2,), width: 152mm),
)
