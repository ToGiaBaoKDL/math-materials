#import "/templates/exam-lesson.typ": exam
#import "/templates/exam.typ": exam-end
#import "/templates/lesson.typ": lesson-heading
#import "/templates/theme.typ": exam-lesson-palette, palette
#import "content/questions.typ": questions
#import "content/answers.typ": answer-tables

#let doc = json("manifest.json")
#let code = doc.metadata.exam_code
#show: exam.with(doc.metadata.title, code, solid-logo: true, accent: palette.heading, match-footer-diagonal: true)
#let heading(title, duration: false) = lesson-heading(
  [UBND THÀNH PHỐ QUẢNG NINH – SỞ GIÁO DỤC VÀ ĐÀO TẠO],
  title,
  course-size: 15pt, title-size: 26pt, title-gap: 4mm, author: none, palette: exam-lesson-palette,
  subtitle: [Năm học #doc.metadata.school_year · Môn: TOÁN – Lớp 12 · #if duration [Thời gian: #doc.metadata.duration_minutes phút · ]Mã đề: #code],
)
#heading("ĐỀ KIỂM TRA CUỐI HỌC KỲ I", duration: true)
#align(center, text(size: 11pt, style: "italic")[(Không kể thời gian phát đề)])
#grid(columns: (1.4fr, 1fr), gutter: 7mm,
  [Họ, tên thí sinh: #box(width: 62mm, repeat[.])],
  [Số báo danh: #box(width: 42mm, repeat[.])])
#questions()
#exam-end()
#emph[– Thí sinh không được sử dụng tài liệu;\
– Giám thị không giải thích gì thêm.]

#pagebreak()
#heading("ĐÁP ÁN KIỂM TRA CUỐI HỌC KỲ I")
#answer-tables(doc.provenance.answer_key)
