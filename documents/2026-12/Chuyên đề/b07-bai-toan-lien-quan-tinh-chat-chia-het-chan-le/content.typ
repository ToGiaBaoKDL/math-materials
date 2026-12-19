#import "/templates/components.typ": choices
#import "/templates/lesson.typ": lesson-section, theory-box
#import "figures.typ": staircase, triangle

#let solution-text(body, spacing: 3.2mm) = {
  set par(spacing: spacing, justify: false)
  body
}

#let section = lesson-section.with(above: 3mm, below: 2mm)

#let material(item, variant) = [

#section([MỘT SỐ TÍNH CHẤT VÀ TƯ DUY ĐẾM], badge: "LT")

#theory-box(breakable: false)[
#set par(leading: 0.68em, spacing: if variant == "de-cach" { 1.65mm } else { 2.5mm })
#strong[1. Tổng hai số tự nhiên là một số chẵn: ta có 2 trường hợp:]

#h(4mm)\+ #strong[TH1:] 2 số cùng chẵn

#h(4mm)\+ #strong[TH2:] 2 số cùng lẻ

#strong[2. Tổng hai số tự nhiên là một số lẻ: ta có: 1 chẵn + 1 lẻ]

#strong[3. Tích hai số tự nhiên là một số chẵn có 2 trường hợp:]

#h(4mm)\+ #strong[TH1:] (1 chẵn ; 1 chẵn)

#h(4mm)\+ #strong[TH2:] (1 chẵn ; 1 lẻ)

#strong[4. Tích hai số tự nhiên là một số lẻ khi có: (1 lẻ ; 1 lẻ)]

#strong[5. Các dấu hiệu chia hết cho 2; 3; 5; 9]

#h(4mm)\- Một số chia hết cho 2 nếu số đó có tận cùng là một chữ số chẵn.

#h(4mm)\- Một số chia hết cho 3 nếu số đó có tổng các chữ số chia hết cho 3.

#h(4mm)\- Một số chia hết cho 5 nếu số đó có tận cùng bằng 0 hoặc 5.

#h(4mm)\- Một số chia hết cho 9 nếu số đó có tổng các chữ số chia hết cho 9.

#h(4mm)\- Một số chia hết cho 6 nếu số đó chia hết cho đồng thời cả 2 và 3.

#h(4mm)\- Một số chia hết cho 10 nếu số đó tận cùng bằng 0 hoặc chia hết cho đồng thời cả 2 và 5.

#strong[6.] Cho 2 số $a$ và $b$ là 2 số nguyên tố cùng nhau, khi đó một số chia hết cho cả $a$ và $b$ thì điều kiện cần và đủ là số đó phải chia hết cho $a dot b$

#strong[7.] Cho 2 số $a$ và $b$ là có bội chung lớn nhất là $c$, khi đó số chia hết cho đồng thời cả $a$ và $b$ sẽ có dạng $k dot c$ (với $k ∈ N^ast$).
]

#item(1, source-id: "bai-1", writing-lines: 5, [
Chọn ngẫu nhiên 2 số tự nhiên khác nhau từ 25 số nguyên dương đầu tiên. Xác suất để chọn được 2 số có tổng là một số chẵn bằng?

#choices(([$frac(1, 2)$], [$frac(13, 25)$], [$frac(12, 25)$], [$frac(313, 625)$]), columns: 4)
], solution: solution-text([
\* Ta có: $n(Ω) = C_(25)^(2)$

\* Từ 1 đến 25 có 25 số: 12 số chẵn và 13 số lẻ

\+ #strong[TH1:] 2 số được chọn đều là số chẵn: $C_(12)^(2)$ cách

\+ #strong[TH2:] 2 số được chọn đều là số lẻ: $C_(13)^(2)$ cách

$⇒$ Xác suất: $P = frac(C_(12)^(2) + C_(13)^(2), C_(25)^(2)) = frac(12, 25)$.

#strong[Chọn C.]
]))

#item(2, source-id: "bai-2", writing-lines: 5, [
Chọn ngẫu nhiên cùng lúc 2 số nguyên dương bé hơn 100. Tính xác suất để hiệu 2 số vừa được chọn là một số lẻ.

#choices(([$frac(49, 99)$], [$frac(25, 33)$], [$frac(50, 99)$], [$frac(8, 33)$]), columns: 4)
], solution: solution-text([
\* Ta có: $n(Ω) = C_(99)^(2)$

\* Từ 1 đến 99 có 99 số nguyên dương: 50 số lẻ và 49 số chẵn

Để 2 số chọn được có hiệu là một số lẻ

$⇔$ 2 số đó gồm 1 số chẵn và 1 số lẻ

$⇒$ Có: $C_(49)^(1) dot C_(50)^(1) = 2450$ (cách)

Vậy xác suất: $P = frac(2450, n(Ω)) = frac(2450, C_(99)^(2)) = frac(50, 99)$.

#strong[Chọn C.]
]))

#item(3, source-id: "bai-3", writing-lines: 6, [
Chọn ngẫu nhiên một số từ tập số tự nhiên có 3 chữ số đôi một khác nhau. Xác suất để số được chọn có tổng các chữ số là chẵn bằng?

#choices(([$frac(41, 81)$], [$frac(4, 9)$], [$frac(13, 27)$], [$frac(16, 81)$]), columns: 4)
], solution: solution-text([
\* $overline(a b c) ⇒$ có: $9 dot 9 dot 8 = 648$ số lập được

$⇒ n(Ω) = C_(648)^(1) = 648$

\* “$a + b + c$ là một số chẵn”

\+ #strong[TH1:] 3 chữ số $a semi b semi c$ đều là số chẵn

$⇒$ có $4 dot A_(4)^(2) = 48$ số

\+ #strong[TH2:] 3 chữ số $a semi b semi c$ gồm 1 chẵn + 2 lẻ

$⇒$ có: $C_(5)^(1) dot C_(5)^(2) dot 3! = 280$ số

Vậy xác suất $P = frac(48 + 280, 648) = frac(41, 81)$.

#strong[Chọn A.]
]))

#item(4, source-id: "bai-4", writing-lines: 6, [
Gọi $S$ là tập các số tự nhiên có ba chữ số đôi một khác nhau được lập từ các chữ số $lr(\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 \})$. Chọn ngẫu nhiêu một số từ tập $S$, tính xác suất để được số có tổng các chữ số là số lẻ?

#choices(([$frac(8, 15)$], [$frac(2, 5)$], [$frac(7, 15)$], [$frac(1, 3)$]), columns: 4)
], solution: solution-text(spacing: 6.25mm, [
\* $overline(a b c) →$ có $6 dot 6 dot 5 = 180$ số có ba chữ số đôi một khác nhau

$⇒ n(Ω) = C_(180)^(1) = 180$

\* “$a + b + c$ là số lẻ”

\+ #strong[TH1:] 3 chữ số $a semi b semi c$ đều là các chữ số lẻ

$⇒$ có: $3! = 6$ số

\+ #strong[TH2:] 3 chữ số $a semi b semi c$ gồm 1 lẻ + 2 chẵn

$⇒$ có: $C_(3)^(1) dot C_(4)^(2) dot 3! - C_(3)^(1) dot C_(3)^(1) dot 2! = 90$ số

Vậy xác suất $P = frac(6 + 90, 180) = frac(8, 15)$.

#strong[Chọn A.]
]))

#item(5, source-id: "bai-5", writing-lines: 6, [
Chọn ngẫu nhiên hai số khác nhau từ 21 số ngyên dương đầu tiên. Tính xác suất để chọn được 2 số có tích là một số lẻ bằng?

#choices(([$frac(9, 42)$], [$frac(11, 42)$], [$frac(121, 210)$], [$frac(1, 2)$]), columns: 4)
], solution: solution-text(spacing: 6.25mm, [
\* Từ 1 đến 21 có 10 số chẵn và 11 số lẻ $⇒ n(Ω) = C_(21)^(2)$

\* “2 số có tích là một số lẻ” $⇔$ 2 số lấy được là 2 số lẻ $⇒$ Có: $C_(11)^(2)$ cách

Vậy xác suất: $P = frac(C_(11)^(2), C_(21)^(2)) = frac(11, 42)$.

#strong[Chọn B.]
]))

#item(6, source-id: "bai-6", writing-lines: 5, [
Gieo ngẫu nhiên một con súc sắc cân đối và đồng chất 3 lần. Xác suất để tích số chấm 3 lần gieo là số lẻ bằng?

#choices(([$frac(3, 8)$], [$frac(1, 2)$], [$frac(1, 8)$], [$frac(1, 4)$]), columns: 4)
], solution: solution-text([
\* $n(Ω) = 6 dot 6 dot 6 = 216$

\* “Tích số chấm 3 lần gieo là số lẻ” $⇔$ 3 lần gieo đều cho số chấm là lẻ

$⇒$ Có: $3 dot 3 dot 3 = 27$

Vậy xác suất: $P = frac(27, 216) = frac(1, 8)$.

#strong[Chọn C.]
]))

#item(7, source-id: "bai-7", writing-lines: 8, [
Có 30 quả cầu được đánh số từ 1 đến 30. Lấy ngẫu nhiên đồng thời hai quả cầu rồi nhân 2 số trên hai quả cầu với nhau. Tính xác suất để tích nhận được là một số chia hết cho 10?
], solution: solution-text([
\* Ta có: $n(Ω) = C_(30)^(2)$

\* #strong[TH1:] Lấy được 1 trong 3 số $lr(\{ 10 semi 20 semi 30 \})$ x 1 số bất kỳ trong 27 số còn lại

$⇒$ Có: $C_(3)^(1) dot C_(27)^(1)$ cách

#strong[TH2:] Lấy được 2 trong 3 số $lr(\{ 10 semi 20 semi 30 \})$

$⇒$ Có: $C_(30)^(2)$ cách

#strong[TH3:] 1 số chia hết cho 5 (từ tập $lr(\{ 5 semi 15 semi 25 \})$) x 1 số chia hết cho 2 trừ các số $lr(\{ 10 semi 20 semi 30 \})$

$⇒$ Có: $C_(3)^(1) dot C_(12)^(1)$ cách

Vậy xác suất $P = frac(C_(3)^(1) dot C_(27)^(1) + C_(3)^(2) + C_(3)^(1) dot C_(12)^(1), C_(30)^(2)) = frac(8, 29)$.
]))

