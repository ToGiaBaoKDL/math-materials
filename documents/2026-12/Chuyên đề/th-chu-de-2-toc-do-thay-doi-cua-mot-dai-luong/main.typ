#import "/templates/lesson.typ": lesson, lesson-heading
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, lesson-style
#import "content/questions.typ": questions

#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  [CHỦ ĐỀ 2: TỐC ĐỘ THAY ĐỔI CỦA 1 ĐẠI LƯỢNG],
  variant: variant,
  branding: lesson-style.branding + (accent: palette.heading, solid-logo: true, match-footer-diagonal: true),
  heading-content: lesson-heading(
    text(font: "Noto Sans", weight: "semibold", top-edge: "bounds", bottom-edge: "bounds")[TOÁN THỰC TẾ - CHUYÊN ĐỀ HÀM SỐ],
    "BUỔI 2: TỐC ĐỘ THAY ĐỔI CỦA 1 ĐẠI LƯỢNG",
    palette: palette + (heading: rgb("#D40000"),),
    title-stretch: true,
    title-size: 28pt,
    horizontal-inset: 3mm,
  ),
)
#set text(size: 14pt)
#set par(leading: 0.92em, spacing: 3mm, justify: variant != "dap-an")
#show math.equation.where(block: true): set block(above: 2mm, below: 2mm)
#show "Lời giải": set text(font: ("Times New Roman", "Liberation Serif"))
#questions(variant)
#end-mark([], note-gap: 0pt, above: 5mm)
