#import "/templates/lesson.typ": course-exercise, lesson-section

#let questions(variant) = {
  let writing = variant == "de-cach"
  let item = course-exercise.with(
    variant: variant, writing-single-page: true, fill-writing-page: false,
    writing-line-gap: 8mm, writing-heading-gap: 1mm, question-gap: 5mm,
    answer-gap: 3mm, answer-row-gap: 3mm,
  )

  lesson-section([BẤM MÁY TÍNH TÌM NGUYÊN HÀM], number: "1")
  item(1, [Họ nguyên hàm của hàm số $f(x) = 4 x (1 + ln x)$ là:],
    answers: (
      [$2 x^2 ln x + 3 x^2$.],
      [$2 x^2 ln x + x^2$.],
      [$2 x^2 ln x + 3 x^2 + C$.],
      [$2 x^2 ln x + x^2 + C$.],
    ), answer-columns: 2,
    source-id: "cau-1", writing-lines: 5)

  item(2, [Họ tất cả các nguyên hàm của hàm số $f(x) = frac(3 x - 2, (x - 2)^2)$ trên khoảng $(2; + ∞)$ là],
    answers: (
      [$3 ln (x - 2) + frac(2, x - 2) + C$],
      [$3 ln (x - 2) - frac(2, x - 2) + C$],
      [$3 ln (x - 2) - frac(4, x - 2) + C$],
      [$3 ln (x - 2) + frac(4, x - 2) + C$.],
    ), answer-columns: 2,
    source-id: "cau-2", writing-lines: 5)

  let item = if writing {
    item.with(writing-line-gap: 6.25mm, answer-row-gap: 2.5mm, answer-gap: 2mm, question-gap: 4mm)
  } else { item }
  item(3, [Cho hàm số $f(x) = sin^2 2 x dot sin x$. Hàm số nào dưới đây là nguyên hàm của hàm số $f(x)$?],
    answers: (
      [$y = frac(4, 3) cos^3 x - frac(4, 5) sin^5 x + C$],
      [$y = - frac(4, 3) cos^3 x + frac(4, 5) cos^5 x + C$],
      [$y = frac(4, 3) sin^3 x - frac(4, 5) cos^5 x + C$],
      [$y = - frac(4, 3) sin^3 x + frac(4, 5) sin^5 x + C$],
    ), answer-columns: 2,
    source-id: "cau-3", writing-lines: 4)

  item(4, [Cho hàm số $f(x) = frac(x, sqrt(x^2 + 1))$. Họ tất cả các nguyên hàm của hàm số $g(x) = (x + 1) f'(x)$],
    answers: (
      [$frac(x^2 + 2 x - 1, 2 sqrt(x^2 + 1)) + C$.],
      [$frac(x + 1, sqrt(x^2 + 1)) + C$.],
      [$frac(2 x^2 + x + 1, sqrt(x^2 + 1)) + C$.],
      [$frac(x - 1, sqrt(x^2 + 1)) + C$.],
    ), answer-columns: 2,
    source-id: "cau-4", writing-lines: 4)

  item(5, [Họ nguyên hàm của hàm số $f(x) = x^3 (x^2 + 1)^2019$ là],
    answers: (
      [$frac(1, 2) lr([frac((x^2 + 1)^2021, 2021) - frac((x^2 + 1)^2020, 2020)])$.],
      [$frac((x^2 + 1)^2021, 2021) - frac((x^2 + 1)^2020, 2020)$.],
      [$frac((x^2 + 1)^2021, 2021) - frac((x^2 + 1)^2020, 2020) + C$.],
      [$frac(1, 2) lr([frac((x^2 + 1)^2021, 2021) - frac((x^2 + 1)^2020, 2020)]) + C$.],
    ), answer-columns: 2,
    source-id: "cau-5", writing-lines: 4)

  let item = item.with(writing-line-gap: 7.5mm, answer-gap: 2.5mm, question-gap: 5mm)
  lesson-section([BẤM MÁY TÍNH KẾT QUẢ TÍCH PHÂN CHỨA 2 BIẾN], number: "2")
  item(6, [Biết $integral_(0)^(π/2) frac(cos x, sin^2 x + 3 sin x + 2) thin d x = a ln 2 + b ln 3$, với $a, b$ là các số nguyên. Tính $P = 2 a + b$?],
    answers: ([$3$], [$7$], [$5$], [$1$]),
    source-id: "cau-6", writing-lines: 4)

  item(7, [Biết $integral_(0)^(2) frac(x, sqrt(2 + x) + sqrt(2 - x)) thin d x = frac(1, 3) a - frac(1, 3) sqrt(b)$ với $a, b$ là các số nguyên dương. Tính $P = 5 a - b$],
    answers: ([$P = 6$], [$P = 1$], [$P = 5$], [$P = 8$]),
    source-id: "cau-7", writing-lines: 5)

  item(8, [Cho $integral_(0)^(π/2) frac(cos x, sin^2 x - 5 sin x + 6) dif x = a ln frac(4, b)$. Giá trị của $a + b$ bằng],
    answers: ([$0$.], [$1$.], [$4$.], [$3$.]),
    source-id: "cau-8", writing-lines: 4)

  item(9, [Cho hình phẳng giới hạn bởi các đường $y = x ln x, y = 0, x = e$ quay quanh trục $O x$ tạo thành khối tròn xoay có thể tích bằng $frac(π, a) (b e^3 - 2)$ với $a, b$ là các số nguyên. Tính $a + b$?],
    answers: ([$30$], [$33$], [$32$], [$29$]),
    source-id: "cau-9", writing-lines: 4)

  item("01", [Biết $integral_(sqrt(3))^(2 sqrt(2)) frac(x, sqrt(x^2 + 1) + x^2 - 1) dif x = frac(b, a) ln 5 - c ln 2$ với $a, b, c$ là các số nguyên và phân số $frac(a, b)$ là~tối~giản. Tính $P = 3 a + 2 b + c$.],
    answers: ([$11$.], [$12$.], [$14$.], [$13$.]),
    source-id: "cau-10", writing-lines: 5)

  let item = item.with(answer-gap: 2mm, question-gap: if writing { 5mm } else { 4mm })
  item(11, [Cho $integral_(0)^(π/4) frac(sqrt(2 + 3 tan x), 1 + cos 2 x) thin d x = a sqrt(5) + b sqrt(2); (a, b ∈ ℚ)$. Tính $a + b$],
    answers: ([$frac(1, 3)$], [$frac(7, 12)$], [$frac(2, 3)$], [$frac(4, 3)$]),
    source-id: "cau-11", writing-lines: 4)

  item(12, [Cho $integral_(frac(1, 3))^(1) frac(x, 3 x + sqrt(9 x^2 - 1)) thin d x = a + b sqrt(2); (a, b ∈ ℚ)$. Tìm $a$.],
    answers: ([$frac(26, 27)$], [$- frac(26, 27)$], [$- frac(27, 26)$], [$- frac(25, 27)$]),
    source-id: "cau-12", writing-lines: 4)

  lesson-section([BẤM MÁY TÍNH KẾT QUẢ TÍCH PHÂN CHỨA 3 BIẾN], number: "3")
  item(13, [#set text(size: 12.3pt)
    Biết $integral_(1)^(2) frac(dif x, (x + 1) (2 x + 1)) = a ln 2 + b ln 3 + c ln 5$ với $a$, $b$, $c$ là các số nguyên. Khi đó giá~trị~$a + b + c$~bằng],
    answers: ([$- 3$.], [$2$.], [$1$.], [$0$.]),
    source-id: "cau-13", writing-lines: 4)

  item(14, [Cho $integral_(16)^(55) frac(d x, x sqrt(x + 9)) = a ln 2 + b ln 5 + c ln 11; (a, b, c ∈ ℚ)$. Mệnh đề nào đúng?],
    answers: ([$a - b = - c$], [$a + b = c$], [$a + b = 3 c$], [$a - b = - 3 c$]),
    source-id: "cau-14", writing-lines: 4)

  let item = if writing {
    item.with(writing-line-gap: 9mm, question-gap: 10mm, answer-gap: 4mm, writing-heading-gap: 3mm)
  } else { item }
  item(15, [Cho $integral_(0)^(1) frac(2 x^2 + 3 x, x^2 + 3 x + 2) dif x = a + b ln 2 + c ln 3$ với $a$, $b$, $c$ là các số nguyên. Tổng $a + b + c$ bằng],
    answers: ([$3$.], [$2$.], [$1$.], [$- 1$.]),
    source-id: "cau-15", writing-lines: 5)

  item(16, [Biết rằng tồn tại duy nhất các bộ số nguyên $a, b, c$ sao cho $integral_(2)^(3) (4 x + 2) ln x dif x = a + b ln 2 + c ln 3$. Giá trị của $a + b + c$ bằng],
    answers: ([$19$.], [$- 19$.], [$5$.], [$- 5$.]),
    source-id: "cau-16", writing-lines: 5)

}