#item(8, source-id: "bai-8", writing-lines: 6, [
Ba bạn A, B, C mỗi bạn viết lên bảng một số tự nhiên thuộc $lr([ 1 semi 17 ])$. Xác suất để 3 số được viết ra có tổng chia hết cho 3 bằng?
], solution: solution-text([
\* Ta có: $n(Ω) = 17 dot 17 dot 17 = 17^(3)$

\* Từ 1 đến 17 có 17 số, trong đó:

\+ $frac(15 - 3, 3) + 1 = 5$ số chia hết cho 3 (A)

\+ $frac(16 - 1, 3) + 1 = 6$ số chia cho 3 dư 1 (B)

\+ $frac(17 - 2, 3) + 1 = 6$ số chia cho 3 dư 2 (C)

#strong[TH1:] 3 số thuộc A $⇒$ có $5 dot 5 dot 5 = 5^(3)$ cách

#strong[TH2:] 3 số thuộc B $⇒$ có $6^(3)$ cách

#strong[TH3:] 3 số thuộc C $⇒$ có $6^(3)$ cách

#strong[TH4:] 1 số thuộc A; 1 số thuộc B; 1 số thuộc C

$⇒$ Có $5 dot 6 dot 6 dot 3! = 1080$ cách

Vậy xác suất: $P = frac(5^(3) + 6^(3) + 6^(3) + 1080, 17^(3)) = frac(1637, 4913)$.
]))

#item(9, source-id: "bai-9", writing-lines: 8, [
Chọn ngẫu nhiên ba số $a comma b comma c$ trong tập $S = lr(\{ 1 semi 2 semi 3 semi dots.h semi 19 semi 20 \})$. Biết xác suất để ba số chọn được thỏa mãn $a^(2) + b^(2) + c^(2)$ chia hết cho 3 bằng $frac(m, n)$, với $m comma n$ là các số nguyên dương và phân số $frac(m, n)$ tối giản. Tính $m + n$
], solution: solution-text([
\* Ta có: $n(Ω) = C_(20)^(3)$

\* “$lr(( a^(2) + b^(2) + c^(2) )) thin ⋮ thin 3$”

Từ 1 đến 20 có: $cases(display(frac(18 - 3, 3) + 1 = 6 thin "số" thin ⋮ thin 3), display(20 - 6 = 14 thin "số không" thin ⋮ thin 3))$

$⇒$ Khi bình phương lên có $cases(display(6 thin "số" thin ⋮ thin 3 quad (A)), display(14 thin "số chia 3 dư" thin 1 quad (B)))$

\+ #strong[TH1:] 3 số $a^(2) semi b^(2) semi c^(2)$ được chọn từ tập A

$⇒$ Có $C_(6)^(3)$ cách chọn 3 số $a comma b comma c$

\+ #strong[TH2:] 3 số $a^(2) semi b^(2) semi c^(2)$ thuộc B

$⇒$ Có $C_(14)^(3)$ cách chọn 3 số $a semi b semi c$

Vậy $P = frac(C_(6)^(3) + C_(14)^(3), C_(20)^(3)) = frac(32, 95) = frac(m, n)$

$⇒ cases(display(m = 32), display(n = 95)) ⇒ m + n = 32 + 95 = 127$.
]))

#item(10, source-id: "bai-10", writing-lines: 6, [
Chọn ngẫu nhiên một số từ tập hợp các số tự nhiên có 3 chữ số đôi một khác nhau. Xác suất để số được chọn có tổng các chữ số là số chia hết cho 3 bằng?
], solution: solution-text([
\* $overline(a b c) → 9 dot 9 dot 8 = 648$ số

$⇒ n(Ω) = C_(648)^(1) = 648$

\* “$lr(( a + b + c )) thin ⋮ thin 3$”

Từ 0 đến 9 có: $cases(display(lr(\{ 0 semi 3 semi 6 semi 9 \}) = 4 thin "số" thin ⋮ thin 3 quad (A)), display(lr(\{ 1 semi 4 semi 7 \}) = 3 thin "số chia 3 dư" thin 1 quad (B)), display(lr(\{ 2 semi 5 semi 8 \}) = 3 thin "số chia 3 dư" thin 2 quad (C)))$

\+ #strong[TH1:] $a semi b semi c$ lấy từ A $⇒$ Có: $3 dot A_(3)^(2)$ số

\+ #strong[TH2:] $a semi b semi c$ lấy từ B $⇒$ Có: $3!$ số

\+ #strong[TH3:] $a semi b semi c$ lấy từ C $⇒$ Có: $3!$ số

\+ #strong[TH4:] 1 chữ số thuộc A, 1 chữ số thuộc B, 1 chữ số thuộc C

$⇒$ Có $C_(4)^(1) dot C_(3)^(1) dot C_(3)^(1) dot 3! - C_(3)^(1) dot C_(3)^(1) dot 2! = 198$ số

Vậy xác suất $P = frac(3 dot A_(3)^(2) + 3! + 3! + 198, 648) = frac(19, 54)$.
]))

#item(11, source-id: "bai-11", writing-lines: 14, [
Cho tập hợp gồm các số tự nhiên từ 1 đến 200, chọn ngẫu nhiên 3 số từ tập trên. Xác suất để ba số được chọn lập thành một cấp số cộng gần nhất với giá trị nào sau đây?

#choices(([$"0,0075"$], [$"0,056"$], [$"0,0067"$], [$"0,03"$]), columns: 4)
], solution: solution-text([
\* Ta có: $n(Ω) = C_(200)^(3)$

\* Gọi 3 số được chọn lần lượt là $a semi b semi c$ theo thứ tự lập thành một cấp số cộng

$⇒ a + c = 2 b$

$⇒ a + c$ là một số chẵn

\+ #strong[TH1:] $a semi c$ là 2 số chẵn $⇒$ Có $C_(100)^(2)$ cách

Cứ mỗi cách chọn $lr(( a semi c ))$ cho ta duy nhất 1 giá trị $b$

$⇒$ TH1 có $C_(100)^(2)$ cách

\+ #strong[TH2:] $a semi c$ là hai số lẻ $⇒$ Có $C_(100)^(2)$ cách

Cứ mỗi cách chọn $lr(( a semi c ))$ cho ta duy nhất 1 giá trị $b$

$⇒$ TH2 có $C_(100)^(2)$ cách

Vậy xác suất $P = frac(C_(100)^(2) dot C_(100)^(2), C_(200)^(3)) = ≈ "0,007537"$.

#strong[Chọn A.]
]))

#item(12, source-id: "bai-12", writing-lines: 8, [
Chọn ngẫu nhiên một số từ tập các số tự nhiên có ba chữ số đôi một khác nhau. Xác suất để chọn được số có tổng chữ số hàng trăm và hàng đơn vị bằng 2 lần chữ số hàng chục bằng?

#choices(([$frac(5, 81)$], [$frac(1, 18)$], [$frac(5, 162)$], [$frac(2, 81)$]), columns: 4)
], solution: solution-text([
\* $overline(a b c) ⇒$ có $9 dot 9 dot 8 = 648$ số

$⇒ n(Ω) = C_(648)^(1) = 648$

\* “$a + c = 2 b$” $⇒ lr(( a + c ))$ là số chẵn

\+ #strong[TH1:] $a semi c$ là hai chữ số chẵn

$⇒$ Có $A_(5)^(2) - 4$ số

\+ #strong[TH2:] $a semi c$ là hai chữ số lẻ

$⇒$ Có $A_(5)^(2)$ số

Vậy xác suất $P = frac(lr(( A_(5)^(2) - 4 )) + A_(5)^(2), 648) = frac(1, 18)$.

#strong[Chọn B.]
]))

#item(13, source-id: "bai-13", figure-side: staircase(4), figure-columns: (1fr, 72mm),
  writing-lines: 8, [
Cho tập số $\{ 1; 2; 3; 4; 5; 6; 7; 9; 10; 13 \}$, có bao nhiêu cách điền 10 số trong tập trên vào 10 ô vuông trong hình bậc thang như hình vẽ, sao cho hiệu hai số ở hai ô bất kì khác nhau trên cùng một hàng không chia hết cho 4. Gọi $H$ là số cách điền khác nhau. Tính $frac(H, 144)$.
], solution: solution-text([
#block(sticky: true, below: 2mm)[*• Phân tập đồng dư (theo phép chia cho 4):*]

− $A_1$: Chia hết cho 4 có 1 số ({4})

− $A_2$: Chia 4 dư 1 có 4 số ({1; 5; 9; 13})

− $A_3$: Chia 4 dư 2 có 3 số ({2; 6; 10})

− $A_4$: Chia 4 dư 3 có 2 số ({3; 7})

#block(sticky: true, below: 2mm)[*• Xếp các nhóm số vào hình vẽ:*]

Vì hiệu hai số bất kì trên cùng một hàng không chia hết cho 4 nên mỗi hàng không được chứa hai số cùng thuộc một nhóm đồng dư. Ta lần lượt xếp từng nhóm vào các hàng (lưu ý đề bài chỉ ràng buộc trên cùng một hàng, không ràng buộc cột):

− Xếp nhóm $A_2$ (4 số): Có 4 hàng nên mỗi hàng chứa đúng 1 số của $A_2$. Số cách chọn ô và xếp là: (4 · 3 · 2 · 1) · 4! = 4! · 4!.

− Xếp nhóm $A_3$ (3 số): Còn lại 3 hàng có ô trống (Hàng 1 còn 3 ô, Hàng 2 còn 2 ô, Hàng 3 còn 1 ô). Mỗi hàng chứa đúng 1 số của $A_3$. Số cách chọn ô và xếp là: (3 · 2 · 1) · 3! = 3! · 3!.

− Xếp nhóm $A_4$ (2 số): Còn lại 2 hàng có ô trống (Hàng 1 còn 2 ô, Hàng 2 còn 1 ô). Mỗi hàng chứa đúng 1 số của $A_4$. Số cách chọn ô và xếp là: (2 · 1) · 2! = 2! · 2!.

− Xếp nhóm $A_1$ (1 số): Vào ô trống duy nhất còn lại ở Hàng 1 có 1! = 1 cách.

⇒ Số cách điền là: $H = (4! dot 3! dot 2! dot 1!)^2 = 288^2 = 82944$ (cách).

$⇒ frac(H, 144) = frac(82944, 144) = 576$
]))

