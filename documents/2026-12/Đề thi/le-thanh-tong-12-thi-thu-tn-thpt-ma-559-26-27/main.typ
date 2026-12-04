#import "/templates/exam-lesson.typ": exam, exam-cover
#import "/templates/exam.typ": exam-end
#import "/templates/theme.typ": palette
#import "../le-thanh-tong-12-thi-thu-tn-thpt-26-27/questions.typ": questions

#let title = [ĐỀ THI THỬ TỐT NGHIỆP THPT - SỞ GD&ĐT TP.HCM]
#let school = [TRƯỜNG TH-THCS-THPT LÊ THÁNH TÔNG]
#let format = exam.with(title, solid-logo: true, accent: palette.heading, match-footer-diagonal: true)
#let code = "559"
#format(code, [
  #set par(leading: 0.65em, spacing: 2mm)
  #exam-cover(school, title, code, exam-date: [29/11/2026])
  #questions(code)
  #exam-end()
])
