#import "/templates/exam-lesson.typ": exam-section, exam-table
#import "/templates/exam.typ": exam-question
#import "/templates/writing.typ": writing-space, final-writing-space
#import "../figures/diagrams.typ": decreasing-cubic, cube, variation-table, increasing-cubic, parallelepiped, horizontal-asymptote, extrema, oblique-asymptote, house, river

#let height-table = block(width: 100%, above: 3mm, below: 3mm, breakable: false)[
  #align(center, exam-table(
    columns: (auto,) + (25mm,) * 5,
    header: ([Chiều cao (cm)], $[150;155)$, $[155;160)$, $[160;165)$, $[165;170)$, $[170;175)$),
    [*Số học sinh*], [4], [10], [16], [7], [3],
  ))
]

#let questions(variant) = {
  let writing = variant == "de-cach"
  let work(lines, gap: 7mm) = {
    if writing {
      writing-space(lines, gap: gap, above: 3mm, heading-gap: 0pt)
      final-writing-space(gap: gap)
    }
  }
  set text(size: 12.5pt)
  set par(justify: true, leading: 0.68em, spacing: 2mm)
  show table.cell: set par(justify: false)
  show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds")
  let item = exam-question.with(keep-together: true, figure-align: horizon)
  // Allow more room for calculation than for reading a graph or table.
  let rows = (7, 7, 4, 3, 3, 4, 5, 7, 5, 4, 7, 4, 4, 4, 3, 5, 3, 4, 3, 3)
  let mc(number, question-gap: 7mm, ..args) = {
    if writing and number in (3, 7, 10, 13, 17) { pagebreak(weak: true) }
    item(number, ..args, question-gap: if writing { 3.5mm } else { question-gap })
    work(rows.at(number - 1), gap: if number <= 6 or number >= 13 { 6mm } else { 7mm })
  }

  exam-section("I", [CÂU TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [
    _Học sinh trả lời từ câu 1 đến câu 20. Mỗi câu hỏi học sinh chỉ chọn một phương án (7,0 điểm)._
  ])
  mc(1, [Trong không gian $O x y z$, cho hai điểm $M(-7;2;8)$ và $N(2;5;6)$. Tọa độ của vectơ $arrow(M N)$ là],
    answers: ([$(9;3;-2)$.], [$(9;3;2)$.], [$(-9;-3;2)$.], [$(-5;3;-2)$.]))
  mc(2, [Cho hình hộp $A B C D.A' B' C' D'$ (tham khảo hình vẽ). Tổng $arrow(B A)+arrow(B C)+arrow(B B')$ bằng vectơ nào sau đây?],
    answers: ([$arrow(B C')$.], [$arrow(B D)$.], [$arrow(B A')$.], [$arrow(B D')$.]), figure: parallelepiped)
  mc(3, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)=(2;-1;3)$ và $arrow(b)=(-1;4;2)$. Tích vô hướng $arrow(a) dot arrow(b)$ bằng],
    answers: ([$-1$.], [$0$.], [$-12$.], [$12$.]))
  mc(4, [Bảng dưới đây thống kê chiều cao (đơn vị: cm) của 40 học sinh lớp 12A như sau:
    #height-table
    Khoảng biến thiên của mẫu số liệu ghép nhóm trên bằng],
    answers: ([$5$~cm.], [$25$~cm.], [$15$~cm.], [$20$~cm.]))
  mc(5, [Một mẫu số liệu ghép nhóm có tứ phân vị thứ nhất $Q_1=19$ và tứ phân vị thứ ba $Q_3=28$. Khoảng tứ phân vị $Delta_Q$ của mẫu số liệu ghép nhóm đó bằng],
    answers: ([$Delta_Q=9$.], [$Delta_Q=47$.], [$Delta_Q=-9$.], [$Delta_Q="4,5"$.]))

  let mc = mc.with(question-gap: 3.6mm)
  mc(6, [Đường cong trong hình vẽ sau là đồ thị của hàm số nào?],
    answers: ([$y=x^2+3x+2$.], [$y=-x^3+3x^2-2$.], [$y=x^3-3x^2+2$.], [$y=-x^3+3x^2+2$.]),
    columns: 2, figure: increasing-cubic)
  mc(7, [Trong không gian $O x y z$, độ dài của vectơ $arrow(u)=(4;-4;2)$ bằng],
    answers: ([$36$.], [$2$.], [$sqrt(6)$.], [$6$.]))
  mc(8, [Cho hàm số $y=a x+b+1/(x+c)$ $(a,b,c in RR,a!=0)$ có đồ thị là đường cong trong hình vẽ sau:#v(3mm)
    Trong các số $a,b,c$ có tất cả bao nhiêu số dương?],
    answers: ([$2$.], [$1$.], [$0$.], [$3$.]), figure: scale(94%, reflow: true, oblique-asymptote))
  mc(9, [Trong không gian $O x y z$, cho vectơ $arrow(u)=arrow(i)-3arrow(j)+5arrow(k)$. Tọa độ của vectơ $arrow(u)$ là],
    answers: ([$arrow(u)=(-1;3;5)$.], [$arrow(u)=(-3;1;5)$.], [$arrow(u)=(1;-3;5)$.], [$arrow(u)=(1;3;5)$.]))
  mc(10, [Cho hàm số $y=(a x+b)/(c x+d)$ có đồ thị là đường cong trong hình vẽ bên dưới.
    #block(width: 100%, above: 5mm, below: 4mm, align(center, scale(86%, reflow: true, horizontal-asymptote)))
    Đường tiệm cận ngang của đồ thị hàm số đã cho là],
    answers: ([$y=2$.], [$x=2$.], [$y=1$.], [$x=1$.]))
  mc(11, [Gọi $M$ và $m$ lần lượt là giá trị lớn nhất và giá trị nhỏ nhất của hàm số $y=2x^3+3x^2-12x-3$ trên đoạn $[-3;2]$. Giá trị của biểu thức $M+m$ bằng],
    answers: ([$5$.], [$8$.], [$7$.], [$6$.]))
  mc(12, [Cho hàm số $y=f(x)$ có bảng biến thiên như sau:#v(3mm)
    Giá trị cực đại của hàm số đã cho bằng],
    answers: ([$-4$.], [$-1$.], [$1$.], [$0$.]), columns: 2, figure: variation-table)

  let mc = mc.with(question-gap: 4.4mm)
  mc(13, [Tiệm cận xiên của đồ thị hàm số $y=-x+1-1/(x-2)$ là đường thẳng có phương trình],
    answers: ([$y=-x+2$.], [$y=x-2$.], [$y=x-1$.], [$y=-x+1$.]))
  mc(14, [Cho hình lập phương $A B C D.E F G H$ (tham khảo hình vẽ). Góc giữa hai vectơ $arrow(A C)$ và $arrow(E H)$ bằng],
    answers: ([$45°$.], [$60°$.], [$90°$.], [$135°$.]), figure: scale(95%, reflow: true, cube))
  mc(15, [Một mẫu số liệu ghép nhóm có độ lệch chuẩn $s="1,1"$. Phương sai $s^2$ của mẫu số liệu ghép nhóm đó bằng],
    answers: ([$"0,121"$.], [$"1,21"$.], [$"1,049"$.], [$"1,12"$.]))
  mc(16, [Hàm số $y=x+1/(x-1)$ đồng biến trên khoảng nào dưới đây?],
    answers: ([$(2;+infinity)$.], [$(-infinity;1)$.], [$(1;+infinity)$.], [$(0;2)$.]))
  mc(17, [Trong không gian $O x y z$, hình chiếu vuông góc của điểm $A(3;-2;1)$ trên mặt phẳng $(O x y)$ có tọa độ là],
    answers: ([$(3;0;1)$.], [$(3;-2;0)$.], [$(0;-2;1)$.], [$(0;0;1)$.]))
  mc(18, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)=(3;-1;5)$ và $arrow(b)=(2;-1;3)$. Tọa độ của vectơ $arrow(a)+2arrow(b)$~là],
    answers: ([$(5;-2;8)$.], [$(7;-3;11)$.], [$(-1;1;-1)$.], [$(7;3;11)$.]))
  mc(19, [Cho hàm số $y=f(x)$ liên tục trên đoạn $[-4;4]$ và có đồ thị là đường cong trong hình vẽ sau:#v(3mm)
    Giá trị lớn nhất của hàm số đã cho trên đoạn $[-4;4]$ bằng],
    answers: ([$4$.], [$3$.], [$1$.], [$-2$.]), figure: scale(95%, reflow: true, extrema))
  mc(20, [Cho hàm số bậc ba $y=f(x)$ có đồ thị là đường cong trong hình vẽ sau:#v(3mm)
    Hàm số đã cho đồng biến trên khoảng nào dưới đây?],
    answers: ([$(-infinity;-1)$.], [$(1;+infinity)$.], [$(-1;3)$.], [$(-1;1)$.]),
    columns: 2, figure: decreasing-cubic)

  if writing { pagebreak(weak: true) }
  set text(size: 12pt)
  set par(leading: if writing { 0.52em } else { 0.48em })
  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG SAI], instruction: [
    _Học sinh trả lời từ câu 1 đến câu 2. Trong mỗi ý a), b), c), d) ở mỗi câu, học sinh chọn đúng hoặc sai (2,0 điểm)._
  ])
  let tf = item.with(question-gap: 3.5mm, statement-gap: 1.6mm)
  block(above: 4mm, below: 1.6mm, grid(columns: (1fr, auto), gutter: 3mm, align: horizon,
    {
      set par(linebreaks: "simple", leading: 0.5em)
      tf(1, [Một ngôi nhà gồm có phần mái nhà dạng hình chóp $S.A' B' C' D'$ và phần thân nhà dạng hình hộp chữ nhật $A B C D.A' B' C' D'$ có chiều rộng $A B=6$~m, chiều dài $A D=8$~m và chiều cao $A A'=3$~m. Chọn hệ trục tọa độ $O x y z$ như hình vẽ (đơn vị trên mỗi trục là mét). Một bóng đèn được treo tại tâm $I$ của trần nhà $A' B' C' D'$ và một camera giám sát gắn tại điểm $C'$.], statements: (
        [Tọa độ của bóng đèn là $I(3;4;3)$.],
      ))
    }, scale(82%, reflow: true, house)))
  grid(columns: (1fr,), row-gutter: 1.6mm,
    [b) Người ta muốn kéo một đoạn dây điện từ vị trí $A(0;0;0)$ đến một ổ cắm $M$ nằm trên cạnh $D D'$ rồi kéo đến camera tại $C'$. Tổng chiều dài đoạn dây $A M+M C'$ ngắn nhất bằng $sqrt(206)$~m.],
    [c) Côsin của góc $hat(A' S C')$ bằng $-12/13$.],
    [d) Biết đỉnh $S(3;4;4)$. Khoảng cách từ đỉnh mái nhà $S$ đến camera gắn tại $C'$ bằng $3sqrt(3)$~m.],
  )
  work(7, gap: 6mm)
  tf(2, [Cho hàm số $y=f(x)=(x^2-2x+2)/(x-1)$ có đồ thị $(C)$.],
    statements: (
      [Khoảng cách giữa hai điểm cực trị của đồ thị $(C)$ bằng $2sqrt(5)$.],
      [Giao điểm của đồ thị $(C)$ với trục tung là điểm $(0;-2)$.],
      [Gọi $A,B$ là hai điểm cực trị của đồ thị $(C)$, khi đó diện tích của tam giác $O A B$ bằng $4$ (với $O$ là gốc tọa độ).],
      [Đồ thị $(C)$ nhận điểm $I(1;0)$ làm tâm đối xứng.],
    ))
  work(7, gap: 6mm)
  if writing { pagebreak(weak: true) }
  exam-section("III", [CÂU TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [
    _Học sinh trả lời từ câu 1 đến câu 2 (1,0 điểm)._
  ])
  item(1, [Cho hình lăng trụ $A B C.A' B' C'$ có $A B=4 thin c m$, $A C=6 thin c m$, $A A'=7 thin c m$, $hat(B A C)=60°$, $hat(A' A C)=90°$, $hat(A' A B)=120°$. Gọi $I$ là trung điểm của $B C$, $M$ và $N$ lần lượt là các điểm sao cho $arrow(M A')+2arrow(M I)=arrow(0)$, $arrow(N A)+3arrow(N C')=arrow(0)$. Độ dài đoạn thẳng $M N$ bằng bao nhiêu (đơn vị tính là $c m$ và chỉ làm tròn kết quả cuối cùng đến hàng phần mười)?], question-gap: 4mm)
  work(9)
  item(2, [Hai xã $A$ và $B$ cùng ở một bên bờ sông Đà, khoảng cách từ hai xã đó đến bờ sông lần lượt là $A A'=2$~km, $B B'=3$~km và người ta đo được khoảng cách $A' B'=6$~km (tham khảo hình vẽ). Các kĩ sư muốn xây một trạm cung cấp nước sạch nằm bên bờ sông Đà tại vị trí điểm $M$ cho người dân hai xã. Biết chi phí để làm đường ống nước từ trạm nước sạch đến xã $A$ là 120~triệu/1~km và từ trạm nước sạch đến xã $B$ là 110~triệu/1~km. Tổng chi phí nhỏ nhất để làm đường ống nước từ trạm nước sạch đến hai xã $A$ và $B$ là bao nhiêu (đơn vị tính là triệu đồng và chỉ làm tròn kết quả cuối cùng đến hàng đơn vị)?], figure: scale(90%, reflow: true, river), question-gap: 4mm)
  work(9)
}
