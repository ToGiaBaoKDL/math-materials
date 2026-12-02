#import "../figures/diagrams.typ": figures

#let solutions = (
  "bai-hoc-1": [
    Đáp án: $105$.

    Ta có $v (t) = s ' (t) = - 6 t^(2) + 48 t + 9 ⇒ v ' (t) = - 12 t + 48$

    Khi đó $v ' (t) = 0 ⇔ - 12 t + 48 = 0 ⇔ t = 4$.

    #align(center, figures.at("dang-1-cau-1"))

    Do đó vận tốc lớn nhất của vật đạt được bằng $v (4) = 105$.
  ],
  "bai-hoc-2": [
    Chọn A

    Ta có $v (t) = s ' (t) = 2 t - frac(1, 2) t^(2) .$ Suy ra $v ' (t) = 2 - t$ và $v ' (t) = 0 ⇔ t = 2 .$

    #block(sticky: true)[Bảng biến thiên]
    #align(center, figures.at("dang-1-cau-2"))

    Vậy chất điểm đạt vận tốc lớn nhất tại thời điểm $t = 2$ (giây).
  ],
  "bai-hoc-3": [
    Chọn D

    Ta có: $S = t^(3) - 3 t^(2) - 9 t + 2$

    $⇒ cases(display(v = S ' = 3 t^(2) - 6 t - 9), display(a = S'' = 6 t - 6))$

    Khi vận tốc bị triệt tiêu tức $v = 0 ⇔ 3 t^(2) - 6 t - 9 = 0 ⇔ lr(bracket.l vec(t = - 1 < 0, t = 3 lr(( t m )), delim: #none) )$

    Khi đó gia tốc tại thời điểm vận tốc bị triệt tiêu là $a = 6 dot 3 - 6 = 12 lr(( "m/s"^(2) ))$.
  ],
  "bai-hoc-4": [
    Đáp án: $"19,9"$.

    Ta có: $E ' (v) = - "0,000075" v^(2) + "0,006" v$

    $E ' (v) = 0 ⇔ lr(bracket.l mat(v = 0; v = 80, delim: #none) )$.

    #block(sticky: true)[Bảng biến thiên của hàm số $E (v)$ với $20 ≤ v ≤ 120$ như sau:]
    #align(center, figures.at("dang-1-cau-4"))

    Do đó giá trị nhiên liệu hiệu quả nhất là $E (80) = "19,9"$.
  ],
  "bai-hoc-5": [
    Đáp án: 3158.

    Ta có $v (t) = 40 cos lr(( 200 π t - frac(π, 3) )) lr(( "cm" )) = "0,4" cos lr(( 200 π t - frac(π, 3) )) (m)$

    $v (t) = x' (t) = - 80 π sin lr(( 200 π t - frac(π, 3) ))$.

    $m = 100 g = "0,1" "kg"$

    Suy ra: $W = frac(1, 2) dot "0,1" dot lr([ - 80 π sin lr(( 200 π t - frac(π, 3) )) ])^(2) ⇔ W = 320 π^(2) sin^(2) lr(( 200 π t - frac(π, 3) ))$.

    Ta có: $0 ≤ sin^(2) lr(( 200 π t - frac(π, 3) )) ≤ 1 ⇒ 0 ≤ W ≤ 320 π^(2)$.

    $W_(max) = 320 π^(2) ≈ 3158 (J) ⇔ sin^(2) lr(( 200 π t - frac(π, 3) )) = 1 ⇔ cos lr(( 200 π t - frac(π, 3) )) = 0$.

    Vậy động năng đạt giá trị lớn nhất bằng $3158 (J)$.
  ],
  "bai-hoc-6": [
    a) Ta có: $v(t) = s ' ( t ) = lr(( t^(3) - 9 t^(2) + 15 t )) ' = 3 t^(2) - 18 t + 15$

    b) Tập xác định: $D = ℝ$.

    Ta có: $v(t) > 0 ⇔ 3 t^(2) - 18 t + 15 > 0 ⇔ ( t - 1 ) ( t - 5 ) > 0 ⇔ lr(bracket.l mat(t < 1; t > 5, delim: #none) )$

    $v(t) < 0 ⇔ 3 t^(2) - 18 t + 15 < 0 ⇔ ( t - 1 ) ( t - 5 ) < 0 ⇔ 1 < t < 5$

    Chất điểm chuyển động theo chiều dương (sang bên phải) khi $v(t) > 0$, tức là $t ∈ ( 0 ";" 1 ) ∪ ( 5 ";" + ∞ )$.

    Chất điểm chuyển động theo chiều âm (sang bên trái) khi $v(t) < 0$, tức là $1 < t < 5$.
  ],
  "bai-hoc-7": [
    a) Vận tốc tức thời của con tàu ở thời điểm $t$, $v(t)$, là đạo hàm của hàm số $h(t)$ theo thời gian $t$. Hàm số $h(t)$ đã cho là: $h(t) = - "0,01" t^(3) + "1,1" t^(2) - 30 t + 250$

    Để tìm $v(t)$, ta lấy đạo hàm của $h(t)$: $v(t) = h ' ( t ) = - "0,03" t^(2) + "2,2" t - 30$

    Vậy hàm số $v (t)$ biểu diễn vận tốc tức thời của con tàu ở thời điểm $t$ là:

    $v(t) = - "0,03" t^(2) + "2,2" t - 30$

    b) Để xác định liệu vận tốc của con tàu tại thời điểm t = 25 giây có đang tăng hay giảm, chúng ta cần xem xét đạo hàm bậc hai của hàm số $h(t)$, tức là gia tốc của con tàu.

    Gia tốc $a (t)$ là đạo hàm của vận tốc $v (t) ","$ tức là đạo hàm bậc hai của $h (t) :$

    $a(t) = v ' ( t ) = - "0,06" t + "2,2"$

    Tại thời điểm $t = 25$ giây, gia tốc của con tàu là: $a(25) = - "0,06" dot 25 + "2,2" = - "1,3" "km/s"^(2)$

    Vi gia tốc $a (25) < 0$, nên vận tốc của con tàu tại thời điểm $t = 25$ giây đang giảm.
  ],
  "bai-hoc-8": [
    Đáp án: 83

    Tổng chi phí an sinh xã hội là:

    $f(t) = P (t) ⋅ C (t) = frac(120, 1 + "0,2" e^(- "0,06" t)) ⋅ lr(( 25 - 20 e^(- "0,05" t) ))$

    Ta có:

    $f ' (t) = frac("1,44" ⋅ e^(- "0,06" t), lr(( 1 + "0,2" e^(- "0,06" t) ))^(2)) ⋅ lr(( 25 - 20 e^(- "0,05" t) )) + frac(120 ⋅ e^(- "0,05" t), 1 + "0,2" e^(- "0,06" t))$

    $⇒ f ' ( 7 ) = 83$

    Vậy tốc độ thay đổi của tổng chi phí an sinh xã hội toàn quốc (nghìn tỷ đồng/năm) vào đầu năm 2030 là 83.
  ],
  "bai-hoc-9": [
    Đáp án: 99.

    Tại thời điểm $t = 0$ quần thể có $20$ tế bào nên $P (0) = 20 ⇔ frac(a, b + 1) = 20 ⇔ a = 20 lr(( b + 1 )) quad "(1)"$.

    Tốc độ gia tăng tại thời điểm $t$ là $P' (t) = frac(a dot "0,75" dot e^(- "0,75" t), lr(( b + e^(- "0,75" t) ))^(2))$.

    Theo bài ra tốc độ gia tăng là $12$ tế bào/giờ nên $P' (0) = 12 ⇔ frac(a dot "0,75", lr(( b + 1 ))^(2)) = 12 quad "(2)"$.

    Thay $a$ từ (1) vào (2) ta được $frac(20 lr(( b + 1 )) dot "0,75", lr(( b + 1 ))^(2)) = 12 ⇔ b = frac(1, 4) = "0,25"$, suy ra $a = 25$.

    Ta thu được hàm số $P (t) = frac(25, "0,25" + e^(- "0,75" t))$.

    Tại thời điểm $t = 8$ giờ số lượng tế bào của quần thể là $P (8) = frac(25, "0,25" + e^(- "0,75" dot 8)) ≈ 99$.

    Vậy số lượng của quần thể tại thời điểm $t = 8$ giờ xấp xỉ bằng $99$ tế bào.
  ],
  "bai-hoc-10": [
    Ta có: $f ′ ( t ) = frac(- 5000 lr(( 1 + 5 e^(- t) )) ′, lr(( 1 + 5 e^(- t) ))^(2)) = frac(25000 e^(- t), lr(( 1 + 5 e^(- t) ))^(2))$

    Tốc độ bán hàng là lớn nhất khi $f ′ ( t )$ lớn nhất.

    Đặt $h(t) = frac(25000 e^(- t), lr(( 1 + 5 e^(- t) ))^(2))$.

    $h ′ ( t ) = frac(- 25000 e^(- t) lr(( 1 + 5 e^(- t) ))^(2) - 2 ⋅ lr(( - 5 e^(- t) )) ⋅ lr(( 1 + 5 e^(- t) )) ⋅ 25000 e^(- t), lr(( 1 + 5 e^(- t) ))^(4))$

    $= frac(- 25000 e^(- t) lr(( 1 + 5 e^(- t) )) lr(( 1 + 5 e^(- t) - 10 e^(- t) )), lr(( 1 + 5 e^(- t) ))^(4)) = frac(- 25000 e^(- t) lr(( 1 - 5 e^(- t) )), lr(( 1 + 5 e^(- t) ))^(3))$

    $h ′ ( t ) = 0 ⇔ frac(- 25000 e^(- t) lr(( 1 - 5 e^(- t) )), lr(( 1 + 5 e^(- t) ))^(3)) = 0$ $⇔ 1 - 5 e^(- t) = 0 ⇔ e^(- t) = frac(1, 5) ⇔ t = ln 5 ( "tm" )$

    #block(sticky: true)[Ta có bảng biến thiên với $t ∈ [ 0 ";" + ∞ )$:]
    #align(center, figures.at("dang-2-cau-10"))

    Vậy sau khi phát hành khoảng $ln 5 ≈ "1,6"$ năm thì thì tốc độ bán hàng là lớn nhất.
  ],
  "bai-hoc-11": [
    a) Sau $t$ phút, ta có: khối lượng muối trong bể là $25 dot 30 dot t = 750 t$ (gam); thể tích của lượng nước trong bể là $5000 + 25 t$ (lít). Vậy nồng độ muối sau $t$ phút là

    $f(t) = frac(750 t, 5000 + 25 t) = frac(30 t, 200 + t) ( "gam/lít " ) .$

    b) Ta có:

    $
      lim_(t → +infinity) f(t) &= lim_(t → +infinity) (30t)/(200 + t) \
                               &= lim_(t → +infinity) lr((30 - 6000/(200+t))) = 30.
    $

    Vậy đường thẳng $y = 30$ là tiệm cận ngang của đồ thị hàm số $f(t)$ (Hình).

    #align(center, figures.at("do-thi-nong-do"))

    c) Ta có đồ thị hàm số $y = f(t)$ nhận đường thẳng $y = 30$ làm tiệm cận ngang, tức là

    khi $t$ càng lớn thì nồng độ muối trong bể sẽ tiến gần đến mức 30 (gam/lít). Lúc đó, nồng độ muối trong bể sẽ gần như bằng nồng độ muối trong nước muối được bơm vào bể.
  ],
  "bai-hoc-12": [
    a) Khối lượng dung dịch trong cốc sau khi trộn $x ( "ml" ) "KOH"$ từ bình chứa là: $m = 30 dot 100 + 8 x = 8 x + 3000 ( "mg" )$

    Thể tích dung dịch trong cốc sau khi trộn $x ( "ml" ) "KOH"$ từ bình chứa là: $V = 30 + x ( "ml" )$

    Nồng độ $"KOH"$ trong cốc sau khi trộn $x lr(( "ml" ))$ từ bình chứa là:

    $C(x) = frac(m, V) = frac(8 x + 3000, 30 + x) ( "mg/ml" )$

    b) Xét hàm số $y = C(x) = frac(8 x + 3000, x + 30)$ với $x ≥ 0$.

    $C ' ( x ) = frac(- 2760, ( x + 30 )^(2)) < 0 "," ∀ x ≥ 0$

    Hàm số nghịch biến trên $( 0 ";" + ∞ )$.

    Hàm số không có cực trị.

    $limits(lim)_(x → + ∞) C(x) = limits(lim)_(x → + ∞) frac(8 x + 3000, x + 30) = 8 .$

    Do đó, đồ thị hàm số $y = C(x) = frac(8 x + 3000, x + 30)$ nhận đường thẳng $y = 8$ làm tiệm cận ngang (phần bên phải trục $O y$)

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("nong-do-koh"))

    Dựa vào bảng biến thiên ta thấy, nồng độ $"KOH"$ trong cốc giảm theo $x$ nhưng luôn lớn hơn $8 "mg/ml"$
  ],
  "tu-luyen-1": [
    Ta có: $v(t) = s ' ( t ) = - 3 t^(2) + 12 t + 1$.

    Nhận xét: $v(t)$ có đồ thị là một parabol nên trong $5 s$ đầu tiên vận tốc tức thời cúa chất điểm đạt giá trị lớn nhất bằng $13$ tại $t = 2 s$.
  ],
  "tu-luyen-2": [
    Có: $v = s ' = - 3 t^(2) + 12 t + 17$

    Ta đi tìm giá trị lớn nhất của $v = - 3 t^(2) + 12 t + 17$ trên Khoảng $lr(( 0 ";" 8 ))$

    $v ' = - 6 t^(2) + 12$, $v ' = 0 ⇒ t = 2$

    BBT:

    #align(center, figures.at("tu-luyen-2"))

    Vậy vận tốc lớn nhất trong khoảng 8 giây đầu tiên là: $29 "m/s"$.
  ],
  "tu-luyen-3": [
    $v(t) = s ' ( t ) = 2 t e^(t^(2) + 3) + 2 e^(3 t + 1) + 6 t e^(3 t + 1) ⇒ v(1) = 2 e^(4) + 2 e^(4) + 6 e^(4) = 10 e^(4) ( "km/s" )$
  ],
  "tu-luyen-4": [
    Xét hàm số: $h(t) = 2 + "24,5" t - "4,9" t^(2)$.

    Tập xác định của hàm số là $ℝ$.

    Ta có: $h ' ( t ) = - "9,8" t + "24,5" ";" h ' ( t ) = 0 ⇔ - "9,8" t + "24,5" = 0 ⇔ t = frac(5, 2)$

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("do-cao"))

    Từ bảng biến thiên ta có:

    Hàm số đạt cực đại tại $t = frac(5, 2)$

    Vậy thời điểm vật đạt độ cao lớn nhất là $t = frac(5, 2)$ giây
  ],
  "tu-luyen-5": [
    Tập xác định: $D = ℝ$.

    Ta có: $v ' ( t ) = 3 × "0,001320" t^(2) - 2 × "0,09029" t$.

    Nhận xét $a(t) = v ' ( t ) = 0 ⇔ lr(bracket.l mat(t = 0; t ≈ "46,23", delim: #none) )$.

    #align(center, figures.at("tu-luyen-5"))

    Vậy gia tốc tàu con thoi tăng trong khoảng $"46,23"$ s đầu tiên.
  ],
  "tu-luyen-6": [
    Đk: $x ∈ lr([ 0 ";" 15 ])$. (vì độ giảm huyết áp không thể là số âm)

    Có $G' (x) = "0,035" lr([ 2 x lr(( 15 - x )) - x^(2) ]) = "0,105" x lr(( 10 - x )) = 0 ⇔ lr(bracket.l vec(x = 0, x = 10, delim: #none) )$.

    $G (0) = 0$; $G (10) = frac(35, 2)$; $G (15) = 0$.

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("tu-luyen-6"))

    Vậy huyết áp bệnh nhân giảm nhiều nhất khi tiêm cho bệnh nhân liều $x = 10$ miligam.
  ],
  "tu-luyen-7": [
    Chọn C

    Gọi $v (t) = f (t) ⇒ a (t) = f' (t)$

    #block(sticky: true)[Ta có bảng biến thiên]
    #align(center, figures.at("tu-luyen-7"))

    Vận tốc lớn nhất tại thời điểm $t = 2$.
  ],
  "tu-luyen-8": [
    a) Với $0 ≤ t ≤ 12$ ta có:

    $N ' ( t ) = - 3 t^(2) + 24 t "," N ' ( t ) = 0 ⇔ - 3 t^(2) + 24 t = 0 ⇔ lr(bracket.l mat(t = 0 ( t m ); t = 8 ( t m ), delim: #none) )$

    Ta có: $N(0) = 0 "," N(8) = - 8^(3) + 12 dot 8^(2) = 256 "," N(12) = - 12^(3) + 12 dot 12^(2) = 0$

    Do đó, số người tối đa bị nhiễm bệnh ở địa phương là 256 người trong 12 tuần đầu.

    b) Hàm số biểu thị tốc độ độ lây lan của virus là: $N ' ( t ) = - 3 t^(2) + 24 t$

    Đặt $f(t) = - 3 t^(2) + 24 t$, với $0 ≤ t ≤ 12$

    Ta có: $f ' ( t ) = - 6 t + 24 "," f ' ( t ) = 0 ⇔ t = 4 ( t m )$

    $f(0) = 0 "," f(4) = - 3 dot 4^(2) + 24 dot 4 = 48 "," f(12) = - 3 dot 12^(2) + 24 dot 12 = - 144$

    Do đó, virus sẽ lây lan nhanh nhất khi $t = 4$ (tuần thứ 4).
  ],
  "tu-luyen-9": [
    Chọn D

    Ta có: $x (p) = frac(25000, p) - 100$ $⇒ x' (p) = - frac(25000, p^(2)) < 0$, với mọi $p ∈ lr(( 0 ";" 250 ))$.

    Do đó hàm số luôn nghịch biến trên khoảng $lr(( 0 ";" 250 ))$.

    Vậy số lượng sản phẩm bán ra luôn giảm khi giá bán tăng.
  ],
  "tu-luyen-10": [
    Chọn A

    Xét hàm $V ' = frac(9, 10) t^(2) - frac(1, 100) t^(3) lr(( 0 ≤ t ≤ 90 ))$

    $V ' ' = frac(9, 5) t - frac(3, 100) t^(2) ⇒ V ' ' = 0 "khi " t = 0 "," t = 60$

    Dựa vào bảng biến thiên, Ta có hàm số V’ đồng biến trên (0;60), nghịch biến trên (60;90).
  ],
  "tu-luyen-11": [
    a) Ta có: $f(52) = frac(26 ⋅ 52 + 10, 52 + 5) = frac(1362, 57) ≈ "23,895"$ (nghìn người).

    Vậy số dân của thị trấn vào năm 2022 khoảng 23895 người.

    b) 1) Sự biến thiên

    - Giới hạn tại vô cực và đưởng tiệm cận ngang:

    $limits(lim)_(t → + ∞) f(t) = 26$. Do đó, đường thẳng $y = 26$ là tiệm cận ngang của đồ thị hàm số.

    - $f' ( t ) = frac(120, ( t + 5 )^(2)) > 0$ với mọi $t ≥ 0$.

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("tu-luyen-11"))

    Hàm số đồng biến trên nửa khoảng $[ 0 ";" + ∞ )$.Hàm số không có cực trị.

    2) Đồ thị

    - Giao điểm của đồ thịvới trục tung: $( 0 ";" 2 )$.

    Đồ thị hàm số đi qua điểm $( 1 ";" 6 )$. Vậy đồ thị hàm số $y = f(t) = frac(26 t + 10, t + 5)$, $t ≥ 0$ được cho ở Hình 26.

    #align(center, figures.at("do-thi-dan-so"))

    c) - Tốc độ tăng dân số vào năm 2022 của thị trấn là: $f' ( 52 ) = frac(120, ( 52 + 5 )^(2)) = frac(40, 1083) .$

    - Ta có: $f' ( t ) = "0,192" ⇔ frac(120, ( t + 5 )^(2)) = "0,192" ⇔ ( t + 5 )^(2) = 625 ⇔ t = 20 ( "do " t ≥ 0 ) .$

    Vậy vào năm 1990, thì tốc độ tăng dân số là 0,192 nghìn người/năm.
  ],
  "tu-luyen-12": [
    #grid(columns: (1fr,) * 4, [a) Đúng], [b) Đúng], [c) Đúng], [d) Đúng])

    a) Vào đầu năm 2000, ta có $t = 10$; $f(10) = 14$.

    Vậy số dân của thị trấn vào đầu năm 2000 là 14 nghìn người.

    - Vào đầu năm 2005, ta có $t = 25 ";" f(25) ≈ "19,57"$.

    Số dân của thị trấn vào đầu năm 2005 là 19,57 nghìn người.

    b) $f ' ( t ) = frac(260, ( t + 10 )^(2))$ với mọi $t > 0 ";" f(t)$ liên tục trên $[ 0 ";" + ∞ )$

    (vì liên tục trên khoảng $( - 10 ";" + ∞ )$)

    Vậy hàm số đồng biến trên $[ 0 ";" + ∞ )$.

    c) Tốc độ tăng dân số vào đâu năm 2002 là $f ' ( 12 ) = frac(260, 22^(2)) = "0,54" ( "do " t = 2002 - 1990 = 12 ) .$

    - Tốc độ tăng dân số được dự kiến vào năm 2008 của thị trấn là:

    $f ' ( 18 ) = frac(260, 28^(2)) ≈ "0,33" ( "do " t = 2008 - 1990 = 18 ) .$

    d) Ta có

    $vec(f ' ( t ) = "0,125" ⇔ frac(260, ( t + 10 )^(2)) = "0,125" ⇔ t + 10 = sqrt(frac(260, "0,125")) ≈ 46, ⇒ t ≈ 36 ., delim: #none)$

    Vậy vào năm 2026, tốc độ tăng dân số của thị trấn là 0,125.
  ],
  "tu-luyen-13": [
    a) Đúng. $G' ( t ) = 90 t - 3 t^(2)$.

    b) Sai. $G(0) = 0 ";" G (15) = 6750$.

    c) Sai. Tốc độ truyền bệnh tăng trong khoảng $lr(( 0 ";" 30 ))$

    d) Đúng. Tốc độ truyền bệnh tại thời điểm $t$ là: $G' ( t ) = 90 t - 3 t^(2)$

    $⇒ G'' (t) = 90 - 6 t ⇒ G'' (t) = 0 ⇔ t = 15$.

    #block(sticky: true)[Ta có bảng biến thiên]
    #align(center, figures.at("tu-luyen-13"))

    Dựa vào bảng biến thiên ta có tốc độ truyền bệnh lớn nhất vào ngày thứ 15.
  ],
  "tu-luyen-14": [
    a) Đúng. Ta có $v (t) = s' (t) = 3 t^(2) - 14 t + 11$.

    $v (4) = 3 dot 4^(2) - 14 dot 4 + 11 = 3 > 0 .$

    b) Sai. Ta có $v' (t) = 6 t - 14 > 0 ⇔ t > frac(7, 3)$. Do đó vận tốc chất điểm tăng trong khoảng $lr(( frac(7, 3) ";" + ∞ ))$.

    #block(sticky: true)[c) Sai. Ta có bảng biến thiên hàm $v (t)$ như sau:]
    #align(center, figures.at("tu-luyen-14"))

    Trong khoảng 10 giây đầu tiên, vận tốc lớn nhất đạt 171 (mét/giây).

    d) Đúng. Ta có gia tốc $a (t) = v' (t) = 6 t - 14 = 0 ⇔ t = frac(7, 3)$.

    Quãng đường chất điểm đi được thời điểm gia tốc triệt tiêu là $frac(223, 27)$ (mét).
  ],
  "tu-luyen-15": [
    a) Đúng. Đổi $"88,2" "km/h" = "24,5" "m/s"$.

    Theo giả thiết ta có $h (0) = 2 ⇒ c = 2$.

    Vận tốc của vật tại thời điểm t giây là $v(t) = h ' (t) = 2 a t + b$.

    Có $v (0) = "24,5" "m/s" ⇒ b = "24,5"$

    Sau 1 giây kể từ lúc được phóng lên vận tốc của vật đạt được là $"14,7" "m/s"$ nên ta có $v (1) = "14,7" ⇒ 2 a dot 1 + b = "14,7" ⇒ a = - "4,9"$ ( vì $b = "24,5"$).

    Suy ra $h (t) = 2 + "24,5" t - "4,9" t^(2)$.

    Vậy ta có độ cao đạt được của vật sau 2 giây là $h (2) = "31,4" "m"$.

    b) Sai. Xét hàm số: $h (t) = 2 + "24,5" t - "4,9" t^(2)$. Tập xác định của hàm số là $ℝ$.

    Ta có: $h' (t) = - "9,8" t + "24,5" ";" h' (t) = 0 ⇔ - "9,8" t + "24,5" = 0 ⇔ t = frac(5, 2)$

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("do-cao"))

    Từ bảng biến thiên ta thấy hàm số đạt cực đại tại $t = frac(5, 2)$

    Vậy thời điểm vật đạt độ cao lớn nhất là $t = frac(5, 2)$ giây.

    c) Sai. Vật tăng tốc khi $v (t) = - "9,8" t + "24,5" > 0 ⇔ t < frac(5, 2)$. Do đó vật tăng tốc trong khoảng

    thời gian từ 0 đến $"2,5"$ giây.

    d) Đúng. Theo ý nghĩa cơ học của đạo hàm, vận tốc của vật là $v (t) = h' (t) = "24,5" - "9,8" t lr(( "m/s" ))$

    Vật chạm đất khi độ cao bằng 0, tức là $h = 2 + "24,5" t - "4,9" t^(2) = 0$ hay $t_(0) = frac(35 + 3 sqrt(145), 14) ≈ "5,08"$ (giây).

    Vận tốc của vật lúc chạm đât là $v lr(( t_(0) )) = "24,5" - "9,8" ⋅ t_(0) = - "25,29" lr(( "m/s" ))$.
  ],
  "tu-luyen-16": [
    a) Sai. Với $t = 4$ thì $N (4) = 176$.

    Vậy số người bị nhiễm bệnh ở địa phương đó ở tuần thứ $4$ là $17600$ người.

    b) Đúng. Ta cần tìm giá trị lớn nhất của $N (t)$.

    Ta có: Hàm số $N (t)$ xác định và liên tục trên $lr([ 0 ";" 15 ])$.

    $N' (t) = - 3 t^(2) + 30 t$.

    $N' (t) = 0 ⇔ lr(bracket.l vec(t = 0, t = 10, delim: #none) )$.

    $N (0) = 0$, $N (10) = 500$, $N (15) = 0$.

    Do đó, số người tối đa bị nhiễm bệnh ở địa phương đó là $50000$ người.

    c) Đúng. Tốc độ lây lan của virus (còn gọi là tốc độ truyền bệnh) được biểu thị bằng hàm số $N' (t) = - 3 t^(2) + 30 t$.

    Ta có: $N' (3) = 63$, $N' (2) = 48$. Suy ra $N' (3) > N' (2)$ nên tốc độ lây lan của virus ở tuần thứ $3$ lớn hơn tuần thứ $2$.

    d) Sai. Ta cần tìm giá trị lớn nhất của $N' (t)$.

    Ta có: Hàm số $N' (t)$ xác định và liên tục trên $lr([ 0 ";" 15 ])$.

    Ta có: $N'' (t) = - 6 t + 30$.

    $N'' (t) = 0 ⇔ t = 5$.
  ],
  "tu-luyen-17": [
    a) Đúng.

    Sau 1 giờ, nồng độ oxy trong nước là: $f (1) = 5 - frac(15 dot 1, 9 dot 1^(2) + 1) =$ $"3,5" lr(( "mg/l" ))$

    b) Sai.

    Ta có $limits(lim)_(t → + ∞) f (t) = limits(lim)_(t → + ∞) lr(( 5 - frac(15 t, 9 t^(2) + 1) )) = 5$

    Do đó nồng độ oxy trong hồ nước không thể vượt quá $5 lr(( "mg/l" ))$

    c) Đúng

    Xét $f(t) = 5 - frac(15 t, 9 t^(2) + 1)$ trên nửa đoạn $[ 0 ";" + ∞ )$

    $f ' ( t ) = frac(135 t^(2) - 15, lr(( 9 t^(2) + 1 ))^(2)) = 0 ⇔ lr(bracket.l mat(x = frac(1, 3); x = - frac(1, 3) ( "loai" ), delim: #none) )$

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, figures.at("tu-luyen-17"))

    Từ bảng biến thiên, ta thấy $min_([ 0 ";" + ∞ )) f(t) = f lr(( frac(1, 3) )) = frac(5, 2)$ và $max_([ 0 ";" + ∞ )) f(t) = f(0) = 5$

    d) Đúng

    Vậy vào các thời điểm $t = frac(1, 3)$ giờ thì nồng độ oxygen trong nước thấp nhất là $"2,5" lr(( "mg/l" ))$.
  ],
)
