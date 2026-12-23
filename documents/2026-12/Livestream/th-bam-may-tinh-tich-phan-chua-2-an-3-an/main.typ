#import "/templates/lesson.typ": lesson, lesson-heading
#import "/templates/components.typ": end-mark
#import "/templates/theme.typ": palette, semester-branding
#import "/templates/contacts.typ": contact-links
#import "content/questions.typ": questions

#let meta = json("manifest.json").metadata
#let variant = sys.inputs.at("variant", default: "de")
#let course = [
  #show "|": set text(baseline: -0.1em)
  #meta.course
]
#show: lesson.with(meta.title, variant: variant,
  branding: semester-branding(none) + (footer-align: left,),
  heading-content: lesson-heading(course, meta.title, title-size: 27pt, title-gap: 2mm,
    author: [Biên soạn & Giảng dạy: Thầy Đỗ Xuân Thắng DXT], author-color: black),
)
#set text(size: 13pt)
#set par(leading: 0.68em, spacing: 2.5mm, justify: true)
#questions(variant)
#end-mark([
  #set text(size: 12pt, fill: black, style: "normal")
  Xem lại video record buổi học tại Fanpage Thầy Đỗ Xuân Thắng DXT (\@toanthaythangdxt)
  #v(1.5mm)
  #align(center, contact-links(color: palette.heading))
], above: 4mm, note-gap: 3mm)
