#import "/templates/exam-lesson.typ": exam-section, exam-table
#import "/templates/theme.typ": exam-palette

#let answer-tables(keys) = {
  set text(size: 13pt)
  set par(justify: false, leading: 0.55em)
  show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds", weight: "bold")
  show table.cell: body => block(width: 100%, inset: (y: 1.75mm), body)

  let row-label(body) = table.cell(fill: exam-palette.code-fill, body)
  let answers(values) = exam-table(
    columns: (27mm,) + (1fr,) * values.len(),
    header: ([Câu],) + range(1, values.len() + 1).map(str),
    row-label([Đáp án]), ..values,
  )

  exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN],
    instruction: [_Mỗi câu trả lời đúng thí sinh được 0,25 điểm._])
  answers(keys.I)

  exam-section("II", [TRẮC NGHIỆM ĐÚNG SAI],
    instruction: [_Mỗi ý đúng được 0,25 điểm._ #h(1fr) *Đ* – Đúng #h(5mm) *S* – Sai])
  exam-table(
    columns: (27mm, 1fr, 1fr, 1fr, 1fr),
    header: ([Câu], [a)], [b)], [c)], [d)]),
    ..keys.II.enumerate().map(((i, key)) => (row-label(str(i + 1)), ..key.clusters())).flatten(),
  )

  exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN],
    instruction: [_Mỗi câu đúng được 0,5 điểm._])
  answers(keys.III)
}
