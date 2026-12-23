#import "theme.typ": exam-palette, exam-lesson-palette as palette, lesson-style, fonts, header-style, semester-branding
#import "branding.typ": running-head, running-foot
#import "contacts.typ": contact-links
#import "lesson.typ": lesson-heading, lesson-section, lesson-background
#import "exam.typ": exam-end, exam-table

// New exam identity reuses lesson components, with the source exam code in the folio.
#let exam(title, code, body, variant: "de-dap-an", solid-logo: false, accent: palette.accent,
  branding: none, match-footer-diagonal: false, footer: move(dy: 0.6mm, contact-links(color: white))) = {
  let running-palette = palette + (accent: accent)
  let head = header-style + (strip-color: palette.primary.lighten(78%),)
  set document(title: title)
  set text(font: fonts.body, size: 13pt, lang: "vi", fill: palette.ink, overhang: false)
  show math.equation: set text(font: fonts.math, top-edge: "bounds", bottom-edge: "bounds")
  show math.equation.where(block: false): it => box(math.display(it))
  show math.frac: it => math.display(it)
  set par(justify: true, leading: 0.85em, spacing: 2.5mm)
  let default-background = context {
    place(top + left, running-head([DXT], lesson-style.branding.header, branded: true, solid-logo: solid-logo,
      margin: lesson-style.margin, palette: running-palette, style: head))
    place(bottom + left, running-foot(footer,
      counter(page).get().first(), counter(page).final().first(),
      margin: lesson-style.margin, palette: running-palette, folio-width: 48mm, folio-right-inset: 6mm,
      match-diagonal: match-footer-diagonal,
      folio: [#if code != none {[Mã đề #code – ]}Trang #counter(page).display()/#counter(page).final().first()]))
  }
  set page(paper: "a4", margin: lesson-style.margin, background: if branding == none {
    default-background
  } else {
    lesson-background(branding, lesson-style.margin, palette: palette)
  })
  body
}

#let semester-exam(meta, body) = exam(meta.title, meta.exam_code, body,
  branding: semester-branding(meta.exam_code))

#let semester-heading(meta, answers: false, title-size: 25pt, title-stretch: false) = lesson-heading(
  if answers { [ĐÁP ÁN KIỂM TRA CUỐI HỌC KỲ I] } else { [ĐỀ KIỂM TRA CUỐI HỌC KỲ I] },
  upper(meta.department),
  course-size: 19pt, title-size: title-size, title-stretch: title-stretch,
  title-gap: 3mm, author: none, palette: palette,
  subtitle: if "exam_date" in meta and not answers {
    let date = meta.exam_date.split("-").rev().join("/")
    [Năm học #meta.school_year · #upper(meta.subject) · #meta.duration_minutes phút · Mã đề: #meta.exam_code · Ngày kiểm tra: #date]
  } else {
    [Năm học #meta.school_year · Môn: TOÁN – Lớp 12 · #if not answers [Thời gian: #meta.duration_minutes phút · ]Mã đề: #meta.exam_code]
  },
)

#let exam-cover(organization, title, code, duration: 90, year: [2026–2027], exam-date: none) = {
  let details = if exam-date == none {
    [Thời gian: #duration phút · Mã đề: #code]
  } else {
    [Mã đề: #code · Ngày kiểm tra: #exam-date]
  }
  lesson-heading(organization, title, course-size: 19pt, course-inset: (x: 10mm, y: 3mm), title-size: 23pt,
    subtitle: [Năm học #year · Môn: TOÁN 12 · #details],
    author: none, palette: palette, border: 0.7pt + palette.primary)
  if exam-date == none {
    align(center, text(size: 10.5pt, style: "italic")[(Không kể thời gian giao đề)])
  }
  block(above: 4mm, below: 4mm)[
    #set par(justify: false)
    #grid(columns: (1fr, 1fr), gutter: 8mm,
      [Họ và tên: #box(width: 45mm, repeat[.])], [Số báo danh: #box(width: 35mm, repeat[.])])
  ]
}

#let exam-section(number, title, instruction: []) = {
  lesson-section(title, badge: number, palette: palette)
  if instruction != [] { block(sticky: true, below: 4mm, instruction) }
}

#let semester-answer-tables(keys, scoring: (I: [], II: [], III: [])) = {
  set text(size: 13pt)
  set par(justify: false, leading: 0.55em)
  show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds", weight: "bold")
  show table.cell: body => block(width: 100%, inset: (y: 1.75mm), body)

  let row-label(body) = table.cell(fill: exam-palette.code-fill, body)
  let answers(values) = exam-table(
    columns: (27mm,) + (1fr,) * values.len(),
    header: ([Câu],) + range(1, values.len() + 1).map(str),
    row-label([Đáp án]), ..values,
  )

  exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN],
    instruction: scoring.I)
  answers(keys.I)

  exam-section("II", [TRẮC NGHIỆM ĐÚNG SAI],
    instruction: [#scoring.II #h(1fr) *Đ* – Đúng #h(5mm) *S* – Sai])
  exam-table(
    columns: (27mm, 1fr, 1fr, 1fr, 1fr),
    header: ([Câu], [a)], [b)], [c)], [d)]),
    ..keys.II.enumerate().map(((i, key)) => (row-label(str(i + 1)), ..key.clusters())).flatten(),
  )

  exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN],
    instruction: scoring.III)
  answers(keys.III)
}
