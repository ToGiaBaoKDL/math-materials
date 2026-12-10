#import "/templates/thuc-chien.typ": question

#import "/templates/exam.typ": exam-section, exam-table

#import "/templates/writing.typ": ruled-page-remainder

#import "figures/graphs.typ": *

#let questions(variant) = {

  let workbook = variant == "de-cach"

  let q(..args, space: 5mm) = {
    let item = question(variant, question-gap: 2.5mm, ..args)
    if workbook { item } else { block(width: 100%, breakable: false, above: space, below: 0pt, item) }
  }

  let finish-page() = if workbook {
    ruled-page-remainder(gap: 8mm)
    pagebreak(weak: true)
  }

  text(size: 11pt, weight: "bold")[THPT NHỮ VĂN LAN – HẢI PHÒNG]

  exam-section("I", [TRẮC NGHIỆM NHIỀU LỰA CHỌN], instruction: [Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.])

  q(1, [Cho hàm số $y = f ( x )$ liên tục và có bảng biến thiên trên đoạn $lr([ - 1 ";" 3 ])$ như hình vẽ bên. Khẳng định nào sau đây đúng?], answers: (
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 3 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( - 1 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 0 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 2 ))$],
  ), figure: variation-four, writing-lines: 2)

  q(2, [Đồ thị của hàm số $y = - 2 x ^(3) + 3 x ^(2) - 5$ cắt trục tung tại điểm có tung độ bằng], answers: (
    [$- 1$.],
    [$0$.],
    [$2$.],
    [$- 5$.],
  ), writing-lines: 2)

  q(3, [Trong không gian $O x y z$, cho điểm $A(-2;3;5)$. Tọa độ của vectơ $arrow(O A)$ là:], answers: (
    [$(-2;-3;5)$.],
    [$(-2;3;5)$.],
    [$(2;-3;-5)$.],
    [$(2;-3;5)$.],
  ), writing-lines: 2)

  q(4, [Tiệm cận ngang của đồ thị hàm số $y = frac(3 x + 1, x - 1)$ là:], answers: (
    [$y = 3$.],
    [$y = 1$.],
    [$y = - 1$.],
    [$y = frac(1, 3)$.],
  ), writing-lines: 2)
  finish-page()

  q(5, [Giá trị lớn nhất của hàm số $f lr(( x )) = x ^(3) - 3 x ^(2) - 9 x + 10$ trên đoạn $lr([ - 2 ";" 2 ])$ bằng], answers: (
    [$15$.],
    [$- 12$.],
    [$10$.],
    [$- 2$.],
  ), writing-lines: 4)

  q(6, [Mỗi ngày bác Hương đều đi bộ để rèn luyện sức khoẻ. Quãng đường đi bộ mỗi ngày (đơn vị: $"km"$) của bác Hương trong 20 ngày được thống kê lại ở bảng sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr,), header: ([Quãng đường (km)], [$["2,7" ";" "3,0")$], [$["3,0" ";" "3,3")$], [$["3,3" ";" "3,6")$], [$["3,6" ";" "3,9")$], [$["3,9" ";" "4,2")$]), [Số ngày], [3], [6], [5], [4], [2]))

Phương sai của mẫu số liệu ghép nhóm là], answers: (
    [0,36.],
    [11,62.],
    [3,39.],
    [0,1314.],
  ), writing-lines: 5)

  q(7, [Mỗi ngày bác Hương đều đi bộ để rèn luyện sức khỏe. Quãng đường đi bộ mỗi ngày (đơn vị: km) của bác Hương trong 20 ngày được thống kê lại ở bảng sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr,), header: ([Quãng đường (km)], [$["2,7" ";" "3,0")$], [$["3,0" ";" "3,3")$], [$["3,3" ";" "3,6")$], [$["3,6" ";" "3,9")$], [$["3,9" ";" "4,2")$]), [Số ngày], [3], [6], [5], [4], [2]))

