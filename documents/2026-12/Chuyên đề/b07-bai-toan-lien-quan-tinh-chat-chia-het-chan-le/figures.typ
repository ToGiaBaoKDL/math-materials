#import "/templates/drawing.typ": path, figure-fill, edge
#import "/templates/theme.typ": palette

#let staircase(n, filled: false) = {
  let size = if filled { 12mm } else { 13mm }
  set text(size: 11pt)
  set par(justify: false)
  grid(
    columns: (19mm,) + (size,) * n, rows: (size,) * n + (8mm,),
    align: center + horizon,
    stroke: (x, y) => if x > 0 and x <= y + 1 and y < n {
      if filled { 1.05pt + palette.primary } else { edge }
    },
    ..range(n).map(y => (
      [Hàng #(n - y)],
      ..range(n).map(x => if filled and x <= y {
        // The source figure labels the bottom left cell A₀.
        let k = calc.rem(y - x + 1, n)
        text(size: 14pt, $A_#k$)
      } else { [] }),
    )).flatten(),
    [], ..range(1, n + 1).map(x => [Cột #x]),
  )
}

#let triangle(middle: false, solution: false) = {
  let w = if solution { 62mm } else { 48mm }
  let h = w * calc.sqrt(3) / 2
  let stroke = (if solution { 1.35pt } else if middle { 1.25pt } else { 0.85pt }) + palette.primary
  let tag(x, y, body) = place(top + left, dx: x - 9mm, dy: y - 4mm,
    box(width: 18mm, height: 8mm, align(center + horizon, body)))
  block(width: if solution { w + 37mm } else { w }, height: h + 2mm, inset: (y: 1mm))[
    #path(((0mm,h), (w/2,0mm), (w,h)), stroke: stroke, close: true,
      fill: if solution { figure-fill(rgb("#FCE5E9")) })
    #path(((w/4,h/2), (3*w/4,h/2), (w/2,h)), stroke: stroke, close: true,
      fill: if solution { figure-fill(rgb("#F3A6B2")) })
    #if middle or solution {
      tag(w/2, 2*h/3, text(font: "Liberation Serif", size: 11pt, style: "italic",
        weight: "bold", fill: palette.primary)[giữa])
    }
    #if solution {
      tag(w/2, h/3, [*a*])
      tag(w/4, 5*h/6, [*b*])
      tag(3*w/4, 5*h/6, [*c*])
      let tip = (w - 4mm, 16mm)
      place(top + left, curve(stroke: 1.1pt + black,
        curve.move((w/2 + 6mm, 2*h/3 - 2mm)), curve.quad((44mm, 20mm), tip)))
      path(((w - 6.5mm, 15mm), tip, (w - 5.5mm, 18mm)), stroke: 1.1pt + black)
      place(top + left, dx: w - 2mm, dy: 14mm, box($(a^2 + b^2 + c^2) ⋮ 3$))
    }
  ]
}
