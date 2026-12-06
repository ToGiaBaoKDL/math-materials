#import "/templates/lesson.typ": exercise, lesson-section

#let questions(variant) = {
  let item = exercise.with(
    variant: variant, course-label: false, keep-together: false, flow-stem: true,
    writing-flow-prompt: true, writing-keep-together: true,
    writing-fill-page-end: true, writing-line-gap: 8mm,
    solution-leading: 0.78em,
  )

  item(1, [
    Có bao nhiêu cách chia 8 cái kẹo giống nhau cho 3 em nhỏ, mà mỗi em đều có ít nhất 1 cái kẹo.
  ], source-id: "cau-1", writing-lines: 5)

  item(2, [
    Có 10 quyển vở giống nhau cần phát cho 3 học sinh sao cho mỗi học sinh đều nhận được ít nhất 1 quyển. Hỏi có bao nhiêu cách phát?
  ], source-id: "cau-2", writing-lines: 5)

  item(3, [
    Một hộp có 12 viên bi giống hệt nhau. Có bao nhiêu cách chia số bi này vào 4 chiếc hộp phân biệt (có thể có hộp không nhận được viên bi nào)?
  ], source-id: "cau-3", writing-lines: 5)

  item(4, [
    Tìm số nghiệm nguyên của phương trình $x_1 + x_2 + x_3 + x_4 = 18$ thỏa mãn điều kiện $x_1 ≥ 3$, $x_2 ≥ 2$, $x_3 ≥ 1$ và $x_4 ≥ 0$.
  ], source-id: "cau-4", writing-lines: 7)

  item(5, [
    Tìm số nghiệm nguyên của phương trình $x_1 + x_2 + x_3 + x_4 = 15$ thỏa mãn điều kiện $x_1 ≥ 2$, $x_2 ≥ 1$, $x_3 ≥ 0$ và $x_4 ≤ 4$.
  ], source-id: "cau-5", writing-lines: 7)

  item(6, [
    Một trường THPT có 25 suất học bổng giống hệt nhau cần phân bổ về cho 4 lớp chuyên Toán, Lý, Hóa, Tin. Biết rằng lớp Toán nhận được ít nhất 4 suất, lớp Lý nhận được ít nhất 3 suất, lớp Hóa nhận được ít nhất 2 suất và lớp Tin nhận được ít nhất 1 suất. Hỏi có bao nhiêu cách phân bổ số học bổng này?
  ], source-id: "cau-6", writing-lines: 7)

  item(7, [
    Tung một con xúc xắc cân đối đồng chất 6 lần liên tiếp. Tính xác suất để tổng số chấm xuất hiện trong 6 lần tung bằng 10.
  ], source-id: "cau-7", writing-lines: 7)

  item(8, [
    Một dãy ghế hàng ngang có 15 chiếc ghế đánh số từ 1 đến 15. Chọn ngẫu nhiên 4 chiếc ghế trong dãy ghế đó. Tính xác suất để không có hai chiếc ghế nào được chọn đứng cạnh nhau.
  ], source-id: "cau-8", writing-lines: 7)

  item(9, [
    Một đa giác đều có $20$ đỉnh, tất cả các cạnh của đa giác sơn màu xanh và tất cả các đường chéo của đa giác đó sơn màu đỏ. Gọi $X$ là tập hợp tất cả các tam giác có ba đỉnh là các đỉnh của đa giác đều trên. Người ta chọn ngẫu nhiêu từ $X$ một tam giác. Xác suất để chọn được tam giác có ba cạnh cùng màu là $frac(a, b)$ ( $a ∈ ℕ$, $b ∈ ℕ^(*)$; $frac(a, b)$ là phân số tối giản). Khi đó $a + b$ bằng
  ], source-id: "cau-9", writing-lines: 9)

  item(10, [
    Một mật khẩu gồm 8 ký tự chỉ gồm chữ cái A và chữ số 1, được tạo ngẫu nhiên sao cho có đúng 5 chữ A và 3 số 1. Tính xác suất để không có hai số 1 nào đứng cạnh nhau.
  ], source-id: "cau-10", writing-lines: 5)
}