#item(14, source-id: "bai-14", figure-side: triangle(), figure-columns: (1fr, 54mm),
  writing-lines: 7, [
#set par(justify: false)
Cho hình vẽ dưới đây gồm 4 tam giác. Người ta chọn 3 số phân biệt từ tập hợp $S = lr(\{ 1 semi 2 semi dots.h semi 26 \})$ để xếp vào 3 tam giác ở 3 góc. Sau đó, tính tổng bình phương của 3 số đó rồi ghi kết quả vào tam giác còn lại ở giữa. Hỏi có bao nhiêu cách xếp sao cho số ghi ở tam giác giữa là một số chia hết cho 5?
], solution: solution-text([
#strong[Đáp số: 3360]

Một số nếu chia hết cho 5 thì bình phương của nó sẽ chia hết cho 5, nếu chia cho 5 dư 1 thì bình phương của nó chia 5 dư 1, nếu chia 5 dư 2 thì bình phương của nó chia 5 dư 4, nếu chia 5 dư 3 thì bình phương của nó chia 5 dư 4, nếu chia 5 dư 4 thì bình phương của nó chia 5 dư 1.

Ta chia các số thuộc tập $S$ thành các nhóm sau:

\- Nhóm 1 gồm 5 số có bình phương chia hết cho 5.

\- Nhóm 2 gồm 11 số có bình phương chia 5 dư 1.

\- Nhóm 3 gồm 10 số có bình phương chia 5 dư 4.

Để tổng bình phương của 3 số được chọn chia hết cho 5 ta xét các trường hợp sau:

\- Trường hợp 1: Chọn 3 số thuộc nhóm 1 thì có $C_(5)^(3) = 10$ cách.

\- Trường hợp 2: Chọn 1 số thuộc nhóm 1, 1 số thuộc nhóm2, 1 số thuộc nhóm 3 thì có $5 dot 11 dot 10 = 550$ cách.

Vậy có $550 + 10 = 560$ cách chọn được 3 số có tổng các bình phương của chúng chia hết cho 5.

Suy ra số cách xếp sao cho số ghi ở tam giác giữa là một số chia hết cho 5 là:

$560 dot 3! = 3360$ cách.
]))

#section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item(1, source-id: "tu-luyen-1", writing-lines: 5, [
Gọi $S$ là tập các số tự nhiên có $4$ chữ số khác nhau được tạo từ tập $E = lr(\{ 1 semi 2 semi 3 semi 4 semi 5 \})$. Chọn ngẫu nhiên một số từ tập $S$. Tính xác suất để số được chọn là một số chẵn.

#choices(([$frac(3, 4)$.], [$frac(2, 5)$.], [$B D$ $frac(3, 5)$.], [$frac(1, 2)$.]), columns: 4)
], solution: solution-text([
#strong[Chọn B]

Gọi $A$ là biến cố chọn ngẫu nhiên một số từ tập $S$ sao cho số đó là số chẵn.

Số phần tử không gian mẫu $n(Ω) = A_(5)^(4)$

Gọi số có $4$ chữ số khác nhau là số chẵn có dạng $overline(a b c d)$

Chọn $d = lr(\{ 2 semi 4 \})$ có $2$ cách. Chọn ba số xếp vào ba vị trí $a comma b comma c$ có $A_(4)^(3)$

Vậy có $2 dot A_(4)^(3) = 48$ số chẵn có $4$ chữ số khác nhau $⇒ n( A ) = 48 ⇒ P( A ) = frac(n( A ), n( Ω )) = frac(48, 120) = frac(2, 5)$.
]))

#item(2, source-id: "tu-luyen-2", writing-lines: 6, [
Cho các số $0 comma 1 comma 2 comma 3 comma 4 comma 5 comma 6 comma 7 comma 8 comma 9 .$ Gọi X là tập hợp các số tự nhiên có $5$ chữ số khác nhau. Lấy ngẫu nhiên ra $1$ số. Tính xác suất để số đó là:

#strong[a.] Số lẻ

#strong[b.] Số đó chia hết cho 10
], solution: solution-text([
Số các số tự nhiên lẻ có $5$ chữ số là: $9 dot 9 dot 8 dot 7 dot 6 = 27216$

#strong[a.] $A =$ “số lẻ có $5$ chữ số”

Để là số lẻ thì chữ số cuối cùng phải là các số $1 comma 3 comma 5 comma 7 comma 9 .$ Như vậy có $5$ cách chọn chữ số cuối cùng.

Số các số là số lẻ khác nhau có $5$ chữ số: $8 dot 8 dot 7 dot 6 dot 5 = 13440 .$

$⇒ P(A) = frac(13440, 27216) = frac(40, 81)$

#strong[b.] $B =$”Số có $5$ chữ số khác nhau chia hết cho 10”

$⇒ n(B) = 9 dot 8 dot 7 dot 6 = 3024$

$⇒ P(B) = frac(9 dot 8 dot 7 dot 6, 9 dot 9 dot 8 dot 7 dot 6) = frac(1, 9)$
]))

#item(3, source-id: "tu-luyen-3", writing-lines: 5, [
Có 9 chiếc thẻ được đánh số từ 1 đến 9, người ta rút ngẫu nhiên hai thẻ khác nhau. Xác suất để rút được hai thẻ mà tích hai số được đánh trên thẻ là số chẵn bằng:

#choices(([$frac(1, 3)$], [$frac(2, 3)$], [$frac(5, 18)$], [$frac(13, 18)$]), columns: 4)
], solution: solution-text([
Số phần tử của không gian mẫu: $n_(Ω) = C_(9)^(2) = 36$.

Gọi A là biến cố: “rút được hai thẻ khác nhau mà tích hai số được đánh trên thẻ là số chẵn” $⇒$ Ít nhất 1 trong hai thẻ phải mang số chẵn.

$⇒$ Biến cố đối: $overline(A)$: “Cả hai thẻ mang số lẻ” $⇒ n_(overline(A)) = C_(5)^(2) = 10$.

Vậy xác suất của biến cố A là $P_(A) = 1 - frac(n_(overline(A)), n_(Ω)) = 1 - frac(10, 36) = frac(13, 18)$.

#strong[Chọn D.]
]))

#item(4, source-id: "tu-luyen-4", writing-lines: 5, [
Một hộp đựng 15 thẻ được đánh số từ 1 đến 15. Rút ngẫu nhiên 2 thẻ và nhận 2 số trên 2 thẻ với nhau. Tính xác suất để tích 2 số ghi trên 2 thẻ rút được là số chẵn.

#choices(([$frac(4, 15)$], [$frac(11, 15)$], [$frac(1, 5)$], [$frac(13, 15)$]), columns: 4)
], solution: solution-text([
Rút ngẫu nhiên $2$ thẻ từ 15 thẻ, có $C_(15)^(2)$ cách.

Từ 1 đến 15 có 7 số chẵn và 8 số lẻ.

Để tích $2$ số trên $2$ thẻ là số chẵn, ta cần rút một thẻ đánh số chẵn và một thẻ đánh số lẻ hoặc cả hai thẻ đều đánh số chẵn. Có $C_(7)^(1) dot C_(8)^(1) + C_(7)^(2)$ cách.

Xác suất cần tìm là: $frac(C_(7)^(1) dot C_(8)^(1) + C_(7)^(2), C_(15)^(2)) = frac(11, 15)$.

#strong[Chọn B.]
]))

#item(5, source-id: "tu-luyen-5", writing-lines: 6, [
Cho 100 tấm thẻ được đánh số liên tiếp từ 1 đến 100, chọn ngẫu nhiên 3 thẻ. Xác suất để tổng các số ghi trên 3 thẻ chia hết cho 2 bằng?
], solution: solution-text([
\* Ta có: $n(Ω) = C_(100)^(3)$

\* “Tổng các số ghi trên 3 thẻ chia hết cho 2”

\+ #strong[TH1:] 3 số trên 3 thẻ gồm 3 số chẵn

$⇒$ Có: $C_(50)^(3)$ cách

\+ #strong[TH2:] 3 số ghi trên 3 thẻ gồm 1 số chẵn và 2 số lẻ

$⇒$ Có: $C_(50)^(1) dot C_(50)^(2)$ cách

Vậy xác suất $P = frac(C_(50)^(1) + C_(50)^(1) dot C_(50)^(2), C_(50)^(3)) = frac(1, 2)$.
]))

