#import "/templates/lesson.typ": lesson, lesson-heading
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, course-branding, fonts
#import "content/questions.typ": questions

#let variant = sys.inputs.at("variant", default: "de")
#let title = [CHỦ ĐỀ 6: TỐC ĐỘ THAY ĐỔI TỨC THỜI CỦA 1 ĐẠI LƯỢNG]
#show: lesson.with(
  title,
  variant: variant,
  branding: course-branding + (
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
    header-align: right, accent: palette.heading, solid-logo: true,
  ),
  heading-content: lesson-heading(
    text(font: fonts.lesson-title-long, top-edge: "bounds", bottom-edge: "bounds")[TOÁN THỰC TẾ - CHUYÊN ĐỀ HÀM SỐ],
    text(font: fonts.lesson-title-long, title),
    title-size: 20.5pt,
    horizontal-inset: 3mm,
  ),
)
#show math.equation.where(block: true): set block(above: 2mm, below: 2mm)
#set text(size: 13pt)
#set par(leading: if variant == "dap-an" { 0.69em } else { 0.6em }, spacing: 3mm, justify: true)
#show "Lời giải": set text(font: ("Times New Roman", "Liberation Serif"))
#questions(variant)
#end-mark([], note-gap: 0pt, above: 3.5mm)
