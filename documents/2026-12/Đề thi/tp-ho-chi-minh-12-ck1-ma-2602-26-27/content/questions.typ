#import "/templates/exam-lesson.typ": exam-section, exam-table
#import "/templates/exam.typ": exam-question
#import "/templates/writing.typ": writing-space, final-writing-space
#import "../figures/diagrams.typ": first-variation, second-variation, extrema, cubic, parallelepiped

#let data-table(header, ..cells) = block(width: 100%, above: 3mm, below: 3mm, breakable: false)[
  #align(center, exam-table(columns: (auto,) + (21mm,) * 5, header: header, ..cells))
]

#let questions(variant) = {
  let writing = variant == "de-cach"
  set text(size: 12.5pt)
  set par(justify: true, leading: 0.68em, spacing: 2mm)
  show table.cell: set par(justify: false)
  show table.cell: set text(top-edge: "bounds", bottom-edge: "bounds")
  let question = exam-question.with(keep-together: true, figure-align: horizon)
  let item(question-gap: 5mm, writing-lines: 5, ruled-gap: auto, ..args) = {
    if writing and ruled-gap != auto {
      block(width: 100%, breakable: false, above: question-gap, below: 0pt)[
        #question(..args, question-gap: 0pt)
        #writing-space(writing-lines, gap: ruled-gap, above: 3mm, heading-gap: 0pt)
      ]
      final-writing-space(gap: ruled-gap)
    } else {
      question(..args, variant: variant, question-gap: question-gap, writing-lines: writing-lines)
    }
  }

  exam-section("I", [CÂU TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], instruction: [
    _Thí sinh trả lời từ Câu 1 đến Câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án đúng (Mỗi câu trả lời đúng được 0,25 điểm)._
  ])
  let mc = item.with(question-gap: 3.5mm, writing-lines: 5)
  mc(1, [Cho hàm số $y=f(x)$ có bảng biến thiên như sau:#parbreak() Hàm số đã cho nghịch biến trên khoảng nào dưới đây?],
    answers: ([$(-2;0)$.], [$(3;+infinity)$.], [$(-infinity;1)$.], [$(1;3)$.]),
    columns: 2, figure: scale(76%, reflow: true, first-variation), writing-lines: 7, ruled-gap: 6mm)
  mc(2, [Cho hàm số $y=f(x)$ xác định và liên tục trên $RR$, có bảng biến thiên như sau:#parbreak() Giá trị cực tiểu của hàm số đã cho bằng:],
    answers: ([$1$.], [$4$.], [$-1$.], [$3$.]),
    columns: 2, figure: scale(76%, reflow: true, second-variation), writing-lines: 7, ruled-gap: 6mm)
  if writing { pagebreak(weak: true) }
  mc(3, [Hàm số $y=-x^3+3x+2$ đạt cực đại tại:],
    answers: ([$x=1$.], [$x=4$.], [$x=-1$.], [$x=0$.]))
  mc(4, [Đường tiệm cận đứng của đồ thị hàm số $y=(x-2)/(x+1)$ có phương trình là:],
    answers: ([$x=2$.], [$x=-1$.], [$y=1$.], [$y=2$.]))
  mc(5, [Cho hàm số $y=f(x)$ xác định, liên tục trên $[-2;3]$ và có đồ thị như hình bên. Gọi $M$ và $m$ lần lượt là giá trị lớn nhất và giá trị nhỏ nhất của hàm số đã cho trên $[-2;3]$. Giá trị của $M-m$ bằng:],
    answers: ([$3$.], [$2$.], [$1$.], [$4$.]), figure: extrema)

  pagebreak(weak: true)
  let mc = item.with(question-gap: if writing { 5mm } else { 7mm }, ruled-gap: 7mm)
  mc(6, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)=(1;2;3)$ và $arrow(b)=(2;3;-1)$. Tọa độ của vectơ $arrow(u)=arrow(a)-2arrow(b)$~là:],
    answers: ([$(-3;-4;-5)$.], [$(3;-4;5)$.], [$(-3;-4;5)$.], [$(-3;4;5)$.]))
  mc(7, [Đồ thị của hàm số nào dưới đây có dạng như đường cong trong hình sau.],
    answers: ([$y=x^3-4$.], [$y=-x^3-3x^2-4$.], [$y=-x^3+3x^2+4$.], [$y=-x^3+3x^2-4$.]),
    columns: 2, figure: cubic)
  mc(8, [Cho hình hộp $A B C D.A' B' C' D'$ (minh họa như hình bên). Mệnh đề nào sau đây *Đúng*?],
    answers: (
      [$arrow(D B')=arrow(D A)+arrow(D D')+arrow(D C)$.],
      [$arrow(A C')=arrow(A C)+arrow(A B)+arrow(A D)$.],
      [$arrow(A C')=arrow(A B)+arrow(A B')+arrow(A D)$.],
      [$arrow(D B)=arrow(D A)+arrow(D D')+arrow(D C)$.],
    ), columns: 2, figure: parallelepiped)
  if writing { pagebreak(weak: true) }
  set text(size: if writing { 12pt } else { 12.5pt })
  set par(leading: if writing { 0.58em } else { 0.68em })
  let mc = item.with(ruled-gap: 6mm, question-gap: if writing { 3.5mm } else { 7mm },
    answer-above: if writing { 2mm } else { 3mm })
  mc(9, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)=(1;2;-3)$ và $arrow(b)=(4;-2;-1)$. Tích vô hướng của~$arrow(a)$~và~$arrow(b)$~là:],
    answers: ([$-5$.], [$3$.], [$-3$.], [$11$.]))
  mc(10, [
    Thống kê thời gian tự học trong ngày (tính bằng giờ) của 40 học sinh được cho trong bảng sau:
    #data-table(([Thời gian (giờ)], $[0;1)$, $[1;2)$, $[2;3)$, $[3;4)$, $[4;5)$),
      [*Số học sinh*], [4], [11], [14], [8], [3])
    Khoảng biến thiên của mẫu số liệu ghép nhóm trên là:
  ], answers: ([$5$.], [$4$.], [$1$.], [$40$.]))
  mc(11, [Cho mẫu số liệu ghép nhóm về chiều cao của 50 cây giống sau 1 tháng gieo trồng có các tứ phân vị $Q_1="11,9"$ và $Q_3="17,3"$. Khoảng tứ phân vị $Delta_Q$ của mẫu số liệu trên là:],
    answers: ([$"5,4"$.], [$"29,2"$.], [$"14,6"$.], [$"5,7"$.]))
  mc(12, [Khảo sát khối lượng của 30 quả cam trong một lô hàng thu được phương sai của mẫu số liệu ghép nhóm là $s^2="7,29"$. Độ lệch chuẩn của mẫu số liệu ghép nhóm đó bằng:],
    answers: ([$"32,7"$.], [$81$.], [$"0,09"$.], [$"2,7"$.]))

  pagebreak(weak: true)
  set text(size: 12.5pt)
  set par(leading: 0.68em)
  exam-section("II", [CÂU TRẮC NGHIỆM ĐÚNG SAI], instruction: [
    _Thí sinh trả lời từ Câu 1 đến Câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn Đúng hoặc Sai (Thí sinh làm đúng 1 ý được 0,1 điểm; 2 ý được 0,25 điểm; 3 ý được 0,5 điểm; 4 ý được 1,0 điểm)._
  ])
  let tf = item.with(question-gap: 6mm, statement-gap: 2mm, writing-lines: 7)
  let first-tf = tf.with(ruled-gap: 7mm)
  first-tf(1, [Cho hàm số $y=f(x)=x^3-3x+2$ có đồ thị $(C)$. Xét tính đúng/sai của các khẳng định sau:],
    statements: (
      [Đạo hàm của hàm số là $y'=3x^2-3x$.],
      [Hàm số nghịch biến trên khoảng $(-1;1)$.],
      [Đồ thị hàm số $(C)$ có điểm cực tiểu là $A(-1;4)$ và điểm cực đại là $B(1;0)$.],
      [Phương trình $x^3-3x+2=m$ có 3 nghiệm phân biệt khi và chỉ khi $0<m<4$.],
    ))
  first-tf(2, [
    Khảo sát điểm kiểm tra môn Toán của hai lớp 12A và 12B thu được kết quả ở bảng số liệu ghép nhóm sau:
    #data-table(([Khoảng điểm], $[5;6)$, $[6;7)$, $[7;8)$, $[8;9)$, $[9;10]$),
      [*Lớp 12A (số học sinh)*], [3], [11], [15], [8], [3],
      [*Lớp 12B (số học sinh)*], [2], [8], [14], [10], [6])
  ], statements: (
    [Cỡ mẫu dữ liệu khảo sát của lớp 12A là $n_A=40$.],
    [Khoảng biến thiên của mẫu số liệu lớp 12B là $R_B=4$.],
    [Điểm trung bình kiểm tra của lớp 12A lớn hơn điểm trung bình kiểm tra của lớp 12B.],
    [Độ lệch chuẩn của mẫu số liệu lớp 12A nhỏ hơn độ lệch chuẩn lớp 12B.],
  ))
  if writing { pagebreak(weak: true) }
  tf(3, [Trong không gian $O x y z$, cho ba điểm $A(1;-1;2)$, $B(0;1;-2)$, $C(2;3;-6)$.],
    statements: (
      [Tọa độ của vectơ $arrow(A B)=(-1;2;4)$ và độ dài $abs(arrow(A B))=sqrt(21)$.],
      [Tọa độ trọng tâm $G$ của tam giác $A B C$ là $G(1;1;-2)$.],
      [Tọa độ điểm $D$ sao cho tứ giác $A B C D$ là hình bình hành là $D(1;1;-2)$.],
      [Điểm $M(a;b;c)$ nằm trên mặt phẳng $(O x y)$ sao cho $M B^2+M C^2$ đạt giá trị nhỏ nhất, khi đó $a+b+c=3$.],
    ))
  tf(4, [Một vật chuyển động theo quy luật $S(t)=-2/3 t^3+5t^2+6t$, $(t>=0)$ với $t$ (giây) là khoảng thời gian tính từ lúc vật bắt đầu chuyển động và $S$ (mét) là quãng đường vật chuyển động trong thời gian đó.],
    statements: (
      [Vận tốc của chất điểm tại thời điểm $t=3 thin (s)$ là $18 thin (m\/s)$.],
      [Vật chuyển động sau $5 thin (s)$ thì đứng yên.],
      [Gia tốc của chất điểm tại thời điểm $t=2 thin (s)$ là $4 thin (m\/s^2)$.],
      [Trong khoảng thời gian 3 giây, kể từ lúc bắt đầu chuyển động, vận tốc lớn nhất của chất điểm là $"18,5" thin (m\/s)$.],
    ))

  pagebreak(weak: true)
  exam-section("III", [CÂU TRẢ LỜI NGẮN], instruction: [
    _Thí sinh trả lời từ Câu 1 đến Câu 6 (Mỗi câu trả lời đúng được 0,5 điểm)._
  ])
  let short = item.with(question-gap: 9mm, writing-lines: 8)
  short(1, [Cho hàm số bậc ba $y=a x^3+b x^2+c x+d$ $(a!=0)$ có đồ thị đi qua điểm $A(0;-2)$ và đạt cực trị tại các điểm $x_1=1, x_2=3$. Tính $y(3)$.])
  short(2, [Một bể chứa nước mưa dạng hình hộp chữ nhật không nắp có thể tích bằng $18 thin "m"^3$. Đáy bể là hình chữ nhật có chiều dài gấp ba chiều rộng. Tính chiều rộng của đáy bể (theo đơn vị mét) để diện tích bề mặt của bể (bao gồm diện tích xung quanh và diện tích đáy) đạt giá trị nhỏ nhất.])
  if writing { pagebreak(weak: true) }
  short(3, [Cho hàm số $y=x^2/(x+1)$ có đồ thị $(C)$ và parabol $(P): y=a x^2+b x+c$ đi qua điểm cực tiểu của $(C)$ và có đỉnh là điểm cực đại của $(C)$. Tính $a+b+c$.])
  short(4, [Trong không gian $O x y z$ (đơn vị đo kilômét), một thiết bị bay không người lái (drone) cất cánh từ điểm $A(1;3;-2)$ và bay thẳng đều đến điểm $B(7;0;1)$ trong vòng 3 phút. Giữ nguyên vận tốc và hướng bay, sau 2 phút tiếp theo drone sẽ đến vị trí điểm $C(x_0;y_0;z_0)$. Tính giá trị của biểu thức $x_0+y_0+z_0$.])
  if writing { pagebreak(weak: true) }
  short(5, [Trong không gian $O x y z$, tam giác $A B C$ có các đỉnh $A(-8;12;-9)$, $B(-1;1;0)$ và $C(5;1;3)$. Điểm $M(a;b;c)$ thuộc miền trong tam giác $A B C$ sao cho tam giác $M A B$ có diện tích bằng 2 lần diện tích tam giác $M A C$ và bằng 3 lần diện tích tam giác $M B C$. Tính $a+b+c$.])
  short(6, [
    Thống kê thời gian di chuyển từ nhà đến trường (phút) của 50 học sinh được cho bởi bảng số liệu ghép nhóm:
    #data-table(([Thời gian (phút)], $[10;15)$, $[15;20)$, $[20;25)$, $[25;30)$, $[30;35)$),
      [*Số học sinh*], [5], [16], [19], [7], [3])
    Tính khoảng tứ phân vị $Delta_Q$ của mẫu số liệu ghép nhóm trên (làm tròn kết quả đến hàng phần trăm).
  ])
}
