#import "/templates/lesson.typ": lesson, lesson-heading
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, course-branding, fonts
#import "content/questions.typ": questions

#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  [CHỦ ĐỀ 4: BÀI TOÁN THỰC TẾ VỀ ĐỒ THỊ HÀM],
  variant: variant,
  branding: course-branding + (
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
    header-align: right, accent: palette.heading, solid-logo: true,
  ),
  heading-content: lesson-heading(
    text(font: fonts.lesson-title-long, top-edge: "bounds", bottom-edge: "bounds")[TOÁN THỰC TẾ - CHUYÊN ĐỀ HÀM SỐ],
    "CHỦ ĐỀ 4: BÀI TOÁN THỰC TẾ VỀ ĐỒ THỊ HÀM",
    title-stretch: true,
    title-size: 28pt,
    horizontal-inset: 3mm,
  ),
)
#set text(size: if variant == "de-cach" { 13pt } else { 13.5pt })
#set par(leading: if variant == "de-cach" { 0.6em } else { 0.69em }, spacing: 3mm, justify: true)
#show math.equation.where(block: true): set block(above: 2mm, below: 2mm)
#show "Lời giải": set text(font: ("Times New Roman", "Liberation Serif"))
#questions(variant)
#end-mark([], note-gap: 0pt, above: 5mm)
