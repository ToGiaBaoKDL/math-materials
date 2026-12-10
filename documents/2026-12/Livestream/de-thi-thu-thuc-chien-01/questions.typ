#import "figures/graphs.typ": variations, cubic, rational
#import "/templates/exam.typ": exam-question, exam-section, exam-table

#import "/templates/writing.typ": writing-space
#import "/templates/thuc-chien.typ": solution-top-gap

#let questions(variant) = {

  let prompt = exam-question.with( question-tag: [\[DXT\]], question-label-color: black, answer-gap: 2mm, statement-gap: if variant == "de-cach" { 3mm } else { 2mm }, question-gap: if variant == "de-cach" { 0pt } else { 3mm })

  let q(number, body, writing-lines: 2, ..args) = {
    if variant == "de-cach" {
      block(width: 100%, breakable: false, above: 2mm)[
        #block(width: 100%, prompt(number, body, ..args))
        #writing-space(writing-lines, gap: 8mm, first-gap: 5mm, heading-gap: 1.5mm, above: solution-top-gap)
      ]
    } else {
      prompt(number, body, ..args)
    }
  }

  exam-section("I", [CÂU TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án])

  q(1, [
Cho hàm số $f lr(( x ))$ có bảng biến thiên như sau:

#if variant == "de" { align(center, variations(108mm)) }

Hàm số đã cho đồng biến trên khoảng nào dưới đây?
 ], figure: if variant == "de-cach" { variations(76mm) }, answers: ([$lr(( - 3 ";" 0 ))$.], [$lr(( - 3 ";" 3 ))$.], [$lr(( 0 ";" 3 ))$.], [$lr(( - ∞ ";" - 3 ))$.]), writing-lines: 2)

  q(2, [
Cho hàm số $y = f lr(( x ))$ xác định, liên tục trên $lr([ - 1 "," frac(5, 2) ])$ và có đồ thị như hình vẽ.



Giá trị lớn nhất $M$ và giá trị nhỏ nhất $m$ của hàm số $f lr(( x ))$ trên $lr([ - 1 "," frac(5, 2) ])$ là
], figure: image("figures/do-thi-gia-tri.svg", width: if variant == "de-cach" { 32mm } else { 40mm }), answers: ([$M = 4 "," m = 1$.], [$M = 4 "," m = - 1$.], [$M = frac(7, 2) "," m = - 1$.], [$M = frac(7, 2) "," m = 1$.]), writing-lines: 2)

  q(3, [
Hình vẽ bên là đồ thị của hàm số $y = frac(a x + b, c x + d)$.



Đường tiệm cận đứng của đồ thị hàm số có phương trình là
], figure: image("figures/tiem-can-dung.svg", width: if variant == "de-cach" { 34mm } else { 44mm }), answers: ([$x = 1$.], [$x = 2$.], [$y = 1$.], [$y = 2$]), writing-lines: 2)

  q(4, [
Đồ thị của hàm số nào dưới đây có dạng như đường cong trong hình bên?


], figure: cubic(if variant == "de-cach" { 37mm } else { 44mm }), answers: ([$y = x ^(3) - 3 x$.], [$y = - x ^(3) + 3 x$.], [$y = x ^(3) - 3 x ^(2) + 1$.], [$y = - x ^(3) + 3 x ^(2)$.]), writing-lines: 3)

  q(5, [
Cho hình chóp $S . A B C$. Mệnh đề nào sau đây đúng?
], answers: ([$arrow(S A) - arrow(A B) = arrow(S B)$.], [$arrow(S A) - arrow(S B) = arrow(A B)$.], [$arrow(S A) - arrow(S B) = arrow(B A)$.], [$arrow(S A) - arrow(S B) = arrow(S C)$.]), writing-lines: 3)

  q(6, [
Trong không gian $O x y z$, tọa độ hình chiếu của $M lr(( - 2 ";" 1 ";" 4 ))$ lên $lr(( O y z ))$ là
], answers: ([$lr(( - 2 ";" 0 ";" 0 ))$.], [$lr(( 0 ";" 1 ";" 0 ))$.], [$lr(( 0 ";" 0 ";" 4 ))$.], [$lr(( 0 ";" 1 ";" 4 ))$.]), writing-lines: 3)

  q(7, [
Bảng sau thống kê khối lượng một số quả măng cụt được lựa chọn ngẫu nhiên trong một thùng hàng.

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), header: ([Khối lượng (gam)], [$lr([ 80 ";" 82 ))$], [$lr([ 82 ";" 84 ))$], [$lr([ 84 ";" 86 ))$], [$lr([ 86 ";" 88 ))$], [$lr([ 88 ";" 90 ))$]), [Số quả], [$17$], [$20$], [$25$], [$16$], [$12$]))

