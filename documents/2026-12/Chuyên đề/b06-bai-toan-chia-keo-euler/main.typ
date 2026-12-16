#import "/templates/lesson.typ": lesson, lesson-heading, exercise
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, course-branding

#let title = "BUỔI 6: BÀI TOÁN CHIA KẸO EULER"
#let title-font = "Liberation Serif"
#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  title, variant: variant,
  branding: course-branding + (
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
    accent: palette.heading, solid-logo: true, header-align: right,
  ),
  heading-content: lesson-heading(
    text(font: "Libertinus Serif", top-edge: "bounds", bottom-edge: "bounds")[CHUYÊN ĐỀ XÁC SUẤT CHUYÊN SÂU],
    text(font: title-font, title), title-size: 24pt,
    course-size: 20pt,
    course-inset: (left: 6.9mm, right: 7.1mm, top: 1.3mm, bottom: 2.6mm),
    author: text(font: title-font)[Biên soạn và giảng dạy: Thầy Đỗ Xuân Thắng DXT],
    author-color: palette.heading,
  ),
)
#set text(font: "Libertinus Serif", size: 13pt)
#show emph: set text(font: title-font)
#show "Lời giải": set text(font: title-font, style: "normal", weight: "bold")
#set par(justify: true, leading: if variant == "de" { 0.77em } else { 0.72em }, spacing: 2.6mm)
#let item = exercise.with(
  variant: variant, keep-together: false, flow-stem: false, keep-solution-start: true,
  writing-fill-page-end: true, writing-keep-together: true, writing-line-gap: 7mm,
  question-gap: (de: 5.2mm, de-cach: 4mm, dap-an: 4.5mm).at(variant),
  solution-title-above: 3mm, solution-title-below: 3mm, solution-leading: 0.91em,
)

#import "content.typ": material
#material(item, variant)

#end-mark([], note-gap: 0pt, above: 6mm)
