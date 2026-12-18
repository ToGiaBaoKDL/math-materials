#import "/templates/theme.typ": palette
#import "../figures/lesson.typ": bbt-cong, bbt-thang, cong-parabol-toa-do, hanh-lang-giai, mat-cat-go
#import "../figures/homework.typ": ao-choi-toa-do, bbt-ngo-oto, bbt-tha-beo, bong-ro-toa-do, cong-vien-toa-do, elip-tru-toa-do, ngo-oto-toa-do, san-van-dong-1, san-van-dong-2

#let solutions = (
  "bai-hoc-1": [
    *Đáp án:* 7,02.

    #v(2mm)
    #align(center, hanh-lang-giai)
    #v(2mm)

    Kẻ $C H$ vuông góc với chân bức tường $lr(( T_(1) ))$.

    Kẻ $C K$ vuông góc với chân bức tường $lr(( T_(2) ))$.

    Đặt $hat(C A H) = x$ với $x ∈ lr(( 0 ";" frac(π, 2) ))$.

    Suy ra $hat(B C K) = x$ (2 góc đồng vị)

    Xét $Δ C H A$ vuông tại $H$ có $A C = frac(H C, sin x) = frac(3, sin x)$.

    Xét $Δ C K B$ vuông tại $K$ có $B C = frac(K C, cos x) = frac(2, cos x)$.

    Suy ra $A B = A C + B C = frac(3, sin x) + frac(2, cos x)$.

    Đặt $f lr(( x )) = frac(3, sin x) + frac(2, cos x)$ với $x ∈ lr(( 0 ";" frac(π, 2) ))$.

    Ta có $f' lr(( x )) = - frac(3 cos x, sin^(2) x) + frac(2 sin x, cos^(2) x)$.

    $ f' lr(( x )) = 0 &⇔ - frac(3 cos x, sin^(2) x) + frac(2 sin x, cos^(2) x) = 0 ⇔ frac(2 sin x, cos^(2) x) = frac(3 cos x, sin^(2) x) \
      &⇔ frac(sin^(3) x, cos^(3) x) = frac(3, 2) ⇔ tan^(3) x = frac(3, 2) ⇔ tan x = root(3, frac(3, 2)) . $

    Suy ra phương trình $f' lr(( x )) = 0$ có nghiệm duy nhất trong $lr(( 0 ";" frac(π, 2) ))$ là $x = arctan root(3, frac(3, 2)) ≈ "0,85"$.

    Ta có $f lr(( arctan root(3, frac(3, 2)) )) ≈ "7,02"$ và $limits(lim)_(x → 0^(+)) f lr(( x )) = + ∞$; $limits(lim)_(x → frac(π, 2)^(-)) f lr(( x )) = + ∞$.

    Vậy giá trị nhỏ nhất của hàm số $f lr(( x )) = frac(3, sin x) + frac(2, cos x)$ trên khoảng $lr(( 0 ";" frac(π, 2) ))$ là $f lr(( arctan root(3, frac(3, 2)) )) ≈ "7,02"$.

    Vậy chiều dài tối thiểu của thanh sào $A B$ xấp xỉ $"7,02"$ mét.
  ],
  "bai-hoc-2": [
    #set par(spacing: 3.7mm)
    *Trả lời*: $"5,59"$

    Đặt $H C = x > 0$. Suy ra $B C = x + "0,5"$.

    Áp dụng định lí Thales, ta có $frac(H C, B C) = frac(M H, A B) = frac(x, x + "0,5") .$

    Vậy $A B = frac(4 ( x + "0,5" ), x)$.

    Do tam giác $A B C$ vuông tại $B$ nên suy ra $A C^(2) = A B^(2) + B C^(2) = ( x + "0,5" )^(2) + frac(16 ( x + "0,5" )^(2), x^(2)) .$

    Ra rút ra $A C^(2) = frac(( x + "0,5" )^(2) lr(( x^(2) + 16 )), x^(2)) .$

    Đặt $f ( x ) = frac(x^(4) + x^(3) + frac(65, 4) x^(2) + 16 x + 4, x^(2)) ( x > 0 )$.

    Bài toán trở thành tìm $min f ( x )$ với $x > 0$.

    Ta có

    $ f ' ( x ) &= frac(lr(( 4 x^(3) + 3 x^(2) + frac(65, 2) x + 16 )) x^(2) - 2 x lr(( x^(4) + x^(3) + frac(65, 4) x^(2) + 16 x + 4 )), x^(4)) \
      ⇔ f ' ( x ) &= frac(2 x^(4) + x^(3) - 16 x - 8, x^(3)) . $

    Vậy $f ' ( x ) = 0 ⇔ ( x - 2 ) ( 2 x + 1 ) lr(( x^(2) + 2 x + 4 )) = 0$ $⇔ lr(bracket.l mat(x = 2 > 0; x = - frac(1, 2) < 0 ., delim: #none) )$

    Lập bảng biến thiên, ta có

    #v(2mm)
    #align(center, bbt-thang)
    #v(2mm)

    Dựa vào bảng biến thiên, ta có $limits(min)_(x > 0) f ( x ) = f ( 2 ) = frac(125, 4) .$

    Do đó, ta có $min A C = sqrt(frac(125, 4)) = frac(5 sqrt(5), 2) ≈ "5,59"$.
  ],
  "bai-hoc-3": [
    Xây dựng mô hình như hình vẽ

    #v(1mm)
    #align(center, mat-cat-go)
    #v(1mm)

    Vì $O A H$ là tam giác vuông cân tại $H$ nên ta được $O H = H A = H B = 10 sqrt(2)$.

    Xem phần còn lại của tấm bìa là phần đồ thị bên trên $A B$ của đường tròn $y = sqrt(20^(2) - x^(2))$

    Gọi $P lr(( a ";" b )) "," 0 < a < 10 sqrt(2)$ với $b = sqrt(20^(2) - a^(2))$.

    Ta có diện tích tấm bìa hình chữ nhật được cắt ra là $S_(M N P Q) = 2 a . lr(( sqrt(400 - a^(2)) - 10 sqrt(2) ))$.

    Xét hàm số $f lr(( x )) = 2 x . lr(( sqrt(400 - x^(2)) - 10 sqrt(2) )) "," x ∈ lr(( 0 ";" 10 sqrt(2) ))$.

    Ta có đạo hàm

    $ bold(f' lr(( x )) = 2 lr(( sqrt(400 - x^(2)) - 10 sqrt(2) )) - frac(2 x^(2), sqrt(400 - x^(2))) = frac(800 - 4 x^(2) - 20 sqrt(2) sqrt(400 - x^(2)), sqrt(400 - x^(2)))) $

    $ bold(f' lr(( x )) = 0 ⇔ 800 - 4 x^(2) - 20 sqrt(2) sqrt(400 - x^(2)) = 0 ⇔ 5 sqrt(2) sqrt(400 - x^(2)) = 200 - x^(2)) $

    $ bold(50 lr(( 400 - x^(2) )) = 40000 - 400 x^(2) + x^(4)) &bold(⇔ x^(4) - 350 x^(2) + 20000 = 0) \
      &bold(⇔ lr(bracket.l vec(x^(2) = frac(350 + sqrt(42500), 2), x^(2) = frac(350 - sqrt(42500), 2), delim: #none) )) $

    Với điều kiện đã cho ta được $x = sqrt(175 - sqrt(10625))$

    Do đó $max S_(M N P Q) = 2 sqrt(175 - sqrt(10625)) . lr(( sqrt(400 - lr(( 175 - sqrt(10625) ))) - 10 sqrt(2) ))$

    $= sqrt(175 - sqrt(10625)) lr(( sqrt(225 + sqrt(10625)) - 10 sqrt(2) )) ≈ "67,3499" lr(( "cm"^(2) ))$.

    #v(0.8mm)
    #align(center, box(stroke: 0.7pt + palette.primary, radius: 1.8mm, inset: (x: 4mm, y: 2mm))[*Đáp án:* $"67,3"$])
  ],
  "bai-hoc-4": [
    Chọn hệ trục tọa độ Oxy với gốc O, chiều dương trục hoành là tia OC, chiều dương trục tung là tia OE, đơn vị hai trục là đơn vị độ dài (1 m).

    Khi đó ta có phương trình parabol là: $y = frac(- 3, 25) x^(2) + 48$ và phương trình đường tròn tâm $I lr(( 48 ";" 30 ))$, bán kính $R = 9$ là: $( x - 48 )^(2) + ( y - 30 )^(2) = 81$.

    Xét điểm $M lr(( a ";" frac(- 3, 25) x^(2) + 48 ))$ với $0 ≤ a ≤ 20$ nằm trên parabol thì khoảng cách từ đường tròn đến parabol là $d = M I - R = sqrt(( 48 - a )^(2) + lr(( frac(- 3, 25) a^(2) + 48 - 30 ))^(2)) - 9$

    Khảo sát hàm số ta tìm được khoảng cách ngắn nhất xấp xỉ: $"25,2" lr(( "m" ))$.
  ],
  "bai-hoc-5": [
    *Đáp án:* $"17,4"$.

    #v(2mm)
    #align(center, cong-parabol-toa-do)
    #v(2mm)

    Trong hệ trục toạ độ $O x y$ như hình vẽ, chiếc cổng hình parabol có phương trình $y = - x^(2) + 9$

    Xe chở hàng có thể đi qua được cổng nếu điểm $P$ thuộc parabol với hoành độ điểm $P$ bằng $a "," a ∈ lr(( 0 ";" 3 ))$. Khi đó tung độ của điểm $P$ bằng $- a^(2) + 9$ và $cases(display(M N = 2 a), display(N P = - a^(2) + 9 - 1 = - a^(2) + 8))$

    Diện tích của hình chữ nhật là $S = M N . N P = 2 a . lr(( - a^(2) + 8 )) = - 2 a^(3) + 16 a$

    Ta có: $S' = - 6 a^(2) + 16 = 0 ⇔ a = ± frac(2 sqrt(6), 3)$. Do $a ∈ lr(( 0 ";" 3 ))$ nên $a = frac(2 sqrt(6), 3)$.

    #v(2mm)
    #align(center, scale(115%, reflow: true, bbt-cong))
    #v(2mm)

    Khi đó $S_(max) = S lr(( frac(2 sqrt(6), 3) )) ≃ "17,4" lr(( m^(2) ))$.
  ],
  "tu-luyen-1": [
    #set par(spacing: 4.9mm)
    *Trả lời:* $bold(125)$

    Đặt $A P = a$, $A Q = b$ $lr(( a "," b > 0 ))$. Gọi $E "," F$ lần lượt là hình chiếu vuông góc của $K$ xuống $A B "," A C$. Suy ra $K E = 1 "," K F = 8$.

    Ta có: $frac(K E, A Q) = frac(P K, P Q)$; $frac(K F, A P) = frac(Q K, P Q)$ $⇒ frac(K F, A P) + frac(K E, A Q) = 1$ hay $frac(8, a) + frac(1, b) = 1$.

    Vì $frac(8, a) + frac(1, b) = 1$ $⇒ b = frac(a, a - 8)$ với $a > 8$. Khi đó $T = P Q^(2) = a^(2) + b^(2) = a^(2) + lr(( frac(a, a - 8) ))^(2) "," a > 8$.

    Xét hàm số $f lr(( a )) = a^(2) + lr(( frac(a, a - 8) ))^(2)$ với $a > 8$.

    Ta có $f' lr(( a )) = 2 a + frac(2 a, a - 8) . frac(- 8, lr(( a - 8 ))^(2))$ $= frac(2 a lr([ lr(( a - 8 ))^(3) - 8 ]), lr(( a - 8 ))^(3))$; $f' lr(( a )) = 0$ $⇒ a = 10$.

    #block(breakable: false, width: 100%)[
      BBT:

      #v(2mm)
      #align(center, bbt-tha-beo)
    ]
    #v(2mm)

    Vậy GTNN của $f lr(( a ))$ là $125$ khi $a = 10$.

    Giá trị của $T^(2)$ là $125$.
  ],
  "tu-luyen-2": [
    #set par(spacing: 4.2mm)
    #block(sticky: true)[Chọn hệ trục toạ độ như hình vẽ]

    #v(2mm)
    #align(center, scale(135%, reflow: true, cong-vien-toa-do))
    #v(2mm)

    Khi đó $A lr(( 0 ";" 0 )) "," H lr(( 0 ";" 40 )) "," P lr(( 20 ";" 0 )) "," Q lr(( 20 ";" 60 )) "," M lr(( 50 ";" 0 )) "," F lr(( 100 ";" 60 ))$

    Phương trình đường cong có dạng $y = a x^(3) + b x^(2) + c x + d$

    Ta có $y ' = 3 a x^(2) + 2 b x + c$

    Vì $H lr(( 0 ";" 40 )) "," F lr(( 100 ";" 60 ))$ thuộc đồ thị hàm số nên ta có

    $ cases(display(d = 40), display(1000000 a + 10000 b + 100 c + d = 60)) quad "(1)" $

    Vì $Q lr(( 20 ";" 60 ))$ là điểm cực trị của đồ thị hàm số nên ta có

    $ cases(display(y lr(( 20 )) = 60), display(y ' lr(( 20 )) = 0)) ⇔ cases(display(8000 a + 400 b + 20 c + d = 60), display(1200 a + 40 b + c = 0)) quad "(2)" $

    Từ (1) và (2) ta có hệ

    $ cases(display(d = 40), display(1000000 a + 10000 b + 100 c + d = 60), display(8000 a + 400 b + 20 c + d = 60), display(1200 a + 40 b + c = 0)) ⇔ cases(display(a = 1 \/ 2000), display(b = - 7 \/ 100), display(c = 11 \/ 5), display(d = 40)) \
      ⇒ y = frac(1, 2000) x^(3) - frac(7, 100) x^(2) + frac(11, 5) x + 40 $

    Khi đó với $x = 50 ⇒ y = "37,5" ⇒ I lr(( 50 ";" "37,5" )) ⇒ I M = "37,5" ";" I N = "42,5"$

    Tổng số tiền mắc dây đèn trang trí là

    $T = "42,5" . 140000 + "37,5" . 180000 = 12700000$ đồng $= "12,7"$ triệu đồng.
  ],
  "tu-luyen-3": [
    #block(breakable: false, width: 100%)[
      *Chọn B*

      #v(2mm)
      #align(center, scale(110%, reflow: true, bong-ro-toa-do))
    ]
    #v(1mm)

    Chọn hệ trục tọa độ $O x y$ như hình vẽ

    Gọi parabol $lr(( P )) : y = a x^(2) + b x + c "," lr(( a ≠ 0 ))$

    $ cases(reverse: #true, display(E lr(( 0 ";" 3 )) ∈ lr(( P )) ⇒ c = 3), display(D lr(( 4 ";" 3 )) ∈ lr(( P )) ⇒ 16 a + 4 b + c = 3), display(C lr(( 5 ";" "1,75" )) ∈ lr(( P )) ⇒ 25 a + 5 b + c = "1,75")) ⇒ cases(display(a = - frac(1, 4)), display(b = 1)) → lr(( P )) : y = - frac(1, 4) x^(2) + x + 3 . $

    Tọa độ đỉnh của $lr(( P ))$ là $lr(( 2 ";" 4 ))$. Vậy độ cao lớn nhất bằng $4 m$.
  ],
  "tu-luyen-4": [
    #set par(spacing: 4mm)
    #v(2mm)
    #align(center, ngo-oto-toa-do)
    #v(2mm)

    Chọn hệ trục Oxy như hình vẽ. Khi đó, $M lr(( - "2,6" ";" h ))$.

    Gọi $B lr(( - a ";" 0 ))$, suy ra $A lr(( 0 ";" sqrt(25 - a^(2)) )) "," a > 0$.

    Từ đó, phương trình của AB là $frac(x, - a) + frac(y, sqrt(25 - a^(2))) = 1$.

    Do $C D ∥ A B$ nên phương trình $"C" D$ là $frac(x, - a) + frac(y, sqrt(25 - a^(2))) - k = 0$.

    Khoảng cách giữa AB và CD là chiều rộng của ôtô và bằng $"1,9" "m"$

    Nên $frac(abs(k - 1), sqrt(lr(( frac(1, a) ))^(2) + lr(( frac(1, sqrt(25 - a^(2))) ))^(2))) = "1,9"$ $⇔ k = 1 + frac("9,5", a sqrt(25 - a^(2)))$

    Vì CD nằm phía trên AB nên $k > 1$

    Phương trình CD được viết lại là $frac(x, - a) + frac(y, sqrt(25 - a^(2))) - 1 - frac("9,5", a sqrt(25 - a^(2))) = 0$

    Điều kiện để ôtô đi qua được là $M$ và $O$ nằm khác phía đối với đường thẳng CD.

    Suy ra $lr(( frac("2,6", a) + frac(h, sqrt(25 - a^(2))) - 1 - frac("9,5", a sqrt(25 - a^(2))) )) lr(( - 1 - frac("9,5", a sqrt(25 - a^(2))) )) ≤ 0$

    $⇔ frac("2,6", a) + frac(h, sqrt(25 - a^(2))) - 1 - frac("9,5", a sqrt(25 - a^(2))) ≥ 0$

    $⇔ h ≥ sqrt(25 - a^(2)) + frac("9,5", a) - frac("2,6" sqrt(25 - a^(2)), a)$ (đúng với mọi $a ∈ lr(( 0 ";" 5 ])$.

    Xét hàm số $f lr(( a )) = sqrt(25 - a^(2)) + frac("9,5", a) - frac("2,6" sqrt(25 - a^(2)), a)$ trên nửa khoảng $lr(( 0 ";" 5 ])$.

    Ta có $f' lr(( a )) = frac(65 - "9,5" sqrt(25 - a^(2)) - a^(3), a^(2) sqrt(25 - a^(2)))$ $⇒ f' lr(( a )) = 0 ⇔ a = 3 ∈ lr(( 0 ";" 5 ))$.

    #block(breakable: false, width: 100%)[
      Bảng biến thiên:

      #v(2mm)
      #align(center, bbt-ngo-oto)
    ]
    #v(1mm)

    Do đó, $h ≥ f lr(( a )) "," ∀ a ∈ lr(( 0 ";" 5 ]) ⇔ h ≥ frac(37, 10)$.

    Vậy giá trị nhỏ nhất của x là $x = frac(37, 10)$

    Vậy $p + q = 47$ là giá trị cần tìm.
  ],
  "tu-luyen-5": [
    #set par(spacing: 3.7mm)
    #align(center, ao-choi-toa-do)

    Gán trục tọa độ $O x y$ sao cho $cases(display(A ∈ O y), display(B ∈ O x))$ cho đơn vị là $10$.

    Khi đó mảnh vườn hình tròn có phương trình $lr(( C )) : lr(( x - 4 ))^(2) + lr(( y - 3 ))^(2) = 1$ có tâm $I lr(( 4 ";" 3 ))$

    Bờ $A B$ là một phần của Parabol $lr(( P )) : y = 4 - x^(2)$ ứng với $x ∈ lr([ 0 ";" 2 ])$

    Vậy bài toán trở thành tìm IN nhỏ nhất với: M thuộc (C), N thuộc (P).

    Đặt trường hợp khi đã xác định được điểm $N$ thì MN + MI >= IN, vậy IN nhỏ nhất khi: MN~+~MI~=~IN $⇔ N$; $M$; $I$ thẳng hàng.

    Bây giờ, ta sẽ xác định điểm $N$ để $I N$ nhỏ nhất

    $N ∈ lr(( P ))$ $⇔ N lr(( x ";" 4 - x^(2) ))$ $I N = sqrt(lr(( 4 - x ))^(2) + lr(( 1 - x^(2) ))^(2))$ $⇔ I N^(2) = lr(( 4 - x ))^(2) + lr(( 1 - x^(2) ))^(2)$

    $⇔ I N^(2) = x^(4) - x^(2) - 8 x + 17$

    Xét $f lr(( x )) = x^(4) - x^(2) - 8 x + 17$ trên $lr([ 0 ";" 2 ])$ $⇔ f' lr(( x )) = 4 x^(3) - 2 x - 8$

    $f' lr(( x )) = 0$ $⇔ x ≈ "1,3917"$ là nghiệm duy nhất và $"1,3917" ∈ lr([ 0 ";" 2 ])$

    Ta có $f lr(( "1,3917" )) = "7,68"$ ; $f lr(( 0 )) = 17$ ; $f lr(( 2 )) = 13$.

    Vậy giá trị nhỏ nhất của $f lr(( x ))$ trên $lr([ 0 ";" 2 ])$ gần bằng $"7,68"$ khi $x ≈ "1,3917"$.

    Vậy $min I N ≈ sqrt("7,68") ≈ "2,77"$ $⇔ I N = "27,7"$~_m_ $⇔ M N = I N - I M = "27,7" - 10 = "17,7"$~_m_.
  ],
  "tu-luyen-6": [
    *Đáp án:* $352$.

    #v(2mm)
    #align(center, grid(
      columns: (auto, auto),
      gutter: 10mm,
      align: center + horizon,
      scale(115%, reflow: true, san-van-dong-1),
      scale(115%, reflow: true, san-van-dong-2),
    ))
    #v(2mm)

    #set par(spacing: 3.6mm)
    #show math.equation.where(block: true): set block(above: 3mm, below: 3mm)
    Đoạn đường $M D C B E M D$ ngắn nhất khi và chỉ khi $2 M D + M E$ ngắn nhất.

    Ta có: $O E = sqrt(O I^(2) + I E^(2)) = sqrt(40^(2) + 30^(2)) = 50 "m" = 2 R .$

    Gọi $G = ( O ) ∩ O E "," H$ là trung điểm của $O G .$ Khi đó, ta có

    $R = O M = O G = frac(1, 2) O E = 2 . O H .$

    Xét ta giác $O M H ","$ ta có

    $ M H^(2) = O M^(2) + O H^(2) - 2 O M . O H . cos O = R^(2) + frac(1, 4) R^(2) - R^(2) . cos O = frac(R^(2), 4) ( 5 - 4 cos O ) . $

    $ M E^(2) &= O M^(2) + O E^(2) - 2 O M . O E . cos O = R^(2) + 4 R^(2) - 4 R^(2) . cos O \
      &= R^(2) ( 5 - 4 cos O ) = 4 M H^(2) \
      ⇒ M E &= 2 M H \
      ⇒ 2 M D + M E &= 2 ( M D + M H ) $

    Do đó, $2 M D + M E$ ngắn nhất khi và chỉ khi $M D + M H$ ngắn nhất hay $M D + M H = D H .$

    Mà $M ∈ ( O ) ⇒ M = ( O ) ∩ D H$

    Xét tam giác $O I E ","$ ta có

    $frac(O H, O E) = frac(I K, I E) = frac(1, 4) ⇒ I K = frac(I E, 4) = frac(15, 2) "m;"$

    $frac(H E, O E) = frac(H K, O I) = frac(3, 4) ⇒ H K = frac(3 O I, 4) = 30 "m."$

    Suy ra $D H = sqrt(A K^(2) + ( A D - H K )^(2)) = frac(5 sqrt(929), 2)$

    Khi đó, $2 M D + M E = 2 ( M D + M H ) = 2 D H = 5 sqrt(929) .$

    Vậy khoảng đường chạy ngắn nhất là:

    $M D C B E M D = D C + C B + B E + 2 M D + M E = 100 + 80 + 20 + 5 sqrt(929) ≈ 352 "m."$
  ],
  "tu-luyen-7": [
    #set par(spacing: 2.2mm)
    *Đáp số: 232*

    #grid(
      columns: (1fr, 54mm),
      gutter: 4mm,
      align: (left + top, center + horizon),
      [
        Gắn elip lên hệ trục tọa độ _Oxy_ như hình vẽ, elip có $2 a = 12 ⇒ a = 6 ";" 2 b = 8 ⇒ b = 4$.

        Phương trình chính tắc elip (_E_): $frac(x^(2), 36) + frac(y^(2), 16) = 1$.

        Đặt chiều cao và bán kính đáy hình trụ nội tiếp elip là _h_, _r_ thì điểm tiếp xúc $M lr(( frac(h, 2) ";" r ))$ với $0 < h < 12 ";" 0 < r < 4$.
      ],
      elip-tru-toa-do,
    )

    #[
      #set par(justify: false)
      Điểm _M_ thuộc (_E_): $frac(x^(2), 36) + frac(y^(2), 16) = 1$ $⇒ frac(lr(( frac(h, 2) ))^(2), 36) + frac(r^(2), 16) = 1$ $⇒ frac(h^(2), 144) + frac(r^(2), 16) = 1$ $⇒ std.box(stroke: #0.5pt, inset: #3pt, r^(2) = 16 lr(( 1 - frac(h^(2), 144) )))$.

      Thể tích khối trụ là $V = π r^(2) h = π 16 lr(( 1 - frac(h^(2), 144) )) ⋅ h = π lr(( 16 h - frac(h^(3), 9) ))$ hay $std.box(stroke: #0.5pt, inset: #3pt, V = π lr(( 16 h - frac(h^(3), 9) )))$.

      Ta có $V' = π lr(( 16 - frac(h^(2), 3) )) ";" V' = 0$ $⇒ 16 - frac(h^(2), 3) = 0 ⇒ h^(2) = 48 ⇒ h = 4 sqrt(3) ∈ lr(( 0 ";" 12 ))$.

      Giá trị lớn nhất của thể tích khối trụ là

      $ V_(max) = V lr(( 4 sqrt(3) )) = π lr(( 16 ⋅ 4 sqrt(3) - frac(lr(( 4 sqrt(3) ))^(3), 9) )) ≈ std.box(stroke: #0.5pt, inset: #3pt, 232) c m^(3). $
    ]
  ],
)
