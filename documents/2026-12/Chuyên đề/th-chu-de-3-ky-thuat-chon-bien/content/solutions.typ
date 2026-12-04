#import "../figures/arc.typ": widearc
#import "/templates/variation-table.typ": variation

// Distribute spare page height at the paragraph breaks in a worked solution.
#let flow-solution(body) = {
  for part in body.children {
    part
    if part.func() == parbreak { v(1fr, weak: true) }
  }
}

#let solutions = (
  "bai-hoc-1": flow-solution([
    #align(center, image("../figures/schema-4.svg", width: 61.0mm))

    Gọi $x lr(( m )) "," ( x > 0 )$ là chiều rộng của đáy thì chiều dài của đáy là $2 x .$ Chiều cao của lăng trụ đứng là $h lr(( h > 0 )) .$ Theo bài ra $V = 2 x^(2) h ⇒ 2 x h = frac(9, x) .$

    Diện tích toàn phần của kiện hàng là $S_(t p) = 4 x^(2) + 6 x h = 4 x^(2) + frac(27, x) = 4 x^(2) + frac(27, 2 x) + frac(27, 2 x) ≥ 3 root(3, lr(( frac(27, 2 x) ))^(2) dot 4 x^(2))$ $= 27 lr(( m^(2) )) .$

    Sau khi hoàn thành kiện hàng đó, người ta cần bỏ ra ít nhất số tiền là $27 dot "0,2" = "5,4"$ (triệu đồng).
  ]),
  "bai-hoc-2": flow-solution([
    #align(center, image("../figures/hinh-hop-15.svg", width: 68.0mm))

    Gọi $x$ là chiều rộng của đáy, $h$ là chiều cao của bể.

    Thể tích của khối hộp chữ nhật không nắp bằng $200 "m"^(3)$ nên ta có

    $V = 2 x dot x dot h = 200 "m"^(3) ⇒ h = frac(100, x^(2))$.

    Diện tích bể nước là $S = 2 x^(2) + 6 x h = 2 x^(2) + frac(600, x) = f lr(( x ))$.

    $f' lr(( x )) = 4 x - frac(600, x^(2)) = 0 ⇔ x = root(3, 150)$. Suy ra $min f lr(( x )) = f lr(( root(3, 150) ))$.

    Chi phí thấp nhất để xây bể là $f lr(( root(3, 150) )) dot "300.000" ≈ "51.000.000"$ đồng.
  ]),
  "bai-hoc-3": flow-solution([
    Gọi bán kính đáy của bình là $x ( "cm" "," x > 0 )$

    Chiều cao của bình là: $frac(1000, π ⋅ x^(2)) ( "cm" )$

    Chi phí để sản xuất một chiếc bình là: $T ( x ) = 2 ⋅ "1,2" ⋅ π ⋅ x^(2) + "0,75" ⋅ frac(2000, x)$ $= "2,4" π ⋅ x^(2) + frac(1500, x)$ (nghìn đồng)

    Để chi phí sản xuất mỗi chiếc bình là thấp nhất thì $T ( x )$ là nhỏ nhất.

    $T ' ( x ) = "4,8" π x - frac(1500, x^(2)) "," T ' ( x )$ $= 0$ $⇔ x$ $= root(3, frac(625, 2 π))$ (thỏa mãn)

    Bảng biến thiên:

    #align(center, variation(($0$, $root(3,frac(625,2 π))$, $+infinity$), ($+infinity$, $T(root(3,frac(625,2 π)))$, $+infinity$), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $T(x)$, derivative: $T'(x)$, width: 110mm))

    Để chi phí sản xuất mỗi chiếc bình là nhỏ nhất thì bán kính đáy của bình là $root(3, frac(625, 2 π)) "cm"$ và chiều cao của bình là: $frac(1000, π ⋅ lr(( root(3, frac(625, 2 π)) ))^(2)) ( "cm" )$
  ]),
  "bai-hoc-4": flow-solution([
    Chọn B

    Gọi $x lr(( m )) "," lr(( x > 0 ))$ là bán kính đáy của bình chứa hình trụ.

    Khi đó tổng số tiền phải trả là : $14 dot 10^(4) π x^(2) + 10^(5) π x^(2) + frac(144 dot 9 dot 10^(4), x)$.

    Đặt $f lr(( x )) = 14 dot 10^(4) π x^(2) + 10^(5) π x^(2) + frac(144 dot 9 dot 10^(4), x)$.

    Suy ra : $f' lr(( x )) = 48 dot 10^(4) π x - frac(1296 dot 10^(4), x^(2))$.

    $f' lr(( x )) = 0 ⇔ 48 dot 10^(4) π x - frac(1296 dot 10^(4), x^(2))$ $= 0$ $⇔ x$ $= frac(3, root(3, π))$.

    Vậy để chi phí xây dựng là thấp nhất thì bán kính đáy bằng $frac(3, root(3, π))$.
  ]),
  "bai-hoc-5": flow-solution([
    #align(center, image("../figures/schema-61.svg", width: 52.1mm))

    Tìm điều kiện để $S_("nhôm") = S_(x q) = π R l = π R sqrt(R^(2) + h^(2))$ đạt giá trị nhỏ nhất

    \+ Ta có: $V = frac(1, 3) π R^(2) h = 9 π a^(3) ⇔ R^(2) h = 27 a^(3)$ $⇒ h$ $= frac(27 a^(3), R^(2))$

    Suy ra: $S_(x q) = π R sqrt(R^(2) + lr(( frac(27 a^(3), R^(2)) ))^(2))$ $= π R sqrt(R^(2) + frac(729 a^(6), R^(4)))$ $= π sqrt(R^(4) + frac(729 a^(6), R^(2)))$

    \+ Ta có: $R^(4) + frac(729 a^(6), R^(2)) = R^(4) + frac(729 a^(6), 2 R^(2)) + frac(729 a^(6), 2 R^(2)) ≥ 3 root(3, frac(729^(2) dot a^(12), 4))$ (BĐT Côsi)

    Dấu “=” xảy ra $⇔ R^(4) = frac(729 a^(6), 2 R^(2)) ⇔ R^(6) = frac(729 a^(6), 2)$ $⇔ R$ $= root(6, frac(729, 2)) a$
  ]),
  "bai-hoc-6": flow-solution([
    Gọi độ dài đoạn $C D$ là $x ( "km" ) ( 0 < x < 8 )$

    Quãng đường $A D$ dài: $sqrt(A C^(2) + D C^(2)) = sqrt(9 + x^(2)) ( "km" )$

    Quãng đường $B D$ dài $8 - x ( "km" )$

    Thời gian người đó đi đến $B$ bằng cách chèo thuyền đến một điểm $D$ nào đó giữa $C$ và $B$ rồi chạy bộ đến $B$ là: $frac(sqrt(9 + x^(2)), 6) + frac(8 - x, 8)$ (giờ)

    Xét hàm số $y = frac(sqrt(9 + x^(2)), 6) + frac(8 - x, 8)$ với $0 < x < 8$

    Ta có: $y ' = frac(x, 6 sqrt(9 + x^(2))) - frac(1, 8)$

    $y ' = 0 ⇔ frac(x, 6 sqrt(9 + x^(2))) - frac(1, 8) = 0$ $⇔ 4 x$ $= 3 sqrt(9 + x^(2))$ $⇔ cases(16 x^(2) = 9 (9 + x^(2)), x > 0)$ $⇔ cases(x^(2) = frac(81, 7), x > 0)$ $⇔ x = frac(9, sqrt(7))$

    Bảng biến thiên:

    #align(center, variation(($0$, $frac(9,sqrt(7))$, $8$), ($frac(3,2)$, $1+frac(sqrt(7),8)$, $frac(sqrt(73),6)$), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $y$, derivative: $y'$, width: 110mm))

    Vậy anh An phải chèo thuyền sang bờ ở điểm $D$ cách $C$ một khoảng bằng $frac(9, sqrt(7)) "km"$ thì đến $B$ sớm nhất.
  ]),
  "bai-hoc-7": flow-solution([
    Đặt $M B = x ( "km" "," 0 ≤ x ≤ 10 )$, khi đó, $A M = 10 - x ( "km" )$ và $M C = sqrt(M B^(2) + C B^(2)) = sqrt(x^(2) + 16) ( "km" )$

    Khi đó, chi phí nối điện từ $A$ đến $C$ là: $f ( x ) = 30 ( 10 - x ) + 50 sqrt(x^(2) + 16)$ (triệu đồng)

    Ta có: $f ' ( x ) = - 30 + frac(50 x, sqrt(x^(2) + 16)) = 0$ $⇔ frac(x, sqrt(x^(2) + 16))$ $= frac(3, 5)$ $⇔ 25 x^(2)$ $= 9 x^(2) + 144$ $⇔ x$ $= 3$

    (do $0 ≤ x ≤ 10$)

    Ta có: $f ( 0 ) = 500 ";" f ( 3 ) = 460 "," f ( 10 ) = 100 sqrt(29)$ nên chi phí nhỏ nhất là 460 triệu đồng khi $x = 3$

    Vậy $M$ cách $B$ một khoảng $3 "km"$ trên đoạn $A B$ (điểm nối dây từ đất liền ra đảo) thì tổng chi phí lắp đặt là nhỏ nhất.
  ]),
  "bai-hoc-8": flow-solution([
    #align(center, image("../figures/thang-132.svg", width: 108mm))

    Đặt $B C = x lr(( x > 0 ))$. Ta cần tìm $x$ để độ dài $C D$ đạt GTNN.

    Ta có $frac(B C, C E) = frac(x, x + 2) = frac(A C, C D) ⇒ C D$ $= A C frac(x + 2, x)$ $= sqrt(x^(2) + 4) dot frac(x + 2, x)$.

    Đặt $f lr(( x )) = frac(sqrt(x^(2) + 4) lr(( x + 2 )), x)$.

    Cách 1: Ta có $f' lr(( x )) = frac(x, sqrt(x^(2) + 4)) - frac(8, x^(2) sqrt(x^(2) + 4))$. $f' lr(( x )) = 0 ⇔ x = 2$.

    BBT

    #align(center, variation(($0$, $2$, $+infinity$), ($+infinity$, $4 sqrt(2)$, $+infinity$), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))
    Vậy chiều dài tối thiểu của thang là $f(2) = 4 sqrt(2)$ m.
  ]),
  "bai-hoc-9": flow-solution([
    Đáp án: 15.

    #align(center, image("../figures/image144.svg", width: 55.6mm))

    Điều kiện $0 < x < 45$

    Cạnh đáy của lăng trụ lục giác đều: $A B = H K = 90 - 2 x$

    Chiều cao của lăng trụ lục giác đều: $H A = M H dot tan 60° = x sqrt(3)$

    Diện tích đáy của lăng trụ lục giác đều: $S_(A B C D E F) = 6 S_(A B O) = 6 dot frac(sqrt(3), 4) lr(( 90 - 2 x ))^(2)$

    Thể tích của khối lăng trụ lục giác đều: $V lr(( x )) = H A dot S_(A B C D E F) = frac(9, 2) x lr(( 90 - 2 x ))^(2)$

    Hay $V lr(( x )) = 18 x^(3) - 1620 x^(2) + 36450 x$

    Xét hàm số $V lr(( x )) = 18 x^(3) - 1620 x^(2) + 36450 x$ trên khoảng $lr(( 0 ";" 45 ))$.

    $V ' lr(( x )) = 54 x^(2) - 3240 x + 36450$

    $V ' lr(( x )) = 0 ⇔ 54 x^(2) - 3240 x + 36450 = 0 ⇔ x$ $= 15$ hoặc $x = 45$ (loại).

    Bảng biến thiên:

    #align(center, variation(($0$, $15$, $45$), ($0$, $243000$, $0$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $V(x)$, derivative: $V'(x)$, width: 110mm))

    Từ bảng biến thiên ta có: $limits(max)_(lr(( 0 ";" 45 ))) V lr(( x )) = 243000 lr(( "cm"^(3) ))$ khi và chỉ khi $x = 15 "cm"$

    Vậy thể tích của khối lăng trụ lục giác đều lớn nhất khi và chỉ khi $x = 15 "cm" .$
  ]),
  "bai-hoc-10": flow-solution([
    Đáp án: $"11,8"$.

    #align(center, image("../figures/image172.svg", width: 76.7mm))

    Gọi $O$ là tâm đường tròn, $M$ là trung điểm $A B ","$ $hat(C O M) = x lr(( "rad" ))$ $lr(( 0 ≤ x ≤ frac(π, 2) )) .$

    Khi đó $A C = 2 C M = 2 dot 75 dot sin x = 150 sin x ( m )$.

    $hat(C O B) = π - 2 x ⇒ widearc(C B) = 75 π - 150 x .$

    Thời gian di chuyển là $T = frac(A C, 25) + frac(widearc(B C), 50) + frac(A B, 50) + 2 = frac(150 sin x, 25) + frac(75 π - 150 x, 50) + frac(150, 50) + 2$

    $T = 6 sin x - 3 x + frac(3, 2) π + 5$ (phút) (vì 1,5km/h = 25m/phút; 3km/h = 50m/phút)

    $T' = 6 cos x - 3$; $T' = 0 ⇔ x = frac(π, 3) .$

    $T lr(( 0 )) = "9,7" ";" T lr(( frac(π, 2) )) = 11 ";" T lr(( frac(π, 3) ))$ $= "11,8" .$

    Vậy thời gian chậm nhất khoảng 11,8 phút.
  ]),
  "tu-luyen-1": flow-solution([
    Gọi $x ( "cm" )$ là độ dài cạnh của các hình vuông nhỏ được cắt ở bốn góc của tấm bìa. Điều kiện: $0 < x < 30$. Khi cắt bỏ bốn hình vuông nhỏ có cạnh $x ( "cm" )$ ở bốn góc và gập lên thì ta được một chiếc hộp chữ nhật không có nắp, có đáy là hình vuông với độ dài cạnh bằng $( 60 - 2 x ) ( "cm" )$ và chiều cao bằng $x ( "cm" )$. Thể tích của chiếc hộp này là

    $V ( x ) = ( 60 - 2 x )^(2) ⋅ x = 4 x^(3) - 240 x^(2) + 3600 x lr(( "cm"^(3) ))$

    Ta có: $V ' ( x ) = 12 x^(2) - 480 x + 3600 ";" V ' ( x ) = 0$ $⇔ x^(2) - 40 x + 300$ $= 0$ $⇔ x$ $= 10$ (thoả mãn điều kiện) hoặc $x = 30$ (loại).

    Lập bảng biến thiên:

    #align(center, variation(($0$, $10$, $30$), ($0$, $16000$, $0$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $V(x)$, derivative: $V'(x)$, width: 110mm))

    Vậy để thể tích của chiếc hộp là lớn nhất thì độ dài cạnh của các hình vuông nhỏ phải cắt là $10 "cm"$.
  ]),
  "tu-luyen-2": flow-solution([
    Thể tích chiếc hộp là: $V ( x ) = x ( 30 - 2 x ) ( 80 - 2 x ) = 2400 x - 220 x^(2) + 4 x^(3)$ với $5 ≤ x ≤ 10$.

    Ta có: $V ' ( x ) = 12 x^(2) - 440 x + 2400$;

    $V ' ( x ) = 0 ⇔ x = frac(20, 3)$ hoặc $x = 30$ (loại vì không thuộc $[ 5 ";" 10 ]$);

    $V ( 5 ) = 7000 ";" V lr(( frac(20, 3) )) = frac(200000, 27) ";" V ( 10 )$ $= 6000 .$ 17

    Do đó $max_([ 5 ";" 10 ]) V ( x ) = frac(200000, 27)$ khi $x = frac(20, 3)$.

    Vậy để thể tích chiếc hộp là lớn nhất thì $x = frac(20, 3) "cm"$.
  ]),
  "tu-luyen-3": flow-solution([
    Chọn C

    #align(center, image("../figures/hinh-hop-146.svg", width: 68.0mm))

    Gọi chiều rộng của hình chữ nhật là $x "," ( x > 0 )$ và $h$ là chiều cao của hình hộp

    $⇒$ chiều dài của hình chữ nhật là $2 x$

    Ta có $V = 2 x^(2) h = 288 ⇒ h = frac(144, x^(2))$

    Diện tích các mặt cần xây là

    $S ( x ) = 2 x^(2) + frac(864, x)$

    Chi phí xây bể là $lr(( 2 x^(2) + frac(864, x) )) "500.000"$

    Để chi phí thấp nhất thì biểu thức

    $lr(( 2 x^(2) + frac(864, x) )) "500.000"$ đạt GTNN

    Xét hàm số $f ( x ) = 500000 lr(( 2 x^(2) + frac(864, x) )) "," ( x > 0 )$

    $f ' ( x ) = 500000 lr(( 4 x - frac(864, x^(2)) )) "," ( x > 0 )$; $f ' ( x ) = 0 ⇔ x = 6$

    BBT

    #align(center, variation(($0$, $6$, $+infinity$), ($+infinity$, $108 thin 000 thin 000$, $+infinity$), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $y$, derivative: $y'$))
  ]),
  "tu-luyen-4": flow-solution([
    Chọn C

    Gọi $R$ và $h$ lần lượt là bán kính và chiều cao của bể chứa nước.

    Ta có thể tích bể chứa nước là: $V = 1$ $⇒ π R^(2) h = 1 ⇔ h = frac(1, π R^(2))$.

    Diện tích nắp và mặt đáy bể chứa nước là: $S_(1) = π R^(2)$.

    Diện tích xung quanh của bể chứa nước là: $S_(2) = 2 π R h = 2 π R dot frac(1, π R^(2)) = frac(2, R)$.

    Chi phí làm bể chứa nước là: $f lr(( R )) = 6 π R^(2) + 2 π R^(2) + 4 dot frac(2, R)$ $= 8 π R^(2) + frac(8, R)$ (trăm nghìn đồng).

    Ta có: $f' lr(( R )) = 16 π R - frac(8, R^(2))$. Xét $f' lr(( R )) = 0 ⇔ 16 π R - frac(8, R^(2)) = 0$ $⇔ 2 π R^(3) - 1 = 0 ⇔ R = root(3, frac(1, 2 π))$.

    Bảng biến thiên:

    #align(center, variation(($0$, $root(3,frac(1,2 π))$, $+infinity$), ([], $f(root(3,frac(1,2 π)))$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $R$, function: $f(R)$, derivative: $f'(R)$, width: 110mm))

    Dựa vào bảng biến thiên, ta thấy chi phí làm bể chứa nước thấp nhất khi $R = root(3, frac(1, 2 π))$.
  ]),
  "tu-luyen-5": flow-solution([
    Chọn C

    #align(center, image("../figures/image280.svg", width: 70.1mm))

    Gọi $x$ là chiều rộng của đáy thùng, $x > 0$, đơn vị $m$.

    $⇒$ chiều dài của đáy thùng là: $2 x$.

    Ta có $V = x dot 2 x dot h = 10$ $⇒ h = frac(5, x^(2))$.

    Chi phí làm đáy thùng là: $2 x^(2) dot 75 = 150 x^(2)$ (đơn vị nghìn đồng).

    Chi phí làm diện tích xung quanh là : $lr(( 2 x dot frac(5, x^(2)) + 2 dot 2 x dot frac(5, x^(2)) )) dot 55$ $= frac(1650, x)$ (đơn vị nghìn đồng).

    $⇒$ Chi phí làm thùng là : $T = 150 x^(2) + frac(1650, x)$ (đơn vị nghìn đồng).

    Xét hàm số $T = 150 x^(2) + frac(1650, x)$, với $x > 0$.

    Ta có $T' lr(( x )) = 300 x - frac(1650, x^(2))$; $T' lr(( x )) = 0 ⇔ x = root(3, frac(11, 2))$.

    Bảng biến thiên

    #align(center, variation(($0$, $root(3,frac(11,2))$, $+infinity$), ([], [], []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $T(x)$, derivative: $T'(x)$, width: 110mm))

    Dựa vào bảng biến thiên $T lr(( x ))$ đạt giá trị nhỏ nhất tại $x = root(3, frac(11, 2))$.

    Vậy chi phí ít nhất bằng $T = 150 root(3, frac(11, 2))^(2) + frac(1650, root(3, frac(11, 2)))$ $≈ "1.402,127"$ nghìn đồng. Làm tròn đến hàng nghìn được 1.402.000 đồng.
  ]),
  "tu-luyen-6": flow-solution([
    Chọn A

    Gọi $x "," 2 x "," h$ lần lượt là chiều rộng, dài, cao của bể cá.

    Ta có $2 x^(2) + 2 lr(( x h + 2 x h )) = "5,5"$ $⇔ h = frac("5,5" - 2 x^(2), 6 x)$ ( Điều kiện $0 < x < sqrt(frac("5,5", 2))$).

    Thể tích bể cá $V = 2 x^(2) dot frac("5,5" - 2 x^(2), 6 x) = frac(1, 3) ( "5,5" x - 2 x^(3) )$.

    $V' = frac(1, 3) ( "5,5" - 6 x^(2) )$. $V' = 0 ⇒ x = sqrt(frac("5,5", 6))$.

    Lập BBT suy ra $V_("max") = frac(11 sqrt(33), 54) ≈ "1,17" m^(3)$.
  ]),
  "tu-luyen-7": flow-solution([
    Đáp án $41$.

    #align(center, image("../figures/schema-318.svg", width: 150.0mm))

    Gọi độ dài cạnh đáy của hình chóp là $x lr(( m ))$. Do $M N < I J = sqrt(2) ⇒ x ∈ lr(( 0 ";" sqrt(2) ))$.

    Ta có: $O K = frac(x, 2) ";" O A = frac(A C, 2) = sqrt(2) ⇒ S K$ $= A K$ $= sqrt(2) - frac(x, 2)$.

    Do vậy: $S O = sqrt(S K^(2) - O K^(2)) = sqrt(lr(( sqrt(2) - frac(x, 2) ))^(2) - frac(x^(2), 4))$ $= sqrt(2 - sqrt(2) x)$.

    Khi đó thể tích khối chóp là: $V = frac(1, 3) x^(2) sqrt(2 - sqrt(2) x)$.

    Xét $f lr(( x )) = frac(1, 3) x^(2) sqrt(2 - sqrt(2) x) lr(( x ∈ lr(( 0 ";" sqrt(2) )) ))$, ta có: $f' lr(( x )) = frac(1, 3) lr(( 2 x sqrt(2 - sqrt(2) x) - x^(2) frac(sqrt(2), 2 sqrt(2 - sqrt(2) x)) ))$ $= frac(1, 3) lr(( frac(4 x lr(( 2 - sqrt(2) x )) - sqrt(2) x^(2), 2 sqrt(2 - sqrt(2) x)) ))$ $= frac(8 x - 5 sqrt(2) x^(2), 3 lr(( 2 sqrt(2 - sqrt(2) x) )))$

    $f' lr(( x )) = 0 ⇔ 8 x - 5 sqrt(2) x^(2) = 0 ⇔ lr(bracket.l vec(x = 0, x = frac(4 sqrt(2), 5), delim: #none) )$

    Ta có bảng biến thiên:

    #align(center, variation(($0$, $frac(4 sqrt(2),5)$, $sqrt(2)$), ($0$, [], $0$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))

    Ta thấy thể tích của mô hình lớn nhất khi cạnh đáy của mô hình là $x = frac(4 sqrt(2), 5) ⇒ a = 4 "," b = 5 ⇒ a^(2) + b^(2)$ $= 41$.
  ]),
  "tu-luyen-8": flow-solution([
    Chọn C

    #align(center, image("../figures/image335.svg", width: 55.6mm))

    Đặt $A M = x lr(( 0 < x < 4 )) ⇒ M E = 4 - 2 x$.

    $vec(2 M Q^(2) = lr(( 4 - 2 x ))^(2), ⇔ M Q^(2) = 2 ( 2 - x )^(2), ⇔ M Q = sqrt(2) abs(2 - x), delim: #none)$

    Gọi $S$ tổng diện tích của hình vuông ở giữa và bốn tam giác cân nhỏ.

    $S = 4 dot frac(M Q^(2), 2) + P Q^(2) = 2 M Q^(2) + M N^(2)$ $= ( 4 - 2 x )^(2) + ( x sqrt(2) )^(2)$ $= 6 x^(2) - 16 x + 16$

    $S ' = 12 x - 16 = 0 ⇔ x = frac(4, 3)$

    Bảng biến thiên

    #align(center, variation(($0$, $frac(4,3)$, $4$), ([], $frac(16,3)$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $S$, derivative: $S'$, width: 110mm))

    Vậy $S_(min) = frac(16, 3)$
  ]),
  "tu-luyen-9": flow-solution([
    Chọn A

    Có $F H = 30 - 2 x$. Để tồn tại tam giác $F C H$ thì $cases(display(x + x > 30 - 2 x), display(x + lr(( 30 - 2 x )) > x))$ $⇔ frac(15, 2) < x < 15$.

    Gọi $K$ là trung điểm $F H$.

    #align(center, image("../figures/image361.svg", width: 54.8mm))

    Xét tam giác $C F K$ vuông tại $K$ ta có: $C K = sqrt(C F^(2) - F K^(2)) = sqrt(x^(2) - lr(( 15 - x ))^(2))$ $= sqrt(30 x - 225)$.

    Diện tích tam giác $C F H$ là $S_(C F H) = frac(1, 2) F H dot C K = frac(1, 2) dot lr(( 30 - 2 x )) dot sqrt(30 x - 225)$ $= lr(( 15 - x )) dot sqrt(30 x - 225)$.

    Khi gập tấm kẽm ta được lăng trụ đứng có chiều cao cố định bằng $20 "cm"$ nên thể tích của nó lớn nhất khi diện tích đáy $S_(C F H)$ lớn nhất.

    Xét hàm số $S lr(( x )) = lr(( 15 - x )) dot sqrt(30 x - 225)$ trên khoảng $lr(( frac(15, 2) ";" 15 ))$.

    Có $S' lr(( x )) = - sqrt(30 x - 225) + lr(( 15 - x )) dot frac(30, 2 sqrt(30 x - 225))$ $= frac(450 - 45 x, sqrt(30 x - 225))$. Dễ thấy $S' lr(( x )) = 0 ⇔ x = 10$.

    Bảng biến thiên:

    #align(center, variation(($frac(15,2)$, $10$, $15$), ([], $25 sqrt(3)$, []), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $S(x)$, derivative: $S'(x)$, width: 110mm))

    Dựa vào bảng biến thiên ta thấy $limits(max)_(lr(( frac(15, 2) ";" 15 ))) S lr(( x ))$ $= 25 sqrt(3)$ khi $x = 10$.

    Vậy thể tích khối lăng trụ lớn nhất khi $x = 10 lr(( "cm" ))$.
  ]),
  "tu-luyen-10": flow-solution([
    Chọn A

    Gọi $r_(t)$, $h_(t)$ lần lượt là bán kính và chiều cao của khối trụ.

    Ta có: $frac(r_(t), 2) = frac(6 - h_(t), 6) ⇒ 2 lr(( 6 - h_(t) ))$ $= 6 r_(t)$ $⇔ h_(t)$ $= 6 - 3 r_(t)$.

    Ta lại có: $V = π r_(t)^(2) dot h_(t) = π r_(t)^(2) lr(( 6 - 3 r_(t) ))$ $= π lr(( 6 r_(t)^(2) - 3 r_(t)^(3) ))$.

    Xét hàm số $f lr(( r_(t) )) = 6 r_(t)^(2) - 3 r_(t)^(3)$, với $r_(t) ∈ lr(( 0 ";" 2 ))$ có $f' lr(( r_(t) )) = 12 r_(t) - 9 r_(t)^(2)$;

    $f' lr(( r_(t) )) = 0 ⇔ r_(t) = frac(4, 3)$.

    Bảng biến thiên:

    #align(center, variation(($0$, $frac(4,3)$, $2$), ($0$, $frac(32,9)$, $0$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $r_t$, function: $f(r_t)$, derivative: $f'(r_t)$, width: 110mm))

    Dựa vào BBT ta có $max f lr(( r_(t) )) = frac(32, 9)$ đạt tại $r_(t) = frac(4, 3)$.

    Vậy $V = frac(32, 9) π$.

    Cách 2: $V = π r_(t)^(2) dot h_(t) = π r_(t)^(2) lr(( 6 - 3 r_(t) ))$ $= 12 π frac(r_(t), 2) frac(r_(t), 2) lr(( 2 - r_(t) ))$. Áp dụng BĐT Co-si, V max khi

    $frac(r_(t), 2) = 2 - r_(t) ⇔ r_(t) = frac(4, 3)$.
  ]),
  "tu-luyen-11": flow-solution([
    Chọn B

    Gọi $x lr(( 0 < x < 60 ))$ là chiều dài của đoạn thứ hai, suy ra $60 - x$ là độ dài đoạn thứ nhất.

    Khi đó cạnh hình vuông là $15 - frac(x, 4)$ nên diện tích hình vuông là $lr(( 15 - frac(x, 4) ))^(2)$.

    Chu vi của vòng tròn là $2 π R = x ⇒ R = frac(x, 2 π)$. Khi đó diện tích hình tròn là $π R^(2) = frac(x^(2), 4 π)$.

    Khi đó tổng diện tích của hai hình sẽ là $f lr(( x )) = frac(x^(2), 4 π) + lr(( 15 - frac(x, 4) ))^(2)$.

    Khi đó ta có $f ' lr(( x )) = frac(x, 2 π) - frac(1, 2) lr(( 15 - frac(x, 4) ))$ $= frac(x, 2) lr(( frac(1, π) + frac(1, 4) )) - frac(15, 2)$.

    Cho $f ' lr(( x )) = 0 ⇒ x = frac(15, frac(1, π) + frac(1, 4))$. Suy ra tổng diện tích hai hình nhỏ nhất khi $x = frac(60 π, 4 + π)$.

    Khi đó chiều dài đoạn dây uốn thành hình vuông là $60 - frac(60 π, 4 + π) ≈ "33,61"$.
  ]),
  "tu-luyen-12": flow-solution([
    Chọn C

    Ta có $2 lr(( h + r )) + π r = 4$ $⇒ h = frac(4 - 2 r - π r, 2)$.

    Diện tích của khung cửa là $S = frac(1, 2) π r^(2) + 2 r h$ $= frac(1, 2) π r^(2) + 2 r lr(( frac(4 - 2 r - π r, 2) ))$ $= - frac(π + 4, 2) dot r^(2) + 4 r$.

    Ta có $h = frac(4 - 2 r - π r, 2) > 0 ⇔ 0 < r < frac(4, π + 2)$.

    Xét hàm số $S lr(( r )) = - frac(π + 4, 2) dot r^(2) + 4 r$ trên $lr(( 0 ";" frac(4, π + 2) ))$.

    $S' lr(( r )) = - lr(( π + 4 )) r + 4 = 0$ $⇔ r = frac(4, π + 4)$

    Bảng biến thiên

    #align(center, variation(($0$, $frac(4,π+4)$, $frac(4,π+2)$), ([], $frac(8,π+4)$, []), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $r$, function: $S$, derivative: $S'$, width: 110mm))

    $⇒ S lr(( r ))$ đạt giá trị lớn nhất $⇔ r = frac(4, π + 4)$.
  ]),
  "tu-luyen-13": flow-solution([
    Chọn D

    #align(center, image("../figures/schema-439.svg", width: 148.7mm))

    Gọi $x lr(( m ))$ là cạnh của tam giác đều, $lr(( 0 < x < frac(20, 3) ))$.

    Suy ra cạnh hình vuông là $frac(20 - 3 x, 4) lr(( m ))$.

    Gọi $S$ là tổng diện tích của hai hình.

    $S lr(( x )) = x^(2) dot frac(sqrt(3), 4) + lr(( frac(20 - 3 x, 4) ))^(2)$.

    Ta có : $S ' lr(( x )) = frac(sqrt(3), 2) x + 2 frac(20 - 3 x, 4) dot lr(( - frac(3, 4) ))$.

    $S ' lr(( x )) = 0 ⇔ frac(sqrt(3), 2) x + 2 frac(20 - 3 x, 4) dot lr(( - frac(3, 4) ))$ $= 0$ $⇔ x = frac(60, 9 + 4 sqrt(3))$.

    Bảng biến thiên

    #align(center, variation(($0$, $frac(60,9+4 sqrt(3))$, $frac(20,3)$), ([], [], []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $S(x)$, derivative: $S'(x)$, width: 110mm))

    Dựa vào bảng biến thiên, $S$ đạt giá trị nhỏ nhất tại $x = frac(60, 9 + 4 sqrt(3)) m$.
  ]),
  "tu-luyen-14": flow-solution([
    Đặt $H C = x > 0$. Suy ra $B C = x + "0,5"$.

    Áp dụng định lí Thales, ta có $frac(H C, B C) = frac(M H, A B) = frac(x, x + "0,5") .$

    Vậy $A B = frac(4 ( x + "0,5" ), x)$.

    Do tam giác $A B C$ vuông tại $B$ nên suy ra $A C^(2) = A B^(2) + B C^(2) = ( x + "0,5" )^(2) + frac(16 ( x + "0,5" )^(2), x^(2)) .$

    Ra rút ra $A C^(2) = frac(( x + "0,5" )^(2) lr(( x^(2) + 16 )), x^(2)) .$

    Đặt $f ( x ) = frac(x^(4) + x^(3) + frac(65, 4) x^(2) + 16 x + 4, x^(2)) ( x > 0 )$.

    Bài toán trở thành tìm $min f ( x )$ với $x > 0$.

    Ta có

    $mat(f ' ( x ) , = frac(lr(( 4 x^(3) + 3 x^(2) + frac(65, 2) x + 16 )) x^(2) - 2 x lr(( x^(4) + x^(3) + frac(65, 4) x^(2) + 16 x + 4 )), x^(4)); ⇔ , f ' ( x ) = frac(2 x^(4) + x^(3) - 16 x - 8, x^(3)) ., delim: #none)$

    Vậy $f ' ( x ) = 0 ⇔ ( x - 2 ) ( 2 x + 1 ) lr(( x^(2) + 2 x + 4 ))$ $= 0$ $⇔ lr(bracket.l mat(x = 2 > 0; x = - frac(1, 2) < 0 ., delim: #none) )$

    Lập bảng biến thiên, ta có

    #align(center, variation(($0$, $2$, $+infinity$), ([], $f(2)$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))

    Dựa vào bảng biến thiên, ta có $min_(x > 0) f ( x ) = f ( 2 ) = frac(125, 4) .$

    Do đó, ta có $min A C = sqrt(frac(125, 4)) = frac(5 sqrt(5), 2) ≈ "5,5902"$.
  ]),
  "tu-luyen-15": flow-solution([
    Chọn A

    #align(center, image("../figures/schema-475.svg", width: 92.1mm))

    Đặt $O P = x lr(( 0 < x < 4 )) ⇒ B P = 4 - x ";" A P = sqrt(4 + x^(2))$.

    Khoảng thời gian để anh Ba từ vị trí xuất phát đến được điểm B là:

    $t_(lr(( x ))) = t_(A P) + t_(P B) = frac(sqrt(4 + x^(2)), 6) + frac(4 - x, 10) lr(( h )) dot$ $⇒ t'_(lr(( x )))$ $= frac(x, 6 sqrt(4 + x^(2))) - frac(1, 10)$.

    $t'_(lr(( x ))) = 0 ⇔ frac(x, 6 sqrt(4 + x^(2))) - frac(1, 10)$ $= 0$ $⇔ 3 sqrt(4 + x^(2))$ $= 5 x$ $⇔ cases(display(0 < x < 4), display(4 x^(2) = 9))$ $⇔ x$ $= frac(3, 2) .$

    BBT:

    #align(center, variation(($0$, $frac(3,2)$, $4$), ([], $frac(2,3)$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $t(x)$, derivative: $t'(x)$, width: 110mm))

    Từ BBT suy ra khoảng thời gian ngắn nhất để anh Ba từ vị trí xuất phát đến được điểm B là:

    $t_(min) = frac(2, 3) lr(( h )) = frac(2, 3) dot 60 lr(( "phút" ))$ $= 40 "phút" .$
  ]),
  "tu-luyen-16": flow-solution([
    Chọn B

    Đặt $A D = x "km"$, $x ∈ lr([ 0 ";" 40 ])$ $⇒ B D = 40 - x$ $⇒ C D = sqrt(lr(( 40 - x ))^(2) + 10^(2))$.

    Tổng kinh phí đi từ $A$ đến $C$ là $f lr(( x )) = x dot 3 + sqrt(lr(( 40 - x ))^(2) + 10^(2)) dot 5$.

    $f lr(( x )) = 3 x + 5 sqrt(x^(2) - 80 x + 1700)$.

    $f' lr(( x )) = 3 + 5 frac(2 x - 80, 2 sqrt(x^(2) - 80 x + 1700))$ $⇔ f' lr(( x )) = frac(3 sqrt(x^(2) - 80 x + 1700) + 5 x - 200, sqrt(x^(2) - 80 x + 1700))$.

    $f' lr(( x )) = 0$ $⇔ 3 sqrt(x^(2) - 80 x + 1700) = 200 - 5 x$ $⇔ x = frac(65, 2)$.

    Bảng biến thiên

    #align(center, variation(($0$, $frac(65,2)$, $40$), ([], [], []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))
  ]),
  "tu-luyen-17": flow-solution([
    Tại thời điểm $t$, sau khi xuất phát, khoảng cách giữa hai tàu là $d$. Khi đó tàu $A$ đang ở vị trí $A_(1)$ và tàu $B$ đang ở vị trí $B_(1)$ như hình vẽ trên.

    Ta có $d^(2) = A B_(1)^(2) + A A_(1)^(2) = lr(( 5 - B B_(1) ))^(2) + A A_(1)^(2)$ $= ( 5 - 7 t )^(2) + ( 6 t )^(2) .$

    Quãng đường tàu $B$ đi được là $B B_(1) = v_(B) ⋅ t = 7 t$.

    Quãng đường tàu $A$ đi được là $A A_(1) = v_(A) dot t = 6 t$.

    Vậy $d = sqrt(85 t^(2) - 70 t + 25)$.

    Đặt $f ( t ) = sqrt(85 t^(2) - 70 t + 25)$ với $t ≥ 0$.

    Bài toán trở thành tìm $min_(t ≥ 0) f(t)$.

    Ta có $f ' ( t ) = frac(170 t - 70, 2 sqrt(85 t^(2) - 70 t + 25)) "," f ' ( t )$ $= 0$ $⇔ t$ $= frac(7, 17) ( h ) .$

    Lập bảng biến thiên

    #align(center, variation(($0$, $frac(7,17)$, $+infinity$), ([], $frac(6 sqrt(85),17)$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $t$, function: $f(t)$, derivative: $f'(t)$, width: 110mm))

    Từ bảng biến thiên, ta có $min_(t ≥ 0) f(t) = f lr(( frac(7, 17) ))$ $= frac(6 sqrt(85), 17)$ $≈ "3,254"$ (hải lí). Khoảng cách nhỏ nhất sau $frac(7, 17)$ giờ.
  ]),
  "tu-luyen-18": flow-solution([
    Đáp án: 2,16.

    Đặt $O A = x ( "m" )$. Ta có:

    $vec(frac(B C, sin hat(B O C)) = frac(O B, sin hat(O C A)) ⇔ sin hat(B O C) = frac(B C dot sin hat(O C A), O B), ⇒ sin hat(B O C) = frac(B C dot frac(O A, O C), O B) = frac(B C dot O A, sqrt(O A^(2) + A B^(2)) dot sqrt(O A^(2) + A C^(2))) = frac("1,26" dot x, sqrt(x^(2) + "1,62"^(2)) dot sqrt(x^(2) + "2,88"^(2))), delim: #none)$

    Xét hàm số $y = frac("1,26" x, sqrt(x^(2) + "1,62"^(2)) dot sqrt(x^(2) + "2,88"^(2))) = frac("1,26" x, sqrt(x^(4) + "10,9188" x^(2) + "21,76782336"))$

    $y' = "1,26" dot frac(x^(4) + "10,9188" x^(2) + "21,76782336" - 2 x^(4) - "10,9188" x^(2), lr(( sqrt(x^(4) + "10,9188" x^(2) + "21,76782336") ))^(3)) $

    $= frac("1,26" ( "21,76782336" - x^(4) ), lr(( sqrt(x^(4) + "10,9188" x^(2) + "21,76782336") ))^(3))$

    $y' = 0 ⇔ x^(4) = "21,76782336" ⇔ x = ± "2,16" .$

    Lập bảng biến thiên với điều kiện $x > 0$ ta được giá trị lớn nhất của $y$ đạt được tại $x = "2,16" .$

    Ta thấy $hat(B O C)$ lớn nhất khi và chỉ khi $sin hat(B O C)$ lớn nhất hay $y$ lớn nhất.

    Vậy $x = O A = "2,16" .$
  ]),
  "tu-luyen-19": flow-solution([
    Đáp số: $"1,4"$ phút.

    #align(center, image("../figures/schema-560.svg", width: 71.7mm))

    Đổi $"2,4" "km/h" = frac(2, 3) "m/s;" "4,8" "km/h" = frac(4, 3) "m/s."$

    Quãng đường Hoa đi hết một chu trình là $A C + C M + widearc(M D) + D E + E A .$

    Tổng thời gian Hoa thực hiện một chu trình là $T = frac(A C + C M, frac(2, 3)) + frac(widearc(M D) + D E + E A, frac(4, 3)) .$

    Do $A C "," D E "," E A$ không đổi nên $T_(max)$ khi $frac(C M, frac(2, 3)) + frac(widearc(M D), frac(4, 3)) = frac(3, 2) C M + frac(3, 4) widearc(M D)$ đạt giá trị lớn nhất.

    Đặt $hat(M C D) = α "," lr(( 0 < α < frac(π, 2) )) ⇒ hat(M O D)$ $= 2 α .$

    Suy ra $C M = 10 cos α "," widearc(M D) = 10 α ⇒ frac(3, 2) C M + frac(3, 4) widearc(M D) = 15 cos α + frac(15, 2) α .$

    Xét hàm số $f lr(( α )) = 15 cos α + frac(15, 2) α "," lr(( 0 < α < frac(π, 2) ))$

    Ta có $f' lr(( α )) = - 15 sin α + frac(15, 2) "," f' lr(( α ))$ $= 0$ $⇔ - 15 sin α + frac(15, 2)$ $= 0$ $⇔ α$ $= frac(π, 6) ∈ lr(( 0 ";" frac(π, 2) )) .$

    Lập bảng biến thiên của hàm số $f lr(( α ))$ trên khoảng $lr(( 0 ";" frac(π, 2) )) ","$ ta có $limits(max)_(α ∈ lr(( 0 ";" frac(π, 2) ))) f lr(( α ))$ $= f lr(( frac(π, 6) )) .$

    Vậy $T_(max) = frac(3 sqrt(25^(2) + "15,5"^(2)), 2) + frac(15, 2) lr(( sqrt(3) + frac(π, 6) )) + frac(3 lr(( 15 + "15,5" )), 4) ≈ "83,9"$ giây $≈ "1,4"$ phút.
  ]),
  "tu-luyen-20": flow-solution([
    Chọn A

    #align(center, image("../figures/schema-583.svg", width: 58.2mm))

    Gọi $D "," E$ lần lượt là tâm đáy như hình vẽ. Đặt bán kính đáy là $r = x ∈ lr(( 0 ";" R ))$.

    Ta có $frac(G C, C E) = frac(F G, A E)$ $⇒ frac(R - x, R) = frac(F G, 2 R)$ $⇒ F G = 2 lr(( R - x )) = h$

    Ta có thể tích trụ là:

    $V = π r^(2) h = 2 π x^(2) lr(( R - x )) =$ $8 π dot frac(x, 2) dot frac(x, 2) lr(( R - x )) ≤$ $8 π lr(( frac(frac(x, 2) + frac(x, 2) + R - x, 3) ))^(3)$ $= frac(8 π R^(3), 27)$.

    Dấu bằng xảy ra khi $frac(x, 2) = R - x ⇔ x = frac(2 R, 3) .$
  ]),
  "tu-luyen-21": flow-solution([
    Chọn D

    #align(center, image("../figures/image606.svg", width: 54.0mm))

    Gọi $I$, $S$ là tâm mặt cầu và đỉnh hình nón.

    Gọi $H$ là tâm đường tròn đáy của hình nón và $A B$ là một đường kính của đáy.

    Ta có $frac(V_(1), V_(2)) + 1 = frac(V, V - V_(1))$. Do đó để $frac(V_(1), V_(2))$ đạt GTLN thì $V_(1)$ đạt GTLN.

    TH 1: Xét trường hợp $S H ≤ R$

    Khi đó thể tích của hình nón đạt GTLN khi $S H = R$ Lúc đó $V_(1) = frac(π R^(3), 3)$.

    TH 2: $lr(( S H > R )) I$ nằm trong tam giác $S A B$ như hình vẽ.

    Đặt $I H = x lr(( x > 0 ))$. Ta có

    $V_(1) = frac(1, 3) π H A^(2) dot S H$ $= frac(1, 3) π lr(( R^(2) - x^(2) )) lr(( R + x ))$ $= frac(π, 6) lr(( 2 R - 2 x )) lr(( R + x )) lr(( R + x ))$ $≤ frac(π, 6) lr(( frac(4 R, 3) ))^(3) = frac(32 π, 81) R^(3)$.

    Dấu bằng xảy ra khi $x = frac(R, 3)$.

    Khi đó $frac(V_(1), V_(2)) = frac(V, V - V_(1)) - 1$ $= frac(frac(4, 3) π R^(3), frac(4, 3) π R^(3) - frac(32, 81) π R^(3)) - 1$ $= frac(8, 19)$.
  ]),
  "tu-luyen-22": flow-solution([
    Gọi $H "," K "," C "," D$ là các điểm như trong hình vẽ.

    Gọi $H C = x ( 0 < x < 70 )$ và $D K = y ( 0 < y < 70 )$.

    Quãng đường đi từ $A$ đến $C$ là $A C = sqrt(10^(2) + x^(2)) ⇒ t_(1) = frac(A C, v_("Sahara ")) = frac(sqrt(10^(2) + x^(2)), 30) .$

    Quãng đường đi từ $D$ đến $B$ là $D B = sqrt(10^(2) + y^(2)) ⇒ t_(2) = frac(D B, v_("Sahara ")) = frac(sqrt(10^(2) + y^(2)), 30) .$

    Quãng đường đi từ $C$ đến $D$ là $t_(3) = frac(C D, v_("đường nhựa")) = frac(70 - ( x + y ), 50) .$

    Tổng thời gian mà nhà địa chất học đi từ $A$ đến $B$ là $T = t_(1) + t_(2) + t_(3)$

    Suy ra $T ( x ";" y ) = frac(sqrt(10^(2) + x^(2)), 30) + frac(sqrt(10^(2) + y^(2)), 30) + frac(70 - ( x + y ), 50) .$

    Đây là một biểu thức có dạng đối xứng 2 biến $x "," y$ và ta cần tìm $min T ( x ";" y )$

    Ta có $T ( x ";" y ) = frac(sqrt(10^(2) + x^(2)), 30) + frac(sqrt(10^(2) + y^(2)), 30) + frac(70 - ( x + y ), 50)$.

    Hay, ta có

    $mat(T ( x ";" y ) , = frac(sqrt(10^(2) + x^(2)), 30) + frac(35 - x, 50) + frac(sqrt(10^(2) + y^(2)), 30) + frac(35 - y, 50); , = f ( x ) + f ( y ), delim: #none)$

    Xét hàm số $f ( u ) = frac(sqrt(10^(2) + u^(2)), 30) + frac(35 - u, 50) "," 0 < u < 70 .$

    Đạo hàm

    $vec(f ' ( u ) = frac(u, 30 sqrt(10^(2) + u^(2))) - frac(1, 50) = 0, ⇔ sqrt(10^(2) + u^(2)) = frac(5 u, 3) > 0 ⇔ u = frac(15, 2) ., delim: #none)$

    Lập bảng biến thiên, ta có $min_(0 < u < 70) f ( u ) = f lr(( frac(15, 2) ))$ $= frac(29, 30) .$

    Do đó, ta có $T ( x ";" y ) = f ( x ) + f ( y ) ≥ frac(29, 30) + frac(29, 30)$ $= frac(29, 15)$ $≈ "1,93"$ giờ.

    Dấu "=" xảy ra khi và chỉ khi $x = y = frac(15, 2) ( "km" )$.
  ]),
  "tu-luyen-23": flow-solution([
    Đáp án: 6

    #align(center, image("../figures/image670.svg", width: 46.8mm))

    Tam giác $A E F$ vuông tại $E$ có $E F = A E dot tan 30^(0) = frac(x sqrt(3), 3)$.

    $E F$ cũng là đường cao của hình lăng trụ tam giác đều được tạo thành.

    Lại có, đáy của hình lăng trụ được tạo thành là tam giác đều có cạnh bằng $a - 2 x$.

    $⇒ S = frac(lr(( a - 2 x ))^(2) sqrt(3), 4)$.

    Nên thể tích khối lăng trụ $V = frac(lr(( a - 2 x ))^(2) sqrt(3), 4) ⋅ frac(x sqrt(3), 3)$ $= frac(lr(( a - 2 x ))^(2) x, 4)$, $lr(( 0 < x < frac(a, 2) ))$.

    $V' = frac(1, 4) lr(( a - 2 x )) lr(( a - 6 x ))$; $V' = 0 ⇔ x = frac(a, 6)$

    Bảng biến thiên

    #align(center, variation(($0$, $frac(a,6)$, $frac(a,2)$), ($0$, $frac(a^3,54)$, $0$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $V$, derivative: $V'$, width: 110mm))

    Vậy, thể tích khối lăng trụ lớn nhất khi $x = frac(a, 6)$. Nên $b = 6$.
  ]),
  "tu-luyen-24": flow-solution([
    Đáp án: $"98,8"$.

    #align(center, image("../figures/schema-690.svg", width: 74.3mm))

    Kẻ đường cao $A M$, ta có $Δ A B C$ đều, cạnh bằng 2 nên $A M = sqrt(3)$.

    Gọi O là tâm của $Δ A B C ⇒ O M = frac(1, 3) A M = frac(sqrt(3), 3) ⇒ O H$ $= O M - x$ $= frac(sqrt(3), 3) - x$.

    Lại có $Δ O P Q$ đều nên $O H = frac(sqrt(3), 2) P Q ⇒ P Q = frac(2, sqrt(3)) O H$ $= frac(2 sqrt(3), 3) lr(( frac(sqrt(3), 3) - x ))$.

    Diện tích $Δ O P Q$ là $S_(Δ O P Q) = frac(1, 2) O H dot P Q = frac(sqrt(3), 3) lr(( frac(sqrt(3), 3) - x ))^(2)$.

    Diện tích lục giác đều: $S = 6 S_(Δ O P Q) = 2 sqrt(3) lr(( frac(sqrt(3), 3) - x ))^(2)$.

    Thể tích khối lăng trụ lục giác đều: $V ( x ) = 2 sqrt(3) x lr(( frac(sqrt(3), 3) - x ))^(2)$ $= 2 sqrt(3) lr(( frac(1, 3) x - frac(2 sqrt(3), 3) x^(2) + x^(3) ))$.

    Ta có: $V' ( x ) = 2 sqrt(3) lr(( frac(1, 3) - frac(4 sqrt(3), 3) x + 3 x^(2) ))$ $= 0$ $⇔ x$ $= frac(sqrt(3), 3)$ hoặc $x = frac(sqrt(3), 9)$.

    Lập bảng giá trị của $V ( x )$ với $x ∈ lr(( 0 ";" frac(sqrt(3), 3) ))$ ta thấy $V ( x )$ đạt giá trị lớn nhất bằng $frac(8, 81)$ tại $x = frac(sqrt(3), 9)$.

    Vậy thể tích lớn nhất của khối lăng trụ lục giác đều là $frac(8, 81) ( m^(3) ) ≃ "98,8" ( "dm"^(3) )$.
  ]),
  "tu-luyen-25": flow-solution([
    Đáp án: $16$.

    #align(center, image("../figures/schema-723.svg", width: 42.9mm))

    Gọi $x$ (giây, $x > 0$) là khoảng thời gian sau khi đóng nguồn điện hai điểm sáng gần nhau nhất.

    Đổi $4$ m/phút $= frac(1, 15)$ m/s; $10$ m/phút $= frac(1, 6)$ m/s

    Giả sử sau $x$ (giây), điểm sáng từ $B$ đi được quãng đường $B M = frac(1, 15) x$ và quãng đường $A N = frac(1, 6) x$.

    Áp dụng định lý cosin cho tam giác $A M N$, ta có:

    $M N^(2) = A M^(2) + A N^(2) - 2 A N ⋅ A M ⋅ cos hat(M A N)$

    $= lr(( 4 - frac(x, 15) ))^(2) + lr(( frac(x, 6) ))^(2) - 2 lr(( 4 - frac(x, 15) )) ⋅ frac(x, 6) ⋅ frac(4, 5)$ $= frac(lr(( 60 - x ))^(2), 225) + frac(x^(2), 36) - frac(8, 30) frac(lr(( 60 - x )) x, 15)$

    $= frac(3600 - 120 x + x^(2), 225) + frac(x^(2), 36) - frac(8 ⋅ lr(( - x^(2) + 60 x )), 450)$ $= frac(1, 20) x^(2) - frac(8, 5) x + 16$.

    Ta thấy $M N_(min) ⇔ M N^(2)_(min)$

    Do đó, đặt $f lr(( x )) = frac(1, 20) x^(2) - frac(8, 5) x + 16$, $x > 0$.

    Có $f' lr(( x )) = frac(1, 10) x - frac(8, 5)$

    $f' lr(( x )) = 0 ⇔ x = 16$.

    Bảng biến thiên

    #align(center, variation(($0$, $16$, $+infinity$), ([], $f(16)$, []), (1, 0, 1), ((0.5, $-$), (1.5, $+$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))

    Từ abnrg biến thiên suy ra $limits(min)_(lr(( 0 ";" + ∞ ))) f lr(( x )) = f lr(( 16 ))$.

    Vậy sau $16$ giây thì khoảng cách giữa hai điểm sáng là nhỏ nhất.
  ]),
  "tu-luyen-26": flow-solution([
    Đáp án: $"4,23"$.

    #align(center, image("../figures/schema-752.svg", width: 81.8mm))

    Ta có bỏ đi hình vuông cạnh $x lr(( 0 < x < 10 ))$ tạo được hình hộp chữ nhật có các cạnh lần lượt là $A B = 20 - x "," C D = 20 - 2 x$ và $x$

    Thể tích hình hộp bằng $V = x lr(( 20 - x )) lr(( 20 - 2 x )) = 2 x^(3) - 60 x^(2) + 400 x$

    Xét hàm số $f lr(( x )) = 2 x^(3) - 60 x^(2) + 400 x$ với $0 < x < 10$

    $⇒ f ' lr(( x )) = 6 x^(2) - 120 x + 400 = 0 ⇔ lr(bracket.l vec(x = frac(30 + 10 sqrt(3), 3) ∉ lr(( 0 ";" 10 )), x = frac(30 - 10 sqrt(3), 3) ∈ lr(( 0 ";" 10 )), delim: #none) )$

    Lập bảng biến thiên của hàm số ta có

    #align(center, variation(($0$, $frac(30-10 sqrt(3),3)$, $10$), ([], [], []), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $x$, function: $f(x)$, derivative: $f'(x)$, width: 110mm))

    Dựa vào bảng biến thiên ta có thể tích lớn nhất của hình hộp bằng $V = f lr(( frac(30 - 10 sqrt(3), 3) ))$ khi cắt bỏ đi $x = frac(30 - 10 sqrt(3), 3) ≈ "4,23"$.
  ]),
  "tu-luyen-27": flow-solution([
    Chọn D

    Gọi $a "," b "," c lr(( a > 0 "," b > 0 "," c > 0 ))$ là 3 kích thước của hình hộp chữ nhật. Không mất tính tổng quát $0 < c ≤ b ≤ a .$

    Theo bài ra $sqrt(a^(2) + b^(2) + c^(2)) = 3 sqrt(2) ⇒ a^(2) + b^(2) + c^(2)$ $= 18 lr(( 1 )) .$

    Diện tích toàn phần của khối hộp là $2 a b + 2 b c + 2 c a = 18 lr(( 2 )) .$

    Từ $lr(( 1 )) "," lr(( 2 ))$ ta có $lr(( a + b + c ))^(2) = a^(2) + b^(2) + c^(2) + 2 a b + 2 b c + 2 c a$ $= 36$ $⇒ a + b + c$ $= 6 lr(( 3 )) .$

    Từ $lr(( 3 )) "," lr(( 2 ))$ ta có: $a b + c lr(( 6 - c )) = 9 ⇒ a b = 9 + c^(2) - 6 c .$

    Thể tích của cái hòm $V = a b c = lr(( c^(2) - 6 c + 9 )) c = c^(3) - 6 c^(2) + 9 c "," lr(( 0 < c < sqrt(6) )) .$

    Đặt $h lr(( c )) = c^(3) - 6 c^(2) + 9 c ⇒ h' lr(( c )) = 3 c^(2) - 12 c + 9$ $⇒ h' lr(( c ))$ $= 0$ $⇔ lr(bracket.l vec(c = 1, c = 3, delim: #none) ) .$

    #align(center, variation(($0$, $1$, $sqrt(6)$), ($0$, $4$, $15 sqrt(6) - 36$), (0, 1, 0), ((0.5, $+$), (1.5, $-$)), (1,), variable: $c$, function: $h(c)$, derivative: $h'(c)$))

    Thể tích lớn nhất bằng $4 "dm"^(3)$ khi $c = 1 "," a = 4 "," b = 1 .$
  ]),
)
