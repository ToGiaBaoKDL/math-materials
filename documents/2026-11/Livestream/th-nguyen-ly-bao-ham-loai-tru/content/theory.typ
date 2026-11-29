#import "/templates/lesson.typ": lesson-section, theory-box

#let single-line(formula, fit-to: none) = layout(area => {
  let equation = box(formula)
  let factor = calc.min(100%, area.width / measure(box(if fit-to == none { formula } else { fit-to })).width * 100%)
  align(center, scale(factor, reflow: true, equation))
})

#let theory() = [
  #lesson-section([LÝ THUYẾT TRỌNG TÂM:], badge: "LT")
  #theory-box[
    *\- Nguyên lý bao hàm – loại trừ* là phương pháp đếm số phần tử của hợp các tập hợp.

    \- Cho $n$ tập hợp hữu hạn $A_1, A_2, dots, A_n$. Số phần tử của hợp $union.big_(i=1)^n A_i$ bằng tổng số phần tử của từng tập đơn, trừ đi tổng số phần tử của giao mọi cặp 2 tập, cộng lại tổng số phần tử của giao mọi bộ 3 tập, và cứ tiếp tục đổi dấu luân phiên cho đến giao của cả $n$ tập:
    #single-line($display(
        abs(union.big_(i=1)^n A_i) = sum_(i=1)^n abs(A_i)
        - sum_(1≤i<j≤n) abs(A_i inter A_j)
        + sum_(1≤i<j<k≤n) abs(A_i inter A_j inter A_k) - dots
        + (-1)^(n-1) abs(A_1 inter A_2 inter dots inter A_n)
    )$)

    #let three-sets = $abs(A_1 union A_2 union A_3) = abs(A_1) + abs(A_2) + abs(A_3)
      - (abs(A_1 inter A_2) + abs(A_1 inter A_3) + abs(A_2 inter A_3))
      + abs(A_1 inter A_2 inter A_3)$

    - Trường hợp $n=2$:
      #single-line($abs(A_1 union A_2) = abs(A_1) + abs(A_2) - abs(A_1 inter A_2)$, fit-to: three-sets)

    - Trường hợp $n=3$:
      #single-line(three-sets)
  ]
]