#item(6, source-id: "tu-luyen-6", writing-lines: 8, [
Gọi $A$ là tập hợp các số tự nhiên có $5$ chữ số đôi một khác nhau. Chọn ngẫu nhiên một số tự nhiên thuộc tập $A$. Tính xác suất để chọn được một số thuộc $A$ và số đó chia hết cho $5$.

#choices(([$P = frac(11, 27)$.], [$P = frac(53, 243)$.], [$P = frac(2, 9)$.], [$P = frac(17, 81)$.]), columns: 4)
], solution: solution-text([
$A$ là tập hợp các số tự nhiên có $5$ chữ số đôi một khác nhau $⇒ n(A) = 9 dot A_(9)^(4) = 27216$

Chọn ngẫu nhiên một số thuộc tập $A$ có $27216$ cách chọn $⇒ n(Ω) = 27216$

Gọi $B$ là biến cố “Chọn được một số thuộc $A$ và số đó chia hết cho $5$”

Gọi số chia hết cho $5$ thuộc tập $A$ là $overline(a_(1) a_(2) a_(3) a_(4) a_(5))$

#strong[Trường hợp 1:] Chữ số tận cùng là $0$

Có $A_(9)^(4)$ cách chọn $4$ chữ số còn lại.

#strong[Trường hợp 2:] Chữ số tận cùng là $5$

Chọn chữ số $a_(1)$ có $8$ cách

Chọn $3$ chữ số còn lại có $A_(8)^(3)$

$⇒ n(B) = A_(9)^(4) + 8 dot A_(8)^(3) = 5712$.

Vậy $P = frac(n(B), n(Ω)) = frac(17, 81)$.
]))

#item(7, source-id: "tu-luyen-7", writing-lines: 5, [
Từ các số 1; 2; 3; 4; 5; 6; 7 lập được bao nhiêu số tự nhiên có 4 chữ số phân biệt trong đó có 2 chữ số lẻ và 2 chữ số chẵn?

#choices(([144.], [432.], [696.], [840.]), columns: 4)
], solution: solution-text([
#strong[Chọn B]

\+ Chọn 2 chữ số lẻ từ 7 chữ số đã cho có $C_(4)^(2)$ cách.

\+ Chọn 2 chữ số chẵn từ 7 chữ số đã cho có $C_(3)^(2)$ cách.

\+ Với 4 chữ số đã chọn ta xếp vào 4 vị trí có $4!$ cách.

Do đó có $C_(4)^(2) dot C_(3)^(2) dot 4! = 432$ số.
]))

#item(8, source-id: "tu-luyen-8", writing-lines: 7, [
Một hộp đựng 11 tấm thẻ được đánh số từ 1 đến 11. Chọn ngẫu nhiên 6 tấm thẻ. Xác suất để tổng các số ghi trên 6 tấm thẻ là một số lẻ bằng:

#choices(([$frac(1001, 231)$], [$frac(1, 2)$], [$frac(118, 231)$], [$frac(115, 231)$]), columns: 4)
], solution: solution-text([
Số phần tử của không gian mẫu là $n(Ω) = C_(11)^(6) = 462$.

Gọi A là biến cố: “tổng các số ghi trên 6 tấm thẻ là một số lẻ” $⇒$ Trong 6 tấm thẻ phải có lẻ tấm thẻ ghi số lẻ.

Tập hợp các tấm thẻ ghi số lẻ là $L = lr(\{ 1 semi 3 semi 5 semi 7 semi 9 semi 11 \})$, tập các tấm thẻ ghi số chẵn là $C = lr(\{ 2 semi 4 semi 6 semi 8 semi 10 \})$.

#strong[TH1:] 6 tấm thẻ có 1 tấm ghi số lẻ và 5 thẻ ghi số chẵn $⇒$ Có $C_(6)^(1) dot C_(5)^(5) = 6$ cách chọn.

#strong[TH2:] 6 tấm thẻ có 3 tấm ghi số lẻ và 3 thẻ ghi số chẵn $⇒$ Có $C_(6)^(3) dot C_(5)^(3) = 200$ cách chọn.

#strong[TH3:] 6 tấm thẻ có 5 tấm ghi số lẻ và 1 thẻ ghi số chẵn $⇒$ Có $C_(6)^(5) dot C_(5)^(1) = 30$ cách chọn.

$⇒$ số phần tử của biến cố A là $n(A) = 6 + 200 + 30 = 236$.

Vậy xác suất của biến cố A là $P(A) = frac(n(A), n(Ω)) = frac(236, 462) = frac(118, 231)$.

#strong[Chọn C.]
]))

#item(9, source-id: "tu-luyen-9", writing-lines: 6, [
Chọn ngẫu nhiên hai số khác nhau từ 21 số nguyên dương đầu tiên. Xác suất để chọn được hai số có tích là một số lẻ bằng:

#choices(([$frac(11, 42)$], [$frac(9, 42)$], [$frac(121, 210)$], [$frac(1, 2)$]), columns: 4)
], solution: solution-text([
Số cách chọn 2 số bất kì từ 21 số nguyên dương đầu tiên là $C_(21)^(2)$ $⇒ n(Ω) = C_(21)^(2)$.

Gọi A là biến cố: “chọn được hai số có tích là một số lẻ” $⇒$ 2 số được chọn phải cùng lẻ.

Số các số lẻ từ 21 số nguyên dương đầu tiên là $frac(21 - 1, 2) + 1 = 11$.

$⇒ n(A) = C_(11)^(2)$.

Vậy xác suất của biến cố A là $P(A) = frac(n(A), n(Ω)) = frac(C_(11)^(2), C_(21)^(2)) = frac(11, 42)$.

#strong[Chọn A.]
]))

#item(10, source-id: "tu-luyen-10", writing-lines: 7, [
Chọn ngẫu nhiên hai số khác nhau từ $27$ số nguyên dương đầu tiên. Xác suất để chọn được hai số có tổng là một số chẵn bằng

#choices(([$frac(365, 729)$.], [$frac(14, 27)$.], [$frac(1, 2)$.], [$frac(13, 27)$.]), columns: 4)
], solution: solution-text([
#strong[Chọn D]

Gọi A là tập tất cả các số nguyên dương đầu tiên.

$A = lr(\{ 1 semi 2 semi 3 semi dots.h semi 26 semi 27 \})$

Chọn hai số khác nhau từ A có: $n( Ω ) = C_(27)^(2) = 351 .$

Tổng hai số là số chẵn khi cả hai số đó đều chẵn hoặc đều lẻ,

Do đó:

Chọn hai số chẵn khác nhau từ tập A có: $C_(13)^(2) = 78 .$

Chọn hai số lẻ khác nhau từ tập A có: $C_(14)^(2) = 91 .$

Số cách chọn là: $78 + 91 = 169 .$

Xác suất cần tìm là: $P = frac(169, 351) = frac(13, 27) .$
]))

#item(11, source-id: "tu-luyen-11", writing-lines: 11, [
Trong một hộp có $40$ cái thẻ được đánh số từ $1$ đến $40$. Rút ngẫu nhiên đồng thời $3$ chiếc thẻ từ hộp. Xét tính đúng sai của các khẳng định sau:

#strong[a)] Số phần tử của không gian mẫu của phép thử trên là $n(Ω) = 9880$

#strong[b)] Xác suất để rút được $3$ chiếc thẻ đều ghi số lẻ bằng $frac(3, 26)$

#strong[c)] Xác suất để rút được $3$ chiếc thẻ trong đó có ít nhất một thẻ ghi số chẵn bằng $frac(5, 13)$

#strong[d)] Xác suất để tổng ba số trên ba thẻ rút được là số chia hết cho $3$ bằng $frac(127, 380)$
], solution: solution-text([
#strong[a) Đúng:] Số cách rút ngẫu nhiên $3$ chiếc thẻ từ hộp $40$ thẻ là số tổ hợp chập $3$ của $40$.

Vậy $n(Ω) = C_(40)^(3) = 9880$.

#strong[b) Đúng:] Gọi $A$ là biến cố: “Rút được $3$ chiếc thẻ đều ghi số lẻ’’. Trong $40$ thẻ thì có $20$ thẻ ghi số chẵn, $20$ thẻ ghi số lẻ. Nên số kết quả thuận lợi cho biến cố $A$ là $n(A) = C_(20)^(3) = 1140$.

Vậy xác suất để rút được $3$ chiếc thẻ đều ghi số lẻ là $P(A) = frac(n(A), n(Ω)) = frac(1140, 9880) = frac(3, 26)$.

#strong[c) Sai:] Gọi $B$ là biến cố: “Rút được $3$ chiếc thẻ trong đó có ít nhất một thẻ ghi số chẵn’’.

Khi đó biến cố đối của biến cố $B$ là $overline(B) = A$.

Vậy xác suất của biến cố $B$ là $P(B) = 1 - P lr(( overline(B) )) = 1 - frac(3, 26) = frac(23, 26)$.

#strong[d) Đúng:] Gọi $C$ là biến cố: “ Tổng ba số trên ba thẻ rút được là số chia hết cho $3$”. Trong $40$ thẻ thì có $13$ thẻ ghi số chia hết cho $3$, có $14$ thẻ ghi số chia cho $3$ dư $1$, có $13$ thẻ ghi số chia cho $3$ dư $2$. Để tính số kết quả thuận lợi cho biến cố $C$, ta xét các trường hợp sau:

#strong[TH1:] Rút được $3$ chiếc thẻ đều ghi số chia hết cho $3$ có $C_(13)^(3) = 286$ cách.

#strong[TH2:] Rút được $3$ chiếc thẻ đều ghi số chia cho $3$ dư $1$ có $C_(14)^(3) = 364$ cách.

#strong[TH3:] Rút được $3$ chiếc thẻ đều ghi số chia cho $3$ dư $2$ có $C_(13)^(3) = 286$ cách.

#strong[TH4:] Rút được $1$ chiếc thẻ ghi số chia hết cho $3$, $1$ chiếc thẻ ghi số chia cho $3$ dư $1$, $1$ chiếc thẻ ghi số chia cho $3$ dư $2$ có $C_(13)^(1) dot C_(14)^(1) dot C_(13)^(1) = 2366$ cách.

Suy ra $n(C) = 286 + 364 + 286 + 2366 = 3302$.

Vậy xác suất của biến cố $C$ là $P(C) = frac(n(C), n(Ω)) = frac(3302, 9880) = frac(127, 380)$.
]))

