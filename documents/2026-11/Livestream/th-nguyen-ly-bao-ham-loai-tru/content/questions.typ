#import "/templates/lesson.typ": exercise, lesson-section

#let questions(variant) = [
  #let item = exercise.with(variant: variant, question-gap: 6mm, writing-lines: 6, writing-line-gap: 9mm, writing-keep-together: true)
  #lesson-section([BÀI TẬP ÁP DỤNG:], badge: "BT")
  #item("1", source-id: "cau-1")[
    Trong tập hợp các số nguyên từ 1 đến 300, có bao nhiêu số chia hết cho ít nhất một trong hai số 4 hoặc 6?
  ]
  #item("2", source-id: "cau-2")[
    Có bao nhiêu số nguyên dương không vượt quá 500 chia hết cho ít nhất một trong ba số 3, 5, 7?
  ]
  #item("3", source-id: "cau-3")[
    Một lớp có 45 học sinh, trong đó có 26 em thích môn Toán, 22 em thích môn Lý và 12 em thích cả hai môn. Hỏi có bao nhiêu học sinh không thích một môn nào trong môn Toán và Lý?
  ]
  #[
    #set par(leading: 0.72em, spacing: 0.8em)
    #set list(spacing: 0.72em, body-indent: 0.55em)
    #show list: set block(above: 0.72em, below: 0.72em)
    #item("4", source-id: "cau-4", keep-together: false, flow-stem: true)[
      Một trung tâm khảo thí tổ chức 3 kỳ thi thử đánh giá tư duy và năng lực gồm Toán, Vật lý và Tiếng Anh cho 120 học sinh. Thống kê kết quả cho thấy:

      - Có 65 học sinh đạt điểm giỏi môn Toán, 55 học sinh đạt điểm giỏi môn Vật lý và 50 học sinh đạt điểm giỏi môn Tiếng Anh.
      - Có 25 học sinh đạt điểm giỏi cả Toán và Vật lý; 20 học sinh đạt điểm giỏi cả Vật lý và Tiếng Anh; 18 học sinh đạt điểm giỏi cả Toán và Tiếng Anh.
      - Có 10 học sinh xuất sắc đạt điểm giỏi cả ba môn.

      Hỏi trong số 120 học sinh tham gia, có bao nhiêu học sinh không đạt điểm giỏi ở bất kỳ môn nào trong ba môn trên?
    ]
  ]
  #item("5", source-id: "cau-5")[
    Một mật khẩu gồm 5 ký tự lấy từ tập chữ cái {a, b, c} (được phép lặp). Hỏi có bao nhiêu mật khẩu chứa đủ cả ba chữ cái a, b, c?
  ]
  #item("6", source-id: "cau-6")[
    Bỏ 3 bức thư vào 3 phong thư, hỏi có bao nhiêu cách để không bức thư nào bỏ đúng phong thư?
  ]
  #if variant == "de-cach" { pagebreak(weak: true) }
  #item("7", source-id: "cau-7")[
    Bỏ n bức thư vào n phong thư, hỏi có bao nhiêu cách để không bức thư nào bỏ đúng phong thư?
  ]
  #item("8", source-id: "cau-8")[
    Bốn bạn An, Bình, Chi, Dũng mỗi người chuẩn bị một món quà khác nhau và bỏ vào hộp chung. Sau đó mỗi bạn bốc ngẫu nhiên một hộp. Hỏi có bao nhiêu cách bốc sao cho không ai bốc trúng quà của chính mình?
  ]
  #if variant == "de-cach" { pagebreak(weak: true) }
  #item("9", source-id: "cau-9")[
    Tìm số nghiệm nguyên không âm của phương trình x₁ + x₂ + x₃ + x₄ = 10 thỏa mãn điều kiện x₁ ≤ 4, x₂ ≤ 5, x₃ ≤ 6, x₄ ≤ 7.
  ]
  #item("10", source-id: "cau-10")[
    Tìm số nghiệm nguyên của phương trình x₁ + x₂ + x₃ = 14 thỏa mãn 1 ≤ x₁ ≤ 5, 1 ≤ x₂ ≤ 5 và 0 ≤ x₃ ≤ 8.
  ]
]