Khoảng biến thiên của mẫu số liệu ghép nhóm là], answers: (
    [0,3.],
    [0,9.],
    [0,6.],
    [1,5.],
  ), writing-lines: 2)

  q(8, [Trong không gian với hệ trục tọa độ $O x y z$, cho $arrow(a) = - arrow(i) + 2 arrow(j) - 3 arrow(k)$. Tọa độ của vectơ $arrow(a)$ là], answers: (
    [$lr(( - 3 ";" 2 ";" - 1 ))$.],
    [$lr(( 2 ";" - 1 ";" - 3 ))$.],
    [$lr(( - 1 ";" 2 ";" - 3 ))$.],
    [$lr(( 2 ";" - 3 ";" - 1 ))$.],
  ), writing-lines: 2)
  finish-page()

  q(9, [Cho hình lập phương $A B C D . A' B' C' D'$. Mệnh đề nào sau đây sai?], answers: (
    [$arrow(A C) = arrow(A B) + arrow(A D)$.],
    [$abs(arrow(A B)) = abs(arrow(C D))$.],
    [$arrow(A B) + arrow(A D) + arrow(A A') = arrow(A C')$.],
    [$arrow(A B) = arrow(C D)$.],
  ), writing-lines: 3)

  q(10, [Hình vẽ sau đây là đồ thị của hàm số nào ?], answers: (
    [$y = frac(1, 3) x ^(3) - frac(7, 3) x - 2$],
    [$y = x ^(3) - 3 x + 2$.],
    [$y = x ^(3) - 3 x - 2$],
    [$y = - x ^(3) + 3 x - 2$],
  ), figure: cubic-touch, columns: 2, compact-choices: true, space: 2mm, writing-lines: 2)

  q(11, [Cho hàm số $y = f lr(( x ))$ có đồ thị như hình vẽ.

Đồ thị hàm số đã cho có đường tiệm cận đứng bằng:], answers: (
    [$x = 1$.],
    [$x = - 1$.],
    [$x = 0$.],
    [$y = - 1$.],
  ), figure: vertical, columns: 2, compact-choices: true, space: 2mm, writing-lines: 2)

  q(12, [Cho hàm số $y = f ( x )$ có đồ thị là đường cong trong hình bên. Hàm số đã cho đồng biến trên khoảng nào dưới đây?], answers: (
    [$( - 2 ";" 2 )$.],
    [$( 2 ";" + ∞ )$.],
    [$( - ∞ ";" 2 )$.],
    [$( 0 ";" 2 )$.],
  ), figure: increasing, columns: 2, compact-choices: true, space: 2mm, writing-lines: 2)
  finish-page()

  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG SAI], instruction: [Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.])

  q(1, [Một bác tài xế thống kê lại độ dài quãng đường (đơn vị: km) bác đã lái xe mỗi ngày trong một tháng ở bảng sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr,), header: ([Độ dài quãng đường (km)], [$[50 ";" 100)$], [$[100 ";" 150)$], [$[150 ";" 200)$], [$[200 ";" 250)$], [$[250 ";" 300)$]), [Số ngày], [5], [10], [9], [4], [2]))], statements: (
    [Khoảng biến thiên của mẫu số liệu ghép nhóm là $250 lr(( "km" ))$.],
    [Số trung bình của mẫu số liệu ghép nhóm là $145$.],
    [Khoảng tứ phân vị của mẫu số liệu ghép nhóm gần bằng $"79,17"$.],
    [Độ lệch chuẩn của mẫu số liệu ghép nhóm gần bằng $"55,68"$.],
  ), writing-gap: 6mm, writing-lines: 5)

  {
    set par(justify: false)
    q(2, [Cho hàm số bậc ba $f ( x ) = a x ^(3) + b x ^(2) + c x + d ( a ≠ 0 )$ liên tục trên $ℝ$ và có đồ thị như hình vẽ.

    #align(center, if workbook { cubic-extrema } else { cubic-extrema-large })

    Các mệnh đề sau đúng hay sai?], statements: (
      [Gọi M là giá trị cực đại và m là giá trị cực tiểu của hàm số thì M + m = 0.],
      [Đường thẳng đi qua hai điểm cực trị có phương trình là $y = 2 x + 1$.],
      [Hàm số nghịch biến trên khoảng $lr(( -2 ";" 2 ))$.],
      [Trong bốn giá trị $a "," b "," c "," d$ có đúng hai giá trị dương.],
    ), writing-gap: 6mm, writing-lines: 5)
  }
  finish-page()

  q(3, [Cho hàm số $y = frac(x ^(2) - 3 x + 5, x + 1)$ có đồ thị $lr(( C ))$.], statements: (
    [Đường thẳng đi qua điểm cực đại và điểm cực tiểu của đồ thị hàm số là $y = 2 x + 3$.],
    [Đồ thị $lr(( C ))$ có tiệm cận ngang là đường thẳng $x = - 1$.],
    [Đường thẳng $y = x + 1$ là tiệm cận xiên của đồ thị $lr(( C ))$.],
    [Hàm số nghịch biến trên khoảng $lr(( - 4 ";" - 1 ))$ và $lr(( - 1 ";" 2 ))$.],
  ), writing-gap: 6mm, writing-lines: 7)

  q(4, [Biết hàm số $y = f lr(( x )) = frac(x + a, x + 1)$ ($a$ là số thực cho trước và $a ≠ 1$ ) có đồ thị như hình vẽ bên dưới.

    #align(center, symmetric)
  ], statements: (
    [Tâm đối xứng của đồ thị hàm số là $I lr(( - 1 ";" 1 ))$.],
    [$limits(max)_([ 0 ";" 3 ]) f lr(( x )) = frac(1, 3)$ đạt được khi $x = 3$.],
    [Số đường thẳng cắt đồ thị $f lr(( x ))$ tại những điểm tọa độ nguyên là 6.],
    [$f' lr(( x )) > 0 "," ∀ x ≠ - 1$ và hàm số không có điểm cực trị],
  ), writing-gap: 6mm, writing-lines: 7)
  finish-page()

  exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [Thí sinh trả lời từ câu 1 đến câu 6.])

  q(1, space: 2mm, [Lương tháng của một số nhân viên một văn phòng được ghi lại như sau (đơn vị: triệu đồng):

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr,), header: ([Lương tháng (triệu đồng)], [$[6 ";" 8)$], [$[8 ";" 10)$], [$[10 ";" 12)$], [$[12 ";" 14)$]), [Số nhân viên], [3], [6], [8], [7]))