#item(12, source-id: "tu-luyen-12", writing-lines: 10, [
Có 100 tấm thẻ được đánh số từ 1 đến 100. Lấy ngẫu nhiên 5 thẻ từ 100 tấm thẻ ban đầu. Xét tính đúng sai của các khẳng định sau:

#strong[a)] Số phần tử của không gian mẫu là $C_(100)^(5)$.

#strong[b)] Xác suất của biến cố $A$: “ 5 thẻ được chọn đều mang số chẵn” là $frac(1081, 38412)$.

#strong[c)] Xác suất của biến cố $B$: “ 5 thẻ được chọn có đúng 2 thẻ mang số chẵn và 3 thẻ mang số lẻ” là $frac(6125, 19206)$.

#strong[d)] Xác suất của biến cố $C$: “ 5 thẻ được chọn có cả thẻ mang số chẵn và thẻ mang số lẻ” là $"0,9"$
], solution: solution-text([
#strong[a) Đúng:] Chọn ngẫu nhiên 5 thẻ từ 100 tấm thẻ ban đầu nên không gian mẫu là $C_(100)^(5)$.

#strong[b) Đúng:] Chọn ngẫu nhiên 5 thẻ từ 100 tấm thẻ ban đầu trong đó 5 thẻ được chọn đều mang số chẵn nên có số cách chọn là $C_(50)^(5)$ (cách chọn) $⇒ n(A) = C_(50)^(5)$.

Vậy xác suất của biến cố $A$ là $P(A) = frac(n(A), n(Ω)) = frac(C_(50)^(5), C_(100)^(5)) = frac(1081, 38412)$.

#strong[c) Đúng:] Chọn ngẫu nhiên 5 thẻ từ 100 tấm thẻ ban đầu trong đó 5 thẻ được chọn có 2 thẻ mang số chẵn và 3 thẻ mang số lẻ nên có số cách chọn là $C_(50)^(2) dot C_(50)^(3)$ (cách chọn) $⇒ n(B) = C_(50)^(2) dot C_(50)^(3)$.

Vậy xác suất của biến cố $B$ là $P(B) = frac(n(B), n(Ω)) = frac(6125, 19206)$.

#strong[d) Sai:] Chọn ngẫu nhiên 5 thẻ từ 100 tấm thẻ ban đầu trong đó 5 thẻ được chọn có cả thẻ mang số chẵn và thẻ mang số lẻ nên nên có số cách chọn là $2 ( C_(50)^(1) dot C_(50)^(4) + C_(50)^(2) dot C_(50)^(3) )$ (cách chọn).

$⇒ n(C) = 2 ( C_(50)^(1) dot C_(50)^(4) + C_(50)^(2) dot C_(50)^(3) )$

Vậy $P(C) = frac(n(C), n(Ω)) = frac(2 ( C_(50)^(1) dot C_(50)^(4) + C_(50)^(2) dot C_(50)^(3) ), C_(100)^(50)) ≈ "0,944" > "0,9"$.
]))

#item(13, source-id: "tu-luyen-13", writing-lines: 8, [
Chọn ngẫu nhiên một số tự nhiên có 4 chữ số được lập thành từ các số $0 semi 1 semi 2 semi 3 semi 4 semi 5$. Tính xác suất để số được chọn chia hết cho 3 (Kết quả làm tròn đến chữ số thập phân thứ hai sau dấu phẩy)
], solution: solution-text([
Số các số 4 chữ số được lập thành từ các số $0 semi 1 semi 2 semi 3 semi 4 semi 5$ là: $5 dot 6 dot 6 dot 6 = 1080$

Suy ra $n(Ω) = C_(1080)^(1) = 1080$

Gọi biến cố $A$: “ Số được chọn chia hết cho 3”

Số các số 3 chữ số được lập thành từ các số $0 semi 1 semi 2 semi 3 semi 4 semi 5$ là: $5 dot 6 dot 6 = 180$

Trong $180$ số đó có $x$ số chia hết cho 3; $y$ số chia 3 dư 1 và có $z$ số chia 3 dư 2.

Với mỗi số chia hết cho 3 thì ta có 2 cách thêm số vào cuối để được 1 số có 4 chữ số và chia hết cho 3, các số có thể thêm vào là: $0$ hoặc $3$.

Với mỗi số chia 3 dư 1 thì ta có 2 cách thêm số vào cuối để được 1 số có 4 chữ số và chia hết cho 3, các số có thể thêm vào là: $2$ hoặc $5$.

Với mỗi số chia 3 dư 2 thì ta có 2 cách thêm số vào cuối để được 1 số có 4 chữ số và chia hết cho 3, các số có thể thêm vào là: $1$ hoặc $4$.

Do đó số các số có 4 chữ số và chia hết cho 3 là: $2 x + 2 y + 2 z = 2 dot 180 = 360$

Suy ra $n(A) = C_(360)^(1) = 360$

Vậy $P(A) = frac(n(A), n(Ω)) = frac(360, 1080) = frac(1, 3) ≈ "0,33"$.
]))

#item(14, source-id: "tu-luyen-14", writing-lines: 5, [
Gọi $X$ là tập các số tự nhiên có 5 chữ số. Lấy ngẫu nhiên hai số từ tập $X$. Xác suất để nhận được ít nhất một số chia hết cho 4 gần nhất với số nào dưới đây?

#choices(([$"0,63"$.], [$"0,23"$.], [$"0,44"$.], [$"0,12"$.]), columns: 4)
], solution: solution-text([
#strong[Chọn C]

Ta có số phần tử của tập $X$ là $abs(X) = 9 dot 10^(4) = 90000$, trong đó có $frac(99996 - 10000, 4) + 1 = 22500$ số chia hết cho 4 và $90000 - 22500 = 67500$ số không chia hết cho 4.

Gọi $A$ là biến cố nhận được ít nhất một số chia hết cho 4.

Số phần tử của không gian mẫu là $abs(Ω) = C_(90000)^(2)$.

Số phần tử của không gian thuận lợi cho biến cố $overline(A)$ (cả hai đều không chia hết cho 4) là $abs(Ω_(overline(A))) = C_(67500)^(2)$.

Vậy xác suất của biến cố $A$ là $P(A) = 1 - P lr(( overline(A) )) = 1 - frac(C_(67500)^(2), C_(90000)^(2)) ≈ "0,44"$.
]))

#item(15, source-id: "tu-luyen-15", writing-lines: 5, [
Một hộp đựng $9$ tấm thẻ được đánh số từ $1$ đến $9$. Hỏi phải rút ít nhất bao nhiêu thẻ để xác suất “có ít nhất một thẻ ghi số chia hết cho $4$” phải lớn hơn $frac(5, 6)$.

#choices(([$7$.], [$6$.], [$5$.], [$4$.]), columns: 4)
], solution: solution-text([
Giả sử rút $x lr(( 1 ≤ x ≤ 9 semi x ∈ ℕ ))$ thẻ, số cách chọn $x$ thẻ từ $9$ thẻ trong hộp là $C_(9)^(x) ⇒ n(Ω) = C_(9)^(x)$.

Gọi $A$ là biến cố: “Trong số $x$ thẻ rút ra, có ít nhất một thẻ ghi số chia hết cho $4$”

$⇒ n lr(( overline(A) )) = C_(7)^(x)$. Ta có $P lr(( overline(A) )) = frac(C_(7)^(x), C_(9)^(x)) ⇒ P(A) = 1 - frac(C_(7)^(x), C_(9)^(x))$.

Do đó $P(A) > frac(5, 6) ⇔ 1 - frac(C_(7)^(x), C_(9)^(x)) > frac(5, 6) ⇔ x^(2) - 17 x + 60 < 0$

$⇒ 5 < x < 12 ⇒ 6 ≤ x ≤ 7$.

Vậy số thẻ ít nhất phải rút là $6$.
]))

#let item = if variant == "de" { item.with(question-gap: 7.5mm) } else { item }

#item(16, source-id: "tu-luyen-16", writing-lines: 7, [
Từ các chữ số 1, 2, 3, 4, 5. Gọi $S$ là tập hợp số tự nhiên có năm chữ số trong đó chữ số 3 có mặt 3 lần, các chữ số khác có mặt đúng 1 lần. Chọn ngẫu nhiên trong tập $S$ một số, tính xác suất để số được chọn chia hết cho 3.

