#import "../figures/diagrams.typ" as fig

#let solutions = (
  bai-hoc-1: [
    #grid(columns: (1fr, 58mm), gutter: 3mm, align: (left + horizon, center + horizon), [
      Nhớ công thức: $v_(n d) = frac(v_(t t), S_(m n))$ (trong đó: $v_(n d)$ là tốc độ nước dâng, $v_(t t)$ là tốc độ thay đổi của thể tích, $S_(m n)$ là diện tích mặt nước tại thời điểm cần tính vận tốc nước dâng).

      \- Ta có: $v_(t t) = 11$

      \- Tính $S_(m n)$:
      $ frac(M N, A B) = frac(30, 45) ⇒ frac(M N, "13,5") = frac(30, 45) ⇒ M N = 9 $
      $ ⇒ S_(m n) = π dot M N^2 = 81 π $
    ], fig.cone(detail: true))

    Vậy $v_(n d) = frac(11, 81 π) ≈ "0,043"$ (cm/phút)
  ],
  bai-hoc-2: [
    *Đáp số:* $"0,02"$

    Gọi $h(t) med ("cm")$ và $r(t) med ("cm")$ lần lượt là chiều cao mực nước và bán kính mặt nước tại thời điểm $t$ (giây).

    Ta có $frac(r(t), h(t)) = frac(50, 51) ⇒ r(t) = frac(50, 51) h(t)$.

    Thể tích nước trong bể vào thời điểm $t$ là $V(t) = frac(1, 3) π r^2(t) h(t) = frac(2 thin 500, 7 thin 803) π h^3(t) med ("cm"^3)$.

    Gọi $t_0$ là thời điểm nước đầy bể. Ta có $h(t_0) = 51 med ("cm")$.

    Vì mỗi giây chiều cao mực nước tăng đều lên $2 med "cm"$ nên $h(t_0 - 1) = 51 - 2 = 49 med ("cm")$.

    Tốc độ tăng thể tích của nước trong khoảng thời gian một giây ngay trước khi bể đầy là
    $ frac(Δ V, Δ t) &= frac(V(t_0) - V(t_0 - 1), t_0 - (t_0 - 1)) \
        &= frac(2 thin 500, 7 thin 803) π (h^3(t_0) - h^3(t_0 - 1)) \
        &= frac(2 thin 500, 7 thin 803) π (51^3 - 49^3) \
        &≈ 15 thin "100,01698" med ("cm"^3"/s") \
        &≈ "0,02" med ("m"^3"/s"). $
  ],
  bai-hoc-3: [
    #align(center, scale(140%, reflow: true, fig.pool(detail: true)))

    7h đến 8 giờ 4 phút là 64 phút $⇒ V_n = 64 med "m"^3$
    $ V_(A B C.A' B' C') = S_(Δ A B C) dot A A' = frac(1, 2) dot A B dot B C dot A A' = frac(1, 2) dot 1 dot 25 dot 8 = 100 med "m"^3 $

    $⇒ V_n < V_(A B C.A' B' C') ⇒$ Mực nước nằm dưới cạnh $B C$

    $⇒ S_(m n) = S_(M N P Q)$

    Đặt $M N = x ⇒ A M = frac(M N, B C) dot A B = frac(x, 25) dot 1 = frac(x, 25)$
    $ ⇒ V_n = frac(1, 2) dot A M dot M N A A' = frac(1, 2) dot frac(x, 25) dot x dot 8 = 64 ⇒ x = 20 $

    $⇒ S_(M N P Q) = M N dot M Q = x dot 8 = 160$

    Vậy $v_(n d) = frac(1, 160) ⇒ a = 160$
  ],
  bai-hoc-4: [
    Gọi $h$ là mực nước của bể tại thời điểm $t$ phút ($h,t > 0$, $h$ đơn vị là $m$).

    Suy ra: Thể tích nước lúc đó là:
    $ V = frac(h (12 + 12 + 2h), 2) dot 15 = 15h (12 + h) med ("m"^3) $

    Mặt khác: Theo giả thiết về tốc độ bơm nước thì lúc đó thể tích là:
    $ V = 50 dot t med ("m"^3) $

    Do đó:
    $ 15h (12 + h) = 50t &⇒ h^2 + 12h + 36 = frac(10, 3)t + 36 \
                       &⇒ h = sqrt(frac(10, 3)t + 36) - 6 $

    Tại $h = 5 med ("m")$ thì $t = frac(1, 50) dot 15 dot 5 (12 + 5) = frac(51, 2)$ phút

    Tốc độ dâng của mực nước tại lúc mực nước đúng $5 med "m"$ là:
    $ h'(t) = frac(5, 3 sqrt(frac(10, 3)t + 36) - 6) ⇒ h'(frac(51, 2)) ≈ "0,15" med ("m/phut") $

    *Đáp số:* $"0,15"$.
  ],
  tu-luyen-1: [
    Áp dụng công thức: $v_(n d) = frac(v_(t t), S_(m n))$

    - Đổi đơn vị: $v_(t t) = 2$ lít/phút $= 2000 med "cm"^3"/phút"$.
    - Xét mặt cắt qua trục của hình nón cụt (là hình thang vuông $O_1 O_2 B A$), gọi $M$, $N$ lần lượt là tâm và điểm trên đường tròn mặt nước ở độ cao $O_1 M = 30 med "cm"$.
    - Ta có tỷ lệ tuyến tính theo chiều cao (hoặc đường trung bình của hình thang vuông vì $M$ là trung điểm $O_1 O_2$):
      $ M N = frac(O_1 A + O_2 B, 2) = frac(20 + 40, 2) = 30 med ("cm"). $
    - Diện tích mặt nước tại thời điểm nước sâu 30~cm là:
      $ S_(m n) = π dot M N^2 = π dot 30^2 = 900π med ("cm"^2). $
    - Vậy tốc độ dâng lên của mực nước là:
      $ v_(n d) = frac(2000, 900 π) = frac(20, 9 π) ≈ "0,71" med ("cm/phút"). $

    *Đáp án:* 0,71 cm/phút
  ],
  tu-luyen-2: [
    Áp dụng công thức: $v_(n d) = frac(v_(t t), S_(m n))$

    - Ta có tốc độ bơm nước: $v_(t t) = "0,5" = frac(1, 2) med ("m"^3"/phút")$.
    - Vì mực nước ở độ cao $h = "1,5" med "m"$ đúng bằng một nửa chiều cao bể (3 m), nên mặt thoáng của nước là hình vuông có cạnh $x$ bằng độ dài đường trung bình của mặt bên hình thang cân:
      $ x = frac(A B + A' B', 2) = frac(2 + 4, 2) = 3 med ("m"). $
    - Diện tích bề mặt nước tại thời điểm đó là:
      $ S_(m n) = x^2 = 3^2 = 9 med ("m"^2). $
    - Vậy tốc độ dâng lên của mực nước là:
      $ v_(n d) = frac(frac(1, 2), 9) = frac(1, 18) med ("m/phút"). $
    - Suy ra $a = 1, b = 18 ⇒ a + b = 19$.

    *Đáp án:* 19
  ],
  tu-luyen-3: [
    Áp dụng công thức: $v_(n d) = frac(v_(t t), S_(m n))$

    - Đổi đơn vị: $v_(t t) = 14$ lít/phút $= 14000 med "cm"^3"/phút"$.
    - Xét mặt cắt ngang của máng là hình thang cân. Khi mực nước ở độ cao 20~cm (bằng một nửa chiều cao máng là 40~cm), bề rộng mặt nước $x$ là đường trung bình của hình thang:
      $ x = frac(40 + 100, 2) = 70 med ("cm"). $
    - Mặt nước là hình chữ nhật có chiều rộng $x = 70 med "cm"$ và chiều dài bằng chiều dài máng $L = 200 med "cm"$. Do đó diện tích mặt nước là:
      $ S_(m n) = x dot L = 70 dot 200 = 14000 med ("cm"^2). $
    - Vậy tốc độ dâng lên của mực nước là:
      $ v_(n d) = frac(14000, 14000) = 1 med ("cm/phút"). $

    *Đáp án:* 1 cm/phút
  ],
  tu-luyen-4: [
    Áp dụng công thức: $v_(n d) = frac(v_(t t), S_(m n))$

    - Đổi đơn vị: $v_(t t) = "3,2"$ lít/phút $= 3200 med "cm"^3"/phút"$.
    - Gọi $O$ là tâm của miệng bán cầu, $S$ là điểm thấp nhất của đáy bồn, $M$ là tâm của đường tròn mặt nước và $N$ là một điểm nằm trên đường tròn mặt nước.
    - Ta có $O S = R = 50 med "cm"$, độ sâu mực nước $M S = 20 med "cm" ⇒$ khoảng cách từ tâm $O$ đến mặt nước là:
      $ O M = O S - M S = 50 - 20 = 30 med ("cm"). $
    - Xét tam giác $O M N$ vuông tại $M$ có $O N = R = 50 med "cm"$. Áp dụng định lý Pythagore:
      $ r = M N = sqrt(O N^2 - O M^2) = sqrt(50^2 - 30^2) = 40 med ("cm"). $
    - Diện tích mặt nước hình tròn tại thời điểm đó là:
      $ S_(m n) = π dot r^2 = π dot 40^2 = 1600π med ("cm"^2). $
    - Vậy tốc độ dâng lên của mực nước là:
      $ v_(n d) = frac(3200, 1600π) = frac(2, π) ≈ "0,64" med ("cm/phút"). $

    *Đáp án:* 0,64 cm/phút
  ],
  tu-luyen-5: [
    Chậu là hình chóp cụt đều, đáy là tam giác đều cạnh $1$ dm và $3$ dm, chiều cao $4$ dm.

    Gọi $h$ là chiều cao mực nước tính từ đáy nhỏ lên.

    Cạnh tam giác đều tại độ cao $h$ là: $a(h) = 1 + frac(3 - 1, 4) h = 1 + frac(h, 2)$.

    Diện tích mặt cắt ngang: $S(h) = frac(sqrt(3), 4) (1 + frac(h, 2))^2$.

    Thể tích nước đến độ cao $h$:
    $ V(h) = integral_0^h frac(sqrt(3), 4) (1 + frac(x, 2))^2 dif x = frac(sqrt(3), 4) (h + frac(h^2, 2) + frac(h^3, 12)). $

    *a) Đúng*

    Lưu lượng bơm không đổi: $frac(d V, d t) = "0,5" med "dm"^3"/phút"$.

    Mà: $frac(d V, d t) = S(h) dot frac(d h, d t)$.

    Suy ra: $frac(d h, d t) = frac("0,5", S(h))$.

    Khi $h$ tăng thì $S(h)$ tăng, nên $frac(d h, d t)$ giảm.

    Vậy a) đúng.

    #block(sticky: true)[*b) Đúng*]

    Thể tích cả chậu ứng với $h = 4$:
    $ V(4) = frac(sqrt(3), 4) (4 + frac(16, 2) + frac(64, 12)) = frac(sqrt(3), 4) dot frac(52, 3) = frac(13 sqrt(3), 3) med "dm"^3. $

    Vậy b) đúng.

    *c) Đúng*

    Sau $10$ phút, lượng nước bơm vào là: $"0,5" dot 10 = 5 med "dm"^3$.

    Ta giải: $frac(sqrt(3), 4) (h + frac(h^2, 2) + frac(h^3, 12)) = 5$.

    Suy ra: $h ≈ "3,2724" med "dm"$.

    Làm tròn đến hàng phần trăm: $h ≈ "3,27" med "dm"$.

    Vậy c) đúng.

    *d) Sai*

    Tại $h ≈ "3,2724"$:
    $ S(h) = frac(sqrt(3), 4) (1 + frac(h, 2))^2 ≈ "3,0093" med "dm"^2. $

    Tốc độ dâng lên: $frac(d h, d t) = frac("0,5", "3,0093") ≈ "0,166" med "dm/phút"$.

    Không phải $"4,32" med "dm/phút"$.

    Vậy d) sai.
  ],
  tu-luyen-6: [
    #set par(spacing: 4mm)
    *Trả lời:* 0,08

    Gọi chiều cao của mực nước tại thời điểm $t$ là $h med ("m")$ với điều kiện $0 < h ≤ 4$.

    Mặt nước song song với đáy nên tiết diện mực nước là hình thang đồng dạng với đáy. Theo tính chất đồng dạng ta có đáy trên của tiết diện mực nước là $L J = 3 + frac(3, 4) h$.

    Diện tích tiết diện mực nước
    $ S_(J L E F) = frac(1, 2) (L J + E F) E L = frac(1, 2) (3 + frac(3, 4) h + 3) h = frac(1, 2) h dot (6 + frac(3, 4) h). $

    Thể tích khối nước là:
    $ V = S_(J L E F) dot A D = frac(1, 2) h dot (6 + frac(3, 4) h) dot 12 = 6h dot (6 + frac(3, 4) h) = frac(9, 2) h^2 + 36h med ("m"^3). $

    Mặt khác lượng nước bơm vào bể trong 18 giờ là $18 dot 4 = 72 med "m"^3$.

    Vậy ta có:
    $ frac(9, 2) h^2 + 36h = 72 ⇔ frac(9, 2) h^2 + 36h - 72 = 0 ⇔ cases(
      h = -4 + 4 sqrt(2) med ("t.m"),
      h = -4 - 4 sqrt(2) med (l), delim: "[",
    ) $

    Gọi $h(t)$ là hàm số biểu thị chiều cao của nước tại thời điểm $t$ giờ từ khi bắt đầu bơm thì tốc độ thay đổi chiều có mực nước tại thời điểm $t$ giờ từ khi bắt đầu bơm là $h'(t)$.

    Mặt khác lượng nước được bơm vào bể với tốc độ không đổi là $4 med "m"^3"/giờ"$ nên ta có
    $ V'(t) = 4 ⇔ V'(h) dot h'(t) = 4 ⇔ (9h + 36) dot h'(t) = 4 ⇔ h'(t) = frac(4, 9h + 36) $

    Theo trên, tại thời điểm 18 giờ từ khi bắt đầu bơm ta có $h = -4 + 4 sqrt(2)$ nên
    $ h'(-4 + 4 sqrt(2)) = frac(4, 9(-4 + 4 sqrt(2)) + 36) = "0,07856" ≈ "0,08" med ("m/h"). $
  ],
  tu-luyen-7: [
    *Đáp số:* 12

    #align(center, scale(130%, reflow: true, fig.triangle-solution))

    Gọi $h(t) med ("dm")$ là chiều cao của mực nước dâng khi bơm được $t$ phút, có $h(t) = A' K$.

    Gọi $x med ("dm")$ là cạnh của tam giác đều mặt nước.

    Có
    $ A O &= R = frac(2, 3) dot frac(5 sqrt(3), 2) = frac(5 sqrt(3), 3); \
      A' O' &= R' = frac(2, 3) dot frac(2 sqrt(3), 2) = frac(2 sqrt(3), 3); \
      D I &= R_1 = frac(2, 3) dot frac(x sqrt(3), 2) = frac(x sqrt(3), 3) $

    Và
    $ A H &= R - R' = frac(5 sqrt(3), 3) - frac(2 sqrt(3), 3) = sqrt(3); \
      D K &= R_1 - R' = frac(x sqrt(3), 3) - frac(2 sqrt(3), 3) = frac(sqrt(3), 3) (x - 2). $

    Theo Ta-let, có
    $ frac(A' K, A' H) = frac(D K, A H) ⇔ frac(h(t), h) = frac(frac(sqrt(3), 3) (x - 2), sqrt(3)) ⇔ frac(h(t), 3) = frac((x - 2), 3) ⇔ h(t) = x - 2. $

    Thể tích khối chóp cụt đều $D E F.A' B' C'$ là
    $ V &= frac(1, 3) dot h(t) dot (frac(x^2 sqrt(3), 4) + frac(2^2 sqrt(3), 4) + sqrt(frac(x^2 sqrt(3), 4) dot frac(2^2 sqrt(3), 4))) \
        &= frac(1, 3) h(t) dot (frac(x^2 sqrt(3), 4) + frac(4 sqrt(3), 4) + frac(2x sqrt(3), 4)) $

    Lượng nước được bơm vào bể sau $t$ phút là $frac(t sqrt(3), 3)$ lít $= frac(t sqrt(3), 3) med ("dm"^3)$.

    #block(sticky: true)[Do đó, ta có]
    $ &frac(1, 3) h(t) dot (frac(x^2 sqrt(3), 4) + frac(4 sqrt(3), 4) + frac(2x sqrt(3), 4)) = frac(sqrt(3), 3) t \
      ⇔ &h(t) dot (x^2 + 2x + 4) = 4t \
      ⇔ &h(t) dot ((x - 2)^2 + 6(x - 2) + 12) = 4t \
      ⇔ &h(t) dot (h^2(t) + 6h(t) + 12) = 4t \
      ⇔ &h^3(t) + 6h^2(t) + 12h(t) = 4t quad "(*)" $

    Lấy đạo hàm hai vế, ta được:
    $ 3h^2(t) dot h'(t) + 12h(t) dot h'(t) + 12 dot h'(t) = 4 $

    Suy ra $h'(t) = frac(4, 3h^2(t) + 12h(t) + 12)$

    Từ (\*), thay $t = 14$ ta được $h^3(14) + 6h^2(14) + 12h(14) = 56 ⇔ h(14) = 2$.

    Vậy $h'(14) = frac(4, 3 dot 2^2 + 12 dot 2 + 12) = frac(1, 12)$, tức là $a = 12$.
  ],
)
