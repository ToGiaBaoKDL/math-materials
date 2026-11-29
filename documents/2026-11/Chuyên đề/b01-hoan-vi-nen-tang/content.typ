#import "/templates/lesson.typ": lesson-section, theory-box
#import "/templates/theme.typ": palette

#import "/templates/components.typ": choices

#let material(item, variant) = [
  #let options(values, marked: none, colored: false) = {
    show strong: it => if variant == "dap-an" { text(weight: "bold", it.body) } else { it.body }
    choices(values, marked: if variant == "dap-an" { marked }, marked-color: if colored { palette.heading })
  }

#lesson-section([LÝ THUYẾT CẦN NHỚ:], badge: "LT")

#theory-box[
  #set par(spacing: if variant == "de-cach" { 1.8mm } else { 2.6mm })
  #strong[1. Hai quy tắc đếm]

  #strong[a) Quy tắc cộng]

  Để thực hiện được công việc $A$, ta có thể làm theo một trong $n$ cách sau: hoặc $A _(1)$, hoặc $A _(2)$,… hoặc $A _(n)$. Biết rằng:

  \+ Cách $A _(1)$ có $a _(1)$ cách làm

  \+ Cách $A _(2)$ có $a _(2)$ cách làm

  …

  \+ Cách $A _(n)$ có $a _(n)$ cách làm

  $⇒$ Theo quy tắc cộng ta có: $lr(( a _(1) + a _(2) + . . . + a _(n) ))$ cách làm xong công việc $A$.

  #strong[b) Quy tắc nhân]

  Để thực hiện được công việc $A$, ta cần làm đủ $n$ công đoạn: $A _(1)\; A _(2)\; . . .\; A _(n)$. Biết rằng:

  \+ Công đoạn $A _(1)$ có $a _(1)$ cách thực hiện

  \+ Công đoạn $A _(2)$ có $a _(2)$ cách thực hiện

  …

  \+ Công đoạn $A _(n)$ có $a _(n)$ cách thực hiện

  $⇒$ Theo quy tắc nhân ta có: $lr(( a _(1) . a _(2) . . . . . a _(n) ))$ cách làm xong công việc $A$.

  #strong[2. Hoán vị]

  \+ Cho tập hợp gồm n phần tử khác nhau $( n ≥ 1 )$. Mỗi cách sắp xếp n phần tử này theo 1 thứ tự nào đó ta được #emph[#strong[1 hoán vị của n phần tử.]]

  \+ #emph[#strong[Số hoán vị]] của n phần tử là: $P _(n) = n ! = n ( n - 1 ) ( n - 2 ) . . . . . . 1$
]

#item("1", writing-lines: 3, source-id: "bai-1", [
  Một lớp học có ba cán bộ lớp là $A\, B\, C$. Có bao nhiêu cách chọn một lớp trưởng, một lớp phó, một bí thư từ ba cán bộ lớp $A\, B\, C$?
], solution: [
  Mỗi một cách chọn là một hoán vị của $3$ phần tử. Do đó có $P _(3) = 3 ! = 6$ cách chọn.
])

#item("2", source-id: "bai-2", [
  Cho tập hợp $S = lr(\{ 1\, 2\, 3\, 4 \})$. Có bao nhiêu số tự nhiên có $4$ chữ số phân biệt lấy từ tập #emph[A?]
], solution: [
  Gọi $x = overline(a _(1) a _(2) a _(3) a _(4))$ là số cần tìm, $a _(i) ∈ S$, $∀ i = overline(1\, 4)$.

  Mỗi hoán vị của $4$ phần tử tập hợp $A$ ta được $1$ số tự nhiên có 4 chữ số cần tìm, ví dụ như $x = 3214$.

  Do vậy, ta được $P _(4) = 4 ! = 4 . 3 . 2 . 1 = 24$ số.
])

