#import "/templates/exam-lesson.typ": exam
#import "/templates/exam.typ": exam-end
#import "/templates/lesson.typ": lesson-heading
#import "/templates/theme.typ": exam-lesson-palette, palette
#import "content/questions.typ": questions

#let doc = json("manifest.json")
#let code = doc.metadata.exam_code
#show: exam.with(doc.metadata.title, code, solid-logo: true, accent: palette.heading, match-footer-diagonal: true)
#lesson-heading(
  [UBND THÀNH PHỐ QUẢNG NINH – SỞ GIÁO DỤC VÀ ĐÀO TẠO],
  "ĐỀ KIỂM TRA CUỐI HỌC KỲ I",
  course-size: 15pt, title-size: 26pt, author: none, palette: exam-lesson-palette,
  subtitle: [Năm học 2026–2027 · Môn: TOÁN – Lớp 12 · Thời gian: 90 phút · Mã đề: #code],
)
#align(center, text(size: 11pt, style: "italic")[(Không kể thời gian phát đề)])
#grid(columns: (1.4fr, 1fr), gutter: 7mm,
  [Họ, tên thí sinh: #box(width: 62mm, repeat[.])],
  [Số báo danh: #box(width: 42mm, repeat[.])])
#questions(doc.provenance.answer_key)
#set par(leading: 0.55em, spacing: 1mm)
#exam-end()
#emph[– Thí sinh không được sử dụng tài liệu;\
– Giám thị không giải thích gì thêm.]
