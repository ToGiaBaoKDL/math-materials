#import "/templates/exam-lesson.typ": exam
#import "/templates/lesson.typ": lesson-heading
#import "/templates/theme.typ": exam-lesson-palette as palette, palette as lesson-palette
#import "/templates/exam.typ": exam-end
#import "content/questions.typ": questions

#let variant = sys.inputs.at("variant", default: "de")
#show: exam.with([Khảo sát chất lượng ôn TN THPT lần thứ 1 – Sở GD&ĐT Phú Thọ], "0107",
  variant: variant, solid-logo: true, accent: lesson-palette.heading, match-footer-diagonal: true)
#lesson-heading([SỞ GD&ĐT PHÚ THỌ], "KHẢO SÁT CHẤT LƯỢNG ÔN TN THPT LẦN THỨ 1",
  title-size: 24pt, title-stretch: true, author: none, palette: palette,
  subtitle: [ĐỀ SHCM – LẦN 1 · Năm học 2026–2027 · Mã đề 0107])
#align(center)[Môn: TOÁN · Thời gian: 90 phút, không kể thời gian phát đề]
#grid(columns: (1.5fr, 1fr), gutter: 7mm,
  [Họ và tên thí sinh: #box(width: 54mm,repeat[.])],
  [Số báo danh: #box(width: 33mm,repeat[.])])
#questions(variant)
#exam-end()
