#import "/templates/exam.typ": exam-question, exam-table
#import "/templates/exam-lesson.typ": exam-section
#import "../figures/diagrams.typ": cubic, solid, variations, chandelier, forces, squares, pyramid

#let prompt = exam-question.with(question-gap: 3.5mm, statement-gap: 2.2mm)
#let panel(body) = block(width: 100%, above: 2.5mm, below: 2.5mm, breakable: false, align(center, body))
#let questions(variant) = [
  #let writing = variant == "de-cach"
  #let q = prompt.with(variant: variant, keep-together: writing, writing-lines: 3)
  #exam-section("I", [TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN],
    instruction: [Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.])

  #q(1, writing-lines: 5, [Khảo sát thời gian hoàn thành một bài kiểm tra trực tuyến (đơn vị: phút) của 50 học sinh lớp 12 tại một trường THPT, ta thu được mẫu số liệu ghép nhóm như sau:
    #panel(exam-table(columns: (auto,)+(1fr,)*5,
      header: ([Thời gian (phút)], [$[0;20)$], [$[20;40)$], [$[40;60)$], [$[60;80)$], [$[80;100)$]),
      [Số học sinh], [4], [12], [18], [10], [6]))
    Số trung bình cộng của mẫu số liệu ghép nhóm trên bằng],
    answers: ([$51","2$.], [$48","6$.], [$52","4$.], [$50","8$.]))
  #q(2, [Tâm đối xứng của đồ thị hàm số $y=frac(2x+1,x-1)$ có tọa độ là],
    answers: ([$(1;-2)$.], [$(-1;2)$.], [$(1;2)$.], [$(2;1)$.]))
  #q(3, [Nghiệm của phương trình $log_3 (2x-5)=2$ là],
    answers: ([$x=7$.], [$x=5$.], [$x=6$.], [$x=6","5$.]))
  #q(4, [Đường tiệm cận ngang của đồ thị hàm số $y=frac(3x-2,x+1)$ có phương trình là],
    answers: ([$y=-2$.], [$x=3$.], [$y=3$.], [$x=-1$.]))
  #q(5, writing-lines: 5, [Cho hàm số $y=frac(1,3)x^3-x^2-3x+2$. Hàm số đã cho nghịch biến trên khoảng nào dưới đây?],
    answers: ([$(-1;3)$.], [$(-3;1)$.], [$(3;+infinity)$.], [$(-infinity;-1)$.]))
  #q(6, [Cho hàm số bậc ba $y=f(x)$ có đồ thị như hình vẽ bên. Hàm số đã cho đồng biến trên khoảng nào dưới đây?],
    figure: cubic, figure-align: horizon, columns: 2,
    answers: ([$(-2;2)$.], [$(0;+infinity)$.], [$(-1;1)$.], [$(1;+infinity)$.]))
  #q(7, [Cho hình hộp $A B C D.A'B'C'D'$ (xem hình minh họa bên). Phát biểu nào sau đây là đúng?],
    figure: solid(), figure-align: horizon, columns: 2,
    answers: (
      [$arrow(A B)+arrow(A D)+arrow(A'A)=arrow(A C')$.],
      [$arrow(A B)+arrow(A D)+arrow(A A')=arrow(A C')$.],
      [$arrow(A B)+arrow(B C)+arrow(C D)=arrow(A C')$.],
      [$arrow(A B)+arrow(A C)+arrow(A A')=arrow(A C')$.],
    ))
  #q(8, [Hai xạ thủ độc lập cùng bắn vào một bia mục tiêu. Xác suất bắn trúng bia của xạ thủ thứ nhất và xạ thủ thứ hai lần lượt là $0","7$ và $0","8$. Xác suất để cả hai xạ thủ đều bắn trúng bia bằng],
    answers: ([$0","56$.], [$0","15$.], [$0","94$.], [$0","50$.]))
  #q(9, [Cho cấp số cộng $(u_n)$ có số hạng đầu $u_1=-3$ và công sai $d=4$. Giá trị của $u_3$ bằng],
    answers: ([$9$.], [$5$.], [$1$.], [$13$.]))
  #q(10, [Cho hàm số $y=frac(a x^2+b x+c,m x+n)$ $(a != 0,m != 0)$ có bảng biến thiên như sau:
    #panel(variations(rational: true))
    Giá trị cực đại của hàm số đã cho bằng],
    answers: ([$2$.], [$1$.], [$0$.], [$5$.]))
  #q(11, [Cho hàm số $y=f(x)$ liên tục trên đoạn $[-2;3]$ và có bảng biến thiên như sau:
    #panel(variations())
    Giá trị lớn nhất của hàm số $y=f(x)$ trên đoạn $[-2;3]$ bằng],
    answers: ([$-3$.], [$4$.], [$-1$.], [$2$.]))
  #q(12, [Cho hình lập phương $A B C D.A'B'C'D'$ (xem hình minh họa bên). Góc giữa hai vectơ $arrow(A B)$ và $arrow(A'C')$ bằng],
    figure: solid(cube: true), figure-align: horizon, answers: ([$45°$.], [$30°$.], [$90°$.], [$60°$.]))

  #let q = q.with(writing-lines: 8)
  #exam-section("II", [TRẮC NGHIỆM ĐÚNG – SAI],
    instruction: [Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d) ở mỗi câu, thí sinh chọn đúng hoặc sai.])
  #q(1, [Cho hàm số $f(x)=x^3-3x^2-9x+5$.], statements: (
    [Phương trình $f'(x)=0$ có tập nghiệm là $S=\{-3;1\}$.],
    [Giá trị cực đại và giá trị cực tiểu của hàm số đã cho lần lượt là $10$ và $-22$.],
    [Đạo hàm của hàm số đã cho là $f'(x)=3x^2-6x-9$.],
    [Phương trình đường thẳng đi qua hai điểm cực trị của đồ thị hàm số đã cho là $y=-8x+2$.],
  ))
  #if writing { pagebreak(weak: true) }
  #grid(columns: (1fr, auto), gutter: 4mm, align: horizon,
    prompt(2, [Một chiếc đèn chùm trang trí có trọng lượng $P=120$ N được treo cố định vào trần nhà phẳng nằm ngang nhờ ba sợi dây cáp không giãn, khối lượng không đáng kể là $S A$, $S B$, $S C$ có độ dài bằng nhau và bằng $1","5$ m. Ba điểm buộc dây $A$, $B$, $C$ trên trần nhà tạo thành một tam giác đều có trọng tâm $G$, biết $S G perp (A B C)$ và khoảng cách từ móc treo $S$ của đèn đến trần nhà bằng $S G=1","2$ m.]), chandelier)
  #q(none, [Gọi $arrow(F)_1$, $arrow(F)_2$, $arrow(F)_3$ lần lượt là các vectơ lực căng dây do ba sợi dây $S A$, $S B$, $S C$ tác dụng lên đèn tại $S$ (có cùng độ lớn $F$ và hướng lần lượt theo các vectơ $arrow(S A)$, $arrow(S B)$, $arrow(S C)$), và gọi $arrow(P)$ là vectơ trọng lực của chiếc đèn (xem hình minh họa bên).], question-gap: 2mm, statements: (
    [$arrow(S A)+arrow(S B)+arrow(S C)=3arrow(S G)$.],
    [Độ lớn hợp lực của ba lực căng dây tác dụng lên chiếc đèn bằng $abs(arrow(F)_1+arrow(F)_2+arrow(F)_3)=2","4F$.],
    [Biểu diễn vectơ lực căng dây $arrow(F)_1$ theo $arrow(S A)$ là $arrow(F)_1=frac(1","5,F)arrow(S A)$.],
    [Khi chiếc đèn ở trạng thái cân bằng $(arrow(F)_1+arrow(F)_2+arrow(F)_3+arrow(P)=arrow(0))$, độ lớn lực căng trên mỗi sợi dây cáp bằng $45$ N.],
  ))
  #q(3, [Một cơ sở sản xuất thiết bị lọc nước có công suất tối đa 100 sản phẩm mỗi tuần. Nếu cơ sở sản xuất $x$ sản phẩm trong một tuần ($x in NN^*$, $1 <= x <= 100$) thì tổng chi phí sản xuất là $T(x)=0","2x^2+12x+320$ (triệu đồng). Khi đó, chi phí trung bình cho mỗi sản phẩm được xác định bởi hàm số $C(x)=frac(T(x),x)=0","2x+12+frac(320,x)$ (triệu đồng/sản phẩm).], statements: (
    [Giả sử toàn bộ sản phẩm sản xuất ra đều bán hết với đơn giá 30 triệu đồng/sản phẩm. Khi lợi nhuận trung bình trên mỗi sản phẩm đạt giá trị lớn nhất, tổng lợi nhuận cả tuần cơ sở thu được bằng 85 triệu đồng.],
    [Xét hàm số $y=C(x)$ trên khoảng $(0;+infinity)$, đồ thị hàm số có đường tiệm cận xiên là $y=0","2x+12$.],
    [Nếu cơ sở tăng sản lượng từ 20 lên 40 sản phẩm mỗi tuần thì chi phí trung bình cho mỗi sản phẩm luôn tăng.],
    [Khi sản xuất 10 sản phẩm trong một tuần, chi phí trung bình cho mỗi sản phẩm là 46 triệu đồng.],
  ))
  #q(4, [Một đoàn tàu cao tốc thực hiện bài chạy thử nghiệm trên một đoạn đường ray thẳng trong khoảng thời gian 12 giây (từ thời điểm $t=0$ đến $t=12$ giây). Quãng đường tàu đi được kể từ lúc bắt đầu thử nghiệm đến thời điểm $t$ giây ($0 <= t <= 12$) được mô hình hóa bởi hàm số $s(t)=-frac(1,6)t^3+3t^2+12t$ (mét).], statements: (
    [Vận tốc tức thời của tàu tại thời điểm $t$ giây ($0 <= t <= 12$) là $v(t)=-frac(1,2)t^2+6t+12$ (m/s).],
    [Trong 8 giây đầu tiên kể từ lúc bắt đầu thử nghiệm, vận tốc của tàu luôn tăng.],
    [Trong suốt quá trình thử nghiệm, vận tốc lớn nhất mà tàu đạt được vượt quá 100 km/h.],
    [Sau 6 giây kể từ lúc bắt đầu thử nghiệm, quãng đường tàu đi được là 120 m.],
  ))

  #if writing { pagebreak(weak: true) }
  #let q = q.with(writing-lines: 9)
  #exam-section("III", [TRẮC NGHIỆM TRẢ LỜI NGẮN], instruction: [Thí sinh trả lời từ câu 1 đến câu 6.])
  #q(1, writing-lines: 6, [Tại một vị trí $O$ trong không gian, có ba lực $arrow(F)_1$, $arrow(F)_2$, $arrow(F)_3$ cùng tác dụng vào một vật thể với độ lớn lần lượt là $abs(arrow(F)_1)=30$ N, $abs(arrow(F)_2)=40$ N và $abs(arrow(F)_3)=50$ N. Biết lực $arrow(F)_1$ vuông góc với cả hai lực $arrow(F)_2$, $arrow(F)_3$ và góc giữa hai vectơ lực $arrow(F)_2$, $arrow(F)_3$ bằng $60°$ (xem hình minh họa bên). Độ lớn hợp lực $arrow(F)=arrow(F)_1+arrow(F)_2+arrow(F)_3$ tác dụng lên vật bằng bao nhiêu niu-tơn (không làm tròn các phép tính trung gian, chỉ làm tròn kết quả cuối cùng đến hàng phần mười)?], figure: forces, figure-align: horizon)
  #q(2, writing-lines: 7, [Cho bảng hình chữ nhật kích thước $2 times 4$ gồm 8 ô vuông đơn vị (xem hình minh họa bên) và bốn màu khác nhau. Người ta tô mỗi ô vuông trong bảng bởi đúng một trong bốn màu đã cho sao cho hai ô bất kỳ chung cạnh thì khác màu, đồng thời cả bốn màu đều được sử dụng ít nhất một lần. Hai cách tô màu được gọi là giống nhau nếu mỗi ô tương ứng của bảng có cùng màu ở cả hai cách tô (không tính đến thứ tự tô các ô). Hỏi có tất cả bao nhiêu cách tô màu phân biệt thỏa mãn yêu cầu trên?], figure: squares(4), figure-align: horizon)
  #q(3, [Một công ty chế biến nông sản có công suất không quá 200 tấn nguyên liệu mỗi tháng. Nếu công ty chế biến $x$ tấn nguyên liệu trong một tháng ($x in NN^*$, $1 <= x <= 200$) thì doanh thu khi bán hết sản phẩm là $R(x)=75x$ (triệu đồng) và công ty phải nộp khoản thuế bằng $10%$ doanh thu.
    #block(width: 100%, breakable: false)[Chi phí sản xuất bình quân cho mỗi tấn nguyên liệu là
    $ G(x)=0","001x^2-0","15x+45+frac(100,x) quad #text[(triệu đồng/tấn)]. $]
    Biết lợi nhuận bằng doanh thu trừ đi thuế và tổng chi phí sản xuất. Lợi nhuận lớn nhất mà công ty đạt được trong một tháng là bao nhiêu triệu đồng?])
  #q(4, [Một hợp tác xã nông nghiệp tại Phú Thọ chế biến hai loại sản phẩm trà đặc sản là Trà xanh và Trà Ô long. Để chế biến 1 kg Trà xanh cần 2 giờ sao sấy và 3 giờ đóng gói, mang lại lợi nhuận 120 nghìn đồng. Để chế biến 1 kg Trà Ô long cần 4 giờ sao sấy và 2 giờ đóng gói, mang lại lợi nhuận 180 nghìn đồng. Trong một tuần, hợp tác xã có tối đa 160 giờ sao sấy và 140 giờ đóng gói. Lợi nhuận lớn nhất mà hợp tác xã có thể thu được trong một tuần từ hai loại trà trên là bao nhiêu nghìn đồng?])
  #q(5, [Cho hình chóp $S.A B C D$ có đáy $A B C D$ là hình vuông cạnh bằng 4. Hình chiếu vuông góc của đỉnh $S$ lên mặt phẳng $(A B C D)$ là trung điểm $H$ của cạnh $A B$, biết $S H=4$ (xem hình minh họa bên). Khoảng cách giữa hai đường thẳng $B D$ và $S C$ bằng bao nhiêu (không làm tròn các phép tính trung gian, chỉ làm tròn kết quả cuối cùng đến hàng phần trăm)?], figure: pyramid, figure-align: horizon)
  #q(6, writing-lines: 12, [Một bảng đèn trang trí hình chữ nhật kích thước $2 times 5$ gồm 10 ô vuông đơn vị (2 hàng và 5 cột, xem hình minh họa). Bạn An chọn ngẫu nhiên 3 ô trong 10 ô để lắp 3 bóng đèn màu đỏ; bạn Bình (độc lập với An) cũng chọn ngẫu nhiên 3 ô trong 10 ô để lắp 3 bóng đèn màu xanh (mỗi ô có thể được cả hai bạn chọn).

    Gọi $P$ là xác suất để cách lắp đèn của hai bạn thỏa mãn đồng thời ba điều kiện sau:
    #block(above: 3.5mm, below: 0pt, list(
      tight: false, spacing: 3.5mm, indent: 1mm,
      [Mỗi bạn đều lắp 3 bóng đèn của mình vào 3 cột khác nhau và trên cả 2 hàng đều có đèn của bạn đó;],
      [Không có ô vuông nào được lắp cả hai màu đèn;],
      [Cả 5 cột của bảng đèn đều có ít nhất một bóng đèn được lắp.],
    ))
    #block(width: 100%, breakable: false, above: 4mm, below: 4mm,
      align(center, squares(5, named: true)))
    Giá trị của $400P$ bằng bao nhiêu?])
]
