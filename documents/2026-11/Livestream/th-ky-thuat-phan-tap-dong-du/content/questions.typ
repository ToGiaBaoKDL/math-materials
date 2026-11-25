#import "/templates/lesson.typ": exercise
#import "/templates/theme.typ": exam-lesson-palette

// Number of squares in each row, from top to bottom.
#let number-board(row-widths) = {
  let cols = row-widths.last()
  let side = 10mm
  let is-square(x, y) = y < row-widths.len() and x > 0 and x <= row-widths.at(y)
  align(center, table(
    columns: (auto,) + (side,) * cols,
    rows: (side,) * row-widths.len() + (auto,),
    align: center + horizon,
    inset: 1mm,
    fill: (x, y) => if is-square(x, y) { rgb("#FFE7EB") },
    stroke: (x, y) => if is-square(x, y) {
      1.5pt + exam-lesson-palette.primary
    },
    ..row-widths.enumerate().map(((index, width)) => (
      text(size: 10pt)[Hàng #(row-widths.len() - index)],
      ..([],) * cols,
    )).flatten(),
    [],
    ..range(1, cols + 1).map(col => text(size: 10pt)[Cột #col]),
  ))
}

#let questions(variant) = {
  let item = exercise.with(
    variant: variant,
    question-gap: 6mm,
    keep-together: true,
    writing-lines: 8,
    writing-line-gap: 9mm,
    writing-keep-together: true,
    writing-fill-page-end: false,
  )
  [
    #item("1", source-id: "cau-1")[
      Chọn ngẫu nhiên 3 số phân biệt từ tập $A = {1; 2; dots; 30}$.
      Tính xác suất để tổng ba số được chọn chia hết cho 3.
    ]
    #item("2", source-id: "cau-2")[
      Chọn ngẫu nhiên 3 số phân biệt từ tập $A = {1; 2; dots; 100}$.
      Tính xác suất để tổng bình phương ba số được chọn chia hết cho 3.
    ]
    #if variant == "de-cach" { pagebreak(weak: true) }
    #item("3", source-id: "cau-3", writing-lines: 6)[
      Cho hình vẽ dưới đây gồm 4 tam giác: ba tam giác ở ba góc và một tam giác ở giữa.
      Người ta chọn 3 số phân biệt từ tập hợp $S = {1; 2; dots; 20}$ để xếp vào 3 tam giác ở 3 góc,
      sau đó ghi tổng bình phương của 3 số đó vào tam giác ở giữa.
      Hỏi có bao nhiêu cách xếp sao cho số ghi ở tam giác giữa là một số chia hết cho 3?
      #align(center, image("../figures/tam-giac.svg", width: 44mm))
    ]
    #item("4", source-id: "cau-4", writing-lines: 6)[
      Từ tập $A = {1; 2; dots; 45}$, có bao nhiêu cách chọn 2 số phân biệt sao cho hiệu của hai số bất kì trong chúng đều chia hết cho 5?
    ]
    #if variant == "de-cach" { pagebreak(weak: true) }
    #item("5", source-id: "cau-5")[
      Điền tất cả 8 số thuộc tập ${1; 2; dots; 8}$ vào bảng gồm 2 hàng và 4 cột dưới đây
      sao cho hiệu hai số ở hai ô bất kì khác nhau trên cùng một hàng và hiệu hai số ở hai ô bất kì khác nhau trên cùng một cột đều không chia hết cho 4.
      Gọi $H$ là số cách điền khác nhau. Tính $frac(H, 24)$.
      #number-board((4, 4))
    ]
    #if variant == "de-cach" { pagebreak(weak: true) }
    #item("6", source-id: "cau-6")[
      Điền tất cả 15 số thuộc tập ${1; 2; 3; 4; 5; 6; 7; 8; 9; 11; 12; 13; 16; 17; 21}$ vào 15 ô của hình dưới
      sao cho hiệu hai số ở hai ô bất kì khác nhau trên cùng một hàng và hiệu hai số ở hai ô bất kì khác nhau trên cùng một cột đều không chia hết cho 5.
      Gọi $H$ là số cách điền khác nhau. Tính $frac(H, 24)$.
      #number-board((1, 2, 3, 4, 5))
    ]
  ]
}