#item("3", source-id: "bai-3", [
  Gọi $S$ là tập hợp tất cả các số tự nhiên gồm 5 chữ số đôi một khác nhau được lập từ các chữ số $5\, 6\, 7\, 8\, 9 .$ Tính tổng tất cả các số thuộc tâp $S .$

  #options(([$9333420 .$], [$46666200 .$], [$9333240 .$], [$46666240 .$]))
], solution: [
  Số các số tự nhiên gồm 5 chữ số đôi một khác nhau được lập từ $5\, 6\, 7\, 8\, 9$ là $5 ! = 120$ số.

  Vì vai trò các chữ số như nhau nên mỗi chữ số $5\, 6\, 7\, 8\, 9$ xuất hiện ở hàng đơn vị là $4 ! = 24$ lần.

  Tổng các chữ số ở hàng đơn vị là $24 lr(( 5 + 6 + 7 + 8 + 9 )) = 840$.

  Tương tự thì mỗi lần xuất hiện ở các hàng chục, trăm, nghìn, chục nghìn của mỗi chữ số là 24 lần.

  Vậy tổng các số thuộc tập $S$ là $840 lr(( 1 + 10 + 10 ^(2) + 10 ^(3) + 10 ^(4) )) = 9333240$.
])

#item("4", source-id: "bai-4", [
  Có bao nhiêu số tự nhiên có $5$ chữ số phân biệt thuộc tập $lr(\{ 0\; 1\; 2\; 3\; 4 \})$?
], solution: [
  Số các số tự nhiên có $5$ chữ số phân biệt thuộc tập $lr(\{ 0\; 1\; 2\; 3\; 4 \})$ ( kể cả số $0$ đứng đầu) là: $P _(5) = 5 ! = 120$ số

  Số các số tự nhiên có $5$ chữ số phân biệt thuộc tập $lr(\{ 0\; 1\; 2\; 3\; 4 \})$ có số $0$ đứng đầu là: $P _(4) = 4 ! = 24$ số

  Vậy có $120 - 24 = 96$ số thỏa mãn yêu cầu bài toán
])

#item("5", source-id: "bai-5", [
  Có bao nhiêu cách xếp 5 bạn học sinh A, B, C, D, E vào 5 ghế dài sao cho:

  a) Bạn C ngồi chính giữa?

  b) Hai bạn A và E ngồi ở hai đầu ghế?
], solution: [
  a) Xếp bạn C ngồi ở chính giữa: có 1 cách xếp.

  Xếp 4 bạn còn lại vào 4 vị trí còn lại: có $P _(4) = 4 ! = 12$ cách xếp.

  Theo quy tắc nhân: có $1 . 12 = 12$ cách xếp.

  b) Xếp 2 bạn A và E ngồi ở hai đầu ghế : có $2 !$ cách xếp.

  Xếp 3 bạn còn lại vào 3 vị trí còn lại : có $3 !$ cách xếp.

  Theo quy tắc nhân: có $2 ! . 3 ! = 4 . 6 = 24$ cách xếp.
])

#item("6", source-id: "bai-6", [
  Có bao nhiêu số tự nhiên gồm 3 chữ số khác nhau, biết tổng của 3 chữ số này bằng 18?
], solution: [
  Gọi số cần tìm $n = overline(a b c)\, lr(( a ≠ 0 ))$.

  Từ tập $A = lr(\{ 0\, 1\, 2\, 3\, 4\, 5\, 6\, 7\, 8\, 9 \})$ ta có những tập con của A gồm 3 phần tử sao cho tổng của chúng bằng 18 là $lr(\{ 9\, 8\, 1 \})\; lr(\{ 9\, 6\, 3 \})\; lr(\{ 9\; 5\; 4 \})\; lr(\{ 8\; 7\; 3 \})\; lr(\{ 8\; 6\; 4 \})\; lr(\{ 7\; 6\; 5 \})\; lr(\{ 2\; 7\; 9 \})$.

  Vậy có 7 tập con có 3 phần tử thuộc A sao cho tổng của 3 phần tử này bằng 18.

  Hoán vị 3 phần tử trong 1 tập con này ta được một số cần tìm. Suy ra có tất cả $3 ! . 7 = 42$ số thỏa yêu cầu.
])

