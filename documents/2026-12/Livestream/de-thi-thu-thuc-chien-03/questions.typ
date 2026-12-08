#import "/templates/thuc-chien.typ": question
#import "/templates/writing.typ": ruled-page-remainder
#import "/templates/exam.typ": exam-section, exam-table
#import "figures/graphs.typ": *

#let questions(variant) = {
  let workbook = variant == "de-cach"
  let q = question.with(variant, question-gap: 1.8mm)
  set par(leading: 0.68em) if variant == "de"

  exam-section("I", [CÂU TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.])

  q(1, [Cho hàm số $y = f lr(( x ))$ có bảng xét dấu đạo hàm như sau: Hàm số nghịch biến trên khoảng nào dưới đây?
    #if workbook { align(center, signs) }
  ], figure: if not workbook { scale(x: 86%, y: 86%, reflow: true, signs) }, answers: (
    [$lr(( 0 ";" 1 )) .$],
    [$lr(( - ∞ ";" 0 )) .$],
    [$lr(( - 1 ";" 1 )) .$],
    [$lr(( 1 ";" + ∞ )) .$],
  ), writing-lines: 2)

  q(2, [Cho hàm số $y = f lr(( x ))$ có bảng biến thiên như sau: Giá trị nhỏ nhất của hàm số trên đoạn $lr([ - 1 ";" 2 ])$ là], figure: scale(x: 86%, y: 86%, reflow: true, trend-min(90mm)), answers: (
    [$limits(min)_(lr([ - 1 ";" 2 ])) f lr(( x )) = - 2 .$],
    [$limits(min)_(lr([ - 1 ";" 2 ])) f lr(( x )) = - 1 .$],
    [$limits(min)_(lr([ - 1 ";" 2 ])) f lr(( x )) = 2 .$],
    [$limits(min)_(lr([ - 1 ";" 2 ])) f lr(( x )) = 1 .$],
  ), writing-lines: 2)

  q(3, [Cho hàm số $y = f lr(( x ))$ có đồ thị như Hình 1. Đồ thị hàm số đã cho có đường tiệm cận đứng là], figure: align(center)[#slant(46mm) #block(above: 0pt, below: 0pt, text(size: 9pt, style: "italic")[Hình 1])], answers: (
    [$x = 0 .$],
    [$y = 0 .$],
    [$x = y .$],
    [$y = - x .$],
  ), writing-lines: 2)

  q(4, [Trong các hàm số liệt kê ở các phương án A, B, C, D dưới đây, hàm số nào có đồ thị là hình vẽ Hình 2?
    #align(center, block(breakable: false)[
      #hyperbola(58mm)
      #align(center, text(size: 9pt, style: "italic")[Hình 2])
    ])
  ], answers: (
    [$y = frac(2 x + 1, x - 1) .$],
    [$y = frac(2 x - 1, x - 1) .$],
    [$y = frac(2 x ^(2) - x, x - 1) .$],
    [$y = - 2 x ^(3) + 3 x .$],
  ), writing-lines: 2)

  q(5, [Cho hình chóp $S . A B C D$ như hình vẽ, O là giao 2 đường chéo mặt đáy. Phát biểu nào sau đây là đúng?], figure: image("figures/hinh-chop.svg", width: 43mm), answers: (
    [$arrow(S A) + arrow(S B) + arrow(S C) + arrow(S D) = 4 arrow(S O) .$],
    [$arrow(S A) + arrow(S B) + arrow(S C) + arrow(S D) = 2 arrow(S O) .$],
    [$arrow(S A) + arrow(S B) + arrow(S C) + arrow(S D) = 2 arrow(A O) .$],
    [$arrow(S A) + arrow(S B) + arrow(S C) + arrow(S D) = 4 arrow(A O) .$],
  ), writing-lines: 2)

  let q = question.with(variant)
  set par(leading: 0.8em) if variant == "de"
  q(6, [Cho tứ diện $A B C D ","$ gọi $I$ là trung điểm của đoạn thẳng $A C .$ Vectơ $arrow(A I)$ cùng hướng với vectơ nào sau đây?], answers: (
    [$arrow(A C) .$],
    [$arrow(I A) .$],
    [$arrow(C I) .$],
    [$arrow(C A) .$],
  ), writing-lines: 2)

  q(7, [Cho hình chóp đều $S . A B C D$ cạnh $a .$ Gọi $M "," N$ lần lượt là trung điểm của $A B$ và $B C .$ Vectơ nào sau đây bằng $2 arrow(N M)$?], answers: (
    [$arrow(C A) .$],
    [$arrow(A C) .$],
    [$arrow(A D) .$],
    [$arrow(C D) .$],
  ), writing-lines: 2)

  q(8, [Trong không gian $O x y z ","$ cho điểm $A ( 2 ";" 3 ";" - 1 )$ và $B ( 1 ";" 0 ";" - 2 ) .$ Độ dài đoạn thẳng $A B$ bằng], answers: (
    [$sqrt(11) .$],
    [$2 sqrt(2) .$],
    [$2 sqrt(11) .$],
    [$3 sqrt(3) .$],
  ), writing-lines: 2)

  q(9, [Trong không gian $O x y z ","$ cho vectơ $arrow(u) = lr(( 0 ";" - 2 ";" - 3 )) "," arrow(v) = lr(( 1 ";" 4 ";" 2 )) .$ Tọa độ của vectơ $arrow(u) - arrow(v)$ là], answers: (
    [$lr(( - 1 ";" - 6 ";" - 5 )) .$],
    [$lr(( 1 ";" 2 ";" - 1 )) .$],
    [$lr(( 1 ";" 6 ";" 5 )) .$],
    [$lr(( - 5 ";" - 6 ";" - 1 )) .$],
  ), writing-lines: 2)

  q(10, [Cho đồ thị như hình vẽ bên dưới. Hỏi đồ thị là của hàm số nào dưới đây?], figure: cubic(49mm), answers: (
    [$y = - x ^(3) + 3 x ^(2) - 4 .$],
    [$y = - x ^(3) + 3 x ^(2) - 2 .$],
    [$y = - x ^(3) - 4 .$],
    [$y = x ^(3) - 3 x ^(2) - 4 .$],
  ), writing-lines: 2)

  q(11, [Trong hệ trục tọa độ $O x y z ","$ cho $arrow(u) = arrow(i) - 3 arrow(k)$. Tọa độ của vectơ $arrow(u)$ là], answers: (
    [$lr(( 1 ";" - 1 ";" 3 )) .$],
    [$lr(( 1 ";" - 3 ";" 0 )) .$],
    [$lr(( 0 ";" 2 ";" - 3 )) .$],
    [$lr(( 1 ";" 0 ";" - 3 )) .$],
  ), writing-lines: 2)

  q(12, [Cho hàm số $y = f lr(( x ))$ có bảng biến thiên như sau: Trên khoảng $lr(( 0 ";" + ∞ )) ","$ giá trị lớn nhất của hàm số đã cho bằng], figure: scale(x: 86%, y: 86%, reflow: true, trend-max(90mm)), answers: (
    [$3 .$],
    [$- 2 .$],
    [$- 1 .$],
    [$2 .$],
  ), writing-lines: 2)

  let q = question.with(variant, question-gap: 2mm)
  set par(leading: 0.62em, spacing: 1.5mm) if variant == "de"
  if workbook { pagebreak(weak: true) }
  let true-false-question(number, ..args) = {
    q(number, ..args)
    if workbook {
      ruled-page-remainder(gap: 8mm)
      pagebreak(weak: true)
    }
  }
  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG – SAI], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.])

  true-false-question(1, [Một nhân viên tiếp thị thống kê lại độ dài quãng đường (đơn vị tính km) đã đi xe máy mỗi ngày trong một tháng ở bảng sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), header: ([Độ dài quãng đường (km)], [$lr([ 10 ";" 15 ))$], [$lr([ 15 ";" 20 ))$], [$lr([ 20 ";" 25 ))$], [$lr([ 25 ";" 30 ))$], [$lr([ 30 ";" 35 ))$]), [Số ngày], [$7$], [$6$], [$8$], [$4$], [$1$]))], statements: (
    [Cỡ mẫu của mẫu số liệu ghép nhóm bằng $26 .$],
    [Khoảng biến thiên của mẫu số liệu ghép nhóm là $5 .$],
    [Nhóm chứa tứ phân vị thứ nhất của mẫu số liệu ghép nhóm là $lr([ 15 ";" 20 ))$],
    [Số trung bình của mẫu số liệu ghép nhóm là $9 .$],
  ), writing-lines: 7)

  let box-figure = image("figures/hinh-hop.svg", width: 52mm)
  true-false-question(2, [Cho hình hộp chữ nhật $A B C D . A ' B ' C ' D '$ (Hình vẽ). Gọi $G$ là trọng tâm của tam giác $A B C .$
    #if workbook { align(center, box-figure) }
  ], figure: if not workbook { box-figure }, statements-beside: true, statements: (
    [$arrow(G A) + arrow(G B) + arrow(G C) = arrow(0) .$],
    [$3 lr(( arrow(M A) + arrow(M B) + arrow(M C) )) = arrow(M G) .$],
    [$arrow(A A ') . arrow(C D) = 0 .$],
    [$arrow(A C) + arrow(A A ') + arrow(A D) = arrow(A D ') .$],
  ), writing-lines: 7)

  true-false-question(3, [Một sân vận động với sân bóng phẳng hình chữ nhật có chấm trắng trung tâm là nơi giao bóng, một đường kẻ vạch chia đôi sân và các khán đài. Khán đài A gồm những dãy ghế nằm vuông góc với vạch chia đôi sân có độ cao tăng dần (các ghế cùng hàng thì cùng độ cao so với mặt sân). Chọn hệ trục tọa độ $O x y z$ sao cho $O$ trùng với điểm giao bóng, mặt phẳng $O x y$ trùng với mặt sân, trục $O x$ trùng với vạch chia đôi sân, tia $O z$ vuông góc với mặt sân (đơn vị đo lấy theo mét). Một khán giả ngồi tại vị trí $M$ của khán đài A, có hình chiếu vuông góc lên mặt phẳng chứa sân là một điểm thuộc $O x .$ Góc hợp bởi $O M$ và mặt sân là $α$ với $sin α = frac(1, 3) ","$ nếu người này di chuyển 10 (m) trên hàng ngang đó đến ngồi tại một vị trí $N$ thì góc hợp bởi $O N$ và mặt sân là $β$ với $sin β = frac(sqrt(10), 10) .$ Gọi $h lr(( m ))$ là độ cao tại $M$ so với mặt sân.

#align(center, image("figures/san-van-dong.svg", width: 89mm))
], statements: (
    [Điểm $M$ có cao độ bằng $0 .$],
    [Điểm $N$ có cùng tung độ với điểm $M .$],
    [$O M = 3 h .$],
    [$h = 10 m .$],
  ), writing-lines: 11)

  true-false-question(4, [Một chất điểm chuyển động trên đường thẳng có quãng đường đi được $s$ (tính bằng mét) theo thời gian $t$ (tính bằng giây) được biểu thị bởi công thức $s ( t ) = 4 t - ln ( 1 + t ) "," t ≥ 0 .$], statements: (
    [Sau 5 giây, quãng đường di chuyển của chất điểm là $s = 20$ (mét).],
    [Vận tốc tức thời tại thời điểm $t$ của chất điểm là $v ( t ) = 1 + s ' ( t ) .$],
    [Vận tốc tức thời tại thời điểm $t = 2$ giây là $v ( 2 ) = frac(11, 3) ( "m/s" ) .$],
    [Vận tốc luôn giảm theo thời gian.],
  ), writing-lines: 9)

  let q = question.with(variant, writing-gap: 7.75mm)
  set par(leading: 0.8em, spacing: 2.5mm) if variant == "de"
  exam-section("III", [CÂU TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 6.])

  q(1, [Mô hình của một lều dã ngoại có dạng hình chóp đỉnh $S$ có đáy là hình chữ nhật $A B C D$ được gắn vào hệ trục tọa độ $O x y z$ (đơn vị độ dài trên mỗi trục là 1m) như Hình 4 với $A$ trùng với gốc tọa độ $O .$ Người ta muốn gắn một bóng đèn tại vị trí điểm $M ( a ";" b ";" c )$ sao cho $M B = 2 M S .$ Tính $T = 2 a + 3 b + 4 c ","$ biết $B ( 0 ";" 4 ";" 0 )$ và $S ( 0 ";" 0 ";" 3 ) .$], figure: image("figures/leu.svg", width: 52mm), writing-lines: 8)

  if workbook { v(5.5mm, weak: true) }
  q(2, [Thu nhập theo tháng của nhân viên ở hai công ty như sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), header: ([Thu nhập (triệu đồng)], [$lr([ 5 ";" 8 ))$], [$lr([ 8 ";" 11 ))$], [$lr([ 11 ";" 14 ))$], [$lr([ 14 ";" 17 ))$], [$lr([ 17 ";" 20 ))$]), [Số nhân viên công ty A], [20], [35], [45], [35], [20], [Số nhân viên công ty B], [17], [23], [30], [23], [17]))

Gọi $Δ Q _(A) "," Δ Q _(B)$ lần lượt là khoảng tứ phân vị của mẫu số liệu ghép nhóm về thu nhập theo tháng của nhân viên hai công ty A và B. Khi đó hiệu $H = Δ Q _(A) - Δ Q _(B)$ bằng bao nhiêu? (làm tròn kết quả các khoảng tứ phân vị đến hàng phần mười).], writing-lines: 8)

  q(3, [Một doanh nghiệp trung bình mỗi tháng bán được 800 sản phẩm X với giá 20 triệu đồng. Khi khảo sát thị trường doanh nghiệp kết luận rằng nếu cứ giảm giá bán 500 nghìn đồng cho sản phẩm thì số lượng sản phẩm X bán ra thị trường sẽ tăng 200 sản phẩm mỗi tháng. Để doanh thu là lớn nhất thì doanh nghiệp nên bán sản phẩm X với giá bao nhiêu (đơn vị tính triệu đồng) cho khách hàng?], writing-lines: 7)

  if workbook { v(5.5mm, weak: true) }
  q(4, [Trên mảnh đất hình thang $A B C D$ vuông tại $A ( A B ∥ C D )$ có $A B = 4 D C$, $A D + D C = 8$ và diện tích bằng $30 m ^(2) .$ Người ta thiết kế trồng hoa trên phần diện tích tam giác $A B C ","$ một đèn chiếu sáng gắn tại vị trí điểm $M$ trên cột đèn $A M = 3 m$ vuông góc với mảnh đất được minh họa như Hình 5. Để tưới nước cho vườn hoa, cần gắn một vòi phun nước tại vị trí $H$ là trực tâm của tam giác $M C B .$ Chọn hệ trục tọa độ $O x y z$ (đơn vị độ dài trên mỗi trục là 1m) sao cho các điểm $A "," B "," C "," D$ thuộc mặt phẳng $( O x y ) .$],
    continuation: [Tọa độ của điểm $H lr(( a ";" b ";" c ))$, tính $T = 20 a - 13 b + 7 c$.], writing-figure: image("figures/vuon-hoa.svg", width: 66mm), writing-lines: 14)

  q(5, [Người ta cắt một tấm kính hình chữ nhật có diện tích $54 m ^(2)$ thành các hình chữ nhật nhỏ (như hình vẽ dưới) và ghép thành một hình hộp chữ nhật không nắp (các mối ghép có khích thước không đáng kể). Hình hộp chữ nhật có thể tích lớn nhất bằng bao nhiêu mét khối?

#align(center, image("figures/tam-kinh.svg", width: 91mm))], writing-lines: 9)

  if workbook { v(5.5mm, weak: true) }
  q(6, [Một chất điểm đang chuyển động trên một đường thẳng và gặp một con dốc cao muốn vượt qua. Xem chân dốc là điểm $A ","$ khi chất điểm qua $A$ là thời điểm bắt đầu leo dốc với phương trình chuyển động là $s ( t ) = a t - 2 t ^(2)$ cho đến khi lên đỉnh dốc ($a$ là tham số thực dương, $t ≥ 0$ tính bằng giây và $s$ tính bằng mét). Biết dốc có độ dài bằng $50 m$ và xe muốn leo dốc thành công thì phải tồn tại $t > 0$ sao cho $s ( t ) = 50 .$ Tính vận tốc ban đầu nhỏ nhất để xe leo dốc thành công.], writing-lines: 7)
}
