#import "/templates/lesson.typ": lesson, lesson-heading, exercise
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, course-branding, fonts

#let title = "BUỔI 4: HOÁN VỊ LẶP – HOÁN VỊ VÒNG TRÒN"
#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  title, variant: variant,
  branding: course-branding + (
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
    accent: palette.heading, solid-logo: true, header-align: right,
  ),
  heading-content: lesson-heading(
    text(font: fonts.lesson-title-long)[CHUYÊN ĐỀ XÁC SUẤT CHUYÊN SÂU], title, title-size: 23pt, title-tracking: 0.2pt,
    author-color: palette.heading,
  ),
)
#set text(size: 14pt)
#set par(justify: true, leading: if variant == "de" { 0.78em } else { 0.72em }, spacing: 2.6mm)
#let item = exercise.with(
  variant: variant, keep-together: false, flow-stem: true, keep-solution-start: false,
  writing-keep-together: true, writing-line-gap: 7mm,
  question-gap: (de: 4.5mm, de-cach: 4mm, dap-an: 4.5mm).at(variant),
  solution-title-above: 4mm, solution-title-below: 4mm, solution-leading: 0.92em,
)

#import "content.typ": material
#material(item, variant)

#end-mark([], note-gap: 0pt, above: 6mm)
