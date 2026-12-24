#import "/templates/exam-lesson.typ": semester-exam, semester-heading
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions
#import "content/answers.typ": answer-sheet

#let doc = json("manifest.json")
#let meta = doc.metadata
#let variant = sys.inputs.at("variant", default: "de-dap-an")
#show: semester-exam.with(meta)
#semester-heading(meta, title-size: 41pt)
#align(center, text(size: 11pt, style: "italic")[(Không kể thời gian giao đề)])
#grid(columns: (1.4fr, 1fr), gutter: 7mm,
  [Họ và tên học sinh: #box(width: 62mm, repeat[.])],
  [Số báo danh: #box(width: 42mm, repeat[.])])
#block(above: 3mm)[
  #set text(size: 11.5pt, style: "italic")
  #set par(leading: 0.5em)
  #grid(columns: (auto, 1fr), gutter: 2mm,
    [*Lưu ý:*], [– Học sinh được sử dụng máy tính cầm tay!\
    – Học sinh không sử dụng tài liệu. Giáo viên coi kiểm tra không giải thích gì thêm!])
]
#questions(variant)
#exam-end()

#if variant == "de-dap-an" {
  pagebreak()
  answer-sheet(meta, doc.provenance.answer_key)
}
