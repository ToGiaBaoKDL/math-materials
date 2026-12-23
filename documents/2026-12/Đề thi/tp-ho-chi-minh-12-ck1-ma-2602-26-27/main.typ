#import "/templates/exam-lesson.typ": semester-exam, semester-heading
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions
#import "content/answers.typ": answer-table

#let doc = json("manifest.json")
#let meta = doc.metadata
#let variant = sys.inputs.at("variant", default: "de-dap-an")
#show: semester-exam.with(meta)
#semester-heading(meta, title-size: 33.5pt)
#grid(columns: (1.4fr, 1fr), gutter: 7mm,
  [Họ, tên thí sinh: #box(width: 62mm, repeat[.])],
  [Số báo danh: #box(width: 42mm, repeat[.])])
#questions(variant)
#exam-end()
#emph[– Thí sinh không được sử dụng tài liệu;\
– Giám thị không giải thích gì thêm.]

#if variant == "de-dap-an" {
  pagebreak()
  let codes = doc.scope.answer_codes
  semester-heading(meta + (exam_code: codes.join(", "),), answers: true, title-size: 33.5pt)
  v(4mm)
  answer-table(codes, doc.provenance.answer_key, meta.exam_code)
}
