#import "/templates/exam-lesson.typ": semester-exam, semester-heading
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions
#import "content/answers.typ": answer-tables

#let doc = json("manifest.json")
#let meta = doc.metadata
#show: semester-exam.with(meta)
#semester-heading(meta)
#align(center, text(size: 11pt, style: "italic")[(Không kể thời gian phát đề)])
#grid(columns: (1.4fr, 1fr), gutter: 7mm,
  [Họ, tên thí sinh: #box(width: 62mm, repeat[.])],
  [Số báo danh: #box(width: 42mm, repeat[.])])
#questions()
#exam-end()
#emph[– Thí sinh không được sử dụng tài liệu;\
– Giám thị không giải thích gì thêm.]

#pagebreak()
#semester-heading(meta, answers: true)
#answer-tables(doc.provenance.answer_key)
