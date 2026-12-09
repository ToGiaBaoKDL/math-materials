#import "/templates/variation-table.typ": variation
#import "../figures/homework.typ": islands

#let solutions = (
  "bai-hoc-1": [
    *Đáp án:* 39,9

    Dựa vào hình 2 ta thấy đồ thị hàm số $y = f ( x ) = a x ^(3) + b x ^(2) + c x + d lr(( a < 0 ))$ và đường thẳng $y = 30$ cắt nhau tại 3 điểm phân biệt có hoành độ $x = 0 ";" x = 50 ";" x = 80 .$

    $⇒ a x ^(3) + b x ^(2) + c x + d = 30 ⇔ a x ^(3) + b x ^(2) + c x + d - 30 = 0$ \
    có 3 nghiệm phân biệt $x = 0 ";" x = 50 ";" x = 80 .$

    $ ⇒ a x ^(3) + b x ^(2) + c x + d - 30 = a x lr(( x - 50 )) lr(( x - 80 )) = a lr(( x ^(3) - 130 x ^(2) + 4000 x )) $

    Suy ra $f lr(( x )) = a lr(( x ^(3) - 130 x ^(2) + 4000 x )) + 30$ $⇒ f' lr(( x )) = a lr(( 3 x ^(2) - 260 x + 4000 ))$

    $ f' lr(( x )) = 0 ⇔ lr(bracket.l mat(x = 20 lr(( "TM" )); x = frac(200, 3) lr(( "TM" )), delim: #none) ) . $

    Theo bài ra độ cao nhỏ nhất bằng 6 hay $f lr(( 20 )) = 6 ⇔ a = - frac(1, 1500)$

    Độ cao lớn nhất mà tàu lượn siêu tốc đạt được là $f lr(( frac(200, 3) )) = frac(3230, 81) ≈ "39,9" .$

  ],
  "bai-hoc-2": [
    Hàm số bậc hai trên bậc nhất có dạng $y = f lr(( x )) = frac(a x ^(2) + b x + c, x - 2)$

    Theo giả thiết ra có: $A lr(( "2,5" ";" 0 )) "," B lr(( 4 ";" "4,5" ))$

    Vì $A "," B$ thuộc đồ thị hàm số nên $cases(display(mat("6,25" a + "2,5" b + c = 0; 16 a + 4 b + c = 9, delim: #none)))$ (1)

    Ta có: $f' lr(( x )) = frac(a x ^(2) - 4 a x - 2 b - c, ( x - 2 ) ^(2))$

    $f' lr(( x _(B) )) = 0 ⇒ frac(a dot 4 ^(2) - 4 a dot 4 - 2 b - c, ( 4 - 2 ) ^(2)) = 0 ⇒ 2 b + c = 0$ (2)

    Từ (1) và (2) suy ra $a = - 1 "," b = "12,5" "," c = - 25$

    Khi đó $f lr(( x )) = frac(- x ^(2) + "12,5" x - 25, x - 2) = - x + "10,5" - frac(4, x - 2)$

    $ lim_(x → +∞) lr([ f(x) - (-x+"10,5") ]) = lim_(x → +∞) (-x+"10,5"-4/(x-2)+x-"10,5") = lim_(x → +∞) (-4)/(x-2) = 0 $

    Vậy $y = - x + "10,5"$ là tiệm cận xiên của đồ thị hàm số

    Tọa độ giao điểm $G$ là nghiệm của hệ phương trình \
    $cases(y=-x+"10,5", y=0) ⇔ cases(x="10,5",y=0) ⇒ G("10,5" ";" 0)$

    Tương tự ta tìm được $A lr(( "2,5" ";" 0 )) "," C lr(( 10 ";" 0 ))$

    $C G = x _(G) - x _(C) = "10,5" - 10 = "0,5"$

    Vậy vị trí máy bay tiếp đất cách điểm giới hạn một khoảng 0,5 đơn vị.

  ],
  "bai-hoc-3": [
    Dễ dàng suy ra được $e = 1$ và đồ thị có đường tiệm cận đứng là $x = - 1$

    Gọi đường tiệm cận xiên của đồ thị hàm số $f lr(( x ))$ là $y = a x + b$

    Theo giả thiết ta có: $cases(display(- a + b = frac(2, 3)), display(3 a + b = 2)) ⇔ cases(display(a = frac(1, 3)), display(b = 1))$ nên đường tiệm cận xiên là $y = frac(1, 3) x + 1$

    Hàm số $f lr(( x )) = frac(a x ^(2) + b x + c, x + e)$ được viết lại dưới dạng $f lr(( x )) = frac(1, 3) x + 1 + frac(d, x + 1)$

    Lợi nhuận $=$ Doanh thu $-$ Chi phí $⇔ P lr(( x )) = R lr(( x )) - f lr(( x )) ⇔ x ^(2) + 2 x - frac(1, 3) x - 1 - frac(d, x + 1)$

    Theo giả thiết lợi nhuận thu về khi bán 200 sản phẩm bằng $5250$ USD.

    Khi đó $P lr(( 2 )) = "5,25" ⇔ frac(19, 3) - frac(d, 3) = "5,25" ⇔ d = frac(13, 4) = "3,25"$

    Vậy $f lr(( x )) = frac(1, 3) x + 1 + frac("3,25", x + 1)$ có đạo hàm $f' lr(( x )) = frac(1, 3) - frac("3,25", lr(( x + 1 )) ^(2)) = 0 ⇔ lr(bracket.l vec(x = frac(- sqrt(39), 2) - 1 lr(( italic("loai") )), x = frac(sqrt(39), 2) - 1 lr(( italic("nhan") )), delim: #none) )$

    Bảng biến thiên:

    #align(center, variation(($0$, $(sqrt(39))/2-1$, $+∞$), ($17/4$, $(sqrt(39))/3 + 2/3$, $+∞$),
      (1,0,1), ((0.5, $-$), (1.5, $+$)), (1,), width: 108mm))

    Vậy số sản phẩm khi chi phí đạt giá trị nhỏ nhất là $lr(( frac(sqrt(39), 2) - 1 )) dot 100 ≈ 25$ sản phẩm.

  ],
  "bai-hoc-4": [
    Gọi $M lr(( x _(0) ";" y _(0) )) ∈ lr(( C )) ⇒ y _(0) = frac(2 x _(0) - 3, x _(0) - 2)$ và $y' _(0) = - frac(1, lr(( x _(0) - 2 )) ^(2))$ và có $I lr(( 2 ";" 2 ))$

    Phương trình tiếp tuyến $lr(( d ))$ của $lr(( C ))$ tại $M$: $y = frac(- 1, lr(( x _(0) - 2 )) ^(2)) lr(( x - x _(0) )) + frac(2 x _(0) - 3, x _(0) - 2)$

    $lr(( d ))$ cắt hai đường tiệm cận tại hai điểm phân biệt $A lr(( 2 ";" frac(2 x _(0) - 2, x _(0) - 2) )) ","$ $B lr(( 2 x _(0) - 2 ";" 2 ))$.

    Theo trên ta có: $I A = sqrt(lr(( frac(2 x _(0) - 2, x _(0) - 2) - 2 )) ^(2)) = frac(2, abs(x _(0) - 2)) ";" I B = sqrt(lr(( 2 x _(0) - 2 - 2 )) ^(2)) = 2 abs(x _(0) - 2)$

    $⇒ I A dot I B = 4$

    Chu vi tam giác $A I B$ là:

    $ P = I A + I B + A B = I A + I B + sqrt(I A ^(2) + I B ^(2)) ≥ 2 sqrt(I A dot I B) + sqrt(2 dot I A dot I B) = 4 + 2 sqrt(2) $

    Đẳng thức xảy ra khi $I A = I B$

    Hay $frac(2, abs(x _(0) - 2)) = 2 abs(x _(0) - 2) ⇒ lr(( x _(0) - 2 )) ^(2) = 1 limits(stretch(arrow.r))^(x _(0) > 2) x _(0) = 3$

    Vậy $M lr(( 3 ";" 3 )) ⇒ I M = sqrt(2) ≈ "1,41"$

  ],
  "bai-hoc-5": [
    *Đáp số: 43,9*

    Ta có $y' = frac(x ^(2) - 4 x - 2 a - b, lr(( x - 2 )) ^(2))$. Vì $lr(( 1 ";" 1 ))$ là điểm cực trị của đồ thị hàm số nên $cases(display(y lr(( 1 )) = 1), display(y' lr(( 1 )) = 0))$

    $ ⇒ cases(display(frac(1 + a + b, 1 - 2) = 1), display(1 ^(2) - 4 ⋅ 1 - 2 a - b = 0)) ⇒ cases(display(a + b = - 2), display(2 a + b = - 3)) ⇒ cases(display(a = - 1), display(b = - 1)) . $

    Hàm số trở thành $y = frac(x ^(2) - x - 1, x - 2) = x + 1 + frac(1, x - 2) "," x ≠ 2$.

    Gọi $A lr(( 2 + a ";" 3 + a + frac(1, a) )) "," B lr(( 2 - b ";" 3 - b - frac(1, b) ))$ là hai điểm thuộc hai nhánh đồ thị với $a "," b > 0$. Ta có:

    $
      A B^2 &= (a+b)^2 + (a+b+1/a+1/b)^2 = (a+b)^2 + (a+b+(a+b)/(a b))^2 \
            &= (a+b)^2 lr([1+(1+1/(a b))^2]) \
            &= (a+b)^2 (2+2/(a b)+1/(a^2 b^2)) limits(gt.eq)^("AM–GM") 4a b (2+2/(a b)+1/(a^2 b^2)) \
            &= 8+8a b+4/(a b) limits(gt.eq)^("AM–GM") 8+8 sqrt(2).
    $

    Độ dài ngắn nhất của cây cầu (theo đường chim bay) là $A B × 10 = sqrt(8 + 8 sqrt(2)) × 10 ≈ std.box(stroke: #0.5pt, inset: #3pt, "43,9") m$.

    Dấu “=” xảy ra khi và chỉ khi $a = b$ và $8 a b = frac(4, a b) ⇔ a = b = frac(1, root(4, 2))$.

  ],
  "bai-hoc-6": [
    *Đáp án:* 6,16.

    Đồ thị $lr(( C ))$ của một hàm số bậc ba có dạng: $f lr(( x )) = a x ^(3) + b x ^(2) + c x + d lr(( a ≠ 0 ))$.

    Vì đồ thị $lr(( C ))$ đi qua các điểm $A lr(( 0 ";" 8 )) "," B lr(( 2 ";" "5,4" )) "," K lr(( 5 ";" "6,75" ))$ và $H lr(( 8 ";" 0 ))$ nên ta có:

    $ cases(display(d = 8), display(8 a + 4 b + 2 c + d = "5,4"), display(125 a + 25 b + 5 c + d = "6,75"), display(512 a + 64 b + 8 c + d = 0)) ⇔ cases(display(a = - frac(1, 10)), display(b = frac(21, 20)), display(c = - 3), display(d = 8)) . $

    Suy ra $f lr(( x )) = - frac(1, 10) x ^(3) + frac(21, 20) x ^(2) - 3 x + 8$.

    Điểm $M$ thuộc $lr(( C ))$ sao cho khoảng cách từ $M$ đến $d$ là nhỏ nhất khi và chỉ khi tiếp tuyến của $lr(( C ))$ tại $M$ song song với $d$ ($lr(( x _(M) > 5 ))$.

    Ta có: $f' lr(( x )) = - frac(3, 10) x ^(2) + frac(21, 10) x - 3$.

    Đường thẳng $d$ có hệ số góc $k = - frac(13, 9)$.

    Suy ra: $- frac(3, 10) x ^(2) + frac(21, 10) x - 3 = - frac(13, 9) ⇔ lr(bracket.l vec(x = "6,16", x = "0,84" < 5, delim: #none) )$.

    Do $x _(M) > 5$ nên $x _(M) = "6,16"$ thỏa mãn.

  ],
  "tu-luyen-1": [
    Ta có $O B = O A + A B = 3$

    Đồ thị hàm số $y = f lr(( x ))$ cắt trục $O x$ tại 3 điểm $O lr(( 0 ";" 0 ))$, $A lr(( frac(15, 8) ";" 0 ))$, $B lr(( 3 ";" 0 ))$ nên

    $y = f lr(( x )) = a x lr(( x - frac(15, 8) )) lr(( x - 3 ))$ (với $a > 0$).

    $ ⇒ y = f lr(( x )) = a lr(( x ^(3) - frac(39, 8) x ^(2) + frac(45, 8) x )) . $

    $ ⇒ y' = f' lr(( x )) = a lr(( 3 x ^(2) - frac(39, 4) x + frac(45, 8) )) . $

    Ta có $f' lr(( x )) = 0 ⇔ lr(bracket.l vec(x = frac(5, 2), x = frac(3, 4), delim: #none) )$.

    Khi đó tọa độ của đỉnh đồi là $lr(( frac(3, 4) ";" "0,729" ))$ và tọa độ tại điểm sâu nhất của hồ là $lr(( frac(5, 2) ";" h ))$.

    Đồ thị hàm số $y = f lr(( x ))$ đi qua điểm $lr(( frac(3, 4) ";" "0,729" ))$ nên suy ra $a = frac(48, 125)$.

    $ ⇒ y = f lr(( x )) = frac(48, 125) lr(( x ^(3) - frac(39, 8) x ^(2) + frac(45, 8) x )) $

    $⇒ h = f lr(( frac(5, 2) )) = - "0,3"$

    Vậy độ sâu nhất của hồ là $300 m$.

  ],
  "tu-luyen-2": [
    Giả sử tuyến cáp treo được thiết kế nối đảo với điểm $M lr(( x _(0) ";" frac(x _(0)^(2) + 1, x _(0)) ))$ trên đường bao của khu đô thị với độ dài ngắn nhất. Khi đó

    $O M = sqrt(x_0^2+((x_0^2+1)/x_0)^2) = sqrt(x_0^2+(x_0+1/x_0)^2)$

    $= sqrt(2x_0^2+1/x_0^2+2) ≥ sqrt(2 sqrt(2x_0^2 dot 1/x_0^2)+2) = sqrt(2 sqrt(2)+2) ≈ "2,2".$

    Dấu “=” xảy ra khi và chỉ khi $2 x _(0)^(2) = frac(1, x _(0)^(2)) ⇔ x _(0)^(4) = frac(1, 2) ⇔ x _(0) = ± frac(1, root(4, 2))$.

    Vậy, độ dài ngắn nhất của cáp treo là khoảng $"2,2"$ km.

  ],
  "tu-luyen-3": [
    Ta có $y = x + frac(1, x + 1)$ nên đồ thị hàm số $y = f lr(( x ))$ có tiệm cận đứng là $x = - 1$ và tiệm cận xiên là $y = x$.

    Suy ra đồ thị hàm số nhận $I lr(( - 1 ";" - 1 ))$ làm tâm đối xứng.

    Khoảng cách $A$, $B$ ngắn nhất khi $A$, $B$ đối xứng với nhau qua $I$.

    Gọi $A lr(( a ";" a + frac(1, a + 1) ))$ với $a > - 1$ suy ra $B lr(( - 2 - a ";" - 2 - a + frac(1, - a - 1) ))$.

    Khi đó $A B ^(2) = 4 lr(( a + 1 )) ^(2) + 4 lr(( a + 1 + frac(1, a + 1) )) ^(2) = 8 lr(( a + 1 )) ^(2) + frac(4, lr(( a + 1 )) ^(2)) + 8 ≥ 8 sqrt(2) + 8$.

    Dấu đẳng thức xảy ra khi và chỉ khi $8 lr(( a + 1 )) ^(2) = frac(4, lr(( a + 1 )) ^(2)) ⇔ a = - 1 + frac(1, root(4, 2))$.

    Suy ra $A B ≥ sqrt(8 sqrt(2) + 8) ≈ "4,39"$.

  ],
  "tu-luyen-4": [
    Ta có $h' lr(( x )) = - 2 "e" ^(- 2 x) + e ^(x) ";" h' lr(( x )) = 0 ⇔ x = frac(1, 3) ln 2 ∈ lr(( 0 ";" 2 ))$.

    Khi đó sợi dây sẽ gần với mặt đất một khoảng ngắn nhất bằng $h lr(( frac(1, 3) ln 2 )) = "1,89"$.

  ],
  "tu-luyen-5": [
    a) *Đúng*

    Gọi phương trình đường thẳng $B H$ có dạng $y = a x + b$.

    Đường thẳng $B H$ đi qua $B lr(( 12 ";" 0 ))$; $H lr(( 9 ";" 12 ))$ nên ta có hệ phương trình

    $ cases(display(mat(0 = 12 a + b; 12 = 9 a + b, delim: #none))) ⇔ cases(display(mat(a = - 4; b = 48, delim: #none))) $

    Vậy phương trình của đường thẳng _HB_ là $y = - 4 x + 48$.

    b) *Sai*.

    Hàm số $y = f ( x )$ có 2 điểm cực trị là $x = 2 ";" x = 6$ nên $f' ( x ) = a ( x - 2 ) ( x - 6 ) .$

    c) *Sai*.

    Ta có $f' ( x ) = a ( x - 2 ) ( x - 6 ) = a lr(( x ^(2) - 8 x + 12 ))$

    $ ⇒ f lr(( x )) = a lr(( frac(x ^(3), 3) - 4 x ^(2) + 12 x )) + c $

    Lại có ĐTHS $y = f ( x )$ đi qua 2 điểm $E lr(( 0 ";" 9 )) ";" G lr(( 9 ";" 0 ))$. Khi đó ta có hệ phương trình

    $ cases(display(mat(c = 9; 27 a + c = 0, delim: #none))) ⇒ cases(display(mat(a = frac(- 1, 3); c = 9, delim: #none))) $

    Suy ra $f lr(( x )) = - frac(1, 3) lr(( frac(x ^(3), 3) - 4 x ^(2) + 12 x )) + 9$

    Khi đó ta có $f' lr(( 7 )) = - frac(1, 3) dot lr(( 7 ^(2) - 8 dot 7 + 12 )) = - frac(5, 3)$

    Vậy tiếp tuyến tại điểm có hoành độ bằng $7$ không song song với đường thẳng _HB_.

    d) *Đúng*

    Gọi vị trí điểm cần đặt thang điểm trên đường cong _EFIG_ là điểm _M._

    Để khoảng cách từ điểm đặt thang đến lối đi là ngắn nhất thì _M_ là điểm mà tiếp tiếp tuyến của ĐTHS $y = f ( x )$ tại _M_ song song với đường thẳng _HB_

    Khi đó hoành độ của điểm _M_ thỏa mãn phương trình

    $ f' lr(( x )) = - 4 ⇔ - frac(1, 3) lr(( x ^(2) - 8 x + 12 )) = - 4 ⇔ lr(bracket.l mat(x = 0 ( l ); x = 8, delim: #none) ) $

    Suy ra $M lr(( 8 ";" frac(49, 8) ))$

    Khi đó khoảng cách ngắn nhất cần tìm là $d lr(( M ";" B H )) = frac(abs(4 dot 8 + frac(49, 9) - 48), sqrt(4 ^(2) + 1 ^(2))) ≈ "2,56"$

  ],
  "tu-luyen-6": [
    *Đáp án: $bold("1,92")$*

    Giả sử hình vuông $A B C D$ có $B "," C$ thuộc đồ thị hàm số $y = frac(2 x + 1, x - 1)$ và $A "," D$ thuộc đường thẳng $x + y - 4 = 0$ (hình vẽ) $⇒ B C ∥ A D$ nên $B C : x + y + m = 0 ( m ≠ - 4 )$.

    Hoành độ của $B "," C$ lần lượt là $x _(1) "," x _(2) ( x _(2) < 3 < x _(1) < 4 )$ (∗)

    thỏa mãn $frac(2 x + 1, x - 1) = - x - m ⇔ x ^(2) + ( m + 1 ) x + 1 - m = 0 "(∗∗)"$.

    Phương trình $"(∗∗)"$ có hai nghiệm phân biệt khi và chỉ khi \
    $Δ = m ^(2) + 6 a - 3 > 0 ⇔ lr(bracket.l vec(m < - 3 - 2 sqrt(3), m > - 3 + 2 sqrt(3), delim: #none) )$.

    Giả sử $B lr(( x _(1) ";" - x _(1) - m )) ";" C lr(( x _(2) ";" - x _(2) - m )) ⇒ M lr(( frac(x _(1) + x _(2), 2) ";" frac(- x _(1) - x _(2) - 2 m, 2) ))$ là trung điểm của $B C$.

    Hay $M ( frac(- m - 1, 2) ";" frac(1 - m, 2) )$.Ta có:

    $ d lr(( M ";" A D )) = B C ⇔ frac(abs(m + 4), sqrt(2)) = sqrt(2) dot abs(x _(2) - x _(1)) $

    $⇔ abs(m+4)=2 abs(x_2-x_1) ⇔ 3m^2+16m-28=0$

    $⇔ lr(bracket.l vec(m=(-8+2 sqrt(37))/3, m=(-8-2 sqrt(37))/3, delim: #none))$

    \+Với $m = frac(- 8 + 2 sqrt(37), 3)$,Phương trình (∗∗) có hai nghiệm $x _(1) "," x _(2)$ không thõa mãn điều kiện (∗).(Loại )

    \+ Với $m = frac(- 8 - 2 sqrt(37), 3)$,Phương trình (∗∗) có hai nghiệm $x _(1) "," x _(2)$ thõa mãn điều kiện (∗). Khi đó $B C ≈ "1,92"$

  ],
  "tu-luyen-7": [
    Đồ thị hàm số có tiệm cận đứng $x = - b = 1 ⇒ b = - 1$.

    Khi đó đồ thị hàm số $y = frac(x + a, x - 1)$ qua $lr(( 2 ";" 3 )) ⇒ 3 = frac(2 + a, 2 - 1) ⇒ a = 1$; hàm số là $std.box(stroke: #0.5pt, inset: #3pt, y = frac(x + 1, x - 1))$ (_C_).

    Gọi $M lr(( x _(0) ";" frac(x _(0) + 1, x _(0) - 1) )) ∈ lr(( C )) "," x _(0) > 1$. Tổng khoảng cách từ _M_ đến hai đường thẳng $Δ _(1) "," Δ _(2)$ là

    $d = d lr(( M "," Δ _(1) )) + d lr(( M "," Δ _(2) )) = frac(abs(2 x _(0) + frac(x _(0) + 1, x _(0) - 1) - 4), sqrt(5)) + frac(abs(x _(0) + 2 ⋅ frac(x _(0) + 1, x _(0) - 1) - 2), sqrt(5))$ ;

    $sqrt(5) d = abs(frac(2 x _(0)^(2) - 5 x _(0) + 5, x _(0) - 1)) + abs(frac(x _(0)^(2) - x _(0) + 4, x _(0) - 1)) = frac(2 x _(0)^(2) - 5 x _(0) + 5, x _(0) - 1) + frac(x _(0)^(2) - x _(0) + 4, x _(0) - 1)$
    #box[(vì $cases(display(2 x _(0)^(2) - 5 x _(0) + 5 > 0), display(x _(0) - 1 > 0), display(x _(0)^(2) - x _(0) + 4 > 0)) "," ∀ x _(0) > 1$).]

    Đặt $sqrt(5) d = frac(3 x _(0)^(2) - 6 x _(0) + 9, x _(0) - 1) = g lr(( x ))$ với $x > 1$.

    Ta có: $g' lr(( x )) = frac(3 x _(0)^(2) - 6 x _(0) - 3, lr(( x _(0) - 1 )) ^(2))$; $g' lr(( x )) = 0 ⇒ 3 x _(0)^(2) - 6 x _(0) - 3 = 0 ⇒ x _(0) = 1 + sqrt(2) > 1$.

    Ta có: $limits(min)_(lr(( 1 ";" + ∞ ))) g lr(( x )) = g lr(( 1 + sqrt(2) )) = 6 sqrt(2) ⇒ sqrt(5) d ≥ 6 sqrt(2) ⇒ std.box(stroke: #0.5pt, inset: #3pt, d ≥ frac(6 sqrt(10), 5))$.

    Dấu đẳng thức xảy ra khi $x _(0) = 1 + sqrt(2)$ $⇒ M lr(( 1 + sqrt(2) ";" 1 + sqrt(2) ))$.

    Khoảng cách _OM_ trên thực tế là $10 × sqrt(lr(( 1 + sqrt(2) )) ^(2) + lr(( 1 + sqrt(2) )) ^(2)) = 10 × lr(( 1 + sqrt(2) )) sqrt(2) ≈ std.box(stroke: #0.5pt, inset: #3pt, "34,1")$ mét.

  ],
  "tu-luyen-8": [
    *Trả lời: 49,5*

    Ta có parabol có đỉnh là điểm $lr(( 0 ";" 60 ))$ nên có pt là $y = c x ^(2) + 60$. Và parabol đi qua điểm $lr(( 40 ";" 0 ))$ nên $c = - frac(3, 80)$. Vậy pt của parabol là $y = - frac(3, 80) x ^(2) + 60$.

    Vì $X lr(( - 40 ";" 40 )) "," Y lr(( 40 ";" 30 ))$ nên ta có hpt: $cases(display(40 = - frac(5, 2) - 40 a + b), display(30 = frac(5, 2) + 40 a + b)) ⇔ cases(display(a = - frac(3, 16)), display(b = 35))$.

    Vậy pt của cầu $X Y$ là $y = frac(1, 25600) x ^(3) - frac(3, 16) x + 35$.

    Gọi $M lr(( x ";" frac(1, 25600) x ^(3) - frac(3, 16) x + 35 ))$ và $N lr(( x ";" - frac(3, 80) x ^(2) + 60 ))$ $lr(( 0 ≤ x ≤ 40 ))$.

    Suy ra $M N = - frac(3, 80) x ^(2) + 60 - frac(1, 25600) x ^(3) + frac(3, 16) x - 35 = - frac(1, 25600) x ^(3) - frac(3, 80) x ^(2) + frac(3, 16) x + 25$.

    Vì $M N ≥ 0$ nên $0 ≤ x ≤ "27,9962579"$ và GTLN của $M N$ bằng 25,2337682 khi $x = "2,490309932"$.

    $N$ và $Q$ là hai điểm đối xứng qua trục $O y$ \
    $⇒ N lr(( - x ";" - frac(3, 80) x ^(2) + 60 )) ⇒ P lr(( - x ";" frac(1, 25600) x ^(3) - frac(3, 16) x + 35 ))$.

    Khi đó $P Q = - frac(1, 25600) x ^(3) - frac(3, 80) x ^(2) + frac(3, 16) x + 25$ \
    ứng với $x = - "2,490309932"$ hay $P Q = "24,30110854"$.

    Vậy tổng độ dài hai đoạn cáp treo bằng 49,5 m.

  ],
  "tu-luyen-9": [
    Ta có $f' lr(( x )) = a x lr(( x - 4 )) ⇒ f lr(( x )) = a lr(( frac(x ^(3), 3) - 2 x ^(2) )) + C$

    Lại có: $f lr(( 0 )) = 0$ và $f lr(( 4 ";" 8 )) ⇒ cases(display(C = 0), display(a lr(( frac(4 ^(3), 3) - 2 dot 4 ^(2) )) = 8)) ⇒ cases(display(C = 0), display(a = - frac(3, 4)))$

    Suy ra $f lr(( x )) = - frac(1, 4) x ^(3) + frac(3, 2) x ^(2)$

    Gọi $M lr(( x _(0) ";" f lr(( x _(0) )) ))$ là tiếp điểm tại đó tiếp tuyến song song với đường thẳng $y = 20 - 2 x$

    Khi đó $- frac(3, 4) x _(0)^(2) + 3 x _(0) = - 2 ⇒ x _(0) = frac(6 + 2 sqrt(15), 3)$

    *Chiều dài cây cầu $bold(italic(L))$* có thể tính được bằng cách:

    $ L = d lr(( M ";" d )) = frac(abs(5 dot x _(0) + 1 dot f lr(( x _(0) )) - 20), sqrt(5 ^(2) + 1)) $

    *Tính chiều cao chênh lệch $bold(italic(H))$:*

    Ta có đường thẳng $Δ : y = a x + b$ là đường thẳng đi qua $M lr(( x _(0) ";" f lr(( x _(0) )) ))$ và vuông góc với $d : y = 20 - 2 x$

    Suy ra $a dot lr(( - 2 )) = - 1 ⇒ a = frac(1, 2)$ và $f lr(( x _(0) )) = frac(1, 2) x _(0) + b ⇒ b = f lr(( x _(0) )) - frac(1, 2) x _(0)$

    Khi đó $Δ : y = frac(1, 2) x + f lr(( x _(0) )) - frac(1, 2) x _(0)$

    Gọi $N ∈ d$ là đầu cầu thứ 2: \
    $cases(display(y _(N) = frac(1, 2) x _(N) + f lr(( x _(0) )) - frac(1, 2) x _(0)), display(y _(N) = 20 - 2 x _(N)))$ \
    $⇒ frac(5, 2) x _(N) = 20 - f lr(( x _(0) )) + frac(1, 2) x _(0) ⇒ x _(N) = frac(1, 5) x _(0) - frac(2, 5) f lr(( x _(0) )) + 8$

    $ ⇒ y _(N) = frac(4, 5) f lr(( x _(0) )) - frac(2, 5) x _(0) + 4 $

    Vậy:

    $ H = abs(lr(( frac(4, 5) f lr(( x _(0) )) - frac(2, 5) x _(0) + 4 )) - f lr(( x _(0) ))) $

    Chi phí xây dựng cây cầu: $C = 20000 L + 500 H ≈ 40946$ USD

  ],
  "tu-luyen-10": [
    Gọi $M lr(( x _(M) ";" y _(M) )) ∈ lr(( C _(1) )) : y = log _(3) x$ và $N lr(( x ";" y )) ∈ lr(( C _(2) )) : y = g lr(( x ))$.

    _M_, _N_ đối xứng qua $x - y + 1 = 0$ nên ta có: $cases(display(frac(x + x _(M), 2) - frac(y + y _(M), 2) + 1 = 0), display(1 ⋅ lr(( x - x _(M) )) + 1 ⋅ lr(( y - y _(M) )) = 0))$

    $⇔ cases(display(x - y + x _(M) - y _(M) + 2 = 0), display(x + y - x _(M) - y _(M) = 0)) ⇔ cases(display(y _(M) = x + 1), display(x _(M) = y - 1))$ hay $std.box(stroke: #0.5pt, inset: #3pt, M lr(( y - 1 ";" x + 1 )))$.

    Vì $M ∈ lr(( C _(1) ))$ nên $x + 1 = log _(3) lr(( y - 1 )) ⇒ y - 1 = 3 ^(x + 1) ⇒ y = 3 ^(x + 1) + 1 "hay" std.box(stroke: #0.5pt, inset: #3pt, y = g lr(( x )) = 1 + 3 ⋅ 3 ^(x))$.

    #align(center, islands(solution: true))

    Xét tiếp tuyến của đường cong $y = log _(3) x$ biết tiếp tuyến song song với đường thẳng $y = x + 1$.

    Hệ số góc tiếp tuyến là $k = 1$; gọi $M lr(( x _(0) ";" y _(0) ))$ là tiếp điểm thì $f' lr(( x _(0) )) = k ⇒ frac(1, x _(0) ln 3) = 1 ⇒ x _(0) = frac(1, ln 3) ";" y _(0) = log _(3) frac(1, ln 3)$.

    Độ dài ngắn nhất cây cầu (theo đường chim bay) bằng hai lần khoảng cách từ $M lr(( frac(1, ln 3) ";" log _(3) frac(1, ln 3) ))$ đến đường thẳng $y = x + 1$.

    Ta có: $d _(min) = 2 ⋅ frac(abs(frac(1, ln 3) - log _(3) frac(1, ln 3) + 1), sqrt(2)) × 100 ≈ std.box(stroke: #0.5pt, inset: #3pt, 282 m)$.

  ],
)
