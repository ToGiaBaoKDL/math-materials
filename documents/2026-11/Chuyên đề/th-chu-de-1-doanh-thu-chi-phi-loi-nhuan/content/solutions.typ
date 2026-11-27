#import "../figures/variations.typ": tables

#let solutions = (
  "minh-hoa-1": [
    Đáp án: 1347.

    Lợi nhuận khi bán hết $x$ sản phẩm với $lr((x ∈ ℕ^(*) ";" 1 ≤ x ≤ 4500))$ là:

    $L (x) = F (x) - x dot G (x) = - "0,01" x^(2) + 450 x - 30000 - 340 x$

    $⇒ L (x) = - "0,01" x^(2) + 110 x - 30000$ (nghìn đồng).

    Để lợi nhuận thu được lớn hơn $100$ triệu đồng $= 100000$ (nghìn đồng).

    $⇒ L (x) > 100000 ⇔ - "0,01" x^(2) + 110 x - 30000 > 100000$.

    $⇔ - "0,01" x^(2) + 110 x - 130000 > 0 ⇔ "1346,68" dots.h < x < "9653,31" dots.h$

    Giao với điều kiện $lr((x ∈ ℕ^(*) ";" 1 ≤ x ≤ 4500)) ⇒ "1346,68" dots.h < x ≤ 4500 ⇒ x_(min) = 1347$ (sản phẩm)

    Vậy doanh nghiệp cần sản xuất ít nhất $1347$ (sản phẩm)
  ],
  "minh-hoa-2": [
    Đáp án: 333.

    Với $1 ≤ x ≤ 500$, lợi nhuận khi sản xuất $x$ sản phẩm là
    $
      f(x) &= F(x) - x dot G(x) \
           &= x^3 - 1999x^2 + 1001000x + 250000 - x lr((x + 1000 + 250000/x)) \
           &= x^3 - 2000x^2 + 1000000x.
    $

    $f' (x) = 3 x^(2) - 4000 x + 1000000$;

    $f' (x) = 0 ⇔ lr(bracket.l vec(x = frac(1000, 3) ≈ "333,33" ∈ lr([ 1 ";" 500 ]), x = 1000 ∉ lr([ 1 ";" 500 ]), delim: #none))$.

    #block(sticky: true)[Ta lập bảng biến thiên của hàm số trên đoạn $lr([ 1 ";" 500 ])$]
    #align(center, tables.at("minh-hoa-2"))

    Từ bảng biến thiên, ta có: $limits(max)_(lr([ 1 ";" 500 ])) f(x) = f lr((frac(1000, 3))) ≈ 148148148$.

    Vì $x$ là số tự nhiên, nên ta tính thêm hai giá trị của $x$ liền kề $frac(1000, 3)$:

    $f (333) ≈ 148148037 ";" f (334) ≈ 148147704.$

    Do đó doanh nghiệp lợi nhuận thu được là lớn nhất khi sản xuất 333 sản phẩm.
  ],
  "minh-hoa-3": [
    Giá mỗi suất buffe ban đầu là 200 ngàn đồng một suất thì mỗi ngày nhà hàng bán được 100 suất.

    Gọi $x$ là số lần giảm giá 10 ngàn đồng, số lượng suất buffe tăng lên $10 x$ suất.

    Giá bán một suất buffle sau khi giảm là $200 - 10 x$ ngàn đồng.

    Số lượng buffe bán được tương ứng là $100 + 10 x$ suất.

    Doanh thu $Q (x) = lr((100 + 10 x)) dot lr((200 - 10 x)) = - 100 x^(2) + 1000 x + 20000.$

    Ta có $Q' (x) = - 200 x + 1000 = 0 ⇔ x = 5.$

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, tables.at("minh-hoa-3"))

    Từ bảng biến thiên ta thấy doanh thu $Q (x)$ lớn nhất khi $x = 5$ (giảm giá vé 5 lần).

    Vậy để doanh thu trong một ngày lớn nhất, nhà hàng cần bán một suất buffe với giá $200 - 10 dot 5 = 150$ ngàn đồng.
  ],
  "minh-hoa-4": [
    Gọi giá vé sau khi điều chỉnh là $20 + x lr((x + 20 > 0))$

    Số khách là: $1000 - 100 x$

    Tổng thu nhập
    $
      f (x) &= lr((20 + x dot 1 + 2)) lr((1000 - 100 x)) \
      &= lr((22 + x)) lr((1000 - 100 x)) \
      &= - 100 x^(2) - 1200 x + 22000
    $

    #block(sticky: true)[Bảng biến thiên]
    #align(center, tables.at("minh-hoa-4"))

    $limits(max)_(lr((- 20 ";" + ∞))) f (x) = f lr((- 6))$. Suy ra giá vé là: $x + 20 = 20 - 6 = 14$ USD
  ],
  "minh-hoa-5": [
    Đáp án: 41.

    Đổi 1 tấn $= 1000$ kg.

    Gọi giá bán rau tăng so với dự kiến là $x$ ($x ∈ ℝ ";" 0 ≤ x ≤ 50$) (nghìn đồng/kg).

    Khi đó giá tiền 1 kg rau là $30 + x$ (nghìn đồng/kg).

    Vì giá bán rau tăng 1000 đồng/kg thì số rau thừa tăng 20 kg, và số rau thừa này được thu mua hết để làm thức ăn chăn nuôi với giá 2000 đồng/kg nên số tiền bán rau thu được là:

    $f (x) = lr((30 + x)) lr((1000 - 20 x)) + 20 x dot 2 = - 20 x^(2) + 440 x + 30000$ (nghìn đồng)

    Xét hàm số $f (x) = - 20 x^(2) + 440 x + 30000$ ta có:

    $f' (x) = - 40 x + 440 = 0 ⇔ x = 11$

    Mà $f (0) = 30000 ";" f (11) = 32420 ";" f (50) = 2000$

    $⇒ f (x)_(max) = 32420 ⇔ x = 11$.

    Do đó để mỗi ngày thu được số tiền bán rau lớn nhất thì trang trại đó nên bán rau với giá 41 nghìn đồng
  ],
  "minh-hoa-6": [
    Đáp án: 300

    Ta có: $f (x) = frac(300 x + 50, x) "," x ∈ ℕ^(*) ⇔ f (x) = 300 + frac(50, x)$.

    Thấy $f' (x) = - frac(50, x^(2)) < 0 "," ∀ x ≠ 0 ⇒$ Hàm số $f (x)$ luôn nghịch biến (giảm) trên mỗi khoảng xác định. Do đó chi phí sản xuất trung bình cho mỗi sản phẩm sẽ giảm khi số lượng sản phẩm tăng.

    Ta có:
    $
      limits(lim)_(x → + ∞) f (x) &= limits(lim)_(x → + ∞) lr((300 + frac(50, x))) \
      &= limits(lim)_(x → + ∞) 300 + limits(lim)_(x → + ∞) frac(50, x) \
      &= 300.
    $

    Do đó chi phí sản xuất trung bình cho mỗi sản phẩm không thấp hơn 300 (nghìn đồng)
  ],
  "minh-hoa-7": [
    Đáp số: 284

    Gọi $π (x)$ là lợi nhuận của doanh nghiệp khi bán $x$ sản phẩm với mức thuế $t$.

    Ta có: $π (x) = f (x) - g (x) - t x = lr((2006 x - x^(2))) - lr((x^(2) + 1438 x - 1209)) - t x$.


    $
      ⇒ π (x) &= - 2 x^(2) + lr((568 - t)) x + 1209 \
      &⇒ π' (x) = - 4 x + lr((568 - t)) = 0 ⇒ x = frac(568 - t, 4).
    $

    Vì $π (x)$ là hàm bậc hai có $a < 0$ nên suy ra $max π (x) = π lr((frac(568 - t, 4)))$.

    Số tiền thuế nhà nước thu được để doanh nghiệp cũng nhận được lợi nhuận lớn nhất là $T (t)$:


    $
      T (t) &= t x = t lr((frac(568 - t, 4))) \
      &= frac(1, 4) t lr((568 - t)) ≤ frac(1, 4) lr((frac(t + 568 - t, 2)))^(2) \
      &= 20164.
    $

    Dấu $" = " ⇔ t = 568 - t ⇔ t = 284$ (thỏa mãn điều kiện $0 < t < 320$).

    Suy ra, $max T (t) = 20164$ khi $t = 284$.

    Vậy giá trị của thuế phụ thu cần tìm là $t = 284$ (nghìn đồng).
  ],
  "tu-luyen-1": [
    Ta có số tiền thu được khi bán $x$ tấn sản phẩm là $P(x) ⋅ x = lr((50 - x^(2))) x$.

    Vậy số tiền lợi nhuận thu được sẽ được tính bởi công thức:

    $f (x) = lr((50 - "0,001" x^(2))) x - lr((95 + 35 x)) = - "0,001" x^(3) + 15 x - 95$ với $0 ≤ x ≤ 100$.

    Ta có: $f' (x) = - "0,003" x^(2) + 15 = 0 ⇔ lr(bracket.l mat(x = 50 sqrt(2), (n); x = - 50 sqrt(2), (l), delim: #none))$.

    Ta có: $cases(display(mat(f (0) = - 95; f lr((50 sqrt(2))) ≈ 612; f (100) = 405, delim: #none)))$.

    Vậy lợi nhuận lớn nhất nhà máy $A$ có thể thu được trong một tháng khi bán hàng cho nhà máy $B$ là $612$ triệu đồng.
  ],
  "tu-luyen-2": [
    Gọi $x$ là số lần tăng giá 100 nghìn đồng $(x > 0)$.

    Khi đó, số căn được cho thuê là: $100 - x$ (căn)

    Tổng số tiền thu được trong một tháng là:


    $
      (100 - x) (8000000 + 100000 x) &= 100000 (100 - x) (80 + x) \
      &= 100000 lr((- x^(2) + 20 x + 8000)) \
      &= 100000 lr([ - (x - 10)^(2) + 8100 ]) ≤ 810000000 "," ∀ x > 0
    $

    Dấu "=" xảy ra khi $x = 10$ (thỏa mãn)

    Vậy để thu được doanh thu là lớn nhất thì người quản lí nên đặt giá thuê mỗi căn hộ là: $8000000 + 100000 dot 10 = 9000000$ (đồng).
  ],
  "tu-luyen-3": [
    Gọi $x$ là số lần giảm $"0,25" \$$. Cước thuê bao hàng tháng lúc này là $40 - "0,25" x$ với $0 ≤ x ≤ 160$ (do mức cước không thể âm), và số thuê bao mới là $1000 x$. Do đó, tổng số thuê bao là $100000 + 1000 x$. Hàm doanh thu bằng số thuê bao nhân với cước mỗi thuê bao trả:

    $
      R &= (100000 + 1000x)(40 - "0,25"x) \
        &= 1000(100 + x)(40 - "0,25"x) \
        &= 1000(4000 + 15x - "0,25"x^2).
    $

    Giải phương trình $R' = 0$, ta được
    $ R' = 1000(15 - "0,5"x) = 0 ⇔ x = 30. $

    Trên đoạn $[0; 160]$, ta so sánh doanh thu tại $x = 30$ và hai đầu mút:
    $
      R(0)   &= 1000(4000 + 15 dot 0 - "0,25" dot 0^2) &&= 4000000, \
      R(30)  &= 1000(4000 + 15 dot 30 - "0,25" dot 30^2) &&= 4225000, \
      R(160) &= 1000(4000 + 15 dot 160 - "0,25" dot 160^2) &&= 0.
    $

    Vậy doanh thu tối đa khi $x = 30$. Điều này tương ứng với 30 lần giảm $"0,25" \$$, tức là cước thuê bao hàng tháng là $40 \$ - "7,5" \$ = "32,5" \$$. Số thuê bao tại mức cước này là $100000 + 30 dot 1000 = 130000$.
  ],
  "tu-luyen-4": [
    Đáp án: 70

    - Khối lượng tôm giống vụ tôm vừa qua là 100 kg

    - Gọi $x$ là khối lượng tôm giống giảm đi.

    - Khối lượng tôm thu hoạch trong 1 kg/m² tôm giống là $2000: 100 = 20 ("kg")$.

    - Khi giảm đi 0,2 kg/m² tôm giống thì sản lượng thu hoạch tăng thêm trên $1 "m"^(2)$ là $(2400 - 2000): 100 = 4 "kg/m"^(2)$

    - $x$ là khối lượng tôm giống giảm đi suy ra số tôm giống cần thả là $(100 - x) "kg"$.

    - Sản lượng thu hoạch được trong 1 kg tôm giống là $(20 + a x) "kg"$

    Sản lượng thu hoạch được là $f(x) = lr((100 - x)) lr((20 + a x))$

    Khi giảm 20 kg tôm giống, sản lượng thu hoạch là 2400 kg, nên $f(20) = 2400$. Do đó
    $ (100 - 20)(20 + 20a) = 2400 quad ⇒ quad a = "0,5". $

    Thay $a = "0,5"$ vào biểu thức sản lượng:
    $
      f(x) &= (100 - x)(20 + "0,5"x) \
           &= -"0,5"x^2 + 30x + 2000.
    $

    Vậy $f(x)$ đạt giá trị lớn nhất khi $x = 30$.

    Vậy cần phải thả là $70 "kg"$ tôm giống.
  ],
  "tu-luyen-5": [
    Trả lời: 15

    Gọi số người trên chuyến bay là $n$ (người), thì giá vé cho mỗi khách hàng thay đổi theo tốc độ thay đổi của số hành khách và được biểu thị bởi hàm số $p(n) = a n + b$

    Ta có hệ phương trình
    $ cases(5a + b = 85% dot 8000, 6a + b = 82% dot 8000) quad ⇔ quad cases(a = -240, b = 8000). $

    Vậy $p(n) = - 240 n + 8000$

    Khi đó, lợi nhuận của mỗi chuyến là
    $
      f(n) &= n dot p(n) - 4000 - 1000n \
           &= -240n^2 + 7000n - 4000.
    $

    Ta có $f'(n) = -480n + 7000$. Giải phương trình $f'(n) = 0$, ta được $n = frac(7000, 480) ≈ "14,6"$.

    Ta so sánh $f(5) = 25000$, $f(14) = 46960$, $f(15) = 47000$ và $f(20) = 40000$.

    Vậy mỗi chuyến bay, số khách hàng là 15 người thì lợi nhuận của hãng cao nhất.
  ],
  "tu-luyen-6": [
    Đáp án: 7

    Số sản phẩm xuất khẩu là $E (x) = R (x) - Q (x) = 40 x - 3200$.

    Vì $E (x) > 0$ nên $x > 80$

    Lợi nhuận xuất khẩu là $L (x) = lr((150 - x - a)) lr((40 x - 3200))$

    Thuế nhà nước thu là $T (x) = a lr((40 x - 3200))$

    Theo đề bài tỉ lệ 4:1 nên $frac(L (x), T (x)) = 4 ⇔ x = 150 - 5 a$.

    Với $x = 150 - 5 a$ ta có $L (a) = 4 a lr((2800 - 200 a)) ≤ 100 lr((2 a + 28 - 2 a))^(2) = 78400$

    Dấu đẳng thức xảy ra khi $2 a = 28 - 2 a ⇔ a = 7$.
  ],
  "tu-luyen-7": [
    Gọi số máy móc công ty sử dụng để sản xuất là $x lr((x ∈ Ν "," x > 0))$.

    Thời gian cần để sản xuất hết $8000$ quả bóng là: $frac(8000, 30 x)$.

    Tổng chi phí để sản xuất là: $P (x) = 200 x + frac(8000, 30 x) dot 192 = 200 x + frac(51200, x)$

    Ta có: $P' (x) = 200 - frac(51200, x^(2)) = 0 ⇔ x^(2) = 256 ⇔ lr(bracket.l vec(x = 16, x = - 16 (L), delim: #none))$.

    #align(center, tables.at("tu-luyen-7"))

    Vậy công ty nên sử dụng $16$ máy để chi phí hoạt động là thấp nhất.
  ],
  "tu-luyen-8": [
    Đáp án: 38.

    Chi phí sản xuất cho $x$ sản phẩm là $x G (x) = x^(3) - 77 x^(2) + 1000 x + 40000$ (nghìn đồng).

    Lợi nhuận thu được của doanh nghiệp:


    $
      h (x) &= - 2 x^(2) + 1312 x - lr((x^(3) - 77 x^(2) + 1000 x + 40000)) \
      &= - x^(3) + 75 x^(2) + 312 x - 40000 quad "(nghìn đồng)".
    $

    Ta có: $h ' (x) = - 3 x^(2) + 150 x + 312$.

    Xét $h ' (x) = 0 ⇔ lr(bracket.l vec(x = 52, x = - 2, delim: #none))$.

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, tables.at("tu-luyen-8"))

    Vậy lợi nhuận lớn nhất của doanh nghiệp khoảng $38$ triệu đồng.
  ],
  "tu-luyen-9": [
    Đáp án: 253

    Ta có chi phí

    $H(200) = 35950000$

    $H (x - 200) = 2 (x - 200)^(3) + 100000 (x - 200) - 50000 "," 400 ≥ x > 200$

    Ta có lợi nhuận thu được tính như sau:

    $f(x) = cases(display(vec(x^3 - 1999 x^2 + 1001000 x + 250000, - frac(100000 x^2, frac(3,2) x + 1) - frac(99,100) (2 x^3 + 100000 x - 50000), delim: #none)) & "khi" 0 ≤ x ≤ 200, display(vec(x^3 - 1999 x^2 + 1001000 x + 250000, - frac(100000 x^2, frac(3,2) x + 1) - frac(99,100) H(200) - frac(98,100) H(x-200), delim: #none)) & "khi" 200 < x ≤ 400)$

    \*. Xét trường hợp khi $0 ≤ x ≤ 200$

    $f(x) = - "0,98" x^(3) - 1999 x^(2) + 902000 x + 299500 - frac(200000 x^(2), 3 x + 2)$

    $⇒ f ' (x) = frac(- "26,46" x^(4) - "36017,28" x^(3) + "8070912,24" x^(2) + 10080008 x + 3608000, (3 x + 2)^(2))$

    $⇒ f ' (x) = 0 ⇔ x ≈ "196,98"$

    #block(sticky: true)[BBT:]
    #align(center, tables.at("tu-luyen-9a"))

    \*. Xét trường hợp khi $200 < x ≤ 400$

    $f(x) = - "0,96" x^(3) - 823 x^(2) + 667800 x - 11500 - frac(200000 x^(2), 3 x + 2) "," 200 < x ≤ 400$

    $⇒ f' (x) = - "2,88" x^(2) - 1646 x + 667800 - frac(600000 x^(2) + 800000 x, lr((3 x + 2))^(2))$

    $⇒ f' (x) = 0 ⇔ x ≈ "253,11"$

    #block(sticky: true)[BBT:]
    #align(center, tables.at("tu-luyen-9b"))

    Vì số sản phẩm sản xuất được là số tự nhiên, từ BBT trên ta so sánh $f (253)$ và $f (254)$

    Ta có: $f (253) ≈ "83893648,05"$ và $f (254) ≈ "83892445,32"$

    Vậy doanh nghiệp cần sản xuất 253 sản phẩm thì lợi nhuận là lớn nhất
  ],
  "tu-luyen-10": [
    a) Chi phí phát hành cho mỗi cuốn là 4 nghìn đồng, tức là 0,4 vạn đồng.

    Suy ra chi phí phát hành cho $x$ cuốn là $"0,4" x$ (vạn đồng).

    Theo đề bài, ta có tổng chi phí xuất bản và phát hành cho $x$ cuốn tạp chí là:

    $T(x) = C(x) + "0,4" x = "0,0001" x^(2) + "0,2" x + 10000 "," x > 0.$

    b) Ta có $M(x) = frac(T(x), x) = "0,0001" x + "0,2" + frac(10000, x)$.

    Xét hàm số $f(x) = "0,0001" x + "0,2" + frac(10000, x)$, với $0 < x ≤ 30000$.

    $vec(f ' (x) = "0,0001" - frac(10000, x^(2)) = frac("0,0001" x^(2) - 10000, x^(2)), f ' (x) = 0 ⇔ x = 10000 ("do " x > 0)., limits(lim)_(x → 0^(+)) f(x) = + ∞., delim: #none)$

    #block(sticky: true)[Bảng biến thiên:]
    #align(center, tables.at("tu-luyen-10"))

    Dựa vào bảng biến thiên, ta thấy giá trị của $M(x)$ nhỏ nhất khi $x = 10000$.

    Vậy số lượng tạp chí cần xuất bản sao cho chi phí trung bình thấp nhất là $x = 10000$ (cuốn).

    Chi phí trung bình cho một cuốn tạp chí khi xuất bản 10000 cuốn là: $M(10000) = 22000$ (đồng)
  ],
  "tu-luyen-11": [
    Số lượng vé bán ra lúc giá vé tăng $y %$:

    $200 - 200 dot frac(3 y, 4 dot 100) = 200 - frac(3, 2) y$

    Giá vé mới bán ra lúc giá vé tăng:

    $200 + 200 dot frac(y, 100) = 200 + 2 y$

    Tổng doanh thu:

    $A (y) = lr((200 - frac(3, 2) y)) lr((200 + 2 y))$

    Vậy tổng doanh thu hàng ngày của công viên đạt mức cao nhất là:

    $A (y)_(max) = A lr((frac(50, 3))) = frac(122500, 3)$ nghìn đồng

    Khi đó giá vé mới là $200 + 2 dot frac(50, 3) = 233$ nghìn đồng
  ],
  "tu-luyen-12": [
    Số kilogam thành phẩm của mỗi con cá lần nuôi đầu là $frac(3000, 40 dot 50) = "1,5" lr(("kg"))$

    Gọi $x$ là lượng cá sẽ giảm trên mỗi $m^(2)$

    Khi đó khối lượng trung bình của mỗi con cá khi đó là $"1,5" + frac(x, 8) dot "0,5" lr(("kg"))$

    Tổng lượng cá lúc đó là $lr((40 - x)) dot 50$

    Năng suất khi đó là $f (x) = lr((40 - x)) dot 50 dot lr(("1,5" + frac("0,5" x, 8))) = - "3,125" x^(2) + 50 x + 3000$

    Năng suất lớn nhất đạt được tại $x = - frac(b, 2 a) = - frac(50, 2 dot lr((- "3,125"))) = 8$

    Như vậy cần giảm 8con/m2 để đạt năng suất lớn nhất

    Tổng lượng cá cần thả để đạt năng suất tốt nhất là $lr((40 - 8)) dot 50 = 1600$ (con)
  ],
  "tu-luyen-13": [
    Gọi $f (x)$ là hàm biểu thị tổng lợi nhuận của doanh nghiệp khi bán hết $x$ sản phẩm

    $g (t)$ là hàm biểu thị tổng mức thuế nhà nước phụ thu ứng với $x$ sản phẩm mà doanh nghiệp bán hết

    Khi đó $f (x) = F (x) - G (x) - x dot t$ với $x ∈ lr((0 ";" 2000))$

    $= 2000 x - x^(2) - x^(2) - 1440 x - 50 - x t$

    $= - 2 x^(2) + lr((560 - t)) x - 50$

    $f' (x) = - 4 x + 560 - t ⇒ x = frac(560 - t, 4) ∈ lr((0 ";" 2000))$

    #block(sticky: true)[Bảng biến thiên]
    #align(center, tables.at("tu-luyen-13a"))


    $
      limits(max)_((0; 2000)) f(x) &= f((560-t)/4), \
      g(t) &= x dot t = (560-t)/4 dot t
    $
    với $t ∈ lr((0 ";" 300))$.

    $⇒ g (t) = - frac(1, 4) t^(2) + 140 t$

    #block(sticky: true)[Bảng biến thiên]
    #align(center, tables.at("tu-luyen-13b"))

    Vậy $g (t)$ max khi $t = 280$ (nghìn đồng)
  ],
  "tu-luyen-14": [
    Gọi số lần giảm 100 nghìn đồng là $x (x > 0)$

    Giá tham gia tua của một người là: $"2,1" - "0,1" x$ (triệu đồng/người)

    Số người tham giam gia là $142 + 20 x$ (người)

    Doanh thu $f (x) = lr(("2,1" - "0,1" x)) lr((142 + 20 x)) = - 2 x^(2) + "27,8" x + "298,2"$.

    Do $f (x)$ là một đa thức bậc 2 nên $f (x)$ đạt giá trị lớn nhất tại $x = frac(- "27,8", - 2 dot 2) = "6,95"$.

    Vậy giá tham gia tua của một người để doanh thu từ tua là lớn nhất là:

    $"2,1" - "0,1" dot "6,95" = "1,41"$ (triệu đồng)
  ],
  "tu-luyen-15": [
    Số lượng đặt hàng là $x$ thì giá bán mỗi linh kiện là $p (x) = 40000 - "0,01" x^(2)$ đồng ($0 ≤ x ≤ 1500$).

    Tổng giá trị đơn hàng là $x ⋅ p (x) = x lr((40000 - "0,01" x^(2))) = 40000 x - "0,01" x^(3)$.

    Chi phí để công ty sản xuất $x$ linh kiện là $C (x) = 10000000 + 10000 x$.

    Lợi nhuận của công ty $A$ là

    + Số lượng đặt hàng là $x$ thì giá bán mỗi linh kiện là $p (x) = 40000 - "0,01" x^(2)$ đồng $(0 ≤ x ≤ 1500)$. Tổng giá trị đơn hàng là $x dot p (x) = x lr((40000 - "0,01" x^(2))) = 40000 x - "0,01" x^(3)$.

    + Chi phí để công ty sản xuất $x$ linh kiện là $C (x) = 10000000 + 10000 x$.

    Lợi nhuận của công ty $A$ là
    $
      f (x) &= x dot p (x) - C (x) = lr((40000 x - "0,01" x^(3))) - lr((10000000 + 10000 x)) \
      &⇒ f (x) = - "0,01" x^(3) + 30000 x - 10000000.
    $

    $⇒ f ′ (x) = - "0,03" x^(2) + 30000$. $f ′ (x) = 0 ⇔ - "0,03" x^(2) + 30000 = 0 ⇔ x^(2) = 1000000 ⇔ x = 1000$ (do $0 ≤ x ≤ 1500$).
  ],
  "tu-luyen-16": [
    Từ giả thiết ta có hàm chi phí sản xuất vi mạch là: $C lr((a "," b)) = 50 + 15 dot 2 lr((a + b)) + 32 dot lr((2 a b))$

    Sau khi giảm đi 15 pm của mỗi kích thước của vi mạch thì chi phí sản xuất được biễu diễn lại theo hàm mới là: $C lr((a - 15 "," b - 15)) = 50 + 15 dot 2 lr((a + b - 30)) + 64 lr((a - 15)) lr((b - 15))$ (triệu đồng)

    Đơn giá bán ra mỗi chiếc vi mạch là: $R lr((a - 15 "," b - 15)) = 428 lr((a - 15)) lr((b - 15))$ (triệu đồng)

    Lợi nhuận = Doanh thu - Chi phí nên khi cả 2 kích thước thành phần của vi mạch giảm đi 15 pm thì lợi nhuận thu được mỗi chiếc bằng chi phí sản xuất của mỗi chiếc vi mạch đó sẽ tương ứng với đơn giá bán ra sẽ gẩp 2 lần chi phí sản xuất.

    Từ đó ta có thể suy ra được: $R lr((a - 15 "," b - 15)) = 2 C lr((a - 15 "," b - 15))$

    Khi đó ta có phương trình: $5 + 3 lr((a + b - 30)) = 15 lr((a - 15)) lr((b - 15)) ⇒ b = frac(4 lr((57 a - 865)), 3 lr((5 a - 76))) (1)$.

    Lợi nhuận ban đầu lúc này được biểu diễn theo hàm số sau:

    $T (a) = R (a) - C (a) = frac(82542 a^(2) - 1260190 a + 115200, 3 lr((5 a - 76))) "," a > 15$ (triệu đồng)

    Xét
    $
      T' (a) &= frac(27514, 5) - frac(770392 dot 3, 5 lr((15 a - 228))^(2)) \
      &= 0 ⇔ a = a_(0) = frac(76, 5) + frac(2, 5) sqrt(frac(7, 3)) > 15
      quad "(thỏa mãn)".
    $

    Suy ra $T lr((a_(0)))$ là giá trị lợi nhuận nhỏ nhất, thế vào $(1)$ suy ra $b_(0) = frac(4 lr((57 a_(0) - 865)), 3 lr((5 a_(0) - 76)))$

    Tức $2 dot lr((a + b)) ≈ "63,2" lr(("pm"))$.
  ],
  "tu-luyen-17": [
    Trước hết ta có hàm chi phí sản xuất là: $C (x) = 75 + lr((80 + T)) x - x^(2)$

    Doanh thu của công ty anh An biểu diễn theo hàm $R (x) = x dot p (x) = x lr((200 - 3 x))$

    Lợi nhuận mà công ty anh An có được là: $P (x) = R (x) - C (x) = - 2 x^(2) + lr((120 - T)) x - 75$

    Do cần xác định số lượng bộ sách bán ra đề lợi nhuận là cao nhất nên ta có:

    $P' (x) = 0 ⇔ - 4 x^(2) + lr((120 - T)) = 0 ⇔ x = 30 - frac(T, 4)$

    Khi đó với thuế mỗi bộ sách là $T$ thì tồng mức thuế công ty phải trả là $G (T) = T lr((30 - frac(T, 4)))$

    Khi lợi nhuận của công ty đạt giá trị cao nhất thì tổng mức thuế phải chi trả cũng đồng thời cao nhất nên ta suy ra $G' (T) = 0 ⇔ frac(T, 2) - 30 = 0 ⇔ T = 60$ (nghìn đồng).
  ],
  "tu-luyen-18": [
    Gọi $f (x)$ là lợi nhuận mà lái xe có thể thu về khi chở $x$ (người) $lr((x ∈ ℕ^(*)))$ trong chuyến xe đó. Khi đó: $f (x) = frac(1, 2) x lr((44 - x))^(2)$, với $0 < x ≤ 16$.

    Ta có:
    $
      f ' (x) &= frac(1, 2) lr([ lr((44 - x))^(2) - 2 x lr((44 - x)) ]) \
      &= frac(1, 2) lr((44 - x)) lr((44 - 3 x)).
    $

    Với $0 < x ≤ 16$ thì $f ' (x) = 0 ⇔ x = frac(44, 3)$. Mà $14 < frac(44, 3) < 15$ nên ta có bảng biến thiên như sau:

    #align(center, tables.at("tu-luyen-18"))

    Với $f (14) = 6300 "," f (15) = "6307,5"$. Căn cứ vào bảng biến thiên ta có $limits(max)_(lr((0 ";" 16 ])) f (x) = "6307,5"$ (nghìn đồng). Vậy người lái xe đó có thể thu được nhiều nhất khoảng 6,31 triệu đồng. (Khi chở 15
  ],
)
