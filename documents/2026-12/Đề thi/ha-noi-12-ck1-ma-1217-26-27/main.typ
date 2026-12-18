#import "/templates/exam-lesson.typ": semester-exam, semester-heading, semester-answer-tables
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions

#let doc = json("manifest.json")
#let meta = doc.metadata
#show: semester-exam.with(meta)
#semester-heading(meta)
#questions()
#exam-end(note: [#align(center)[_Giám thị không giải thích gì thêm._]])
#v(3mm)
#grid(columns: (1.25fr, 1fr), column-gutter: 8mm, row-gutter: 4mm,
  [Họ và tên học sinh: #box(width: 53mm, repeat[.])], [Số báo danh: #box(width: 39mm, repeat[.])],
  [Họ tên, chữ kí giám thị số 1:], [Họ tên, chữ kí giám thị số 2:],
)

#if sys.inputs.at("variant", default: "de-dap-an") == "de-dap-an" {
  assert(doc.scope.answer_codes == (meta.exam_code,))
  pagebreak()
  semester-heading(meta, answers: true)
  semester-answer-tables(doc.provenance.answer_key)
}
