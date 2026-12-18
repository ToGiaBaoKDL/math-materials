#import "/templates/exam-lesson.typ": exam-section, exam-table
#import "/templates/exam.typ": exam-question
#import "/templates/theme.typ": palette
#import "../figures/diagrams.typ": cubic, rational, classroom, tide, frame, drone

#let data-table(header, label, counts) = align(center, exam-table(
  columns: (auto,) * header.len(), header: header,
  strong(label), ..counts.map(n => str(n)),
))

#let questions(keys) = {
  let item(part, number, body, figure: none, ..args) = {
    let key = keys.at(part).at(number - 1)
    let answer = if part == "II" {
      key.clusters().enumerate().map(((i, value)) => [#("abcd".at(i))) #if value == "Đ" [Đúng] else [Sai]]).join(h(5mm))
    } else { key }
    let tight = (part == "I" and number <= 4) or (part == "III" and number >= 4)
    let gap = if part == "III" and number <= 3 { 8mm } else if tight { 4mm } else { 6mm }
    let prompt = [
      #set par(justify: false) if figure != none
      #show table.cell: set par(justify: false)
      #show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds")
      #show table.cell: it => if part == "II" and number == 1 and it.y != 0 {
        block(inset: (y: 3mm), it)
      } else { it }
      #exam-question(number, body, ..args, statements-table: true, question-gap: 0pt)
      #block(above: if tight { 3mm } else { 4mm }, below: 0pt,
        text(weight: "bold", fill: palette.heading)[Đáp án: #answer])
    ]
    block(width: 100%, breakable: false, above: gap, below: 0pt, if figure == none {
      prompt
    } else {
      grid(columns: (1fr, auto), gutter: 5mm, align: horizon, prompt, figure)
    })
  }
  let mc = item.with("I")
  let tf = item.with("II")
  let short = item.with("III")

  exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [
    Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án. _Mỗi câu trả lời đúng thí sinh được 0,25 điểm._
  ])
  mc(1, [Cho hàm số $y=f(x)$ có đồ thị là đường cong như hình bên. Giá trị cực tiểu của hàm số đã cho bằng],
    answers: ([$4$.], [$0$.], [$-1$.], [$1$.]), columns: 2, figure: cubic)
  mc(2, [Giá trị nhỏ nhất của hàm số $y=x^4-2x^2+3$ trên đoạn $[0;2]$ bằng],
    answers: ([$3$], [$11$], [$2$], [$0$]))
  mc(3, [Tiệm cận ngang của đồ thị hàm số $y=(4x-1)/(2x+6)$ là đường thẳng có phương trình],
    answers: ([$y=2$], [$y=4$], [$x=-3$], [$x=1/4$]))
  mc(4, [Đường cong trong hình bên là đồ thị của hàm số nào dưới~đây?],
    answers: ([$y=(x^2+x+1)/(x+1)$.], [$y=(x^2-x-1)/(x-1)$.],
      [$y=(-x^2+x-1)/(x-1)$.], [$y=(x^2-x+1)/(x-1)$.]),
    columns: 2, figure: rational)
  mc(5, [Cho hình chóp $S.A B C D$ có đáy $A B C D$ là hình chữ nhật. Vectơ nào dưới đây ngược hướng với vectơ $arrow(A B)$?],
    answers: ([$arrow(D C)$], [$arrow(C D)$], [$arrow(A D)$], [$arrow(B C)$]))
  mc(6, [Cho hình lăng trụ tam giác $A B C.A' B' C'$. Vectơ $arrow(A B)+arrow(B' C')$ bằng],
    answers: ([$arrow(A C)$], [$arrow(A C')$], [$arrow(A' C)$], [$arrow(C A)$]))
  mc(7, [Cho hình lập phương $A B C D.A' B' C' D'$ có cạnh bằng $2$. Tích vô hướng $arrow(A B') dot arrow(A D')$ bằng],
    answers: ([$8$], [$4 sqrt(2)$], [$4$], [$0$]))
  mc(8, [Trong không gian $O x y z$, hình chiếu vuông góc của điểm $M(3;-1;2)$ trên mặt phẳng $(O x z)$ là điểm có tọa độ],
    answers: ([$(0;-1;2)$], [$(3;-1;0)$], [$(0;-1;0)$], [$(3;0;2)$]))
  mc(9, [Trong không gian $O x y z$, cho hai điểm $A(1;2;-3)$ và $B(3;-2;1)$. Trung điểm của đoạn thẳng $A B$ có tọa độ là],
    answers: ([$(2;0;-1)$], [$(4;0;-2)$], [$(1;-2;2)$], [$(-1;2;-2)$]))
  mc(10, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)=(3;-1;2)$ và $arrow(b)=(1;2;-4)$. Tích vô hướng $arrow(a) dot arrow(b)$~bằng],
    answers: ([$7$], [$(3;-2;-8)$], [$-7$], [$-9$]))
  mc(11, [
    Thời gian ngủ mỗi đêm của 40 học sinh lớp 12 được thống kê trong bảng sau:
    #data-table(([Thời gian (giờ)], $[4;5)$, $[5;6)$, $[6;7)$, $[7;8)$, $[8;9)$),
      [Số học sinh], (3, 8, 15, 10, 4))
    Khoảng biến thiên của mẫu số liệu ghép nhóm trên bằng
  ], answers: ([$9$], [$5$], [$15$], [$4$]))
  pagebreak(weak: true)
  mc(12, [Cho mẫu số liệu ghép nhóm gồm $k$ nhóm, nhóm thứ $i$ có giá trị đại diện $x_i$ và tần số $m_i$ $(i=1,2,...,k)$; cỡ mẫu $n=m_1+...+m_k$ và số trung bình là $overline(x)$. Phương sai của mẫu số liệu được tính theo công thức nào dưới đây?],
    columns: 1, answer-gap: 8mm, answers: (
      [$s^2=1/n lr([m_1 (x_1-overline(x))+...+m_k (x_k-overline(x))])$.],
      [$s^2=1/n (m_1 x_1^2+...+m_k x_k^2)-overline(x)$.],
      [$s^2=1/n (m_1 x_1^2+...+m_k x_k^2)+overline(x)^2$.],
      [$s^2=1/n lr([m_1 (x_1-overline(x))^2+...+m_k (x_k-overline(x))^2])$.],
    ))

  exam-section("II", [TRẮC NGHIỆM ĐÚNG SAI], instruction: [
    Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý *a)*, *b)*, *c)*, *d)* ở mỗi câu, thí sinh chọn đúng hoặc sai. _Mỗi ý đúng được 0,25 điểm._
  ])
  tf(1, [Cho hàm số $y=f(x)=(x^2-x-1)/(x-2)$.], statements: (
    [Hàm số đã cho nghịch biến trên khoảng $(3;+infinity)$.],
    [Hàm số đã cho đạt cực đại tại $x=3$.],
    [Giá trị nhỏ nhất của hàm số đã cho trên đoạn $lr([5/2;4])$ bằng $5$.],
    [Hai đường tiệm cận của đồ thị hàm số đã cho cùng với trục hoành tạo thành một tam giác có diện tích bằng $9/2$.],
  ))
  pagebreak(weak: true)
  tf(2, [
    Một phòng học có dạng hình hộp chữ nhật $A B C D.A' B' C' D'$ với chiều dài $A B=8$~m, chiều rộng $A D=6$~m và chiều cao $A A'="3,6"$~m. Chọn hệ trục tọa độ $O x y z$ như hình bên: gốc $O$ trùng với $A$, các điểm $B,D,A'$ lần lượt thuộc các tia $O x,O y,O z$ (đơn vị trên mỗi trục là mét). Một bóng đèn được treo bằng một sợi dây thẳng đứng dài $"0,6"$~m, đầu trên của dây gắn tại tâm $H$ của hình chữ nhật $A' B' C' D'$ (trần nhà). Coi bóng đèn là điểm $I$ ở đầu dưới của sợi dây.
    #align(center, scale(140%, reflow: true, classroom))
  ],
    statements: (
      [Điểm $C'$ có tọa độ là $(8;6;"3,6")$.],
      [Điểm $C$ có tọa độ là $(6;8;0)$.],
      [Bóng đèn ở vị trí điểm có tọa độ $(4;3;3)$.],
      [Khoảng cách từ bóng đèn đến điểm $B$ lớn hơn 6 m.],
    ))
  tf(3, [Trong không gian $O x y z$, cho ba điểm $A(2;1;-1)$, $B(0;3;2)$ và $C(4;-1;5)$.], statements: (
    [$arrow(A B)=(-2;2;3)$.],
    [Trung điểm của đoạn thẳng $B C$ có tọa độ là $(2;1;3)$.],
    [Nếu $A B C D$ là hình bình hành thì điểm $D$ có tọa độ là $(6;-3;2)$.],
    [Khi điểm $M$ thay đổi trên mặt phẳng $(O x y)$, giá trị nhỏ nhất của $M A^2+M B^2+M C^2$ bằng $34$.],
  ))
  pagebreak(weak: true)
  tf(4, [
    Lượng điện tiêu thụ trong một tháng của 40 hộ gia đình tại một khu dân cư được thống kê trong bảng sau:
    #data-table(([Lượng điện (kWh)], $[100;150)$, $[150;200)$, $[200;250)$, $[250;300)$, $[300;350)$),
      [Số hộ], (4, 10, 14, 8, 4))
  ], statements: (
    [Khoảng biến thiên của mẫu số liệu ghép nhóm trên bằng 250 kWh.],
    [Khoảng tứ phân vị của mẫu số liệu ghép nhóm trên bằng 82,5 kWh.],
    [Phương sai của mẫu số liệu ghép nhóm trên bằng 3118,75.],
    [Sau khi lắp hệ thống điện mặt trời áp mái, lượng điện lấy từ lưới điện của mỗi hộ đều giảm 20% so với trước (đầu mút các nhóm cũng giảm 20% tương ứng, tần số giữ nguyên). Khi đó phương sai của mẫu số liệu ghép nhóm mới giảm 20% so với phương sai của mẫu số liệu ban đầu.],
  ))

  exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [
    Thí sinh trả lời từ câu 1 đến câu 6. _Mỗi câu đúng được 0,5 điểm._
  ])
  short(1, [Trong không gian $O x y z$, cho ba điểm $A(1;-2;3)$, $B(4;2;3)$ và $C(1;2;6)$. Tính chu vi của tam giác $A B C$ (kết quả làm tròn đến hàng phần mười).])
  short(2, [
    Khối lượng của 40 con cá song (cá mú) nuôi lồng bè trên vịnh Bái Tử Long khi thu hoạch được thống kê trong bảng sau:
    #data-table(([Khối lượng (kg)], $["1,0";"1,5")$, $["1,5";"2,0")$, $["2,0";"2,5")$, $["2,5";"3,0")$, $["3,0";"3,5")$),
      [Số con], (5, 9, 14, 8, 4))
    Tính độ lệch chuẩn của mẫu số liệu ghép nhóm trên (kết quả làm tròn đến hàng phần trăm).
  ])
  short(3, [Cho hàm số $y=x^3-3x^2+4$ có đồ thị $(C)$. Gọi $A,B$ là hai điểm cực trị của $(C)$. Tính độ dài đoạn thẳng $A B$ (kết quả làm tròn đến hàng phần trăm).])
  pagebreak(weak: true)
  set par(leading: 0.62em, spacing: 1.8mm)
  short(4, [
    Tại một cảng biển, trong khoảng thời gian từ 0 giờ đến 12 giờ của một ngày, độ cao mực nước (tính bằng mét) so với mực nước chuẩn được mô hình hóa bởi hàm số
    $ h(t)=-t^3/432+t^2/24+1/2, quad 0<=t<=12, $
    trong đó $t$ là thời gian tính bằng giờ (đồ thị như hình bên). Đạo hàm $h'(t)$ biểu thị tốc độ dâng của mực nước tại thời điểm $t$ (tính bằng m/giờ). Trong khoảng thời gian trên, tốc độ dâng lớn nhất của mực nước là bao nhiêu cm/giờ?
  ], figure: tide)
  short(5, [Một khung kim loại có dạng tứ diện $A B C D$ với $A B=C D=40$~cm, $A C=B D=50$~cm và $A D=B C=60$~cm. Người ta chọn một điểm $M$ nằm bên trong khối tứ diện rồi hàn bốn thanh kim loại thẳng $M A,M B,M C,M D$ để gia cố khung (hình bên). Tổng độ dài nhỏ nhất của bốn thanh kim loại đó là bao nhiêu xentimét (kết quả làm tròn đến hàng đơn vị)?], figure: scale(92%, reflow: true, frame))
  short(6, [
    Trong không gian với hệ trục tọa độ $O x y z$ (đơn vị trên mỗi trục là mét), mặt phẳng $(O x y)$ là mặt nước biển, trục $O z$ hướng thẳng đứng lên trên. Một tuyến phao quan trắc môi trường là đường thẳng $Delta$ nằm trên mặt nước, đi qua gốc tọa độ $O$ và điểm $Q(60;80;0)$. Một thiết bị bay không người lái (drone) xuất phát từ trạm $A(78;4;25)$ trên một hòn đảo, bay thẳng xuống lấy mẫu nước biển tại một điểm $M$ trên tuyến phao $Delta$, rồi bay thẳng đến điểm $B(58;144;9)$ trên boong một tàu nghiên cứu đang neo đậu để giao mẫu (hình dưới). Coi drone và các vị trí trên như các điểm. Quãng đường bay $A M+M B$ ngắn nhất của drone là bao nhiêu mét (kết quả làm tròn đến hàng đơn vị)?
    #align(center, scale(96%, reflow: true, drone))
  ])
}