#item("7", source-id: "bai-7", [
  Cho $A = lr(\{ 0\, 1\, 2\, 3\, 4\, 5 \})$, từ các chữ số thuộc tập A lập được bao nhiêu số tự nhiên có 5 chữ số và số đó chia hết cho 3 .
], solution: [
  Gọi số có 5 chữ số cần tìm là $overline(a b c d e) lr(( a ≠ 0 ))$. Do $overline(a b c d e) ⋮ 3$ nên $(a+b+c+d+e) ⋮ 3$ .

  Nếu $(a+b+c+d) ⋮ 3$ thì $e = 0$ hoặc $e = 3$ .

  Nếu $lr(( a + b + c + d ))$ chia cho 3 dư 1 thì $e = 2$ hoặc $e = 5$.

  Nếu $lr(( a + b + c + d ))$ chia cho 3 dư 2 thì $e = 1$ hoặc $e = 4$.

  Như vậy từ một số có 4 chữ số $overline(a b c d)$ (các chữ số được lấy từ tập A) sẽ tạo được 2 số tự nhiên có 5 chữ số thỏa mãn yêu cầu bài toán.

  Từ các chữ số của tập A lập được 5.6.6.6 \= 1080 số tự nhiên có 4 chữ số.

  Nên từ các chữ số của tập A lập được 2.1080 \= 2160 số chia hết cho 3 có 5 chữ số.
])

#item("8", source-id: "bai-8", [
  Từ các chữ số $1$, $2$, $3$, $4$, $5$, $6$ có thể lập được bao nhiêu số tự nhiên lẻ có $6$ chữ số khác nhau và trong mỗi số đó tổng của ba chữ số đầu lớn hơn tổng của ba chữ số cuối một đơn vị

  #options(([$32$.], [$72$.], [$36$.], [$24$.]), marked: "B")
], solution: [
  Gọi $overline(a _(1) a _(2) a _(3) a _(4) a _(5) a _(6))$ là số cần tìm

  Ta có $a _(6) ∈ lr(\{ 1\; 3\; 5 \})$ và $lr(( a _(1) + a _(2) + a _(3) )) - lr(( a _(4) + a _(5) + a _(6) )) = 1$

  Với $a _(6) = 1$ thì $lr(( a _(1) + a _(2) + a _(3) )) - lr(( a _(4) + a _(5) )) = 2$ $⇒ cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 2\, 3\, 6 \})), display(a _(4)\, a _(5) ∈ lr(\{ 4\, 5 \})))$ hoặc $cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 2\, 4\, 5 \})), display(a _(4)\, a _(5) ∈ lr(\{ 3\, 6 \})))$

  Với $a _(6) = 3$ thì $lr(( a _(1) + a _(2) + a _(3) )) - lr(( a _(4) + a _(5) )) = 4$ $⇒ cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 2\; 4\; 5 \})), display(a _(4)\, a _(5) ∈ lr(\{ 1\, 6 \})))$ hoặc $cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 1\, 4\, 6 \})), display(a _(4)\, a _(5) ∈ lr(\{ 2\, 5 \})))$

  Với $a _(6) = 5$ thì $lr(( a _(1) + a _(2) + a _(3) )) - lr(( a _(4) + a _(5) )) = 6$ $⇒ cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 2\, 3\, 6 \})), display(a _(4)\, a _(5) ∈ lr(\{ 1\, 4 \})))$ hoặc $cases(display(a _(1)\, a _(2)\, a _(3) ∈ lr(\{ 1\, 4\, 6 \})), display(a _(4)\, a _(5) ∈ lr(\{ 2\, 3 \})))$

  Mỗi trường hợp có $3 ! . 2 ! = 12$ số thỏa mãn yêu cầu

  Vậy có tất cả $6 . 12 = 72$ số cần tìm.
])