#choices(([$frac(2, 5)$], [$frac(1, 4)$], [$frac(1, 3)$], [$frac(2, 3)$]), columns: 4)
], solution: solution-text([
\- Chọn 2 chữ số từ 4 chữ số 1, 2, 4, 5 có $C_(4)^(2) = 6$ cách

\- Sắp xếp 2 chữ số vừa chọn từ các chữ số 1, 2, 4, 5 với 3 chữ số 3 ta có 5! cách xếp.

Tuy nhiên các chữ số 3 ở đây đã hoán vị cho nhau 3! lần mà số trên vẫn không đổi nên có $frac(5!, 3!) = 20$ cách xếp

\- Theo quy tắc nhân ta có $abs(S) = 6 dot 20 = 120$

Gọi $A$ là biến cố mà số được chọn chia hết cho 3.

Do số được chọn có 3 chữ số 3 nên chỉ cần tổng của 2 chữ số còn lại chia hết cho 3 thì nó sẽ chia hết cho 3

Ta có các cặp số có tổng chia hết cho 3 từ các chữ số 1, 2, 4, 5 là $lr(( 1 comma 5 )) comma lr(( 2 comma 4 )) comma lr(( 5 comma 1 )) comma lr(( 4 comma 2 ))$

Khi đó: $abs(A) = 4 dot 20 = 80$

Vậy xác suất để số được chọn chia hết cho 3 từ tập $S$ là $frac(80, 120) = frac(2, 3)$.

#strong[Chọn D.]
]))

#item(17, source-id: "tu-luyen-17", writing-lines: 9, [
Gọi $S$ là tập hợp các số tự nhiên có 8 chữ số đôi một khác nhau. Chọn ngẫu nhiên một số trong tập $S$. Tính xác suất để số được chọn có đúng bốn chữ số lẻ và chữ số 0 có hai chữ số kề nó là chữ số lẻ.

#choices(([$frac(2, 189)$], [$frac(21, 200)$], [$frac(20, 189)$], [$frac(1, 2)$]), columns: 4)
], solution: solution-text([
Số phần tử của không gian mẫu là $n(Ω) = A_(10)^(8) - A_(9)^(7) = 1632960$.

Gọi A là biến cố: “số được chọn có đúng bốn chữ số lẻ và chữ số 0 có hai chữ số kề nó là chữ số lẻ”.

Gọi số có 8 chữ số là $overline(a_(1) a_(2) dots.h a_(8))$.

Chọn 2 chữ số lẻ đứng cạnh chữ số 0 có $A_(5)^(2) = 20$ cách, coi 3 chữ số này là 1 chữ số $X$.

Chọn 2 chữ số lẻ còn lại có $C_(3)^(2) = 3$ cách.

Chọn 3 chữ số còn lại là số chẵn khác $0$ có $C_(4)^(3) = 4$ cách.

Hoán đổi vị trí chữ số X, 2 chữ số lẻ còn lại và 3 chữ số còn lại là số chẵn khác $0$ có 6! Cách.

$⇒$ Có $20 dot 3 dot 4 dot 6! = 172800$ số $⇒ n(A) = 172800$.

Vậy xác suất của biến cố A là $P(A) = frac(172800, 1632960) = frac(20, 189)$.

#strong[Chọn C.]
]))

#item(18, source-id: "tu-luyen-18", writing-lines: 11, [
Chọn ngẫu nhiên một số từ tập các số tự nhiên có ba chữ số đôi một phân biệt. Tính xác suất để số được chọn có tổng các chữ số là số lẻ.

#choices(([$frac(41, 81)$], [$frac(4, 9)$], [$frac(1, 2)$], [$frac(40, 81)$]), columns: 4)
], solution: solution-text(spacing: 5.1mm, [
Gọi số tự nhiên có 3 chữ số khác nhau là $overline(a b c) lr(( a ≠ b ≠ c comma a ≠ 0 comma a comma b comma c ∈ ℕ comma 0 ≤ a comma b comma c ≤ 9 ))$.

Số phần tử của không gian mẫu là $n(Ω) = A_(10)^(3) - A_(9)^(2) = 648$.

Gọi A là biến cố: “số được chọn có tổng các chữ số là số lẻ” $⇒ a + b + c$ lẻ, ta xét các TH sau:

\+ #strong[TH1:] Cả 3 chữ số a, b, c đều lẻ $⇒$ Có $A_(5)^(3) = 60$ cách chọn.

\+ #strong[TH2:] Trong 3 chữ số a, b, c có 2 chữ số chẵn và 1 chữ số lẻ.

\++ #strong[TH2.1:] Nếu a là số lẻ $⇒$ Có 5 cách chọn a.

Số cách chọn 2 chữ số b, c chẵn là $A_(5)^(2) = 20$ cách.

$⇒$ Có $5 dot 20 = 100$ số.

\++ #strong[TH2.2:] Nếu a là số chẵn, $a ≠ 0 ⇒$ Có 4 cách chọn a.

Số cách chọn b, c là $2 dot (4 dot 5) = 40$ cách.

$⇒$ Có $4 dot 40 = 160$ số.

$⇒ n(A) = 60 + 100 + 160 = 320$.

Vậy xác suất của biến cố A là $P(A) = frac(n(A), n(Ω)) = frac(320, 648) = frac(40, 81)$.

#strong[Chọn D.]
]))

#item(19, source-id: "tu-luyen-19", writing-lines: 12, [
Cho 100 tấm thẻ được đánh số từ 1 đến 100, chọn ngẫu nhiên đồng thời 3 tấm thẻ. Xác suất để chọn được 3 tấm thẻ có tổng các số ghi trên thẻ là số chia hết cho 2 là:

#choices(([$frac(5, 6)$], [$frac(1, 2)$], [$frac(3, 4)$], [$frac(49, 198)$]), columns: 4)
], solution: solution-text(spacing: 6.25mm, [
Số phần tử của không gian mẫu là: $C_(100)^(3)$.

Từ 1 đến 100 có $lr(( 100 - 2 )) : 2 + 1 = 50$ số chẵn và 50 số lẻ.

Gọi A là biến cố: “chọn được 3 tấm thẻ có tổng các số ghi trên thẻ là số chia hết cho 2”, xét 2 TH:

\+ #strong[TH1:] 3 số được chọn cùng là số chẵn $⇒$ Có $C_(50)^(3)$ cách.

\+ #strong[TH2:] 3 số được chọn có 1 số chẵn và 2 số lẻ $⇒$ Có $C_(50)^(2) dot C_(50)^(1)$ cách.

$⇒ n(A) = C_(50)^(3) + C_(50)^(2) dot C_(50)^(1) = 80850$.

Vậy xác suất của biến cố A là: $P(A) = frac(n(A), n(Ω)) = frac(80850, C_(100)^(3)) = frac(1, 2)$.

#strong[Chọn B.]
]))

#item(20, source-id: "tu-luyen-20", writing-lines: 9, [
Một hộp đựng 40 tấm thẻ được đánh số thứ tự từ 1 đến 40. Rút ngẫu nhiên 10 tấm thẻ. Tính xác suất để lấy được 5 tấm thẻ mang số lẻ và 5 tấm thẻ mang số chẵn, trong đó có đúng một thẻ mang số chia hết cho 6.

#choices(([$frac(126, 1147)$], [$frac(252, 1147)$], [$frac(26, 1147)$], [$frac(12, 1147)$]), columns: 4)
], solution: solution-text(spacing: 4.6mm, [
Số cách chọn 10 tấm thẻ bất kì trong 40 tấm thẻ đã cho là: $n_(Ω) = C_(40)^(10)$ cách chọn.

Gọi biến cố A: “Chọn được 5 tấm thẻ mang số lẻ và 5 tấm thẻ mang số chẵn, trong đó có đúng 1 tấm thẻ chia hết cho 6”.

Số thẻ chia hết cho 6 được chọn trong các số: 6; 12; 18; 24; 30; 36.

$⇒ n_(A) = C_(20)^(5) dot C_(14)^(4) dot C_(6)^(1)$ cách chọn.

$⇒ P(A) = frac(n_(A), n_(Ω)) = frac(C_(20)^(5) C_(14)^(4) C_(6)^(1), C_(40)^(10)) = frac(126, 1147) .$

#strong[Chọn A.]
]))

#item(21, source-id: "tu-luyen-21", writing-lines: 7, [
Một hộp chứa 120 tấm thẻ được đánh số lần lượt từ 1 đến 120. Người ta rút ra ngẫu nhiên một tấm thẻ. Hỏi có bao nhiêu cách rút ra được thẻ đánh số chia hết cho 3 hoặc chia hết cho 8?
], solution: solution-text(spacing: 4.6mm, [
#strong[Đáp án: $50$.]

\+ Số chia hết cho $3$ có dạng $3 a lr(( a ∈ ℕ ))$.

Theo bài ra: $1 ≤ 3 a ≤ 120 ⇔ frac(1, 3) ≤ a ≤ 40$.

Với $a ∈ ℕ ⇒ a ∈ lr(\{ 1 semi 2 semi dots.h semi 40 \})$ $⇒$ có 40 giá trị.

Do đó, từ $1$ đến $120$ có 40 số chia hết cho 3.

\+ Số chia hết cho $8$ có dạng $8 b lr(( b ∈ ℕ ))$.

Theo bài ra, ta có: $1 ≤ 8 b ≤ 120 ⇔ frac(1, 8) ≤ b ≤ 15$.

Với $b ∈ ℕ ⇒ b ∈ lr(\{ 1 semi 2 semi 3 semi 4 semi dots.h semi 15 \})$ $⇒$ có $15$ giá trị.

Trong các số chia hết cho 8 có 5 số chia hết cho $3$ gồm các số: $24 semi 48 semi 72 semi 96 semi 120$.

Vậy số cách rút ra được thẻ đánh số chia hết cho 3 hoặc chia hết cho 8 là: $40 + 15 - 5 = 50$ cách.
]))

