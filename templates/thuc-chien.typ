#import "/templates/lesson.typ": lesson
#import "/templates/theme.typ": fonts, palette, lesson-style, exam-palette
#import "/templates/components.typ": end-mark, choices
#import "/templates/contacts.typ": contact-links
#import "/templates/exam.typ": exam-question
#import "/templates/writing.typ": writing-space

#let solution-top-gap = 5mm

#let paper(code, questions) = [
  #let title = "ĐỀ THI THỬ THỰC CHIẾN - ĐỀ " + code
  #let variant = sys.inputs.at("variant", default: "de")
  #let title-font = ("Times New Roman", "Liberation Serif")
  #let heading = table(
    columns: (1fr,), align: center + horizon, stroke: 0.7pt + black,
    inset: (x: 3mm, y: 2mm),
    table.cell(fill: palette.primary, text(font: fonts.course, size: 20pt, top-edge: "bounds", bottom-edge: "bounds", weight: "bold", fill: white)[SERIE ÔN THI HK1 TOÁN 12 | THẦY DXT]),
    table.cell(inset: (x: 7mm, top: 1.25mm, bottom: 3.5mm))[
      #grid(columns: (1fr,), align: center, row-gutter: 2mm,
        layout(size => {
          let label = text.with(font: title-font, weight: "bold", fill: black, top-edge: "bounds", bottom-edge: "bounds")
          let scale = size.width / measure(label(size: 26pt, title)).width
          label(size: 26pt * scale, title)
        }),
        text(font: "Liberation Serif", size: 12pt, top-edge: "bounds", bottom-edge: "bounds", fill: black)[Biên soạn và Giảng dạy: Thầy Đỗ Xuân Thắng DXT],
      )
    ],
  )
  #show: lesson.with(title, variant: variant, heading-content: pad(x: -4mm, top: -2mm, heading),
    margin: if variant == "de-cach" { (x: 12mm, top: 19mm, bottom: 17mm) } else { lesson-style.margin + (top: 21mm) },
    branding: lesson-style.branding + (
      header: text(font: title-font)[THẦY ĐỖ XUÂN THẮNG DXT - CHUYÊN LUYỆN THI 8+ 9+ MÔN TOÁN TỐT NGHIỆP THPT, HSA, TSA],
      header-align: right, accent: palette.heading, solid-logo: true,
      match-footer-diagonal: true, exam-code: code,
      folio-font: title-font, folio-width: 32mm, folio-offset: 0.27pt, footer-caption-gap: 0.5mm,
      footer: text(font: title-font)[ĐĂNG KÝ KHOÁ CHUYÊN SÂU & VỀ ĐÍCH 8+ 9+ THPT 2027 (TỔNG ÔN CẤP TỐC + 10 CÂU CUỐI + LUYỆN ĐỀ) IB ZOLA: 0833.281.128],
      footer-rule: false, footer-x-offset: -2mm,
    ),
  )
  #set text(size: 13pt)
  #set par(leading: if variant == "de-cach" { 0.72em } else { 0.8em }, spacing: 2.5mm)
  #show "Lời giải": set text(font: "Liberation Serif")
  #questions(variant)
  #end-mark([
    #set text(size: 12pt, fill: black, style: "normal")
    Xem lại video record buổi học tại Fanpage Thầy Đỗ Xuân Thắng DXT (\@toanthaythangdxt)
    #v(1mm)
    #align(center, contact-links(color: palette.heading))
  ], above: 4mm, note-gap: 3mm)
]

#let question(variant, number, body, writing-lines: 3, writing-gap: 8mm, compact-choices: false, columns: auto, writing-figure: none, choices-below: false, continuation: none, statements-beside: 0, split-before-statements: false, question-gap: 3.5mm, figure: none, answers: (), statements: ()) = {
  let compact = compact-choices and variant == "de-cach" and answers.len() > 0
  set par(leading: 0.62em, spacing: 1.5mm) if compact
  let prompt = exam-question.with(
    question-tag: [\[DXT\]], question-label-color: black, answer-gap: if compact { 1.5mm } else { 2mm },
    answer-above: if compact { 1.5mm } else { 3mm },
    statement-gap: if variant == "de-cach" { 3mm } else { 2mm },
    question-gap: if variant == "de-cach" { 0pt } else { question-gap },
  )
  let split = variant == "de-cach" and split-before-statements
  let beside-count = if split { 0 } else if figure == none or statements-beside == true {
    statements.len()
  } else if statements-beside == false { 0 } else { statements-beside }
  let remaining = statements.enumerate().slice(beside-count)
  let statement-list = if remaining.len() > 0 {
    grid(columns: (1fr,), row-gutter: if split { 3mm } else { 2mm },
      ..remaining.map(((index, item)) => [#("abcd".at(index))) #item]),
    )
  }
  let stem = {
    set par(justify: false) if beside-count > 0 and remaining.len() > 0
    prompt(number, body, figure: figure, columns: columns,
      answers: if choices-below { () } else { answers },
      statements: statements.slice(0, beside-count),
    )
  }
  let content = {
    stem
    if continuation != none and (variant == "de-cach" or writing-figure == none) {
      block(above: 1.5mm, continuation)
    }
    if choices-below {
      block(above: 2mm, choices(answers, columns: columns, label-color: exam-palette.exam-blue, row-gap: 2mm))
    }
    if remaining.len() > 0 and not split {
      block(above: 2mm, statement-list)
    }
  }
  if variant == "de-cach" {
    let gap = if answers.len() > 0 { 3mm } else { 2mm }
    if split { content }
    block(width: 100%, breakable: false, above: gap)[
      #if split { statement-list } else { content }
      #let space = writing-space(writing-lines,
        gap: if compact { 7mm } else { writing-gap },
        first-gap: if compact { 4.6mm } else { writing-gap - 3mm },
        heading-gap: if compact { 1mm } else { 1.5mm },
        above: solution-top-gap,
      )
      #if writing-figure == none { space } else {
        block(above: solution-top-gap, grid(columns: (auto, 1fr), column-gutter: 7mm,
          align: horizon, writing-figure, space))
      }
    ]
  } else {
    content
    if writing-figure != none {
      block(width: 100%, breakable: false, above: 1.5mm)[
        #continuation
        #align(center, writing-figure)
      ]
    }
  }
}
