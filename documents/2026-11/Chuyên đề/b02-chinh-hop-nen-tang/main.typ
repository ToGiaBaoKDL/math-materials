#import "/templates/lesson.typ": lesson, lesson-heading, exercise
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, lesson-style
#import "/templates/contacts.typ": contact-links

#let title = "BUỔI 2: CHỈNH HỢP NỀN TẢNG"
#let variant = sys.inputs.at("variant", default: "de")
#show: lesson.with(
  title, variant: variant,
  branding: lesson-style.branding + (
    footer: [KHOÁ HỌC CHUYÊN SÂU TOÁN THỰC TẾ & XÁC SUẤT IB ZOLA: 0833.281.128],
    footer-align: left, footer-page-center: false, footer-offset: 0mm,
    footer-x-offset: 0mm, footer-rule: false, header-align: right,
  ),
  heading-content: lesson-heading(
    [4 BUỔI MỞ KHÓA NỀN TẢNG], title, title-size: 29pt, title-tracking: 0.2pt,
    subtitle: [TIỀN KHÓA HỌC CHUYÊN SÂU TỔ HỢP – XÁC SUẤT], author-color: palette.heading,
  ),
)
#set text(size: 14pt)
#set par(justify: true, leading: 0.72em, spacing: 2.6mm)
#let item = exercise.with(
  variant: variant, keep-together: false, flow-stem: true, keep-solution-start: false,
  writing-lines: 6, writing-keep-together: true, writing-line-gap: 8mm,
  question-gap: (de: 3.5mm, de-cach: 4mm, dap-an: 4.5mm).at(variant),
  solution-title-above: 4mm, solution-title-below: 4mm, solution-leading: 0.68em,
)

#import "content.typ": material
#material(item, variant)

#end-mark([
 #set par(justify:false,leading:0.5em)
 #set align(center)
 #set text(size:12pt,fill:black,style:"normal")
 Xem lại video record buổi học tại Fanpage Thầy Đỗ Xuân Thắng (\@toanthaythangdxt)
 #v(2mm)
 #align(center,text(fill:palette.heading,contact-links(color:palette.heading)))
],note-gap:3mm,above:4mm)
