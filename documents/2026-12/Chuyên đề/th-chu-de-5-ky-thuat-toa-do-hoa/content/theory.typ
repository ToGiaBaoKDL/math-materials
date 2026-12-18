#import "/templates/lesson.typ": lesson-section, subheading, theory-box
#import "../figures/theory.typ": duong-tron, elip, hypebol, vtcp, vtpt

#let illustrated(figure, body) = grid(
  columns: (1fr, auto), gutter: 4mm, align: (left + horizon, center + horizon),
  [#set par(justify: false)
   #body],
  figure,
)

#let theory = [
  #set text(size: 13pt)
  #set par(leading: 0.56em, spacing: 2.6mm, justify: true)
  #lesson-section([Phương pháp và lý thuyết cần nhớ:], badge: "LT", above: 0pt, below: 3mm)

  #theory-box(title: [I. Phương pháp:])[
    #set par(spacing: 2.2mm)
    \- Để tìm GTLN – GTNN của một đại lượng nào đó (như độ dài cạnh, diện tích) các em cần đặt hệ trục tọa độ Oxy vào hình vẽ.

    \- Thiết lập các phương trình như đường thẳng, đường tròn, elip, parabol để xác định được đại lượng cần tìm Min – Max theo một ẩn đã chọn.

    \- Khảo sát hàm số để tìm Min – Max
  ]

  #subheading[II. Một số kiến thức cơ bản hình tọa độ Oxy cần nhớ:]

  #theory-box(title: [1. Phương trình đường thẳng])[
    #set par(spacing: 2.2mm)
    *a. Vecto pháp tuyến của đường thẳng*

    *- Định nghĩa:* Một vectơ $arrow(n) ≠ arrow(0)$ gọi là vectơ pháp tuyến (VTPT) của đường thẳng $Δ$ nếu giá của nó vuông góc với đường thẳng $Δ$.

    #align(center, vtpt)

    *- Nhận xét:*

    \+ Nếu $arrow(n)$ là một vectơ pháp tuyến của đường thẳng $d$ thì $k . arrow(n) lr(( k ≠ 0 ))$ cũng là một vectơ pháp tuyến của đường thẳng $d$.

    \+ Một đường thẳng xác định khi biết một vectơ pháp tuyến và một điểm nó đi qua.

    *b. Phương trình tổng quát của đường thẳng*

    \- Đường thẳng $d$ đi qua điểm $M lr(( x_(0) ";" y_(0) ))$ và có vectơ pháp tuyến $arrow(n) = lr(( A ";" B ))$ thì có phương trình tổng quát là: $A lr(( x - x_(0) )) + B lr(( y - y_(0) )) = 0$.

    \- Đường thẳng $d$ đi qua điểm $A lr(( a ";" 0 ))$ và $B lr(( 0 ";" b ))$ có phương trình là $frac(x, a) + frac(y, b) = 1$.

    *c. Phương trình tham số của đường thẳng*

    #illustrated(vtcp)[
      *- Vectơ chỉ phương của đường thẳng:* Vectơ $arrow(u) ≠ arrow(0)$ được gọi là vectơ chỉ phương (VTCP) của đường thẳng $Δ$ nếu giá của nó song song hoặc trùng với $Δ$.

      *- Nhận xét:*

      \+ Nếu $arrow(u)$ là một vectơ chỉ phương của đường thẳng $d$ thì $k . arrow(u) lr(( k ≠ 0 ))$ cũng là một vectơ chỉ phương của đường thẳng $d$.

      \+ Một đường thẳng xác định khi biết một vectơ chỉ phương và một điểm mà nó đi qua.
    ]

    \- Phương trình tham số của đường thẳng

    Đường thẳng $d$ đi qua điểm $M lr(( x_(0) ";" y_(0) ))$ và có vectơ chỉ phương $arrow(u) = lr(( a ";" b ))$ thì có phương trình tham số là $cases(display(x = x_(0) + a t), display(y = y_(0) + b t))$_._

    *d. Liên hệ giữa vectơ pháp tuyến và vectơ chỉ phương*

    \- Nếu $arrow(n) = lr(( A ";" B ))$ là một vectơ pháp tuyến của đường thẳng $d$ thì một vectơ chỉ phương của đường thẳng $d$ là $arrow(u) = lr(( B ";" - A ))$ hoặc $arrow(u) = lr(( - B ";" A ))$.

    \- Nếu $arrow(u) = lr(( a ";" b ))$ là một vectơ chỉ phương của đường thẳng $d$ thì một vectơ pháp tuyến của đường thẳng $d$ là $arrow(n) = lr(( - b ";" a ))$ hoặc $arrow(n) = lr(( b ";" - a ))$.

    *e. Góc giữa hai đường thẳng*

    Trong mặt phẳng với hệ tọa độ $O x y$, cho hai đường thẳng $d_(1) : a_(1) x + b_(1) y + c_(1) = 0$ và $d_(2) : a_(2) x + b_(2) y + c_(2) = 0$. Khi đó góc giữa hai đường thẳng được tính theo công thức:

    $ cos lr(( d_(1) ";" d_(2) )) = frac(abs(arrow(n_(1)) . arrow(n_(2))), abs(arrow(n_(1))) . abs(arrow(n_(2)))) = frac(abs(a_(1) a_(2) + b_(1) b_(2)), sqrt(a_(1)^(2) + b_(1)^(2)) sqrt(a_(2)^(2) + b_(2)^(2))) . $

    *f. Khoảng cách từ điểm đến đường thẳng*

    Trong mặt phẳng với hệ tọa độ $O x y$, cho đường thẳng $Δ : a x + b y + c = 0$ và điểm $M_(0) lr(( x_(0) ";" y_(0) ))$. Khi đó khoảng cách từ điểm $M_(0)$ đến đường thẳng $Δ$ được tính theo công thức:

    $ d lr(( M_(0) ";" Δ )) = frac(abs(a x_(0) + b y_(0) + c), sqrt(a^(2) + b^(2))) . $
  ]

  #theory-box(title: [2. Phương trình đường tròn])[
    #set par(spacing: 2.2mm)
    #illustrated(duong-tron)[
      *a. Phương trình chính tắc của đường tròn $bold(lr(( C )))$:* Tâm $I lr(( a ";" b ))$, bán kính $R$ là: $lr(( x - a ))^(2) + lr(( y - b ))^(2) = R^(2)$

      *b. Phương trình tổng quát của đường tròn $bold(lr(( C )))$:*

      Phương trình $x^(2) + y^(2) + 2 a x + 2 b y + c = 0$ là phương trình tổng quát của 1 đường tròn: nếu $a^(2) + b^(2) - c > 0$ và khi đó đường tròn có tâm $I lr(( - a ";" - b ))$ bán kính $R = sqrt(a^(2) + b^(2) - c)$.
    ]
  ]

  #theory-box(title: [3. Phương trình Eip])[
    #set par(spacing: 1.8mm)
    #set list(spacing: 1.6mm)
    #illustrated(elip)[
      *a. Định nghĩa:* Cho hai điểm cố định và phân biệt $F_(1)$, $F_(2)$. Đặt $F_(1) F_(2) = 2 c > 0$. Cho số thực $a$ lớn hơn $c$. Tập hợp các điểm $M$ sao cho $M F_(1) + M F_(2) = 2 a$ được gọi là đường elip. Hai điểm $F_(1)$, $F_(2)$ được gọi là hai tiêu điểm và $F_(1) F_(2) = 2 c$ được gọi là tiêu cự của elip đó.
    ]

    *b. Tính chất:* Cho elip có phương trình chính tắc $frac(x^(2), a^(2)) + frac(y^(2), b^(2)) = 1$, với $a > b > 0$.

    - Trục đối xứng $O x$, $O y$
    - Tâm đối xứng $O$.
    - Tiêu điểm $F_(1) lr(( - c ";" 0 )) "," F_(2) lr(( c ";" 0 ))$, $c = sqrt(a^(2) - b^(2))$
    - Tọa độ các đỉnh $A_(1) lr(( - a ";" 0 )) "," A_(2) lr(( a ";" 0 )) "," B_(1) lr(( 0 ";" - b )) "," B_(2) lr(( 0 ";" b ))$.
    - Độ dài trục lớn $2 a$. Độ dài trục bé $2 b$.
    - Nội tiếp trong hình chữ nhật cơ sở có kích thước là $2 a$ và $2 b$.
    - Tâm sai $e = frac(c, a) < 1$.
    - Hai đường chuẩn $x = frac(a, e)$ và $x = - frac(a, e)$.
  ]

  #theory-box(title: [4. Phương trình Hypebol])[
    #set par(spacing: 2.2mm)
    #illustrated(hypebol)[
      *a. Định nghĩa:* Cho hai điểm phân biệt cố định $F_(1)$, $F_(2)$. Đặt $F_(1) F_(2) = 2 c$. Cho số thực dương $a$ nhỏ hơn $c$. Tập hợp các điểm $M$ sao cho $abs(M F_(1) - M F_(2)) = 2 a$ được gọi là đường hypebol. Hai điểm $F_(1)$, $F_(2)$ được gọi là hai *_tiêu điểm_* và $F_(1) F_(2) = 2 c$ được gọi là *_tiêu cự_* của hypebol đó.
    ]

    *b. Phương trình của Hypebol:* Trong mặt phẳng tọa độ $O x y$, hypebol có hai tiêu điểm thuộc trục hoành sao cho $O$ là trung điểm của đoạn thẳng nối hai tiêu điểm đó thì có phương trình $frac(x^(2), a^(2)) - frac(y^(2), b^(2)) = 1 lr(( 2 ))$ với $a "," b > 0$

    Ngược lại, mỗi phương trình có dạng $lr(( 2 ))$ đều là phương trình của hypebol có hai tiêu điểm $F_(1) lr(( - sqrt(a^(2) + b^(2)) ";" 0 ))$, $F_(2) lr(( sqrt(a^(2) + b^(2)) ";" 0 ))$, tiêu cự $2 c = 2 sqrt(a^(2) + b^(2))$ và giá trị tuyệt đối của hiệu các khoảng cách từ mỗi điểm thuộc hypebol đến hai tiêu điểm bằng $2 a$.

    Phương trình $lr(( 2 ))$ được gọi là phương trình chính tắc của hypebol tương ứng.
  ]
]
