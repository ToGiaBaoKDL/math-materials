#import "/templates/exam-lesson.typ": exam-table
#import "/templates/theme.typ": exam-palette as palette

#let answer-table(codes, keys, exam-code) = {
  assert(codes.contains(exam-code))
  set par(justify: false, leading: 0.45em)
  set text(size: 13pt, top-edge: "bounds", bottom-edge: "bounds")
  show table.cell.where(rowspan: 1): body => block(width: 100%, inset: (y: 1.05mm), body)
  let cells = ()
  for (part, count, score) in (("I", 12, "3,0"), ("II", 4, "4,0"), ("III", 6, "3,0")) {
    let rows = keys.at(part)
    assert(rows.len() == count)
    cells.push(table.cell(rowspan: count, fill: palette.code-fill,
      text(fill: palette.primary, weight: "bold")[PHẦN #part\ (#score điểm)]))
    for (i, row) in rows.enumerate() {
      assert(row.len() == codes.len())
      cells.push(table.cell(fill: palette.code-fill.lighten(55%), strong(str(i + 1))))
      for (code, answer) in codes.zip(row) {
        let value = answer.replace("-", "−")
        cells.push(if code == exam-code {
          table.cell(fill: palette.code-fill.lighten(65%), text(weight: "bold", fill: palette.primary, value))
        } else { value })
      }
    }
  }
  exam-table(
    columns: (34mm, 19mm) + (1fr,) * codes.len(),
    header: ([Phần], [Câu]) + codes.map(code => [Mã #code]),
    ..cells,
  )
}