Khoảng biến thiên của mẫu số liệu ghép nhóm trên là:
], answers: ([$10$ gam.], [$12$ gam.], [$2$ gam.], [$20$ gam.]), writing-lines: 3)

  q(8, [
Giá đóng cửa của một cổ phiếu là giá của cổ phiếu đó cuối một phiên giao dịch. Bảng sau thống kê giá đóng cửa (đơn vị: nghìn đồng) của hai mã cổ phiếu $A$ trong 50 ngày giao dịch liên tiếp.

#align(center, exam-table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), header: ([Giá đóng cửa], [$lr([ 120 ";" 122 ))$], [$lr([ 122 ";" 124 ))$], [$lr([ 124 ";" 126 ))$], [$lr([ 126 ";" 128 ))$], [$lr([ 128 ";" 130 ))$]), [Số ngày giao dịch của cổ phiếu $A$], [8], [9], [12], [10], [11]))

Số trung bình của mẫu số liệu ghép nhóm là
], answers: ([50.], [12528.], [125,28.], [10.]), writing-lines: 3)

  q(9, [
Tìm điểm cực tiểu của đồ thị hàm số $y = frac(1, 3) x ^(3) - 2 x ^(2) + 3 x + 1$.
], answers: ([$x = 1$.], [$lr(( 3 ";" 1 ))$.], [$x = 3$.], [$lr(( 1 ";" frac(7, 3) ))$.]), writing-lines: 4)

  q(10, [
Cho hàm số $y = frac(a x + b, x + 1)$ có đồ thị như hình vẽ bên.



Tìm khẳng định đúng trong các khẳng định sau.
], figure: rational(if variant == "de-cach" { 46mm } else { 56mm }), answers: ([$b < 0 < a$.], [$0 < a < b$.], [$a < b < 0$.], [$0 < b < a$.]), writing-lines: 3)

  q(11, [
Tiệm cận xiên của đồ thị hàm số $y = frac(x ^(2) - 16, x + 5)$ là:
], answers: ([$y = 2 x + 5$.], [$y = x + 5$.], [$y = x - 5$.], [$y = 2 x - 5$.]), writing-lines: 2)

  q(12, [
Trong không gian với hệ tọa độ $O x y z$, cho hai điểm $A lr(( 1 ";" 1 ";" 0 ))$ ; $B lr(( 2 ";" - 1 ";" 3 ))$. Tìm tọa độ điểm $C$ trên trục $O y$ để tam giác $A B C$ vuông tại $A .$
], answers: ([$lr(( 0 ";" 0 ";" frac(1, 2) ))$.], [$lr(( 0 ";" 2 ";" 0 ))$.], [$lr(( frac(1, 2) ";" 0 ";" 0 ))$.], [$lr(( 0 ";" frac(1, 2) ";" 0 ))$.]), writing-lines: 3)

  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG – SAI], instruction: [Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng (Đ) hoặc sai (S).])

  q(1, [
Cho hàm số $y = f lr(( x )) = frac(- x ^(2) + 2 x - 1, x + 2) lr(( C ))$.
], statements: ([Hàm số đồng biến trên khoảng $lr(( - 5 ";" 1 ))$.], [Đồ thị hàm số có điểm cực tiểu là $lr(( - 5 ";" 12 ))$.], [Đồ thị hàm số có 1 đường tiệm cận xiên có dạng $y = a x + b$ trong đó $a > b .$], [Gọi $M$ là điểm bất kì thuộc đồ thị $lr(( C ))$. Tích khoảng cách từ điểm $M$ đến hai tiệm cận của đồ thị $lr(( C ))$ bằng $frac(9 sqrt(2), 2) .$]), writing-lines: 13)

  q(2, [
Tại một cơ sở sản xuất nước tinh khiết, nhân viên phụ trách sản xuất cho biết, nếu mỗi ngày cơ sở này sản xuất $x lr(( m ^(3) ))$ nước tinh khiết thì phải chi phí các khoản sau: 5 triệu đồng chi phí cố định; $"0,15"$ triệu đồng cho mỗi mét khối sản phẩm; $"0,0005" x ^(2)$ chi phí bảo dưỡng máy móc. Biết công suất tối đa mỗi ngày của cơ sở này là $200 m ^(3)$. Gọi $C lr(( x ))$ là chi phí sản suất $x lr(( m ^(3) ))$ sản phẩm mỗi ngày và $overline(C) lr(( x ))$ là chi phí trung bình mỗi mét khối sản phẩm. Khi đó:
], statements: ([$C lr(( x )) = "0,0005" x ^(2) + "0,15" x + 5$.], [Chi phí sản suất $100 m ^(3)$ nước tinh khiết là 20 triệu đồng.], [$overline(C) lr(( x )) = "0,0005" x + "0,15" + frac(5, x)$.], [Chi phí trung bình giảm xuống khi sản lượng nước tính khiết trong ngày không vượt quá 100 $"m" ^(3)$.]), writing-lines: 22)

  q(3, [
Trong một căn phòng dạng hình hộp chữ nhật với chiều dài $10$ $m$ và cao $4 m$, giả sử người ta muốn treo 3 cái đèn chao $A "," B "," C$ thẳng hàng tại 3 điểm treo $M "," N "," P$ trên thanh đỡ $d$ song song và cách bức tường phía sau 2 $m$ (bức tường có 2 cửa đi trong hình). Chọn hệ trục tọa độ như hình vẽ sau (đơn vị: mét). Biết độ dài dây điện treo của đèn chao $A "," C$ lần lượt là $M A = "0,7" m$ và $P C = "0,5" m$. Khoảng cách giữa các điểm treo là: $M N = "1,5" m$; $N P = 1 m$ và điểm treo $M$ cách tường có cửa sổ $lr(( O x z ))$ 4 $m$.

#align(center, image("figures/phong-den.png", width: if variant == "de-cach" { 92mm } else { 106mm }))
], statements: ([Hoành độ của điểm $A$ bằng $2$.], [Tọa độ của đèn chao $A$ là $lr(( 2 ";" 4 ";" frac(33, 10) ))$.], [Tọa độ đèn chao $C$ là $lr(( 2 ";" frac(13, 2) ";" frac(7, 2) ))$.], [Tổng khoảng cách giữa 3 đèn chao đến gốc tọa độ $O$ là $19 m$ (làm tròn đến hàng đơn vị).]), writing-lines: 13)

  q(4, [
Thống kê tổng số giờ nắng trong tháng 6 tại một trạm quan trắc đặt ở một tỉnh trong các năm từ 2004 đến 2023 được thống kê trong bảng số liệu ghép nhóm như sau:

#align(center, exam-table(
  columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr, 1fr),
  header: ([Số giờ có nắng], $[90;100)$, $[100;110)$, $[110;120)$, $[120;130)$, $[130;140)$, $[140;150)$),
  [Số năm], [2], [3], [4], [6], [3], [2],
))
], statements: ([Giá trị đại diện của nhóm $lr([ 110 ";" 120 ))$ là 115.], [Số trung bình của mẫu số liệu ghép nhóm là 120.], [Độ lệch chuẩn của mẫu số liệu ghép nhóm là $"14,31"$.], [Tứ phân vị thứ ba của mẫu số liệu ghép nhóm là $131$. (Kết quả các phép tính làm tròn đến hàng phần trăm.)]), writing-lines: 10)

  exam-section("III", [CÂU TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [Thí sinh trả lời từ câu 1 đến câu 6.])

  q(1, [
Một công ty du lịch tổ chức tua du lịch với giá mỗi tua là 5 triệu đồng một khách cho 30 khách. Từ khách thứ 31, cứ thêm một khách, giá của tua lại được giảm $a$ nghìn ($a$ là số nguyên dương). Số khách thêm của tua không quá 15 người. Biết rằng nếu nhận thêm từ 1 đến 8 khách thì doanh thu tăng dần theo số khách nhận thêm. Tìm giá trị lớn nhất của $a$.
], writing-lines: 7)

  q(2, [
Có ba lực cùng tác động vào một vật. Hai trong ba lực này hợp với nhau một góc $100 ^(∘)$ và có độ lớn lần lượt là $25$ N và $12$ N. Lực thứ ba vuông góc với mặt phẳng tạo bởi hai lực đã cho và có độ lớn $4$ N. Tính độ lớn của hợp lực của ba lực trên (làm tròn đến hàng phần chục).
], writing-lines: 6)

  q(3, [
Một công ty xây dựng muốn làm một đường ống dẫn từ một điểm A trên bờ đến một điểm B trên một hòn đảo (như hình vẽ).

#align(center, image("figures/duong-ong.svg", width: if variant == "de-cach" { 72mm } else { 77mm }))

Hòn đảo cách bờ biển 6km. Giá để xây đường ống trên bờ là 50.000USD mỗi km, và 130.000USD mỗi km để xây dưới nước. B’ là điểm trên bờ biển sao cho BB’ vuông góc với bờ biển. Khoảng cách từ A đến B’ là 9km. Vị trí C trên đoạn AB’ sao cho khi nối ống theo ACB thì số tiền ít nhất. Khi đó C cách A một đoạn bằng bao nhiêu?
], writing-lines: 12)

  q(4, [
Một doanh nghiệp vận tải muốn đóng các thùng gỗ để chứa hàng hóa trong quá trình vận chuyển. Mỗi thùng được thiết kế theo dạng hình hộp chữ nhật không có nắp đậy có thể tích $1 lr(( m ^(3) ))$. Để đảm bảo phù hợp với thiết bị xếp dỡ, thùng được thiết kế sao cho chiều dài của đáy gấp $"1,5"$ lần chiều rộng. Biết chi phí vật liệu làm mặt đáy là $240 000$ đồng/m², chi phí vật liệu làm mặt bên là $180 000$ đồng/m² (bỏ qua các chi phí khác như công lắp ráp, vận chuyển, hao hụt vật liệu, …). Hỏi với $200$ triệu đồng, doanh nghiệp có thể sản xuất tối đa bao nhiêu thùng gỗ?


], figure: image("figures/thung-go.jpeg", width: if variant == "de-cach" { 50mm } else { 65mm }), writing-lines: 11)

  q(5, [
Trong không gian với hệ toạ độ $O x y z$, cho hình hộp $A B C D . A' B' C' D'$ có $A lr(( 0 ";" 0 ";" 0 ))$, $B lr(( 3 ";" 0 ";" 0 ))$, $D lr(( 0 ";" 3 ";" 0 ))$, $D' lr(( 0 ";" 3 ";" - 3 ))$. Toạ độ trọng tâm tam giác $A' B' C$ là điểm $G lr(( a ";" b ";" c ))$. Tính tổng $a - b + c$.


], figure: image("figures/hinh-hop.svg", width: if variant == "de-cach" { 40mm } else { 49mm }), writing-lines: 8)

  q(6, [
Một chiếc đèn trang trí (gồm các bóng đèn gắn vào một giá hình tròn) như hình bên dưới. Đèn được treo song song với mặt phẳng nằm ngang bởi ba sợi dây không dãn xuất phát từ điểm $O$ trên trần nhà và lần lượt buộc vào ba điểm $A "," B "," C$ trên giá sao cho tam giác $A B C$ đều. Độ dài của ba đoạn dây $O A "," O B "," O C$ đều bằng $L$, trọng lượng của chiếc đèn là $27 N$, bán kính của giá hình tròn là $"0,5" m$.



Biết rằng mỗi sợi dây đó được thiết kế để chịu được lực căng tối đa là $12 N$. Hỏi chiều dài tối thiểu của mỗi sợi dây là bao nhiêu mét? (kết quả làm tròn đến hàng phần trăm).
], figure: image("figures/den-trang-tri-ro.png", width: if variant == "de-cach" { 50mm } else { 64mm }), writing-lines: 9)

}
