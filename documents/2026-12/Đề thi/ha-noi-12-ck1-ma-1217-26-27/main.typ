#import "/templates/exam-lesson.typ": exam
#import "/templates/lesson.typ": lesson-heading
#import "/templates/theme.typ": exam-lesson-palette, palette
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions

#let meta = json("manifest.json").metadata
#show: exam.with(meta.title, meta.exam_code, variant: "de", solid-logo: true,
  accent: palette.heading, match-footer-diagonal: true)
#lesson-heading(
  [SỞ GD&ĐT HÀ NỘI],
  "KIỂM TRA ĐỊNH KỲ CUỐI HỌC KỲ I",
  title-size: 25pt, author: none, palette: exam-lesson-palette,
  subtitle: [Năm học #meta.school_year · TOÁN 12 · #meta.duration_minutes phút · Mã đề: #meta.exam_code · Ngày kiểm tra: 18/12/2026],
)
#questions()
#exam-end(note: [#align(center)[_Giám thị không giải thích gì thêm._]])
#v(3mm)
#grid(columns: (1.25fr, 1fr), column-gutter: 8mm, row-gutter: 4mm,
  [Họ và tên học sinh: #box(width: 53mm, repeat[.])], [Số báo danh: #box(width: 39mm, repeat[.])],
  [Họ tên, chữ kí giám thị số 1:], [Họ tên, chữ kí giám thị số 2:],
)