#item(22, source-id: "tu-luyen-22", writing-lines: 6, [
Chọn ngẫu nhiên một số tự nhiên thuộc đoạn $lr([ 10 semi 99 ])$. Tính xác suất để chọn được một số lẻ hoặc số chia hết cho $5$ (kết quả viết dưới dạng số thập phân).
], solution: solution-text(spacing: 6mm, [
#strong[Đáp án: 0,6]

Ta có: $n(Ω) = 190$

Gọi $A$ là biến cố: Chọn được một số lẻ hoặc số chia hết cho $5$.

Trên đoạn $lr([ 10 semi 199 ])$ có $frac(199 - 11, 2) + 1 = 95$ số lẻ, trong đó có cả số chia hết cho $5$;

Mặt khác, trên đoạn $lr([ 10 semi 199 ])$ có $frac(190 - 10, 10) + 1 = 19$ số chẵn chia hết cho $5$.

Suy ra $n(A) = 95 + 19 = 114$

Do đó: $P(A) = frac(n(A), n(Ω)) = frac(114, 190) = "0,6"$
]))

#item(23, source-id: "tu-luyen-23", writing-lines: 6, [
Thầy Bình đặt lên bàn $30$ tấm thẻ đánh số từ $1$ đến $30$. Bạn An chọn ngẫu nhiên $10$ tấm thẻ. Tính xác suất để trong $10$ tấm thẻ lấy ra có $5$ tấm thẻ mang số lẻ, $5$ tấm mang số chẵn trong đó chỉ có một tấm thẻ mang số chia hết cho $10$.

#choices(([$frac(99, 667)$.], [$frac(8, 11)$.], [$frac(3, 11)$.], [$frac(99, 167)$.]), columns: 4)
], solution: solution-text(spacing: 6mm, [
Số phần tử của không gian mẫu $n(Ω) = C_(30)^(10)$.

Gọi $A$ là biến cố thỏa mãn bài toán.

\- Lấy $5$ tấm thẻ mang số lẻ: có $C_(15)^(5)$ cách.

\- Lấy $1$ tấm thẻ mang số chia hết cho $10$: có $C_(3)^(1)$ cách.

\- Lấy $4$ tấm thẻ mang số chẵn không chia hết cho $10$: có $C_(12)^(4)$.

Vậy $P(A) = frac(C_(15)^(5) dot C_(3)^(1) dot C_(12)^(4), C_(30)^(10)) = frac(99, 667)$.
]))

#item(24, source-id: "tu-luyen-24", writing-lines: 10, [
Có 100 tấm thẻ được đánh số từ $801$ đến $900$ (mỗi tấm thẻ được đánh một số khác nhau). Lấy ngẫu nhiên 3 tấm thẻ trong hộp. Tính xác suất để lấy được 3 tấm thẻ có tổng các số ghi trên thẻ là số chia hết cho 3.

#choices(([$frac(817, 2450)$.], [$frac(248, 3675)$.], [$frac(2203, 7350)$.], [$frac(2179, 7350)$.]), columns: 4)
], solution: solution-text([
#strong[Chọn A]

Số cách lấy ra 3 tấm thẻ trong 100 tấm thẻ là $C_(100)^(3) = 161700$ $⇒ n(Ω) = 161700$.

Trong 100 tấm thẻ từ $801$ đến $900$, số các tấm thẻ chia hết cho 3, chia 3 dư 1, chia 3 dư 2 lần lượt là 34 tấm, 33 tấm, 33 tấm.

Gọi A là biến cố “Lấy được ba tấm thẻ có tổng các số ghi trên thẻ chia hết cho 3”.

#strong[Trường hợp 1:] Cả ba tấm thẻ lấy ra đều chia hết cho 3.

Số cách lấy là: $C_(34)^(3) = 5984$ (cách).

#strong[Trường hợp 2:] Cả ba tấm thẻ lấy ra đều chia 3 dư 1.

Số cách lấy là: $C_(33)^(3) = 5456$ (cách).

#strong[Trường hợp 3:] Cả ba tấm thẻ lấy ra đều chia 3 dư 2.

Số cách lấy là: $C_(33)^(3) = 5456$ (cách).

#strong[Trường hợp 4:] Ba tấm thẻ lấy ra có 1 tấm chia hết cho 3; 1 tấm chia 3 dư 1 và 1 tấm chia 3 dư 2.

Số cách lấy là: $34 dot 33 dot 33 = 37026$ (cách).

Vậy số các trường hợp thuận lợi của biến cố A là: $n(A) = 5984 + 5456 + 5456 + 37026 = 53922$ (cách).

Xác suất của biến cố A là: $P(A) = frac(n(A), n(Ω)) = frac(53922, 161700) = frac(817, 2450)$.
]))

#item(25, source-id: "tu-luyen-25", writing-lines: 10, [
Cho tập $X = lr(\{ 1 semi 2 semi 3 semi dots.h semi 8 \})$. Lập từ $X$ số tự nhiên có 8 chữ số đôi một khác nhau. Xác suất để lập được số chia hết cho 1111 là

#choices(([$frac(A_(8)^(2) A_(6)^(2) A_(4)^(2), 8!)$.], [$frac(4! 4!, 8!)$.], [$frac(C_(8)^(2) C_(6)^(2) C_(4)^(2), 8!)$.], [$frac(384, 8!)$.]), columns: 4)
], solution: solution-text([
#strong[Chọn D]

Không gian mẫu : $abs(Ω) = 8!$

Gọi số cần lập có dạng $A = overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7) a_(8)) comma a_(i) ∈ X comma a_(i) ≠ a_(j)$ với $i ≠ j$.

Nhận xét $X$ có 8 phần tử và tổng các phần tử là 36 nên $A$ chia hết cho 9, do $lr(( 9 comma 11 )) = 1$ nên $A$ chia hết cho 9999.

#align(center)[$ A &= overline(a_(1) a_(2) a_(3) a_(4)) dot 10^(4) + overline(a_(5) a_(6) a_(7) a_(8)) \
  &= overline(a_(1) a_(2) a_(3) a_(4)) dot lr(( 9999 + 1 )) + overline(a_(5) a_(6) a_(7) a_(8)) \
  &= overline(a_(1) a_(2) a_(3) a_(4)) dot 9999 + overline(a_(1) a_(2) a_(3) a_(4)) + overline(a_(5) a_(6) a_(7) a_(8)) $]

Do $A$ chia hết cho 9999 nên $overline(a_(1) a_(2) a_(3) a_(4)) + overline(a_(5) a_(6) a_(7) a_(8))$ chia hết cho 9999.

$a_(i) ∈ X$ nên $overline(a_(1) a_(2) a_(3) a_(4)) + overline(a_(5) a_(6) a_(7) a_(8)) < 2 dot 9999$, từ đó $overline(a_(1) a_(2) a_(3) a_(4)) + overline(a_(5) a_(6) a_(7) a_(8)) = 9999$

Với mỗi cách chọn $a_(i)$ sẽ có duy nhất cách chọn $a_(i + 4)$ sao cho $a_(i) + a_(i + 4) = 9$ với $i ∈ \{ 1 comma 2 comma 3 comma 4 \}$.

Chọn $a_(1)$ có 8 cách, chọn $a_(2)$ có 6 cách, chọn $a_(3)$ có 4 cách, chọn $a_(4)$ có 2 cách.

Vậy xác suất để lập được số chia hết cho 1111 là: $frac(8 dot 6 dot 4 dot 2, 8!) = frac(384, 8!)$.
]))

#item(26, source-id: "tu-luyen-26", writing-lines: 11, [
Gọi $S$ là tập hợp tất cả các số tự nhiên gồm $4$ chữ số đôi một khác nhau được chọn từ các chữ số $2 comma 3 comma 4 comma 5 comma 6 comma 7 comma 8 comma 9$. Xác định số phần tử của $S$. Lấy ngẫu nhiên một số tự nhiên từ $S$, tính xác suất để số được chọn là số chia hết cho $11$ và tổng $4$ chữ số của nó cũng chia hết cho $11$.

#choices(([$frac(6, 35)$.], [$frac(1, 70)$.], [$frac(1, 140)$.], [$frac(1, 35)$.]), columns: 4)
], solution: solution-text(spacing: 6.6mm, [
Số phần tử của $S$ là: $A_(8)^(4)$.

Ký hiệu số có bốn chữ số thỏa mãn yêu cầu là:

#align(center)[$overline(a b c d) = 100 overline(a b) + overline(c d) = 11 lr(( 9 overline(a b) + a + c )) + lr(( b + d - a - c ))$.]

Theo giả thiết ta có: $cases(display(lr(( b + d - a - c )) thin ⋮ thin 11), display(lr(( a + b + c + d )) thin ⋮ thin 11)) ⇒ cases(display(lr(( b + d )) thin ⋮ thin 11), display(lr(( a + c )) thin ⋮ thin 11))$.

Và do $3 ≤ b + d ≤ 17 comma 3 ≤ a + c ≤ 17$ nên $b + d = a + c = 11$.

Các cặp số có tổng là $11$: $lr(( 2 comma 9 )) comma lr(( 3 comma 8 )) comma lr(( 4 comma 7 )) comma lr(( 5 comma 6 ))$.

Số lượng các số thỏa mãn yêu cầu là $A_(4)^(2) dot 2! dot 2!$.

Do đó xác suất bằng $frac(A_(4)^(2) dot 2! dot 2!, A_(8)^(4)) = frac(1, 35)$.
]))

#item(27, source-id: "tu-luyen-27", writing-lines: 9, [
Gọi $S$ là tập hợp tất cả các số có $5$ chữ số khác nhau được lập từ các chữ số $0 comma 1 comma 2 comma 3 comma 4 comma 5 comma 6 comma 7$. Chọn ngẫu nhiên một số từ $S$. Tính xác suất để số chọn được chia hết cho $5$, luôn có mặt các chữ số $2 comma 3 comma 4$ và chúng đứng cạnh nhau.

