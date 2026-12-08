#import "/templates/lesson.typ": lesson
#import "/templates/theme.typ": fonts, palette, lesson-style
#import "/templates/components.typ": end-mark
#import "/templates/contacts.typ": contact-links
#import "questions.typ": questions

#let title = "ĐỀ THI THỬ THỰC CHIẾN - ĐỀ 01"
#let variant = sys.inputs.at("variant", default: "de")
#let heading = table(
  columns: (1fr,), align: center + horizon, stroke: 0.7pt + black,
  inset: (x: 3mm, y: 1.25mm),
  table.cell(fill: palette.primary, text(font: fonts.course, size: 18pt, top-edge: "bounds", bottom-edge: "bounds", weight: "bold", fill: white)[SERIE ÔN THI HK1 TOÁN 12 | THẦY DXT]),
  table.cell(inset: (x: 3mm, top: 1.25mm, bottom: 3.5mm))[
    #grid(columns: (1fr,), align: center, row-gutter: 2mm,
      text(font: fonts.lesson-title, size: 31pt, top-edge: "bounds", bottom-edge: "bounds", weight: "bold", fill: black, title),
      text(font: "Liberation Serif", size: 12pt, top-edge: "bounds", bottom-edge: "bounds", fill: black)[Biên soạn và Giảng dạy: Thầy Đỗ Xuân Thắng DXT],
    )
  ],
)
#show: lesson.with(title, variant: variant, heading-content: heading,
  margin: if variant == "de-cach" { (x: 12mm, top: 19mm, bottom: 17mm) } else { lesson-style.margin + (top: 22mm) },
  branding: lesson-style.branding + (
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
    header-align: right, accent: palette.heading, solid-logo: true,
    match-footer-diagonal: true, exam-code: "01",
    footer: contact-links(color: white, tracking: 0.35pt, text-offset: 0.4mm),
  ),
)
#set text(size: 13pt)
#set par(leading: if variant == "de-cach" { 0.72em } else { 0.8em }, spacing: 2.5mm)
#show "Lời giải": set text(font: "FreeSerif")
#questions(variant)
#end-mark([
  #set text(size: 12pt, fill: black, style: "normal")
  Xem lại video record buổi học tại Fanpage Thầy Đỗ Xuân Thắng DXT (\@toanthaythangdxt)
  #v(1mm)
  #align(center, contact-links(color: palette.heading))
], above: 4mm, note-gap: 3mm)
