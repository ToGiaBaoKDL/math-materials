// A shallow circular mark spanning both endpoints, clear of the letter tops.
#let widearc(letters) = context {
  let body = math.equation(letters)
  let w = measure(body).width
  box(inset: (top: 0.32em))[
    #place(top + left, dy: -0.28em, curve(
      curve.move((0pt, 0.17em)),
      curve.quad((w / 2, -0.13em), (w, 0.17em)),
      stroke: 0.055em,
    ))
    #body
  ]
}