#choices(([$frac(1, 140)$.], [$frac(1, 392)$.], [$frac(4, 245)$.], [$frac(3, 196)$.]), columns: 4)
], solution: solution-text([
Ta có: $abs(S) = 7 dot A_(7)^(4) = 5880$ $⇒ abs(Ω) = 5880$.

Ta tính số các số chia hết cho $5$, luôn có mặt các chữ số $2 comma 3 comma 4$ và chúng đứng cạnh nhau.

Xếp các chữ số $2 comma 3 comma 4$ thành một nhóm, coi là một chữ số, có: $3! = 6$ cách.

Do đó: ta cần tính số các số có $3$ chữ số đôi một khác nhau từ các chữ số $0 comma 1 comma lr(( 234 )) comma 5 comma 6 comma 7$ sao cho số đó chia hết cho $5$, và luôn có mặt nhóm $lr(( 234 ))$.

Vì số đó chia hết cho $5$ nên chữ số hàng đơn vị bằng $0$ hoặc $5$, có $2$ cách chọn.

Chọn vị trí cho nhóm $lr(( 234 ))$, có $2$ cách chọn.

Viết chữ số còn lại, có $4$ cách chọn.

Suy ra: số các số cần tìm là: $2 dot 2 dot 4 = 16$ số.

Trong các số đó, có một số không thỏa mãn là $0 lr(( 234 )) 5$.

Do đó: các số các số có $3$ chữ số đôi một khác nhau từ các chữ số $0 comma 1 comma lr(( 234 )) comma 5 comma 6 comma 7$ thỏa mãn yêu cầu là: $16 - 1 = 15$.

Vậy số các số có $5$ chữ số thỏa mãn yêu cầu đề bài là: $6 dot 15 = 90$ số $⇒ P = frac(90, 5880) = frac(3, 196)$.
]))

#item(28, source-id: "tu-luyen-28", writing-lines: 5, [
Chọn ngẫu nhiên một số từ tập các số tự nhiên có 5 chữ số đôi một khác nhau. Tính xác suất để số được chọn có 3 chữ số chẵn và 2 chữ số lẻ còn lại đứng kề nhau?

#choices(([$frac(2, 75)$], [$frac(8, 147)$], [$frac(85, 567)$], [$frac(58, 567)$]), columns: 4)
], solution: solution-text([
\* Ta có: $n(Ω) = 9 dot A_(9)^(4)$

\* “Số được chọn có 3 chữ số chẵn và 2 chữ số lẻ còn lại đứng kề nhau”

$⇒$ Có: $C_(5)^(3) dot lr(( C_(5)^(2) dot 2! )) dot 4! - C_(4)^(2) dot lr(( C_(5)^(2) dot 2! )) dot 3! = 4080$

Vậy xác suất $P = frac(4080, 9 dot A_(9)^(4)) = frac(85, 567)$.

#strong[Chọn C.]
]))

#item(29, source-id: "tu-luyen-29", writing-lines: 7, [
Gọi $S$ là tập hợp các số tự nhiên có 4 chữ số đôi một khác nhau và các chữ số thuộc tập hợp $lr(\{ 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 semi 8 semi 9 \})$. Chọn ngẫu nhiên một số thuộc $S$, xác suất để số đó không có hai chữ số liên tiếp nào cùng lẻ bằng?
], solution: solution-text(spacing: 2.65mm, [
\* $overline(a b c d) ⇒$ có $9 dot 8 dot 7 dot 6 = 3024$ số

$⇒ n(Ω) = C_(3024)^(1) = 3024$

\* #strong[TH1:] 4 chữ số $a semi b semi c semi d$ đều là số chẵn

$⇒$ có $4!$ số

#strong[TH2:] 4 chữ số $a semi b semi c semi d$ có đúng một chữ số lẻ

#align(center)[$vec(L C C C = 5 dot A_(4)^(3), C L C C = 5 dot A_(4)^(3), C C L C = 5 dot A_(4)^(3), C C C L = 5 dot A_(4)^(3), delim: #none)$]

$⇒$ TH2 có $4 dot 5 dot A_(4)^(3)$ số

#strong[TH3:] 4 chữ số $a semi b semi c semi d$ có 2 chữ số lẻ không liên tiếp

#align(center)[$vec(L C L C = A_(5)^(2) dot A_(4)^(2), L C C L = A_(5)^(2) dot A_(4)^(2), C L C L = A_(5)^(2) dot A_(4)^(2), delim: #none)$]

$⇒$ TH3 có $3 dot A_(5)^(2) dot A_(4)^(2)$ số

Vậy xác suất $P = frac(4! + 4 dot 5 dot A_(4)^(3) + 3 dot A_(5)^(2) dot A_(4)^(2), 3024) = frac(17, 42)$.
]))

#item(30, source-id: "tu-luyen-30", writing-lines: 5, [
Cho tập $X = lr(\{ 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 semi 8 semi 9 \})$. Gọi S là tập hợp các số tự nhiên gồm 5 chữ số đôi một khác nhau được lập từ X. Chọn ngẫu nhiên một phần tử của S. Tính xác suất để phần tử được chọn có đúng 3 chữ số lẻ?

#choices(([$frac(2, 75)$], [$frac(10, 21)$], [$frac(3, 22)$], [$frac(15, 98)$]), columns: 4)
], solution: solution-text(spacing: 2.65mm, [
\* Ta có: $n(Ω) = A_(9)^(5)$

\* “Số lấy được có 3 chữ số lẻ + 2 chữ số chẵn”

$⇒$ Có $C_(5)^(3) dot C_(4)^(2) dot 5!$

Vậy xác suất $P = frac(C_(5)^(3) dot C_(4)^(2) dot 5!, A_(9)^(5)) = frac(10, 21)$.

#strong[Chọn B.]
]))

#let item = item.with(writing-line-gap: 6.5mm, writing-heading-gap: 1.5mm)

#item(31, source-id: "tu-luyen-31", figure-side: triangle(middle: true), figure-columns: (1fr, 54mm),
  writing-lines: 7, [
#set par(justify: false)
Cho hình vẽ dưới đây gồm 4 tam giác: ba tam giác ở ba góc và một tam giác ở giữa. Người ta chọn 3 số phân biệt từ tập hợp $S = \{ 1; 2; dots.h; 20 \}$ để xếp vào 3 tam giác ở 3 góc, sau đó ghi tổng bình phương của 3 số đó vào tam giác ở giữa. Hỏi có bao nhiêu cách xếp sao cho số ghi ở tam giác giữa là một số chia hết cho~3?
], solution: solution-text(spacing: 3.4mm, [
#align(center, block(width: 99mm, breakable: false, triangle(solution: true)))

#block(sticky: true, below: 2mm)[*• Phân tập đồng dư:*]

Từ tập hợp S = $\{ 1; 2; …; 20 \}$, ta chia các số thành 3 nhóm theo số dư khi chia cho 3:

− $N_1$: Tập hợp các số chia hết cho 3: $frac(18 - 3, 3) + 1 = 6$ số

− $N_2$: Tập hợp các số chia 3 dư 1: $frac(19 - 1, 3) + 1 = 7$ số

− $N_3$: Tập hợp các số chia 3 dư 2: $frac(20 - 2, 3) + 1 = 7$ số

#block(sticky: true, below: 2mm)[*• Xét số dư khi bình phương:*]

− Các số thuộc $N_1$ khi bình phương: có 6 số chia hết cho 3

− Các số thuộc $N_2$ và $N_3$ khi bình phương: có 7 + 7 = 14 số chia 3 dư 1

#block(sticky: true, below: 2mm)[*• Tính số cách xếp:*]

Để $(a^2 + b^2 + c^2) thin ⋮ thin 3$ thì cả 3 số được chọn phải cùng thuộc nhóm bình phương chia hết cho 3 hoặc cùng thuộc nhóm bình phương chia 3 dư 1. Sau khi chọn 3 số, ta hoán vị vào 3 tam giác góc có 3! cách xếp.

$⇒ n(X) = (C_6^3 + C_14^3) dot 3! = (20 + 364) dot 6 = 2304$

Vậy có tất cả 2304 cách xếp thỏa mãn yêu cầu bài toán.
]))

#item(32, source-id: "tu-luyen-32", figure-side: staircase(5), figure-columns: (1fr, 85mm),
  writing-lines: 7, [
#set par(justify: false)
Điền tất cả 15 số thuộc tập $\{ 1; 2; 3; 4; 5; 6; 7; 8; 9; 11; 12; 13; 16; 17; 21 \}$ vào 15 ô của hình dưới sao cho hiệu hai số ở hai ô bất kì khác nhau trên cùng một hàng và hiệu hai số ở hai ô bất kì khác nhau trên cùng một cột đều không chia hết cho 5. Gọi $H$ là số cách điền khác nhau. Tính $frac(H, 24)$.
], solution: solution-text(spacing: 2.6mm, [
#align(center, block(width: 79mm, breakable: false, staircase(5, filled: true)))

#block(sticky: true, below: 2mm)[*• Phân tập đồng dư:*]

− $A_1$: Chia hết cho 5 có 1 số ({5})

− $A_2$: Chia 5 dư 1 có 5 số ({1; 6; 11; 16; 21})

− $A_3$: Chia 5 dư 2 có 4 số ({2; 7; 12; 17})

− $A_4$: Chia 5 dư 3 có 3 số ({3; 8; 13})

− $A_5$: Chia 5 dư 4 có 2 số ({4; 9})

#block(sticky: true, below: 2mm)[*• Xếp các nhóm số vào hình vẽ:*]

Xếp $A_1$; $A_2$; $A_3$; $A_4$; $A_5$ theo đúng vị trí trên hình vẽ (mỗi hàng và mỗi cột không có hai số nào cùng nhóm đồng dư):

⇒ Số cách xếp là: $H = 5! dot 4! dot 3! dot 2! dot 1! = 34560$ (cách).

$⇒ frac(H, 24) = frac(34560, 24) = 1440$
]))

]