#item("9", source-id: "bai-9", [
  a. Tìm số các ước số dương của số $A = 2 ^(3) . 3 ^(4) . 5 ^(7) . 7 ^(6)$ .

  b. Tìm số các ước số dương của số 490000.
], solution: [
  a . Mỗi ước số dương của A có dạng $U = 2 ^(m) . 3 ^(n) . 5 ^(p) . 7 ^(q)$ trong đó m, n, p, q $∈ Z$ , $0 ≤ m ≤ 3\, 0 ≤ n ≤ 4\, 0 ≤ p ≤ 7\, 0 ≤ q ≤ 6$ . Do đó : m có 4 cách chọn, n có 5 cách chọn, p có 8 cách chọn, q có 7 cách chọn. Suy ra có $4 . 5 . 8 . 7 = 1120$ ước số dương của A.

  b. Vì $B = 490000 = 7 ^(2) . 10 ^(4) = 2 ^(4) . 5 ^(4) . 7 ^(2)$ . Vì các ước số dương của B có dạng $U = 2 ^(m) . 5 ^(n) . 7 ^(p)$ trong đó $m\, n\, p ∈ Z\, 0 ≤ m ≤ 4\, 0 ≤ n ≤ 4\, 0 ≤ p ≤ 2$ . Tương tự câu a, ta suy ra có $5 . 5 . 3 = 75$ ước số dương của B.

  \
])

#lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item("1", source-id: "bai-10", [
  Số các hoán vị của 4 phần tử là:

  #options(([24], [12], [4], [48]), marked: "A")
], solution: [
  Áp dụng công thức: $P _(n) = n ! ⇒ P _(4) = 24$
])

#item("2", source-id: "bai-11", [
  Có bao nhiêu cách xếp 8 học sinh thành một hàng ngang?

  #options(([$8 !$.], [$1$.], [$8$.], [$8 ^(8)$.]), marked: "A")
], solution: [
  Mỗi cách xếp 8 em học sinh thành một hàng ngang là một hoán vị của 8 phần tử. Vậy có $8 !$ cách xếp 8 học sinh thành một hàng dọc.
])

#item("3", source-id: "bai-12", [
  Có bao nhiêu số tự nhiên có $5$ chữ số phân biệt thuộc tập $lr(\{ 1\; 2\; 3\; 4\; 5 \})$?
], solution: [
  Mỗi số tự nhiên có $5$ chữ số phân biệt được lấy từ tập $lr(\{ 1\; 2\; 3\; 4\; 5 \})$ là một hoán vị của $5$ phần tử.

  Vậy có $P _(5) = 5 ! = 120$ số
])

#item("4", source-id: "bai-13", [
  Có $3$ bức thư và $3$ con tem. Hỏi có bao nhiêu cách dán tem lên $3$ bức thư, biết mỗi bức thư chỉ dán 1 con tem.

  #options(([$3$.], [$6$.], [$1$.], [$2 !$.]), marked: "B")
], solution: [
  Dán $3$ con tem lên $3$ bức thư có $3 ! = 6$ cách.
])

#item("5", source-id: "bai-14", [
  Sắp xếp năm bạn học sinh A, B, C, D, E vào một chiếc ghế dài có 5 chỗ ngồi. Số cách sắp xếp sao cho bạn C luôn ngồi chính giữa là

  #options(([$120$.], [$24$.], [$60$.], [$16$.]), marked: "B")
], solution: [
  Xếp bạn C ngồi giữa có 1 cách. Mỗi cách xếp 4 bạn học sinh A, B, D, E vào 4 chỗ còn lại là một hoán vị của 4 phần tử nên có có $4 !$ cách. Vậy có 24 cách xếp.
])

#item("6", source-id: "bai-15", [
  Có hai dãy ghế, mỗi dãy 5 ghế. Xếp 5 nam, 5 nữ vào 2 dãy ghế trên có bao nhiêu cách nếu :

  a) Nam và nữ được xếp tùy ý.

  b) Nam 1 dãy ghế, nữ 1 dãy ghế.
], solution: [
  a) Mỗi cách xếp 5 nam và 5 nữ vào hai dãy ghế một cách tùy ý là một hoán vị của 10 người.

  Vậy có $10 ! = 3628800$ cách xếp.

  b) Chọn 1 dãy để xếp nam ngồi vào có 2 cách; xếp 5 nam vào dãy ghế đã chọn có $5 !$ cách; xếp 5 nữ vào dãy ghế còn lại có $5 !$ cách. Vậy có tất cả là $2 . 5 ! . 5 !$ cách xếp thỏa điều kiện bài toán.
])