Tìm khoảng tứ phân vị của mẫu số liệu ghép nhóm trên. Làm tròn đến hàng phần chục.], writing-lines: 9)

  q(2, space: 2mm, [Điều tra 42 học sinh của một lớp 12 về số giờ tự học ở nhà, người ta có bảng thống kê sau:

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr,), header: ([Số giờ tự học], [$[1 ";" 2)$], [$[2 ";" 3)$], [$[3 ";" 4)$], [$[4 ";" 5)$], [$[5 ";" 6)$]), [Số học sinh], [8], [10], [12], [9], [3]))

Tính phương sai của mẫu số liệu ghép nhóm trên. Làm tròn đến hàng phần trăm.], writing-lines: 9)
  finish-page()

  q(3, space: 2mm, [Trong không gian $O x y z$, cho hai điểm $A lr(( 3 ";" - 1 ";" 2 )) "," B lr(( 1 ";" 2 ";" 3 ))$. Tọa độ giao điểm $E lr(( a ";" b ";" c ))$ của đường thẳng $A B$ với mặt phẳng toạ độ $lr(( O x y ))$. Tính $2 a + b + c$], writing-lines: 9)

  q(4, space: 2mm, [Giả sử sự lây lan của một loại virus ở một địa phương có thể được mô hình hoá bằng hàm số $N lr(( t )) = - t ^(3) + 12 t ^(2)$, $0 ≤ t ≤ 12$, trong đó $N$ là số người bị nhiễm bệnh (đơn vị là trăm người) và $t$ là thời gian (tuần). Gọi $lr(( a ";" b ))$ là khoảng thời gian lâu nhất mà số người bị nhiễm bệnh tăng lên. Tính giá trị $P = 2 a ^(2) - b ^(2)$.], writing-lines: 9)
  finish-page()

  q(5, space: 2mm, [Trong không gian với hệ tọa độ $O x y z$ (đơn vị trên mỗi trục tọa độ là 1 m), một cabin cáp treo xuất phát từ điểm $A(10;3;0)$ và chuyển động đều theo đường cáp thẳng đến vị trí D cách A là 4050 m. Biết đường đi của cabin cùng phương với vectơ $arrow(u) (2;-2;1)$ và sau 3 phút kể từ khi xuất phát thì cabin đến vị trí B có hoành độ $x_B = 550$. Hỏi thời gian di chuyển của cabin trên quãng đường $A D$ là bao nhiêu phút?], writing-gap: 7mm, writing-lines: 8)

  q(6, space: 2mm, [Bác Minh có một khu đất hình thang vuông $A B C D$ với $A B = 100$ m, $D C = 60$ m và $A D = 40$ m. Bác ấy đã đào một cái ao để nuôi cá, ao được bao bởi cạnh $A B$ và một phần của đường cong $f(x)$, biết rằng $f(x)$ chứa các điểm $K$ sao cho tích khoảng cách từ $K$ đến $A D$ và $B C$ luôn bằng $600 sqrt(2)$ (m). Đồng thời Bác muốn làm một con đường đi từ điểm $M$ trên cạnh $A D$ ra một điểm $E$ trên mép ao cá, rồi lại từ điểm $E$ đó tới một điểm $F$ trên cạnh $D C$. Hỏi tổng chiều dài con đường đó ngắn nhất là bao nhiêu mét? (làm tròn đến hàng đơn vị).

    #align(center, image("figures/ao-ca.svg", width: 63mm))
  ], writing-gap: 7mm, writing-lines: 7)

}
