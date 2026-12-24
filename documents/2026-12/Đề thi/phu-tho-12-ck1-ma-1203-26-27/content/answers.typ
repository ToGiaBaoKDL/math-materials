#import "/templates/exam-lesson.typ": exam-section, exam-table, semester-heading
#import "/templates/theme.typ": exam-palette

#let answer-sheet(meta, keys) = {
  semester-heading(meta, answers: true, title-size: 41pt)
  set par(justify: false, leading: 0.5em)
  set text(size: 13pt)
  show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds", weight: "bold")
  show table.cell: body => block(width: 100%, inset: (y: 1.6mm), body)
  let label(value) = table.cell(fill: exam-palette.code-fill, value)
  assert(keys.I.len() == 20 and keys.II.len() == 2 and keys.III.len() == 2)
  exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN])
  for start in (0, 10) {
    exam-table(
      columns: (27mm,) + (1fr,) * 10,
      header: ([Câu],) + range(start + 1, start + 11).map(str),
      label([Đáp án]), ..keys.I.slice(start, start + 10),
    )
  }
  exam-section("II", [TRẮC NGHIỆM ĐÚNG SAI])
  exam-table(
    columns: (27mm,) + (1fr,) * 4,
    header: ([Câu], [a)], [b)], [c)], [d)]),
    ..keys.II.enumerate().map(((i, row)) => (label(str(i + 1)), ..row)).flatten(),
  )
  exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN])
  exam-table(columns: (27mm, 1fr, 1fr), header: ([Câu], [1], [2]),
    label([Đáp án]), ..keys.III)
}
