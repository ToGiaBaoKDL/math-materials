#let palette = (
  primary: rgb("#A80F2D"),
  course-green: rgb("#008000"),
  lesson-green: rgb("#008A16"),
  lesson-badge: rgb("#006B18"),
  lesson-badge-light: rgb("#E9F8E9"),
  lesson-badge-shade: rgb("#8FC398"),
  geometry-secondary: rgb("#12647A"),
  geometry-tint: rgb("#B9DDE3"),
  geometry-blue: rgb("#0077C8"),
  geometry-orange: rgb("#C45A00"),
  geometry-yellow: rgb("#FFD43B"),
  geometry-purple: rgb("#58118C"),
  geometry-green: rgb("#17623E"),
  geometry-amber: rgb("#945000"),
  exam-blue: rgb("#245474"),
  heading: rgb("#C00000"),
  section-green: rgb("#009B19"),
  box-fill: rgb("#FDF8F8"),
  question-tag: rgb("#E60012"),
  accent: rgb("#4CAF50"),
  ink: rgb("#000000"),
  paper: rgb("#FFFFFF"),
)

// Exam colors are independent of the DXT lesson identity.
#let exam-palette = (
  palette
    + (
      primary: rgb("#C8102E"),
      cover-title: rgb("#C6001D"),
      cover-rule: rgb("#E4B7C0"),
      code-fill: rgb("#F8E4E8"),
      geometry-secondary: rgb("#12647A"),
      geometry-tint: rgb("#B9DDE3"),
      exam-blue: rgb("#0055B8"),
    )
)

#let fonts = (
  body: ("Times New Roman", "FreeSerif"),
  math: "New Computer Modern Math",
  ui: "Noto Sans",
  course: "Arial",
  exam-running: ("Times New Roman", "Liberation Serif"),
  lesson-title: "#9Slide02 Tieu de dai",
  lesson-title-long: "#9Slide02 Tieu de rat dai 01",
  lesson-title-longer: "#9Slide02 Tieu de rat dai 02",
  subtitle: "#9Slide02 Noi dung dai",
  section: "#9Slide02 Tieu de dai",
)

#let line-style = (edge: 0.8pt, fine: 0.5pt, underline: 0.45pt, hatch: 0.35pt)

#let document-style = (
  paper: "a4",
  margin: (x: 12mm, top: 18mm, bottom: 14mm),
  note-size: 12pt,
  weight: "regular",
  emphasis: "bold",
  justify: true,
)

#let figure-style = (
  fill-white: 25%,
  edge-width: line-style.edge,
  edge-opacity: (visible: 100%, hidden: 60%),
  hatch-width: line-style.hatch,
  label-size: 11pt,
  label-width: 8mm,
  label-top: 2mm,
  light-direction: (1, 2, 3),
  faces: (
    body: (light: 2%, shade: 6%),
    cap: (light: 14%, shade: 28%),
    section: (light: 4%, shade: 8%),
  ),
)

#let content-style = (
  answer-label-width: 15pt,
  answer-label-gap: 6pt,
  end-rule: 28mm,
  end-gap: 3mm,
)

#let header-style = (
  height: 13mm,
  bar-height: 7mm,
  strip-height: 2mm,
  strip-color: palette.primary.lighten(78%),
  tab-width: 44mm,
  tab-bottom: 27mm,
  slash-top: 30mm,
  slash-width: 1mm,
  badge-diameter: 11mm,
  badge-left: 3mm,
  badge-size: 11pt,
  subject-size: 7pt,
  subject-width: 8mm,
  badge-leading: 2pt,
  title-gap: 2mm,
  title-size: 9.5pt,
  subject-title-size: 10.5pt,
  accents: (left: 38mm, width: 4.5mm, step: 1.8mm, height: 2mm, bottom: 0.5mm, gap: 5mm),
  rule-left: 52mm,
  rule-top: 11mm,
  rule-height: 0.4mm,
)

