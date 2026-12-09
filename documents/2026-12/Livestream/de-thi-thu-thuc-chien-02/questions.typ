#import "/templates/thuc-chien.typ": question
#import "/templates/writing.typ": ruled-page-remainder
#import "/templates/exam.typ": exam-section, exam-table
#import "figures/graphs.typ": *

#let questions(variant) = {
  let workbook = variant == "de-cach"
  let q = question.with(variant, question-gap: 2mm, compact-choices: true)

  exam-section("I", [CÂU TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.])

  set par(leading: 0.72em) if variant == "de"
  q(1, [Trong không gian $O x y z ","$ cho vectơ $arrow(a) = lr(( 1 ";" 2 ";" 3 ))$; $arrow(b) = - arrow(i) + 3 arrow(j) "," ( arrow(i) "," arrow(j)$ lần lượt là vectơ đơn vị của các trục $O x "," O y ) .$ Tọa độ của vectơ $arrow(c) = 2 arrow(a) - 3 arrow(b)$ là], answers: (
    [$( - 1 ";" 13 ";" 3 )$.],
    [$( 5 ";" - 5 ";" 6 )$.],
    [$( 0 ";" 5 ";" 3 )$.],
    [$( 3 ";" 0 ";" - 1 )$.],
  ), writing-lines: 2)

  q(2, [Khi điều tra cân nặng của $115$ học sinh nam khối $12$ thì được cân nặng từ $52 "kg"$ đến $82 "kg"$. Nếu sử dụng mẫu số liệu ghép nhóm để biểu diễn cân nặng của $115$ học sinh thì khoảng biến thiên của mẫu số liệu trên là bao nhiêu?], answers: (
    [$1$.],
    [$52$.],
    [$82$.],
    [$30$.],
  ), writing-lines: 2)

  q(3, [Cho hàm số $y = f lr(( x ))$ có đồ thị như hình vẽ bên. Tìm giá trị cực đại $y _(C D)$ của hàm số.], figure: extrema(47mm), answers: (
    [$y _(C D) = 4$.],
    [$y _(C D) = 0$.],
    [$y _(C D) = sqrt(2)$.],
    [$y _(C D) = - sqrt(2)$.],
  ), writing-lines: 2)

  q(4, [Trong không gian với hệ tọa độ $O x y z$, cho hai điểm $P ( 2 ";" 0 ";" - 1 )$ , $Q ( 1 ";" - 1 ";" 3 )$. Tọa độ vec tơ $arrow(P Q)$ là], answers: (
    [$arrow(P Q) ( 2 ";" 0 ";" - 1 )$.],
    [$arrow(P Q) ( - 1 ";" - 1 ";" 4 )$.],
    [$arrow(P Q) ( 1 ";" - 1 ";" 3 )$.],
    [$arrow(P Q) ( 1 ";" 1 ";" - 4 )$.],
  ), writing-lines: 2)

  let q = question.with(variant, question-gap: 2mm)
  q(5, [Trong không gian $O x y z ","$ cho hai điểm $A ";" B$ với $A lr(( 1 ";" 2 ";" - 4 ))$ và $arrow(A B) = lr(( - 4 ";" 0 ";" 6 )) .$ Toạ độ của điểm $B$ là], answers: (
    [$lr(( - 1 ";" 6 ";" - 6 ))$.],
    [$lr(( 5 ";" 2 ";" - 10 ))$.],
    [$lr(( - 3 ";" 2 ";" 2 ))$.],
    [$lr(( 0 ";" 4 ";" - 5 ))$.],
  ), writing-lines: 2)

  q(6, [Cho hàm số $y = f ( x )$ có đồ thị như hình vẽ. Tâm đối xứng của đồ thị hàm số là điểm], figure: image("figures/tiem-can-dung-ngang.svg", width: 57mm, height: 34.2mm, fit: "contain"), answers: (
    [$P lr(( 1 ";" 1 ))$],
    [$M lr(( 1 ";" - 1 ))$],
    [$M lr(( - 1 ";" 1 ))$],
    [$Q lr(( - 1 ";" - 1 ))$],
  ), writing-lines: 2)

  set par(leading: 0.8em) if variant == "de"
  let q = question.with(variant)
  q(7, [Số đặc trưng nào không bị ảnh hưởng bởi giá trị của nhóm số liệu đầu tiên và nhóm số liệu cuối cùng?], answers: (
    [Khoảng biến thiên.],
    [Độ lệch chuẩn.],
    [Khoảng tứ phân vị.],
    [Phương sai.],
  ), writing-lines: 2)

  q(8, [Cho hình hộp $A B C D . A' B' C' D'$. Trong các khẳng định dưới đây, đâu là khẳng định đúng?], answers: (
    [$arrow(A B) + arrow(A A') + arrow(A D) = arrow(A C')$.],
    [$arrow(A B) + arrow(A A') + arrow(A D) = arrow(0)$.],
    [$arrow(A B) + arrow(A C) + arrow(A D) = arrow(A C')$.],
    [$arrow(A B) + arrow(A A') + arrow(A D) = arrow(A C)$.],
  ), writing-lines: 2)

  q(9, [Trong không gian $O x y z$, cho $arrow(O M) = 2 arrow(i) - 4 arrow(k) + arrow(j)$. Tọa độ của điểm $M$ là], answers: (
    [$(2; -4; -1)$.],
    [$(2; -4; 1)$.],
    [$(2; 4; 1)$.],
    [$(2; 1; -4)$.],
  ), writing-lines: 2)

  q(10, [Cho hàm số $y = f ( x )$ liên tục và có bảng biến thiên trên đoạn $lr([ - 1 ";" 3 ])$ như hình vẽ bên. Khẳng định nào sau đây đúng?], figure: scale(x: 86%, y: 86%, reflow: true, trend(85mm)), answers: (
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 3 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 2 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( 0 ))$.],
    [$limits(max)_(lr([ - 1 ";" 3 ])) f lr(( x )) = f lr(( - 1 ))$.],
  ), writing-lines: 2)

  q(11, [Cho hàm số $y = f lr(( x ))$ liên tục trên $lr([ - 1 ";" 4 ])$ có đồ thị như hình vẽ dưới đây. Gọi $M$ và $m$ lần lượt là giá trị lớn nhất và giá trị nhỏ nhất của hàm số trên $lr([ - 1 ";" 4 ])$. Giá trị của $M + 2 m$ bằng], figure: quartic(56mm), answers: (
    [$- 5$.],
    [$- 3$.],
    [$2$.],
    [$0$.],
  ), writing-lines: 2)

  q(12, [Cho hàm số $y = f lr(( x ))$ có đồ thị như hình vẽ bên dưới. Chọn mệnh đề đúng.
    #if workbook { align(center, image("figures/tiem-can-xien.svg", width: 68mm, height: 57.12mm, fit: "contain")) }
  ], figure: if not workbook { image("figures/tiem-can-xien.svg", width: 53mm, height: 44.52mm, fit: "contain") }, answers: (
    [Đồ thị hàm số $y = f lr(( x ))$ có đường tiệm cận xiên là đường thẳng $y = x + 1$.],
    [Đồ thị hàm số $y = f lr(( x ))$ có đường tiệm cận đứng là $x = 1$.],
    [Đồ thị hàm số $y = f lr(( x ))$ có đường tiệm ngang là $y = 0$.],
    [Đồ thị hàm số $y = f lr(( x ))$ không có đường tiệm cận.],
  ), writing-lines: 2)

  if workbook { pagebreak(weak: true) }
  let true-false-question(number, ..args) = {
    q(number, ..args)
    if workbook {
      ruled-page-remainder(gap: 8mm)
      pagebreak(weak: true)
    }
  }
  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG – SAI], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.])

  true-false-question(1, [Trong không gian Oxyz, cho hình lập phương $A B C D . A ' B ' C ' D '$ có cạnh bằng 1, đỉnh A trùng với gốc O, các vectơ $arrow(A B) "," arrow(A D) "," arrow(A A ')$ theo thứ tự cùng hướng với $arrow(i) "," arrow(j) "," arrow(k)$.], statements: (
    [$B lr(( 1 ";" 0 ";" 0 ))$.],
    [$arrow(A C ') = arrow(i) + arrow(j) .$],
    [Gọi M là trung điểm của $B ' C '$, khi đó $M lr(( frac(1, 2) ";" frac(1, 2) ";" 1 ))$.],
    [Gọi G là trọng tâm của tam giác $C B ' D '$, khi đó diện tích tam giác $G A C$ là $frac(sqrt(6), 3)$.],
  ), writing-lines: 6)

  true-false-question(2, [Thời gian (phút) truy cập Internet mỗi buổi tối của một số học sinh được cho ở bảng sau

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), header: ([Thời gian(phút)], [$lr([ "9,5" ";" "12,5" ))$], [$lr([ "12,5" ";" "15,5" ))$], [$lr([ "15,5" ";" "18,5" ))$], [$lr([ "18,5" ";" "21,5" ))$], [$lr([ "21,5" ";" "24,5" ))$]), [Số học sinh], [$4$], [$12$], [$14$], [$23$], [$3$]))

Trong các khẳng định sau, khẳng định nào đúng, khẳng định nào sai?], statements: (
    [Khoảng biến thiên của mẫu số liệu là $15$.],
    [Nhóm chứa tứ phân vị thứ ba là $lr([ "15,5" ";" "18,5" ))$.],
    [Tứ phân vị thứ nhất là $Q _(1) = 15$.],
    [Khoảng tứ phân vị của mẫu số liệu ghép nhóm bé hơn $6$.],
  ), writing-lines: 6)

  true-false-question(3, [Một kho chứa hàng có dạng hình lăng trụ đứng $O A F P E C B G Q H$ với $O A F E$ là hình chữ nhật với $E F P$ là tam giác cân tại $P .$ Biết $O A = 4 m ";" A B = 6 m ";" H C = 5 ";"$ độ dốc của mái nhà, tức là số đo góc nhị diện $lr([ Q "," F G "," H ])$ bằng $45 ° .$ Người ta mô hình hóa nhà kho bằng cách chọn hệ trục tọa độ tương ứng như hình vẽ dưới đây (đơn vị trên mỗi trục là $1 m$).], figure: image("figures/kho-hang.svg", width: 58mm), statements-beside: if workbook { 2 } else { 0 }, statements: (
    [Tọa độ của $arrow(P Q)$ là $lr(( 0 ";" 6 ";" 0 )) .$],
    [Tọa độ của điểm $G$ là $lr(( 6 ";" 4 ";" 5 )) .$],
    [Chiều cao kho hàng tức là khoảng cách từ nóc nhà (điểm cao nhất của nóc nhà) và sàn nhà bằng $7 m .$],
    [Người ta muốn lắp camera quan sát trong nhà kho tại vị trí trung điểm của $G Q$ và đầu thu dữ liệu đặt tại vị trí $O .$ Người ta thiết kế đường dây cáp nối từ $O$ đến $E$ rồi từ $E$ đến $H .$ Độ dài đoạn cáp nối tối thiểu bằng $11 + sqrt(10)$ m.],
  ), writing-lines: 6)

  true-false-question(4, [Ông An cần xây dựng một bể chứa nước có dạng hình hộp chữ nhật không có nắp đậy để phục vụ cho việc tưới cây trong vườn. Do các điều kiện về diện tích vườn, ông An cần bể có thể tích là $24 m ^(3)$, đáy bể có chiều dài gấp hai lần chiều rộng và chiều rộng không quá $4 m$, biết rằng chi phí vật liệu xây dựng mỗi mét vuông diện tích bề mặt là $"600.000"$ (đồng). Gọi $x ( m )$ là chiều rộng của bể, ta có $0 < x ≤ 4$. Khi đó], statements: (
    [Chiều cao của bể là $frac(12, x ^(2)) ( m )$.],
    [Tổng diện tích các mặt cần xây là: $2 x ^(2) + frac(36, x)$.],
    [Để tổng chi phí vật liệu xây dựng là thấp nhất thì chiều cao của bể nước là $h = frac(2 root(3, 18), 3)$.],
    [Ông An dự tính với ngân sách $"24,5"$ triệu đồng đủ để ông có thể xây dựng bể chứa nước như mong muốn.],
  ), writing-lines: 8)

  exam-section("III", [CÂU TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [Học sinh trả lời trên phiếu trắc nghiệm từ câu 1 đến câu 6.])

  q(1, [Cho hàm số $y = f ( x )$ có đạo hàm $f ' ( x ) = ( x - 1 ) ( x ^(2) - 4 ) lr(( 2 - 3 sqrt(x) + x ^(2) ))$. Hàm số đã cho có bao nhiêu điểm điểm cực đại?], writing-lines: 8)

  if workbook { v(5.5mm, weak: true) }
  q(2, [Một căn phòng hình hộp chữ nhật đặt trong hệ trục tọa độ $O x y z$ (như hình vẽ). $A B = 5 m ";" B C = 6 m ";" A A ' = 4 m$. Người ta treo một cái đèn bóng tròn tại vị trí điểm $A '$; có một giỏ hoa treo tại vị trí $M$ cách trần nhà $2 m$, cách mặt phẳng $( A D D ' A ' )$ là $2 m$, cách mặt phẳng $( A B B ' A ' )$ là $1 m$. Khi bật đèn sáng thì ảnh của giỏ hoa lên mặt đất tại vị trí $K$. Tọa độ $K ( a ";" b ";" c )$, tính $a + b + c$.], figure: image("figures/can-phong.svg", width: 52mm), writing-lines: 12)

  q(3, [Cho tứ diện đều $A B C D$ có cạnh bằng $12$. Biết độ dài của $arrow(A B) + arrow(A C) + arrow(A D)$ bằng $a sqrt(6)$, khi đó giá trị của $a$ là?], writing-lines: 7)

  if workbook { v(5.5mm, weak: true) }
  q(4, [Hai chiếc flycam $E$ và $F$ ở hai vị trí có tọa độ $E lr(( 0 ";" 10 ";" 20 ))$ và $F lr(( 0 ";" 19 ";" 25 ))$ trong hệ trục tọa độ như hình vẽ. Người ta phải đặt vị trí ghế ngồi để điều kiển flycam ở điểm $M lr(( a ";" b ";" c ))$ trên trục $O y$ để tổng khoảng cách từ ghế ngồi đến hai flycam là nhỏ nhất. Khi đó tổng $a + b + c$ bằng?

#align(center, image("figures/truc-toa-do.svg", width: if variant == "de" { 72mm } else { 62mm }))
], writing-lines: 13)

  q(5, [Một phần đường chạy của tàu lượn siêu tốc khi gắn hệ trục tọa độ $O x y$ được mô phỏng như hình vẽ dưới đây. Biết đường chạy của nó có dạng đồ thị hàm số bậc ba $f lr(( x )) = a x ^(3) + b x ^(2) + c x + d$ với $0 ≤ x ≤ 80$, tàu lượn xuất phát từ điểm $A$ đồng thời đi qua các điểm $B$, $C$, $D$. Đơn vị trên mỗi trục là mét. Gọi $h$ là độ cao lớn nhất mà tàu lượn siêu tốc đạt được so với mặt đất (xem trục $O x$ là mặt đất).], figure: image("figures/tau-luon.svg", width: 57mm),
    continuation: [Vận tốc của tàu lượn phụ thuộc vào vị trí của nó và cho bởi công thức: $v lr(( x )) = sqrt(2 g . lr(( h - h lr(( x )) )))$ #box[(m/s)] với $g = "9,8" m / s ^(2)$. Tính vận tốc cực đại của tàu lượn khi nó xuống dốc (làm tròn kết quả đến hàng phần mười).], writing-lines: 8)

  if workbook { v(5.5mm, weak: true) }
  q(6, [Giả sử doanh số bán hàng (đơn vị triệu đồng) của một sản phẩm mới trong vòng một số năm nhất định tuân theo quy luật logistic được mô hình hóa bằng hàm số $f lr(( t )) = 1000 lr(( t ^(2) + m e ^(- t) ))$ với $t ≥ 0$ là thời gian tính bằng năm kể từ khi phát hành sản phẩm mới, $m$ là tham số. Khi đó đạo hàm $f' lr(( t ))$ sẽ biểu thị tốc độ bán hàng. Tính tổng các giá trị nguyên âm của $m$ biết rằng tốc độ bán hàng luôn tăng trong khoảng thời gian 10 năm đầu phát hành sản phẩm.], writing-lines: 6)
}
