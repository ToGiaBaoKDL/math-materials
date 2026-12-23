#import "../figures/diagrams.typ": triangle

#let solutions = (
  bai-hoc-1: [
    Gọi chiều cao của hình nón là $h$, khi đó bán kính đáy là $frac(h, 2)$.

    Gọi $V'(t)$ là tốc độ thay đổi thể tích tại thời điểm $t$, $h'(t)$ là tốc độ thay đổi chiều cao tại thời điểm $t$.

    Đề bài cho $V'(t) = "1,15"$, ta cần tính $h'(t)$ tại thời điểm $h = 4$
    $ V &= frac(1, 3) dot π R^2 h = frac(1, 3) dot π (frac(h, 2))^2 h = frac(1, 12) π h^3 \
      ⇒ V'(t) &= frac(1, 12) π dot 3h^2 dot h'(t) = frac(1, 4) π dot h^2 dot h'(t) \
      ⇒ "1,15" &= frac(1, 4) π dot 4^2 dot h'(t) ⇒ h'(t) ≈ "0,092". quad #strong[Chọn B] $
  ],
  bai-hoc-2: [
    Đề bài cho $x'(t) = "1,15"$, ta cần tính $θ'(t)$ tại thời điểm người đàn ông cách điểm trên con đường gần nhất với đèn pha $4.5 thin "m"$.
    $ tan θ = frac(x, 15) ⇒ frac(1, cos^2 θ) dot θ'(t) = frac(1, 15) dot x'(t) ⇒ θ'(t) = frac(1, 15) dot cos^2 θ dot x'(t) $

    Tại $x = "4,5" ⇒ cos θ = frac(15, sqrt(15^2 + "4,5"^2))$ và $x'(t) = "1,15"$ ta thay vào phương trình trên ta được:
    $ θ'(t) = frac(1, 15) dot frac(15^2, 15^2 + "4,5"^2) dot "1,2" ≈ "0,073". quad #strong[Chọn C] $
  ],
  bai-hoc-3: [
    #strong[Đáp án:] $"0,33"$.

    Với $x = 3 ⇒ P A = 5, P B = 10, B Q = 2 sqrt(21)$.

    Ta có: $P A^2 = P Q^2 + Q A^2 ⇔ P A^2 = 16 + Q A^2$

    Lấy đạo hàm hai vế ta được:
    $ 2 dot P A dot (P A)' = 2 dot Q A dot (Q A)' ⇒ (P A)' = frac(Q A, P A) dot (Q A)' = frac(3, 5) dot x' = frac(3, 5) dot "0,5" = "0,3". $

    Ta có: $P A + P B = 15 ⇒ (P A)' + (P B)' = 0 ⇒ (P B)' = -(P A)' ⇒ (P B)' = -"0,3"$.

    Vì độ dài dây không đổi nên $v_(P A) + v_(P B) = 0$.

    Ta có: $P B^2 = P Q^2 + B Q^2$.

    Lấy đạo hàm hai vế ta được:
    $ 2 dot P B dot (P B)' &= 2 dot B Q dot (B Q)' \
      ⇒ (B Q)' &= frac(P B, B Q) dot (P B)' = abs(frac(10, 2 sqrt(21)) dot (-"0,3")) ≈ "0,33" thin ("m/s"). $
  ],
  bai-hoc-4: [
    #strong[Đáp án:] $699$.

    Xét gốc thời gian $(t = 0)$ tại điểm $A(0; 10)$. Khi đó tại một thời điểm $t$, máy bay đang ở vị trí $B$ với $B A = x(t)$, ra đa đặt tại gốc tọa độ $O$ với $O B = s(t)$.

    Ta có phương trình liên hệ: $s(t) = sqrt(10^2 + x^2(t))$

    Lấy đạo hàm hai vế theo biến $t$, ta được $s'(t) = frac(x(t) dot x'(t), sqrt(10^2 + x^2(t)))$

    Ta có $s'(t)$ là tốc độ thay đổi khoảng cách giữa máy bay và ra đa tại thời điểm $t$, $x'(t)$ là vận tốc của máy bay tại thời điểm $t$.

    Xét tại thời điểm $t = t_0$ là thời điểm máy bay cách ra đa $16 thin "km"$. Ta có
    $ s'(t_0) = 546, x(t_0) = sqrt(16^2 - 10^2) = 2 sqrt(39) $

    Suy ra $x'(t_0) = frac(s'(t_0) sqrt(10^2 + x^2(t_0)), x(t_0)) = frac(546 dot 16, 2 sqrt(39)) ≃ 699$.

    Vậy vận tốc của máy bay là $699 thin "km/h"$.
  ],
  tu-luyen-1: [
    Gọi $h(t)$ (m) và $r(t)$ (m) lần lượt là chiều cao và bán kính mặt thoáng của mực nước trong bể tại thời điểm $t$ (phút).

    Theo định lí Talet (tỉ số hai tam giác đồng dạng), ta có mối liên hệ:
    $ frac(r, h) = frac(3, 6) = frac(1, 2) ⇒ r = frac(h, 2). $

    Thể tích phần nước trong bể tại thời điểm $t$ là:
    $ V = frac(1, 3) π r^2 h = frac(1, 3) π (frac(h, 2))^2 h = frac(1, 12) π h^3. $

    Gọi $V'(t)$ là tốc độ thay đổi thể tích nước và $h'(t)$ là tốc độ thay đổi chiều cao mực nước tại thời điểm $t$. Lấy đạo hàm hai vế theo $t$, ta được:
    $ V'(t) = frac(1, 12) π dot 3 h^2 dot h'(t) = frac(1, 4) π h^2 dot h'(t). $

    Theo đề bài, $V'(t) = 2 thin "m"^3"/phút"$. Thay $h = 4 thin "m"$ vào phương trình trên:
    $ 2 = frac(1, 4) π dot 4^2 dot h'(t) ⇒ 2 = 4π dot h'(t) ⇒ h'(t) = frac(1, 2π) ≈ "0,159" thin "m/phút". $

    #strong[Chọn đáp án B.]
  ],
  tu-luyen-2: [
    Gọi $x(t)$ (m) là khoảng cách theo phương ngang từ máy bay đến trạm radar tại thời điểm $t$ (giây). Theo đề bài, $x'(t) = 150 thin "m/s"$.

    Ta có mối liên hệ lượng giác: $tan θ = frac(x, 1200)$.

    Lấy đạo hàm hai vế theo biến thời gian $t$, ta được:
    $ frac(1, cos^2 θ) dot θ'(t) = frac(1, 1200) dot x'(t) ⇒ θ'(t) = frac(1, 1200) dot cos^2 θ dot x'(t). $

    Tại thời điểm $x = 1600 thin "m"$, ta tính được:
    $ cos θ = frac(1200, sqrt(1200^2 + 1600^2)) = frac(1200, 2000) = frac(3, 5) ⇒ cos^2 θ = frac(9, 25). $

    Thay $cos^2 θ = frac(9, 25)$ và $x'(t) = 150 thin "m/s"$ vào phương trình trên:
    $ θ'(t) = frac(1, 1200) dot frac(9, 25) dot 150 = frac(9, 200) = "0,045" thin "rad/s". $

    #strong[Chọn đáp án B.]
  ],
  tu-luyen-3: [
    Gọi $x(t)$ (m) là khoảng cách từ chân thang đến chân tường và $y(t)$ (m) là chiều cao từ mặt đất đến đỉnh thang tại thời điểm $t$ (giây).

    Theo định lí Pythagore, ta có mối liên hệ: $x^2 + y^2 = 5^2 = 25$.

    Lấy đạo hàm hai vế theo biến thời gian $t$, ta được:
    $ 2 x dot x'(t) + 2 y dot y'(t) = 0 ⇒ y'(t) = -frac(x dot x'(t), y). $

    Tại thời điểm chân thang cách tường $x = 3 thin "m"$, ta tính được chiều cao đỉnh thang là: $y = sqrt(25 - 3^2) = 4 thin "m"$.

    Theo đề bài, chân thang trượt ra xa với tốc độ $x'(t) = "0,6" thin "m/s"$. Thay $x = 3$, $y = 4$ và $x'(t) = "0,6"$ vào phương trình trên:
    $ y'(t) = -frac(3 dot "0,6", 4) = -"0,45" thin "m/s". $

    Dấu âm thể hiện chiều cao $y$ đang giảm (đỉnh thang trượt xuống). Vậy tốc độ trượt xuống của đỉnh thang là $"0,45" thin "m/s"$.

    #strong[Chọn đáp án B.]
  ],
  tu-luyen-4: [
    Gọi $h(t)$ (m) là độ cao của khinh khí cầu so với mặt đất tại thời điểm $t$ (giây). Theo đề bài, $h'(t) = 5 thin "m/s"$.

    Ta có mối liên hệ lượng giác: $tan θ = frac(h, 100)$.

    Lấy đạo hàm hai vế theo biến thời gian $t$, ta được:
    $ frac(1, cos^2 θ) dot θ'(t) = frac(1, 100) dot h'(t) ⇒ θ'(t) = frac(1, 100) dot cos^2 θ dot h'(t). $

    Tại thời điểm $h = 100 thin "m"$, tam giác vuông tạo bởi máy quay, điểm xuất phát và khinh khí cầu là tam giác vuông cân nên $θ = frac(π, 4) ⇒ cos θ = frac(sqrt(2), 2) ⇒ cos^2 θ = frac(1, 2)$.

    Thay $cos^2 θ = frac(1, 2)$ và $h'(t) = 5 thin "m/s"$ vào phương trình trên:
    $ θ'(t) = frac(1, 100) dot frac(1, 2) dot 5 = frac(5, 200) = "0,025" thin "rad/s". $

    #strong[Chọn đáp án A.]
  ],
  tu-luyen-5: [
    #grid(columns: (1fr, 41mm), gutter: 3mm, align: (left + horizon, center + horizon), [
      #strong[Đáp án:] $"5,66"$.

      Độ dài của thang là $A B = 9$

      Gọi $x(t)$ là khoảng cách từ đầu dưới của thang đến chân tường và $y(t)$ khoảng cách từ đầu trên của thang đến mặt đất.

      Vì độ dài của thang không đổi và luôn bằng $9$ nên ta có: $x^2(t) + y^2(t) = 81 quad "(1)"$
    ], triangle)

    Từ $(1)$ ta đạo hàm 2 vế theo biến $t$ ta được: $2 dot x(t) dot x'(t) + 2 dot y(t) dot y'(t) = 0 quad "(2)"$

    Trong $(2)$ ta hiểu $x'(t)$ là tốc độ (vận tốc) của đầu dưới của thang và $y'(t)$ là tốc độ (vận tốc) của đầu trên của thang.

    Từ $(2)$ suy ra $y'(t) = -frac(x(t) dot x'(t), y(t))$

    Theo giả thiết ta có $x'(t) = 2 thin ("m/s")$ và tại thời điểm đầu trên của thang cách mặt đất $3 thin "m"$ thì $y(t) = 3$ nên $x^2(t) = 72 ⇒ x(t) = 6 sqrt(2)$.

    Suy ra tốc độ của đầu trên của thang khi cách mặt đất 3 mét là $y'(t) = -frac(6 sqrt(2) dot 2, 3) = -4 sqrt(2) thin ("m/s")$.

    Theo đề thì đầu trên của thang trượt xuống nên tốc độ di chuyển của nó là
    $ abs(y'(t)) = 4 sqrt(2) ≈ "5,66" thin ("m/s") $
  ],
)