#let footer-style = (
  height: 12mm,
  bar-height: 8mm,
  strip-height: 2.5mm,
  tab-width: 38mm,
  tab-cut: 4mm,
  caption-left: 5mm,
  folio-width: 29mm,
  caption-size: 10pt,
  folio-size: 9pt,
  rule-gap: 5mm,
  rule-height: 0.4mm,
)

#let rhythm = (
  question: 6mm,
  answers: 3.5mm,
  answer-row: 13pt,
  answer-column: 14pt,
  figure-above: 1mm,
  figure-below: 5mm,
  figure-column: 10mm,
  ending-note: 2mm,
)

#let lesson-style = (
  leading: 0.92em,
  margin: (x: 12mm, top: 24mm, bottom: 22mm),
  body-size: 14pt,
  title-size: 24pt,
  heading-top-trim: 4mm,
  title-gap: 5mm,
  section-size: 13.5pt,
  section-above: 7mm,
  section-below: 3mm,
  badge-size: 11pt,
  badge-width: 8mm,
  badge-gap: 3mm,
  badge-radius: 1mm,
  theory-inset: 4mm,
  theory-above: 5mm,
  theory-below: 7mm,
  paragraph-gap: 3.5mm,
  statement-gap: 4.5mm,
  statement-before: 3.5mm,
  figure-scale: 80%,
  plane-mint: rgb("#CCE2D4"),
  plane-sand: rgb("#EFE0BF"),
  formula-gap: 3mm,
  formula-row-gap: 3mm,
  solution-gap: 6mm,
  solution-heading-gap: 5mm,
  branding: (
    badge: [DXT],
    header: [THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ THPT/HSA/TSA],
    footer: [DXT – HỌC THẤU HIỂU – THI BỨT PHÁ],
  ),
)

#let semester-branding(code) = lesson-style.branding + (
  header: text(font: fonts.exam-running)[THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
  header-align: right, accent: palette.heading, solid-logo: true,
  match-footer-diagonal: true, exam-code: code,
  folio-font: fonts.exam-running, folio-width: 32mm, folio-offset: 0.27pt, footer-caption-gap: 0.5mm,
  footer: text(font: fonts.exam-running)[ĐĂNG KÝ KHOÁ CHUYÊN SÂU & VỀ ĐÍCH 8+ 9+ THPT 2027 (TỔNG ÔN CẤP TỐC + 10 CÂU CUỐI + LUYỆN ĐỀ) IB ZOLA: 0833.281.128],
  footer-rule: false, footer-x-offset: -2mm,
)

#let course-branding = lesson-style.branding + (
  match-footer-diagonal: true,
)

#let exam-style = (
  margin: (x: 12mm, top: 18mm, bottom: 16mm),
  body-size: 13pt,
  running-size: 11pt,
  running-weight: 400,
  running-stroke: 0.12pt,
  leading: 1.1em,
  question-gap: 6mm,
  section-gap: 5mm,
  statement-gap: 4mm,
  end-rule: 22mm,
  end-gap: 3mm,
  end-stroke: 0.65pt,
  end-above: 5mm,
  end-note-gap: 2mm,
  figure-gap: 2mm,
  solution-above: 8mm,
  solution-below: 3mm,
)

#let writing-style = (solution-gap: 6mm, ruled-gap: 8mm, ruled-width: 0.4pt, ruled-opacity: 20%)

#let plot-style = (
  width: 70mm,
  height: 48mm,
  label-size: 10pt,
  curve: 1.5pt + rgb("#005FE6"),
  guide: (paint: rgb("#67727A"), thickness: 0.55pt, dash: "dashed"),
  table-fill: rgb("#980D2B"),
  variation-fill: rgb("#F1D8DE"),
  table-stroke: 0.6pt + exam-palette.primary,
)

// New exams retain lesson green accents; illustration red follows the supplied banner.
#let exam-lesson-palette = palette + (
  primary: rgb("#B00012"), heading: rgb("#B00012"),
)
