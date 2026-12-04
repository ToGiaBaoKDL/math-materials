#import "/templates/theme.typ": exam-palette as palette, plot-style, line-style
#import "/templates/drawing.typ": arrow-line

// Levels run from 0 (bottom) to 1 (top). The selected interval is
// indexed by the same columns as the ticks, labels and arrows.
#let variation(xs, values, levels, signs, zeros, function: $f(x)$, derivative: $f'(x)$,
               variable: $x$, domain: none, width: 138mm) = context {
  let label-col = 16mm
  let margin = 12mm
  let ink(body, color) = text(size: 11pt, fill: color, top-edge: "bounds", bottom-edge: "bounds", body)
  let label-box(body, color: black, background: none) = box(fill: background, inset: (x: 0.6mm), ink(body, color))
  let clearance = 1.5mm
  let header = calc.max(12mm, ..(xs + (variable,)).map(body => measure(label-box(body)).height + 2 * clearance))
  let values-top = header + if derivative == none { 0mm } else { 8mm }
  let first = if domain == none { 0 } else { domain.first() }
  let last = if domain == none { xs.len() - 1 } else { domain.last() }
  let rise = 14mm
  let above = 4mm
  let below = 4mm
  for i in range(first, last + 1) {
    let radius = measure(label-box(values.at(i))).height / 2 + clearance
    above = calc.max(above, radius - (1 - levels.at(i)) * rise)
    below = calc.max(below, radius - levels.at(i) * rise)
  }
  let height = values-top + above + rise + below
  let step = (width - label-col - 2 * margin) / (xs.len() - 1)
  let x(i) = label-col + margin + i * step
  let y(i) = height - below - levels.at(i) * rise
  let rule(a, b) = place(top + left, line(start: a, end: b, stroke: plot-style.table-stroke))
  let label(cx, cy, body, color: black, background: none) = {
    let item = label-box(body, color: color, background: background)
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
    #label(label-col / 2, (values-top + height) / 2, function, color: palette.primary)
    #for (i, mark) in xs.enumerate() { label(x(i), header / 2, mark) }
    #for i in range(first, last + 1) {
      label(x(i), y(i), values.at(i))
      if i < last {
        arrow-line((x(i) + pad(i), y(i)), (x(i+1) - pad(i+1), y(i+1)), color: palette.primary)
      }
    }
  ]
}