#item("7", source-id: "bai-16", [
  Có bao nhiêu số tự nhiên gồm 5 chữ số phân biệt, các chữ số đều lớn hơn 4. Tính tổng các số tự nhiên đó.
], solution: [
  Mỗi số thỏa bài toán là một hoán vị của 5 chữ số 5, 6, 7, 8, 9 $⇒$ có $5 ! = 120$ số thỏa bài toán.

  Gọi E là tập gồm 120 số lập được. Ta có: $x = overline(a b c d e) ∈ E$ thì $y = overline(a ' b ' c ' d ' e ')$ cũng thuộc E, trong đó $a ' = 14 - a\; b ' = 14 - b\; . . .\; e ' = 14 - e$ . Vậy trong E có tất cả 60 cặp $( x\; y )$ thỏa :

  $x + y = 155554$ .

  $⇒$ tổng các số thuộc E là $S = 155554 . 60 = 9333240$ .
])

#item("8", source-id: "bai-17", [
  Có bao nhiêu số tự nhiên có 3 chữ số đôi một khác nhau được lập thành từ các chữ số $1\; 2\; 3\; 4\; 6$ và số đó phải chia hết cho 3.
], solution: [
  Từ $5$ chữ số đã cho ta có $4$ bộ gồm ba chữ số có tổng chia hết cho $3$ là $lr(( 1\; 2\; 3 ))$, $lr(( 1\; 2\; 6 ))$, $lr(( 2\; 3\; 4 ))$ và $lr(( 2\; 4\; 6 ))$. Mỗi bộ ba chữ số này ta lập được $3 ! = 6$ số thuộc tập hợp $S$.

  Vậy có 24 số thỏa mãn
])

#item("9", source-id: "bai-18", [
  Từ các chữ số 1, 2, 3, 4, 5, 6, 7, 8 lập được bao nhiêu số tự nhiên có 4 chữ số và chia hết cho 15?
], solution: [
  Trong 8 chữ số đã cho có 2 chữ số chia hết cho 3; 3 chữ số chia 3 dư 1 và 3 chữ số chia 3 dư 2.

  Gọi số thỏa mãn yêu cầu bài toán có dạng $X = overline(a b c d) lr(( 1 ≤ a\, b\, c\, d ≤ 9 ))$.

  Để $X ⋮ 15 ⇒ X ⋮ 3$ và $X ⋮ 5$

  $X ⋮ 5 ⇒ d = 5 .$

  $X ⋮ 3 ⇒ a + b + c + 5 ⋮ 3 ⇒$$a + b + c$ chia 3 dư 1. Ta xét 3 trường hợp:

  #strong[Trường hợp 1:] $a + b$ chia hết cho 3 và $c$ chia 3 dư 1 thì có 3 cách chọn $c$.

  Nếu $a$ và $b$ cùng chia hết cho 3 có: $2 . 2 = 4$ cách

  Nếu $a$ chia 3 dư 1, $b$ chia cho 3 dư 2 có: $3 . 3 . 2 = 18$ cách.

  Suy ra có $lr(( 4 + 18 )) . 3 = 66$ số.

  #strong[Trường hợp 2:] $a + b$ chia 3 dư 1 và $c$ chia hết cho 3 thì có 2 cách chọn $c$.

  Nếu $a$ và $b$ cùng chia 3 dư 2 có: $3 . 3 = 9$ cách

  Nếu $a$ chia 3 dư 1, $b$ chia hết cho 3 có: $3 . 2 . 2 = 12$ cách.

  Suy ra có $lr(( 9 + 12 )) . 2 = 42$ số.

  #strong[Trường hợp 3:] $a + b$ chia 3 dư 2 và $c$ chia 3 dư 2 thì có 3 cách chọn $c$.

  Nếu $a$ và $b$ cùng chia 3 dư 1 có: $3 . 3 = 9$ cách

  Nếu $a$ chia 3 dư 2, $b$ chia hết cho 3 có: $3 . 2 . 2 = 12$ cách.

  Suy ra có $lr(( 9 + 12 )) . 3 = 63$ số.

  Vậy có $66 + 42 + 63 = 171$ số.
])

