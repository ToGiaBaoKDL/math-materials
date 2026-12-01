#import "/templates/lesson.typ": lesson, lesson-heading, exercise
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, lesson-style

#let title = "BUỔI 1: HOÁN VỊ NỀN TẢNG"
#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  title, variant: variant,
  branding: lesson-style.branding + (accent: palette.heading, solid-logo: true),
  heading-content: lesson-heading(
    [CHUYÊN ĐỀ XÁC SUẤT CHUYÊN SÂU], title, title-size: 29pt, title-tracking: 0.2pt,
    author-color: palette.heading,
  ),
)
#set text(size: if variant == "dap-an" { 14pt } else { 13.5pt })
#set par(justify: true, leading: 0.72em, spacing: 2.6mm)
#let item = exercise.with(
  variant: variant, keep-together: false, flow-stem: true, keep-solution-start: false,
  writing-lines: 6, writing-keep-together: true, writing-line-gap: 8mm,
  question-gap: if variant == "dap-an" { 4.5mm } else { 4mm },
  solution-title-above: 4mm, solution-title-below: 4mm, solution-leading: 0.87em,
)

#import "content.typ": material
#material(item, variant)

#end-mark([], note-gap: 0pt, above: 6mm)
