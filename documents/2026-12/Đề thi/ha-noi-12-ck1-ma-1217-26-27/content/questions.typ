#import "/templates/exam.typ": exam-question, exam-table
#import "/templates/exam-lesson.typ": exam-section
#import "../figures/diagrams.typ": cubic, prism, minimum, variations, hyperbola, coordinates, frustum, oblique

#let panel(body) = block(width: 100%, above: 3mm, below: 3mm, breakable: false, align(center, body))
#let q = exam-question.with(question-gap: 5mm, answer-gap: 3mm, keep-together: true, figure-align: horizon)
#let tf = q.with(statements-table: true)

#let questions() = [
  #show table.cell: set par(justify: false)
  #set par(leading: 0.67em)
  #exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN],
    instruction: [*Học sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi học sinh chỉ chọn một phương án.*])

  #q(1, [Cho hàm số $y=f(x)$ có đồ thị như hình vẽ. Hàm số đã cho nghịch biến trên khoảng nào dưới đây?],
    figure: scale(96%, reflow: true, cubic), columns: 2,
    answers: ([$(1;+infinity)$.], [$(-infinity;-1)$.], [$(-2;2)$.], [$(-1;1)$.]))

  #q(2, [Cho một mẫu số liệu ghép nhóm có phương sai bằng 0,25. Độ lệch chuẩn của mẫu số liệu ghép nhóm đã cho bằng],
    answers: ([$"0,05"$.], [$"0,5"$.], [$"0,125"$.], [$"0,0625"$.]))

  #q(3, [Trong không gian $O x y z$, cho vectơ $arrow(O M)=2arrow(i)+3arrow(j)-arrow(k)$. Tọa độ của điểm $M$ là],
    answers: ([$(-2;3;1)$.], [$(2;-3;-1)$.], [$(2;3;1)$.], [$(2;3;-1)$.]))

  #q(4, [Cho hình lăng trụ $A B C.A' B' C'$ _(tham khảo hình vẽ)_. Vectơ nào sau đây bằng vectơ $arrow(B C)$?],
    figure: scale(90%, reflow: true, prism), columns: 2,
    answers: ([$arrow(A' B')$.], [$arrow(A B')$.], [$arrow(B' C)$.], [$arrow(B' C')$.]))

  #q(5, [Đường tiệm cận xiên của đồ thị hàm số $y=x+1-1/x$ có phương trình là],
    answers: ([$y=x+1$.], [$y=x-1$.], [$y=x$.], [$y=-x$.]))

  #pagebreak(weak: true)
  #set par(leading: 0.85em)
  #q(6, [Cho hàm số $y=f(x)$ có đồ thị như hình vẽ. Trên đoạn $[-1;2]$, hàm số đã cho đạt giá trị nhỏ nhất tại],
    figure: pad(top: -2.5mm, bottom: -5.5mm, minimum), figure-align: top,
    columns: 2, answer-above: 5mm, answer-gap: 5mm,
    answers: ([$x=0$.], [$x=1$.], [$x=3$.], [$x=-1$.]))

  #q(7, [Trong không gian $O x y z$, cho hai vectơ $arrow(a)(2;3;1)$ và $arrow(b)(1;1;0)$. Tọa độ của vectơ $arrow(a)-arrow(b)$ là],
    answers: ([$(3;4;1)$.], [$(1;2;1)$.], [$(-3;-4;-1)$.], [$(-1;-2;-1)$.]))

  #q(8, [Trong không gian $O x y z$, cho hai điểm $M(1;-2;2)$ và $N(1;0;4)$. Gọi $I$ là trung điểm của đoạn thẳng $M N$, tọa độ của điểm $I$ là],
    answers: ([$(1;0;3)$.], [$(0;2;2)$.], [$(1;-1;3)$.], [$(2;-2;6)$.]))

  #q(9, [Khảo sát thời gian (đơn vị: phút) truy cập internet trong một ngày của 100 học sinh lớp 12, người ta thu được mẫu số liệu ghép nhóm như sau:
    #panel(exam-table(columns: (auto,) + (1fr,) * 5,
      header: ([Thời gian (phút)], $[30;40)$, $[40;50)$, $[50;60)$, $[60;70)$, $[70;80)$),
      [Số học sinh], [6], [22], [25], [34], [13]))
    Khoảng biến thiên của mẫu số liệu ghép nhóm trên bằng],
    answers: ([$80$.], [$10$.], [$60$.], [$50$.]))

  #q(10, [Cho mẫu số liệu ghép nhóm có các tứ phân vị thứ nhất, thứ hai, thứ ba lần lượt là $Q_1,Q_2,Q_3$. Khoảng tứ phân vị của mẫu số liệu ghép nhóm đã cho bằng],
    answers: ([$Q_2-Q_1$.], [$Q_1-Q_3$.], [$Q_3-Q_1$.], [$Q_3+Q_1-Q_2$.]))

  #q(11, [Cho hàm số $y=f(x)$ có bảng biến thiên như hình dưới đây:
    #panel(variations)
    Giá trị cực tiểu của hàm số đã cho bằng],
    answers: ([$3$.], [$-3$.], [$1$.], [$-5$.]))

  #pagebreak(weak: true)
  #set par(leading: 0.62em)
  #q(12, [Cho hàm số $y=(a x+b)/(c x+d)$ $(c != 0, a d-b c != 0)$ có đồ thị như hình vẽ. Đường tiệm cận đứng của đồ thị hàm số đã cho có phương trình là],
    figure: scale(88%, reflow: true, hyperbola), columns: 2,
    answers: ([$x=2$.], [$x=1$.], [$y=2$.], [$y=1$.]))

  #exam-section("II", [TRẮC NGHIỆM ĐÚNG SAI],
    instruction: [#set text(size: 12pt)
      *Học sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, học sinh chọn đúng hoặc sai.*])

  #tf(none, q(1, [Cho hình lăng trụ đứng $A B C.A' B' C'$ có đáy $A B C$ là tam giác vuông tại $A$. Biết $A B=6, A C=3$ và $A A'=3$. Xét hệ tọa độ $O x y z$ với gốc tọa độ $O$ trùng với điểm $A$ và các tia $O x,O y,O z$ lần lượt trùng với các tia $A B,A C,A A'$ _(tham khảo hình vẽ)_. Gọi $G$ là trọng tâm của tam giác $A' B C$.],
    figure: scale(84%, reflow: true, coordinates)), statements: (
    [Tọa độ của điểm $B$ là $(6;0;0)$.],
    [Tọa độ của điểm $G$ là $(6;3;3)$.],
    [$arrow(A B')=(6;0;3)$.],
    [Gọi $alpha$ là số đo của góc giữa hai vectơ $arrow(A G)$ và $arrow(A B')$. Khi đó $cos alpha=sqrt(30)/6$.],
  ))

  #tf(2, [Một cơ sở X chuyên lắp ráp một loại sản phẩm và bán ra thị trường với giá 40 triệu đồng cho mỗi sản phẩm. Chi phí mỗi tháng của cơ sở X là $C(x)="0,0005"x^3+"0,015"x^2+22x+600$ (triệu đồng), với $x$ là số sản phẩm lắp ráp được trong tháng đó. Biết rằng, mỗi tháng cơ sở X lắp ráp được không quá 150 sản phẩm và số sản phẩm lắp ráp đều được bán hết trong tháng đó. Gọi $P(x)$ là lợi nhuận trong một tháng của cơ sở X (đơn vị: triệu đồng).],
    statements: (
      [Doanh thu trong một tháng của cơ sở X là $40x$ (triệu đồng).],
      [$P(x)=-"0,0005"x^3-"0,015"x^2+18x-600$.],
      [$P'(x)=-"0,0015"x^2-"0,03"x+18$.],
      [Lợi nhuận trong một tháng mà cơ sở X đạt được có thể lớn hơn 550 triệu đồng.],
    ))

  #pagebreak(weak: true)
  #set par(leading: 0.85em)
  #show table.where(inset: 4.5pt): it => table(columns: it.columns, align: it.align, fill: it.fill, stroke: it.stroke,
    inset: (x: 4.5pt, y: 8.6pt), ..it.children)
  #tf(3, [Kiểm tra khối lượng 50 gói cà phê của một dây chuyền đóng gói, người ta thu được mẫu số liệu ghép nhóm như sau:
    #panel(exam-table(columns: (auto,) + (1fr,) * 6,
      header: ([Khối lượng (gam)], $[496;498)$, $[498;500)$, $[500;502)$, $[502;504)$, $[504;506)$, $[506;508)$),
      [Số gói], [2], [5], [17], [15], [8], [3]))
  ], statements: (
    [Số gói cà phê có khối lượng nhỏ hơn 500 gam là 7 gói.],
    [Giá trị đại diện của nhóm $[500;502)$ là 500.],
    [Trong mẫu số liệu ghép nhóm trên, khối lượng trung bình của các gói cà phê là 502,24 gam.],
    [Phương sai của mẫu số liệu ghép nhóm trên lớn hơn 5,5.],
  ))

  #tf(4, [Cho hàm số $y=f(x)=(x+1)/(x-5)$.], statements: (
    [Tập xác định của hàm số $y=f(x)$ là $RR without {5}$.],
    [Hàm số $y=f(x)$ có đạo hàm là $y'=6/(x-5)^2$.],
    [Hàm số $y=f(x)$ đồng biến trên khoảng $(-infinity;+infinity)$.],
    [Đồ thị của hàm số $y=f(x)$ không có điểm cực trị.],
  ))

  #exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN],
    instruction: [*Học sinh trả lời từ câu 1 đến câu 6.*])

  #q(1, [Trong không gian với một hệ trục tọa độ $O x y z$ cho trước có một đơn vị dài trên mỗi trục tương ứng với 1~km trên thực tế. Một chiếc máy bay di chuyển theo hướng và tốc độ không đổi từ điểm $B(240;250;8)$ đến điểm $C(170;225;8)$ trong 5 phút. Máy bay tiếp tục giữ nguyên hướng và tốc độ bay trong 2 phút tiếp theo thì đến điểm $D(x;y;z)$. Khi đó, máy bay (ở vị trí $D$) cách đài kiểm soát không lưu đặt tại điểm $A lr((0;0;3/100))$ bao nhiêu ki-lô-mét _(làm tròn kết quả đến hàng đơn vị)_?])

  #pagebreak(weak: true)
  #set par(leading: 0.78em)
  #q(2, [Từ đoạn dây thép thẳng dài 280~cm, bạn Khuê dự định làm khung của một mô hình có dạng khối chóp cụt tứ giác đều với độ dài cạnh của đáy lớn gấp ba lần độ dài cạnh của đáy nhỏ. Đoạn dây thép này được sử dụng vừa đủ để làm tất cả 12 cạnh của khung gồm: 4 cạnh đáy lớn, 4 cạnh đáy nhỏ và 4 cạnh bên _(tham khảo hình vẽ)_. Bạn Khuê cần chọn độ dài cạnh của đáy nhỏ bằng bao nhiêu xăng-ti-mét để thể tích mô hình khối chóp cụt đều lớn nhất (phần hao hụt ở các mối cắt và mối nối coi là không đáng kể)?],
    figure: scale(82%, reflow: true, frustum))

  #q(3, [Cho hàm số $y=f(x)$ có đạo hàm $f'(x)=x(x^2-25), forall x in RR$. Hàm số $y=f(x)$ có tất cả bao nhiêu điểm cực trị?])

  #q(4, [Cho tứ diện $O A B C$ có các cạnh $O A,O B,O C$ đôi một vuông góc và $O A=O B=O C=6$. Gọi $M$ là trung điểm của cạnh $A C$. Tích vô hướng $arrow(O A) dot arrow(B M)$ bằng bao nhiêu?])

  #q(5, [Trong không gian $O x y z$, cho hai vectơ $arrow(u)(1;1;2)$ và $arrow(v)(2;y;z)$. Biết rằng, vectơ $arrow(u)$ cùng phương với vectơ $arrow(v)$. Giá trị của $y^2+z^2$ bằng bao nhiêu?])

  #q(6, [Cho hàm số $y=f(x)=(x^2-x+m)/(x-n)$ (với $m,n$ là hằng số) có đồ thị như hình vẽ:
    #panel(oblique)
    Giá trị của $m+n$ bằng bao nhiêu?])
]