#item("10", source-id: "bai-19", [
  Cho tập hợp $M = lr(\{ 0\; 1\; 2\; 3\; 4\; 5\; 6\; 7\; 8 \})$. Hỏi có thể lập được bao nhiêu số tự nhiên có ba chữ số đôi một khác nhau và chia hết cho 3 mà các chữ số thuộc tập M?

  #options(([180.], [200.], [160.], [140.]), marked: "C")
], solution: [
  Đặt $A = lr(\{ 0\, 3\, 6 \})$, $B = lr(\{ 1\, 4\, 7 \})$, $C = lr(\{ 2\, 5\, 8 \})$(Phân tập đồng dư)

  Gọi $overline(a b c)$ là số cần tìm ($a\, b\, c$ đôi một khác nhau và $overline(a b c)$ chia hết cho 3).

  Giả sử a có thể bằng 0.

  Trường hợp 1: ba số $a\, b\, c$ cùng thuộc một tập $A\, B\, C$. Ta có 3.3! số.

  Trường hợp 2: ba số $a\, b\, c$ mỗi số thuộc một tập $A\, B\, C$. Ta có $3 ! . 3 ^(3)$ số.

  Vậy có 3.3! \+ $3 ! . 3 ^(3)$\= 180 số.

  Xét $a = 0$.

  Ta có $overline(0 b c)$ chia hết cho 3 khi hai số b,c một số lấy ở $B$ một số lấy ở $C$ hoặc cả hai số $b\, c$ khác 0 và đều thuộc tập $A$. Số cách lập là 3.3.2 \+2 \= 20 số.

  Vậy số các số cần tìm là: 180 – 20 \= 160 (số).
])

#item("11", source-id: "bai-20", [
  Cho tập hợp $X = lr(\{ 1\; 2\; 3\; 4\; 5\; 6\; 7\; 8\; 9 \})$. Hỏi từ $X$ có thể lập được bao nhiêu số tự nhiên chia hết cho $6$ và có bốn chữ số.
], solution: [
  Giả sử dạng của mỗi số cần tìm là $overline(a b c d)$. Chọn $d ∈ lr(\{ 2\; 4\; 6\; 8 \})$ có $4$ cách.

  Chọn $a$,$b$ có $9 ^(2)$ cách. Để chọn $c$ ta xét tổng $S = a + b + d$:

  Nếu $S$ chia cho $3$ dư $0$ thì $c ∈ lr(\{ 3\; 6\; 9 \})$ suy ra có $3$ cách.

  Nếu $S$ chia cho $3$ dư $1$ thì $c ∈ lr(\{ 2\; 5\; 8 \})$ suy ra có $3$ cách.

  Nếu $S$ chia cho $3$ dư $2$ thì $c ∈ lr(\{ 1\; 4\; 7 \})$ suy ra có $3$ cách.

  Do đó số các số chia hết cho 6 có bốn chữ số được lập từ #emph[X] là $4 . 9 ^(2) . 3 = 972$.
])

#item("12", source-id: "bai-21", [
  Cho hai dãy ghế được xếp như sau:

  #align(center, table(columns: (auto,) * 5, inset: (x: 3mm, y: 1.5mm), stroke: 0.6pt + palette.primary, fill: (x, y) => if x == 0 { palette.box-fill },
 [Dãy 1], [Ghế số 1], [Ghế số 2], [Ghế số 3], [Ghế số 4],
 [Dãy 2], [Ghế số 1], [Ghế số 2], [Ghế số 3], [Ghế số 4],
 ))

  Xếp 4 bạn nam và 4 bạn nữ vào hai dãy ghế trên. Hai người được gọi là ngồi đối diện nhau nếu ngồi ở hai dãy và có cùng vị trí ghế (số ở ghế). Số cách xếp để mỗi bạn nam ngồi đối diện với một bạn nữ bằng

  #options(([$4 ! . 4 ! . 2 ^(4)$.], [$4 ! . 4 !$.], [$4 ! . 2$.], [$4 ! . 4 ! . 2$.]))
], solution: [
  #strong[Chọn] #strong[A]

  Xếp 4 bạn nam vào một dãy có $4 !$ (cách xếp).

  Xếp 4 bạn nữ vào một dãy có $4 !$ (cách xếp).

  Với mỗi một số ghế có 2 cách đổi vị trí cho bạn nam và bạn nữ ngồi đối diện nhau.

  Số cách xếp theo yêu cầu là: $4 ! . 4 ! . 2 ^(4)$ (cách xếp).
])

#item("13", source-id: "bai-22", [
  Số 35280 có bao nhiêu ước số?
], solution: [
  Ta có:$35280 = 2 ^(4) . 3 ^(2) . 7 ^(2) . 5 ^(1)$

  Do đó các ước số của 35280 phải có dạng $2 ^(x) . 3 ^(y) . 7 ^(z) . 5 ^(t)$

  Nên:

  5 cách chọn số thứ nhất $2 ^(x) ($ vì $x ∈ \{ 0\, 1\, 2\, 3\, 4 \} )$

  3 cách chọn số thứ hai $3 ^(y)$ (vì $y ∈ \{ 0\, 1\, 2 \} )$

  3 cách chọn số thứ ba $7 ^(z)$ (vì $z ∈ \{ 0\, 1\, 2 \} )$

  2 cách chọn số thứ tư $5 ^(t)$ (vì $t ∈ \{ 0\, 1 \} )$

  Vậy ta có:$5 × 3 × 3 × 2 = 90$ ước số của 35280.
])

#item("14", source-id: "bai-23", [
  Số A \= 1078000 có bao nhiêu ước số?
], solution: [
  Ta có:$1078000 = 11 . 7 ^(2) . 2 ^(4) . 5 ^(3)$

  Mỗi ước số dương của A có dạng $U = 11 ^(x) . 7 ^(y) . 2 ^(z) . 5 ^(t)$ trong đó x, y, z, t $∈ Z$ và $0 ≤ x ≤ 1\, 0 ≤ y ≤ 2\, 0 ≤ z ≤ 4\, 0 ≤ t ≤ 3$ . Do đó :

  x có 2 cách chọn, y có 3 cách chọn, z có 5 cách chọn, t có 4 cách chọn. Suy ra có $2 . 3 . 5 . 4 = 120$ ước số dương của A.
])

#item("15", source-id: "bai-24", [
  Tô màu các cạnh của hình vuông $A B C D$ bởi $6$ màu khác nhau sao cho mỗi cạnh được tô bởi một màu và hai cạnh kề nhau thì tô bởi hai màu khác nhau. Hỏi có bao nhiêu cách tô?

  #options(([$360$.], [$480$.], [$600$.], [630.]), marked: "D")
], solution: [
  #strong[Trường hợp 1:] Tô cạnh $A B$ và $C D$ khác màu:

  Số cách tô cạnh $A B$: $6$ cách.

  Số cách tô cạnh $B C$: $5$ cách.

  Số cách tô cạnh $C D$: $4$ cách.

  Số cách tô cạnh $A D$: $4$ cách.

  Theo quy tắc nhân ta có: $6 . 5 . 4 . 4 = 480$ cách tô cạnh $A B$ và $C D$ khác màu.

  #strong[Trường hợp 2:] Tô cạnh $A B$ và $C D$ cùng màu:

  Số cách tô cạnh $A B$: $6$ cách.

  Số cách tô cạnh $B C$: $5$ cách.

  Số cách tô cạnh $C D$: $1$ cách.

  Số cách tô cạnh $A D$: $5$ cách.

  Theo quy tắc nhân ta có: $6 . 5 . 1 . 5 = 150$ cách tô cạnh $A B$ và $C D$ cùng màu.

  Vậy số cách tô màu thỏa đề bài là: $480 + 150 = 630$ cách.
])

]
