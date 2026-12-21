#import "/templates/components.typ": choices
#import "/templates/lesson.typ": lesson-section

#let solution-text(body, spacing: 3.1mm) = {
  set par(spacing: spacing, justify: false)
  body
}

#let section = lesson-section.with(above: 3mm, below: 2mm)

#let material(item, variant) = [

#let opening = if variant == "de" { item.with(question-gap: 7.7mm) } else { item }

#opening(1, source-id: "bai-1", writing-lines: 5, [
Từ các chữ số $1$, $2$, $3$, $4$, $5$, $6$, $7$, $8$, $9$ có thể lập được bao nhiêu số tự nhiên có hai chữ số mà chữ số hàng đơn vị lớn hơn chữ số hàng chục?

#choices(([$48$.], [$72$.], [$54$.], [$36$.]), columns: 4)
], solution: solution-text([
Cứ hai số được chọn từ trong chín chữ số đã cho chỉ lập được duy nhất một số theo yêu cầu, nghĩa là ta được một tổ hợp chập $2$ của $9$ phần tử.

Vậy số các số cần lập là $C_(9)^(2) = 36$.
]))

#opening(2, source-id: "bai-2", writing-lines: 5, [
Có bao nhiêu số tự nhiên có ba chữ số dạng $overline(a b c)$ với $a$, $b$, $c ∈ lr(\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 \})$ sao cho $a < b < c$.

#choices(([$120$.], [$30$.], [$40$.], [$20$.]), columns: 4)
], solution: solution-text([
Vì số tự nhiên có ba chữ số dạng $overline(a b c)$ với $a$, $b$, $c ∈ lr(\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 \})$ sao cho $a < b < c$ nên $a$, $b$, $c ∈ lr(\{ 1 semi 2 semi 3 semi 4 semi 5 semi 6 \})$. Suy ra số các số có dạng $overline(a b c)$ là $C_(6)^(3) = 20$.
]))

#opening(3, source-id: "bai-3", writing-lines: 5, [
Gọi S là tập hợp tất cả các số tự nhiên có 3 chữ số được lập từ tập $X = lr(\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 \})$. Rút ngẫu nhiên một số thuộc tập S. Tính xác suất để rút được số mà trong số đó, chữ số đứng sau luôn lớn hơn hoặc bằng chữ số đứng trước.

#choices(([$frac(2, 7)$], [$frac(11, 64)$], [$frac(3, 16)$], [$frac(3, 32)$]), columns: 4)
], solution: solution-text([
#strong[Chọn C]

Từ 8 số đã cho có thể lập được: số có 3 chữ số.

Số cần chọn có dạng $overline(a b c)$ trong đó $a ≤ b ≤ c$.

#strong[TH1:] $a < b < c$. Chọn ra 3 số thuộc tập $lr(\{ 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 \})$ ta được 1 số thỏa mãn.

Do đó có $C_(7)^(3) = 35$ số.

#strong[TH2:] $a = b < c$ có $C_(7)^(2)$ số thỏa mãn.

#strong[TH3:] $a < b = c$ có $C_(7)^(2)$ số thỏa mãn.

#strong[TH4:] $a = b = c$ có $C_(7)^(1)$ số thỏa mãn.

Vậy có: $C_(7)^(3) + 2 C_(7)^(2) + C_(7)^(1) = 84$ số thỏa mãn chữ số đứng sau luôn lớn hơn bằng chữ số đứng trước.

Vậy xác suất cần tìm là: $P = frac(84, 448) = frac(3, 16)$.
]))

#opening(4, source-id: "bai-4", writing-lines: 7, [
Cho tập hợp $A = lr(\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 \})$. Có thể lập được bao nhiêu số tự nhiên có 3 chữ số khác nhau và lớn hơn 350?

#choices(([$32$.], [$40$.], [$43$.], [$56$.]), columns: 4)
], solution: solution-text(spacing: 4.45mm, [
#strong[Chọn C]

Gọi số có ba chữ số khác nhau thỏa mãn yêu cầu bài toán là $overline(a b c)$.

Vì $overline(a b c) > 350$ nên ta xét 2 trường hợp sau:

#strong[TH 1:] Chọn $a ∈ lr(\{ 4 semi 5 \}) ⇒ a$ có 2 cách chọn.

Chọn $b$ và $c$ trong số 5 chữ số còn lại có $A_(5)^(2)$ cách.

Suy ra TH 1 có $2 dot A_(5)^(2) = 40$ số được lập.

#strong[TH 2:] Chọn $a = 3 comma b = 5 ⇒ c ∈ lr(\{ 1 semi 2 semi 4 \})$ nên có 3 số được lập.

Vậy số các số thỏa mãn yêu cầu bài toán là $40 + 3 = 43$ số.
]))

#opening(5, source-id: "bai-5", writing-lines: 5, [
#set par(justify: false)
Từ các chữ số $1 comma 2 comma 3 comma 4 comma 5$ có thể lập được bao nhiêu số có ba chữ số khác nhau nằm trong~khoảng~$lr(( 300 semi 500 ))$

#choices(([$24$.], [$25$.], [$23$.], [$22$.]), columns: 4)
], solution: solution-text(spacing: 4.45mm, [
Gọi số cần tìm là $overline(a b c)$ với $a comma b comma c ∈ lr(\{ 1 semi 2 semi 3 semi 4 semi 5 \})$.

Để $overline(a b c) ∈ lr(( 300 semi 500 ))$ thì $a = 3$ hoặc $a = 4$.

Với $a = 3$, số cách chọn $b comma c$ là $A_(4)^(2) = 12$.

Với $a = 4$, số cách chọn $b comma c$ là $A_(4)^(2) = 12$.

Vây số các số lập được là $24$. Chọn đáp án A.
]))

#opening(6, source-id: "bai-6", writing-lines: 8, [
Gọi $S$ là tập hợp các số tự nhiên gồm bốn chữ số phân biệt được chọn từ các chữ số $0 comma 1 comma 2 comma 3 comma 4 comma 5 comma 6 comma 7$. Chọn ngẫu nhiên một số từ $S$. Xác suất để chọn được số không vượt quá $2020$ là

#choices(([$frac(43, 294)$.], [$frac(239, 294)$.], [$frac(6, 7)$.], [$frac(36, 49)$.]), columns: 4)
], solution: solution-text([
Số phần tử của tập hợp $S$ là $n(S) = 7 dot A_(7)^(3) = 1470$.

Số phần tử của không gian mẫu là $n(Ω) = C_(1470)^(1) = 1470$.

Gọi biến cố $A$: “số được chọn không vượt quá $2020$”.

Suy ra biến cố đối $overline(A)$: “số được chọn lớn hơn $2020$”.

Giả sử $n = overline(a b c d) ∈ overline(A)$ và $n > 2020$.

#strong[TH1:] $a = 2 semi b = 0$ thì $c ∈ \{ 3 semi 4 semi 5 semi 6 semi 7 \}$ nên $c$ có 5 cách chọn và $d$ có 5 cách chọn. Suy ra có $1 dot 1 dot 5 dot 5 = 25$ số.

#strong[TH2:] $a = 2 semi b ∈ \{ 1 semi 3 semi 4 semi 5 semi 6 semi 7 \}$ thì $overline(c d)$ có $A_(6)^(2)$ cách chọn và sắp xếp. Suy ra có $1 dot 6 dot A_(6)^(2) = 180$ số.

#strong[TH3:] $a ∈ \{ 3 semi 4 semi 5 semi 6 semi 7 \}$ thì $overline(b c d)$ có $A_(7)^(3)$ cách chọn và sắp xếp. Suy ra có $5 dot A_(7)^(3) = 1050$ số.

Số phần tử của biến cố $overline(A)$ là $n lr(( overline(A) )) = 25 + 180 + 1050 = 1255$.

Suy ra $P lr(( overline(A) )) = frac(1255, 1470) = frac(251, 294)$.

Vậy $P(A) = 1 - P lr(( overline(A) )) = 1 - frac(251, 294) = frac(43, 294)$.
]))

#item(7, source-id: "bai-7", writing-lines: 16, [
Từ các chữ số $0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 semi 8 semi 9$. Xét tính đúng sai của các khẳng định sau:

#strong[a)] Có thể lập được $4536$ số có bốn chữ số khác nhau.

#strong[b)] Có thể lập được $13440$ số lẻ có năm chữ số khác nhau.

#strong[c)] Có thể lập được $2240$ số chẵn có bốn chữ số khác nhau.

#strong[d)] Có thể lập được $36960$ số lẻ gồm sáu chữ số khác nhau và nhỏ hơn $600000$.
], solution: solution-text([
#strong[a) Đúng:] Gọi số cần tìm có dạng $overline(a b c d)$, trong đó $a comma b comma c comma d$ khác nhau.

$a ≠ 0 ⇒ a$ có $9$ cách chọn.

Chọn $overline(b c d)$ có $A_(9)^(3)$ cách. Theo quy tắc nhân, ta có $4536$ số.

#strong[b) Đúng:] Gọi số cần tìm có dạng $overline(a b c d e)$, trong đó $a comma b comma c comma d comma e$ khác nhau.

Vì số cần tìm là số lẻ nên $e ∈ lr(\{ 1 semi 3 semi 5 semi 7 semi 9 \})$. Do đó, $e$ có $5$ cách chọn.

$cases(display(a ≠ 0), display(a ≠ e)) ⇒ a$ có $8$ cách chọn.

Chọn $overline(b c d)$ có $A_(8)^(3)$ cách. Theo quy tắc nhân, ta có $13440$ số.

#strong[c) Sai:] Gọi số cần tìm có dạng $overline(a b c d)$, trong đó $a comma b comma c comma d$ khác nhau.

Vì số cần tìm là số chẵn nên $d ∈ lr(\{ 0 semi 2 semi 4 semi 6 semi 8 \})$.

#strong[TH1:] $d = 0$ #h(3mm)$d$ có $1$ cách chọn.

$cases(display(a ≠ 0), display(a ≠ d lr(( d = 0 )))) ⇒ a$ có $9$ cách chọn.

Chọn $overline(b c)$ có $A_(8)^(2)$ cách. Theo quy tắc nhân, ta có $504$ số.

#strong[TH2:] $d ∈ lr(\{ 2 semi 4 semi 6 semi 8 \})$ #h(3mm)$d$ có $4$ cách chọn.

$cases(display(a ≠ 0), display(a ≠ d semi lr(( d ∈ lr(\{ 2 semi 4 semi 6 semi 8 \}) )))) ⇒ a$ có $8$ cách chọn.

Chọn $overline(b c)$ có $A_(8)^(2)$ cách. Theo quy tắc nhân, ta có $1792$ số. Theo quy tắc cộng, ta có $2296$ số.

#strong[d) Đúng:] Gọi số cần tìm có dạng $overline(a b c d e f)$, trong đó $a comma b comma c comma d comma e comma f$ khác nhau.

Vì số cần tìm là số lẻ và nhỏ hơn $600000$ nên $cases(display(a ∈ lr(\{ 1 semi 2 semi 3 semi 4 semi 5 \})), display(f ∈ lr(\{ 1 semi 3 semi 5 semi 7 semi 9 \})))$.

#strong[TH1:] $a ∈ lr(\{ 1 semi 3 semi 5 \})$ #h(3mm)$a$ có $3$ cách chọn.

$cases(display(f ∈ lr(\{ 1 semi 3 semi 5 semi 7 semi 9 \})), display(f ≠ a)) ⇒ f$ có $4$ cách chọn.

Chọn $overline(b c d e)$ có $A_(8)^(4)$ cách. Theo quy tắc nhân, ta có $20160$ số.

#strong[TH2:] $a ∈ lr(\{ 2 semi 4 \})$ #h(3mm)$a$ có $2$ cách chọn.

$cases(display(f ∈ lr(\{ 1 semi 3 semi 5 semi 7 semi 9 \})), display(f ≠ a)) ⇒ f$ có $5$ cách chọn.

Chọn $overline(b c d e)$ có $A_(8)^(4)$ cách. Theo quy tắc nhân, ta có $16800$ số. Theo quy tắc cộng, ta có $36960$ số.
]))

#item(8, source-id: "bai-8", writing-lines: 9, [
Từ các chữ số $1$, $2$, $3$, $4$, $5$, $6$ có thể lập được bao nhiêu số tự nhiên lẻ có $6$ chữ số khác nhau và trong mỗi số đó tổng của ba chữ số đầu lớn hơn tổng của ba chữ số cuối một đơn vị

#choices(([$32$.], [$72$.], [$36$.], [$24$.]), columns: 4)
], solution: solution-text([
Gọi $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6))$ là số cần tìm

Ta có $a_(6) ∈ lr(\{ 1 semi 3 semi 5 \})$ và $lr(( a_(1) + a_(2) + a_(3) )) - lr(( a_(4) + a_(5) + a_(6) )) = 1$

#block(width: 100%, breakable: false)[
◆ Với $a_(6) = 1$ thì $lr(( a_(1) + a_(2) + a_(3) )) - lr(( a_(4) + a_(5) )) = 2$
#align(center)[$⇒ cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 2 comma 3 comma 6 \})), display(a_(4) comma a_(5) ∈ lr(\{ 4 comma 5 \})))$ hoặc $cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 2 comma 4 comma 5 \})), display(a_(4) comma a_(5) ∈ lr(\{ 3 comma 6 \})))$]
]

#block(width: 100%, breakable: false)[
◆ Với $a_(6) = 3$ thì $lr(( a_(1) + a_(2) + a_(3) )) - lr(( a_(4) + a_(5) )) = 4$
#align(center)[$⇒ cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 2 semi 4 semi 5 \})), display(a_(4) comma a_(5) ∈ lr(\{ 1 comma 6 \})))$ hoặc $cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 1 comma 4 comma 6 \})), display(a_(4) comma a_(5) ∈ lr(\{ 2 comma 5 \})))$]
]

#block(width: 100%, breakable: false)[
◆ Với $a_(6) = 5$ thì $lr(( a_(1) + a_(2) + a_(3) )) - lr(( a_(4) + a_(5) )) = 6$
#align(center)[$⇒ cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 2 comma 3 comma 6 \})), display(a_(4) comma a_(5) ∈ lr(\{ 1 comma 4 \})))$ hoặc $cases(display(a_(1) comma a_(2) comma a_(3) ∈ lr(\{ 1 comma 4 comma 6 \})), display(a_(4) comma a_(5) ∈ lr(\{ 2 comma 3 \})))$]
]

Mỗi trường hợp có $3! dot 2! = 12$ số thỏa mãn yêu cầu

Vậy có tất cả $6 dot 12 = 72$ số cần tìm.
]))

#item(9, source-id: "bai-9", writing-lines: 10, [
#set par(justify: false)
Gọi $S$ là tập hợp các số tự nhiên gồm 6 chũ số đôi một khác nhau được lập từ tập $A = \{ 0 comma 1 comma 2 comma 3 comma 4 comma 5 comma 6 \}$. Lấy ngẫu nhiên một số từ $S$. Tính xác suất sao cho lấy được số có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6))$ thỏa mãn điều kiện $a_(1) + a_(2) = a_(3) + a_(4) = a_(5) + a_(6)$ (kết quả để dưới dạng số thập phân và làm tròn đến hàng phần trăm).
], solution: solution-text(spacing: 2.3mm, [
#strong[Đáp án: 0,03.]

Chọn $a_(1)$ có 6 cách (từ 1 đến 6). Chọn 5 chữ số còn lại từ 6 chữ số còn lại trong $A$ (bao gồm 0) và sắp xếp chúng vào 5 vị trí còn lại có $A_(6)^(5) = 720$ cách. Vậy số phần tử của không gian mẫu là $n( Ω ) = 6 × 720 = 4320$.

Gọi E là biến cố: “lấy được số có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6))$ thỏa điều kiện $a_(1) + a_(2) = a_(3) + a_(4) = a_(5) + a_(6)$”

Gọi $k = a_(1) + a_(2) = a_(3) + a_(4) = a_(5) + a_(6)$.

Tổng 6 chữ số là $a_(1) + a_(2) + a_(3) + a_(4) + a_(5) + a_(6) = 3 k$.

Các chữ số $a_(1) comma dots.h comma a_(6)$ là 6 chữ số phân biệt được chọn từ $A = \{ 0 comma 1 comma 2 comma 3 comma 4 comma 5 comma 6 \}$.

Tổng nhỏ nhất của 6 chữ số phân biệt từ A là $0 + 1 + 2 + 3 + 4 + 5 = 15$.

Tổng lớn nhất của 6 chữ số phân biệt từ A là $1 + 2 + 3 + 4 + 5 + 6 = 21$.

Do đó, $15 ≤ 3 k ≤ 21 ⇒ 5 ≤ k ≤ 7$. Vậy $k$ có thể nhận các giá trị 5; 6 và 7.

#block(sticky: true)[• #strong[Trường hợp 1:] $k = 5$]

Các cặp số phân biệt trong $A$ có tổng bằng 5 là: $\{ 0 semi 5 \} comma \{ 1 semi 4 \} comma \{ 2 semi 3 \}$.

Tập 6 chữ số được sử dụng là $\{ 0 semi 1 semi 2 semi 3 semi 4 semi 5 \}$.

Ta cẩn sắp xếp 3 cặp này vào các vị trí $lr(( a_(1) semi a_(2) )) comma lr(( a_(3) semi a_(4) )) comma lr(( a_(5) semi a_(6) ))$. Có $3!$ cách sắp xếp các cặp.

Trong mỗi cặp $\{ x semi y \}$, có 2 cách sắp xếp $( x semi y )$ hoặc $( y semi x )$. Vậy có $2^(3)$ cách sắp xếp trong các cặp. Tổng số cách sắp xếp ban đẩu là $3! × 2^(3) = 6 × 8 = 48$.

Tuy nhiên, $a_(1)$ phải khác 0. Ta cẩn loại bỏ các trường hợp $a_(1) = 0$.

Nếu $a_(1) = 0$, thì $a_(2) = 5$. Bộ $( 0 semi 5 )$ phải ở vị tri đầu tiên.

Còn lại 2 cặp $\{ 1 semi 4 \}$ và $\{ 2 semi 3 \}$ cho các vị tri $lr(( a_(3) semi a_(4) ))$ và $lr(( a_(5) semi a_(6) ))$. Có $2!$ cách sắp xếp 2 cặp này.

Trong mỗi cặp còn lại, có $2^(2)$ cách sắp xếp thứ tự.

Số trường hợp $a_(1) = 0$ là $1 × 2! × 2^(2) = 1 × 2 × 4 = 8$.

Số cách thỏa mãn trong trường hợp $k = 5$ là $48 - 8 = 40$.

#block(sticky: true)[• #strong[Trường hợp 2:] $k = 6$]

Các cặp số phân biệt trong A có tống bằng 6 là: $\{ 0 semi 6 \} comma \{ 1 semi 5 \} comma \{ 2 semi 4 \}$.

Tập 6 chữ số được sử dụng là $\{ 0 semi 1 semi 2 semi 4 semi 5 semi 6 \}$.

Tương tự trường hợp $k = 5$:

Tổng số cách sấp xếp ban đẩu là $3! × 2^(3) = 6 × 8 = 48$.

Loại bỏ các trường hợp $a_(1) = 0$. Nếu $a_(1) = 0$, thì $a_(2) = 6$. Bộ $( 0 semi 6 )$ phải ở vị trí đầu tiên.

Còn lại 2 cặp $\{ 1 semi 5 \}$ và $\{ 2 semi 4 \}$ cho các vị trí $lr(( a_(3) semi a_(4) ))$ và $lr(( a_(5) semi a_(6) ))$. Có $2!$ cách sắp xếp 2 cặp này.

Trong mỗi cặp còn lại, có $2^(2)$ cách sẳp xếp thứ tự.

Só trường hợp $a_(1) = 0$ là $1 × 2! × 2^(2) = 1 × 2 × 4 = 8$.

Sớ cách thỏa mān trong trường hợp $k = 6$ là $48 - 8 = 40$.

#block(sticky: true)[• #strong[Trường hợp 3:] $k = 7$]

Các cặp số phân biệt trong A có tống bằng 7 là: $\{ 1 semi 6 \} comma \{ 2 semi 5 \} comma \{ 3 semi 4 \}$.

Tập 6 chữ số được sử dụng là $\{ 1 semi 2 semi 3 semi 4 semi 5 semi 6 \}$.

Trong trường hợp này, không có chữ số 0 nên $a_(1)$ luôn khác 0.

Số cách sắp xếp 3 cặp vào các vị tri là $3!$.

Số cách sắp xếp thứ tự trong mối cặp là $2^(3)$.

Số cách thỏa mān trong trường hợp $k = 7$ là $3! × 2^(3) = 6 × 8 = 48$.

Do đó số kết quả thuận lợi cho biến cố $E$ là: $n( E ) = 40 + 40 + 48 = 128$.

Xác suất là $P( E ) = frac(n( E ), n( Ω )) = frac(128, 4320) = frac(4, 135) ≈ "0,029629"$.
]))

#section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item(1, source-id: "tu-luyen-1", writing-lines: 5, [
Từ các chữ số $0 semi 1 semi 2 semi 3 semi 4 semi 5 semi 6 semi 7 semi 8$ có thể lập được bao nhiêu số tự nhiên gồm có 5 chữ số dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5))$ mà $a_(1) < a_(2) < a_(3) < a_(4) < a_(5)$.

#choices(([$52$.], [$26$], [$282$], [$56$]), columns: 4)
], solution: solution-text([
Vì $a_(1) < a_(2) < a_(3) < a_(4) < a_(5)$ nên $a_(1) semi a_(2) semi a_(3) semi a_(4) semi a_(5) ∈ lr(\{ 1 semi 2 semi dots.h semi 8 \})$.

Mỗi cách chọn $5$ số thuộc tập trên cho ta duy nhất số thỏa yêu cầu bài toán. Vậy có $C_(8)^(5) = 56$ số thỏa mãn yêu cầu bài toán.
]))

#item(2, source-id: "tu-luyen-2", writing-lines: 5, [
Từ các chữ số $0$; $1$; $2$; $3$; $4$; $5$; $6$; $7$; $8$; $9$, hỏi lập được bao nhiêu số tự nhiên mỗi số có $4$ chữ số khác nhau mà chữ số đứng sau lớn hơn chữ số đằng trước?

#choices(([$4536$.], [$2513$.], [$126$.], [$3913$.]), columns: 4)
], solution: solution-text([
Vì chữ số cần lập mà chữ số đứng sau lớn hơn chữ số đằng trước nên không có chữ số $0$.

Chọn $4$ chữ số khác nhau từ các chữ số $1$; $2$; $3$; $4$; $5$; $6$; $7$; $8$; $9$ có $C_(9)^(4) = 126$ cách chọn.

Ứng với mỗi cách chọn đó chỉ có duy nhất $1$ cách xếp mà chữ số đứng sau lớn hơn chữ số đằng trước. Do đó có $126$ số thỏa mãn đề bài.
]))

#item(3, source-id: "tu-luyen-3", writing-lines: 5, [
Từ các chữ số $1 comma 2 comma 3 comma 4 comma 5 comma 6$ có thể lập được bao nhiêu chữ số tự nhiên bé hơn $100$?

#choices(([$36$.], [$62$.], [$54$.], [$42$.]), columns: 4)
], solution: solution-text([
Các số bé hơn $100$ chính là các số có một chữ số và hai chữ số được hình thành từ tập $A = lr(\{ 1 comma 2 comma 3 comma 4 comma 5 comma 6 \})$. Từ tập $A$ có thể lập được $6$ số có một chữ số.

Gọi số có hai chữ số có dạng $overline(a b)$ với $lr(( a comma b )) ∈ A$.

Trong đó:

• $a$ được chọn từ tập $A$ (có $6$ phần tử) nên có $6$ cách chọn.

• $b$ được chọn từ tập $A$ (có $6$ phần tử) nên có $6$ cách chọn.

Như vậy, ta có $6 × 6 = 36$ số có hai chữ số.

Vậy, từ $A$ có thể lập được $36 + 6 = 42$ số tự nhiên bé hơn $100$.
]))

#item(4, source-id: "tu-luyen-4", writing-lines: 12, [
Cho các số tự nhiên $0 comma 2 comma 3 comma 5 comma 6 comma 9$.

#strong[a)] Hỏi lập được bao nhiêu số chẵn có 3 chữ số khác nhau?

#strong[b)] Hỏi lập được bao nhiêu số tự nhiên có 3 chữ số chia hết cho 3?

#strong[c)] Hỏi lập được bao nhiêu số tự nhiên lớn hơn 601?
], solution: solution-text([
Ta phân các số trên thành 2 nhóm:

Nhóm 1 gồm các số $\{ 2 semi 5 \}$. #h(10mm)Nhóm 2 gồm các số $\{ 0 semi 3 semi 6 semi 9 \}$.

#strong[b)] Gọi số cần lập là $overline(a b c)$ thỏa mãn $overline(a b c) thin ⋮ thin 3 ⇔ ( a + b + c ) thin ⋮ thin 3 ⇒ a semi b semi c$ sẽ không~đồng~thời~thuộc~cả~hai

Số các số tự nhiên có 3 chữ số chia hết cho 3 được thành lập từ nhóm 1 là:

Cả 3 chữ số giống nhau: 222, 555

Có 1 chữ số 2 và 2 chữ số 5: 255, 552, 525 (có 3 cách chọn vị trí để chữ số 5 có 1 cách chọn để vị trí 2 chữ số 2, suy ra có 3 số).

Có 1 chữ số 5 và 2 chữ số 2: 522, 225, 252

Vậy từ nhóm 1 ta thành lập được $2 + 3 + 3 = 8$ số chia hết cho 3.

Số các số chia hết cho 3 lập được từ nhóm thứ 2 là:

#h(4mm)\+ Có 3 cách chọn chữ số $a$.

#h(4mm)\+ Có 4 cách chọn chữ số $b$.

#h(4mm)\+ Có 4 cách chọn chữ số $c$.

Vậy có tất cả $3 dot 4 dot 4 = 48$ số có 3 chữ số được thành lập từ nhóm 2 chia hết cho 3.

Vậy số các số có 3 chữ số chia hết cho 3 được thành lập từ các chữ số đã cho là $48 + 8 = 56$ số.

#strong[c)] Gọi số cần lập là $overline(a b c)$ thỏa mãn $overline(a b c) > 600$

Vì $overline(a b c) > 600$ nên a chỉ có 2 cách chọn. ($a = 6$ hoặc $a = 9$).

Chữ số $b$ có 6 cách chọn, chữ số $c$ có 6 cách chọn.

$⇒$ có $6 dot 6 dot 2 = 72$ số có 3 chữ số lớn hơn 600.

Trong 72 số trên có 1 số là: $600 < 601$.

Vậy có tất cả 71 số lớn hơn 601 được thành lập từ các số trên.
]))

#item(5, source-id: "tu-luyen-5", writing-lines: 5, [
Cho các chữ số 1, 2, 3,., 9. Từ các số đó có thể lập được bao nhiêu số chẵn gồm 4 chữ số khác nhau và không vượt quá 2011.

#choices(([168], [170], [164], [172]), columns: 4)
], solution: solution-text([
Gọi số cần lập $x = overline(a b c d)$, $a comma b comma c comma d ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 comma 6 comma 7 comma 8 comma 9 \})$

Vì $x$ chẵn nên $d ∈ lr(\{ 2 comma 4 comma 6 comma 8 \})$. Đồng thời $x ≤ 2011 ⇒ a = 1$

• $a = 1 ⇒ a$ có 1 cách chọn, khi đó $d$ có 4 cách chọn; $b comma c$ có $7 dot 6$ cách

Suy ra có: $1 dot 4 dot 6 dot 7 = 168$ số
]))

#item(6, source-id: "tu-luyen-6", writing-lines: 5, [
Có bao nhiêu số có $10$ chữ số được tạo thành từ các chữ số $1$, $2$, $3$ sao cho bất kì $2$ chữ số nào đứng cạnh nhau cũng hơn kém nhau $1$ đơn vị?

#choices(([$32$], [$16$], [$80$], [$64$]), columns: 4)
], solution: solution-text([
Gọi số tự nhiên cần tìm có dạng $overline(a_(1) a_(2) a_(3) dots.h a_(10))$

#strong[Bước 1:] Xếp số $2$ ở vị trí lẻ $a_(1)$, $a_(3)$, …, $a_(9)$ hoặc vị trí chẵn $a_(2)$, $a_(2)$, …, $a_(10)$ có $2$ cách.

#strong[Bước 2:] Xếp các số $1$ hoặc $3$ vào các vị trí còn lại có $2^(5)$ cách.

Theo quy tắc nhân ta có $2 dot 2^(5) = 64$ cách.
]))

#item(7, source-id: "tu-luyen-7", writing-lines: 7, [
Từ các số $1 comma 2 comma 3 comma 4 comma 5 comma 6$ có thể lập được bao nhiêu số tự nhiên, mỗi số có 6 chữ số đồng thời thỏa điều kiện: sáu số của mỗi số là khác nhau và trong mỗi số đó tổng của 3 chữ số đầu nhỏ hơn tổng của 3 số sau một đơn vị.

#choices(([104], [106], [108], [112]), columns: 4)
], solution: solution-text([
#strong[Cách 1:] Gọi $x = overline(a_(1) a_(2) dots.h a_(6)) comma a_(i) ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 comma 6 \})$ là số cần lập

Theo bài ra ta có: $a_(1) + a_(2) + a_(3) + 1 = a_(4) + a_(5) + a_(6) quad "(1)"$

Mà $a_(1) comma a_(2) comma a_(3) comma a_(4) comma a_(5) comma a_(6) ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 comma 6 \})$ và đôi một khác nhau nên

$a_(1) + a_(2) + a_(3) + a_(4) + a_(5) + a_(6) = 1 + 2 + 3 + 4 + 5 + 6 = 21 quad "(2)"$

Từ (1), (2) suy ra: $a_(1) + a_(2) + a_(3) = 10$

Phương trình này có các bộ nghiệm là: $( a_(1) comma a_(2) comma a_(3) ) = ( 1 comma 3 comma 6 ) semi ( 1 comma 4 comma 5 ) semi ( 2 comma 3 comma 5 )$

Với mỗi bộ ta có $3! dot 3! = 36$ số.

Vậy có $3 dot 36 = 108$ số cần lập.

#strong[Cách 2:] Gọi $x = overline(a b c d e f)$ là số cần lập

Ta có: $cases(display(a + b + c + d + e + f = 1 + 2 + 3 + 4 + 5 + 6 = 21), display(a + b + c = d + e + f + 1))$

$⇒ a + b + c = 11$. Do $a comma b comma c ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 comma 6 \})$

Suy ra ta có các cặp sau: $( a comma b comma c ) = ( 1 comma 4 comma 6 ) semi ( 2 comma 3 comma 6 ) semi ( 2 comma 4 comma 5 )$

Với mỗi bộ như vậy ta có $3!$ cách chọn $a comma b comma c$ và $3!$ cách chọn $d comma e comma f$

Do đó có: $3 dot 3! dot 3! = 108$ số thỏa yêu cầu bài toán.
]))

#item(8, source-id: "tu-luyen-8", writing-lines: 9, [
Từ các chữ số $1 comma 2 comma 3 comma 4 comma 5$. Xét tính đúng sai của các khẳng định sau:

#strong[a)] Có thể lập được $5$ số có một chữ số.

#strong[b)] Có thể lập được $20$ số có hai chữ số.

#strong[c)] Có thể lập được $60$ số có ba chữ số khác nhau.

#strong[d)] Có thể lập được $32$ số có ba chữ số khác nhau không nhỏ hơn $342$.
], solution: solution-text([
#strong[a) Đúng:] Các số có một chữ số là $1 comma 2 comma 3 comma 4 comma 5$.

#strong[b) Sai:] Gọi số cần tìm có dạng $overline(a b)$ trong đó $a comma b ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$.

Có $5$ cách chọn $a ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$ và có $5$ cách chọn $b ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$.

Theo quy tắc nhân, ta có số các số cần tìm là $5 dot 5 = 25$ (số).

#strong[c) Đúng:] Gọi số cần tìm có dạng $overline(a b c)$ trong đó $a comma b comma c$ khác nhau và $a comma b comma c ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$.

Có $5$ cách chọn $a ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$, có $4$ cách chọn $b$ (khác $a$) và có $3$ cách chọn $c$ (khác $a$ và khác $b$)

Theo quy tắc nhân, ta có số các số cần tìm là $5 dot 4 dot 3 = 60$ (số).

#strong[d) Sai:] Gọi số cần tìm có dạng $overline(a b c)$ trong đó $a comma b comma c$ khác nhau và $a comma b comma c ∈ lr(\{ 1 comma 2 comma 3 comma 4 comma 5 \})$.

Từ giả thiết có $overline(a b c) ≥ 342$, suy ra $a ≥ 3$. Do đó, $a ∈ lr(\{ 3 comma 4 comma 5 \})$.

#strong[TH1:] nếu $a = 3$ thì $overline(3 b c) ≥ 342$ khi $b ≥ 4$, tức là $b ∈ lr(\{ 4 comma 5 \})$.

Với $b = 4$, để $overline(34 c) ≥ 342$ thì $c ≥ 2$, $c$ khác $3$ và $4$ (vì ba chữ số khác nhau), suy ra có $2$ cách chọn $c ∈ lr(\{ 2 comma 5 \})$.

Theo quy tắc nhân có số các số có dạng $overline(34 c)$ là $1 dot 1 dot 2 = 2$ (số).

Với $b = 5$, để $overline(35 c) ≥ 342$ thì có $3$ cách chọn $c ∈ lr(\{ 1 comma 2 comma 4 \})$ (vì $c$ khác $3$ và $5$)

Theo quy tắc nhân có số các số có dạng $overline(35 c)$ là $1 dot 1 dot 3 = 3$ (số).

Vậy theo quy tắc cộng, ta có số các số trong TH1 là: $2 + 3 = 5$ (số).

#strong[TH2:] nếu $a = 4$ thì $overline(4 b c) ≥ 342$.

Ta có có $4$ cách chọn $b ∈ lr(\{ 1 comma 2 comma 3 comma 5 \})$ và có $3$ cách chọn $c ∈ lr(\{ 1 comma 2 comma 3 comma 5 \}) without lr(\{ b \})$.

Vậy theo quy tắc nhân có số các số có dạng $overline(4 b c)$ là $1 dot 4 dot 3 = 12$ (số).

#strong[TH3:] nếu $a = 5$ thì tương tự cũng có $12$ số dạng $overline(5 b c)$.

Vậy theo quy tắc cộng, ta có tất cả $5 + 12 + 12 = 29$ (số).
]))

#item(9, source-id: "tu-luyen-9", writing-lines: 14, [
Cho các chữ số 1, 2, 3. Xét tính đúng sai của các khẳng định sau:

#strong[a)] Từ các chữ số đã cho lập được 27 số có 3 chữ số.

#strong[b)] Từ các chữ số đã cho lập được 9 số có 3 chữ số và là số chẵn.

#strong[c)] Tổng các số có 3 chữ số đôi một khác nhau được lập từ các chữ số đã cho là 1332.

#strong[d)] Số các số 10 chữ số được tạo thành từ các chữ số 1, 2, 3 sao cho bất kì 2 chữ số nào đứng cạnh nhau cũng hơn kém nhau 1 đơn vị là 62.
], solution: solution-text([
#strong[a) Đúng:] Từ các chữ số đã cho lập được $3 dot 3 dot 3 = 27$ số có 3 chữ số.

#strong[b) Đúng:] Số cần lập có dạng: $overline(a b 2)$. Số các số thoả mãn là $3 dot 3 dot 1 = 9$ số.

#strong[c) Đúng:] Số các số có 3 chữ số đôi một khác nhau được lập từ các chữ số đã cho là: $3 dot 2 dot 1 = 6$ số

Ở 6 số này thì con số 1, số 2, số 3 đều xuất hiện 2 lần ở các hàng đơn vị hay chục hay hàng trăm. Nên tổng là: $lr(( 3 + 3 + 2 + 2 + 1 + 1 )) lr(( 100 + 10 + 1 )) = 1332$.

#strong[Chú ý:] có thể cộng sáu số lập được là: $123 + 132 + 231 + 213 + 312 + 321 = 1332$.

#strong[d) Sai:] Gọi số tự nhiên cần tìm có dạng $overline(a_(1) a_(2) a_(3) dots.h a_(10))$.

#strong[Bước 1:] Xếp số 2 ở vị trí lẻ $a_(1) comma a_(3) comma dots.h a_(9)$ hoặc vị trí chẵn $a_(2) comma a_(4) comma dots.h a_(10)$ có 2 cách.

#strong[Bước 2:] Xếp các số 1 hoặc 3 vào các vị trí còn lại có $2^(5)$ cách.

Ta có $2 dot 2^(5) = 64$ số.
]))

#item(10, source-id: "tu-luyen-10", writing-lines: 11, [
Gọi $M$ là tập hợp các số tự nhiên có ba chữ số sao cho chữ số hàng trăm lớn hơn chữ số hàng đơn vị. Lấy ngẫu nhiên hai số từ tập $M$. Tính xác suất để hai số lấy được có ít nhất một số lẻ (Kết quả làm tròn đến chữ số thập phân thứ hai sau dấu phẩy)
], solution: solution-text([
Gọi $n = overline(a b c) comma lr(( a > c ))$ là số tự nhiên thuộc M.

Cách chọn $a comma c lr(( a > c ))$ có $C_(10)^(2) = 45$ cách chọn.

Cách chọn $b$ tương ứng có 10 cách chọn. Suy ra tập M có $45 dot 10 = 450$ số.

Xét các trường hợp để $n$ là số chẵn.

#h(4mm)\+ $c = 0 ⇒ a$ có 9 cách chọn.

#h(4mm)\+ $c = 2 ⇒ a$ có 7 cách chọn.

#h(4mm)…

#h(4mm)\+ $c = 8 ⇒ a$ có 1 cách chọn.

Tương ứng mỗi cách chọn $a comma c$ ta có 10 cách chọn $b$.

Suy ra tập M có $lr(( 1 + 3 + 5 + 7 + 9 )) dot 10 = 250$ số chẵn.

Lấy ngẫu nhiên 2 số trong tập M $⇒ n(Ω) = C_(450)^(2)$.

Gọi A là biến cố: “Lấy hai số có ít nhất một số lẻ”

Khi đó biến cố $overline(A)$: “Lấy được hai số trong tập $M$ và là số chẵn” $⇒ n lr(( overline(A) )) = C_(250)^(2)$

Vậy xác suất cần tìm là: $P(A) = 1 - frac(C_(250)^(2), C_(450)^(2)) = frac(932, 1347) ≈ "0,67"$.
]))

#item(11, source-id: "tu-luyen-11", writing-lines: 12, [
Hai bạn Nga và Nhung chơi trò tung xúc xắc. Mỗi bạn tung 1 con xúc xắc 3 lần, ai có tổng số chấm 3 lần gieo lớn hơn thì thắng. Nga chơi trước và được 14 chấm. Khi đó, xác suất để Nhung thắng Nga là $frac(a, b)$ (với $a comma b$ là số nguyên dương và $frac(a, b)$ là phân số tối giản). Tính $a + b$.
], solution: solution-text([
#strong[Đáp án: 59.]

Gọi $A$ là biến cố: Nhung thắng Nga sau ba lần tung.

Khi đó $P( A ) =$ Xác suất tổng số chấm Nga tung được sau ba lần tung lớn hơn 14

Ta có: $Ω = lr(\{ ( a_(1) comma a_(2) comma a_(3) ) | a_(i) ∈ \{ 1 comma 2 comma dots.h comma 6 \} comma i = overline(1 comma 3) \}) ⇒ n( Ω ) = 6^(3) = 216$

$A = lr(\{ ( a_(1) comma a_(2) comma a_(3) ) | a_(1) + a_(2) + a_(3) ≥ 15 comma a_(i) ∈ \{ 1 comma 2 comma dots.h comma 6 \} comma i = overline(1 comma 3) \})$

Để đếm số phần tử của A, ta chia thành các trường hợp:

#h(4mm)\+ #strong[TH1:] $a_(1) + a_(2) + a_(3) = 15$, gồm bộ $lr(( 5 comma 5 comma 5 ))$ và các bộ là hoán vị của $lr(( 4 semi 5 semi 6 ))$ và $lr(( 3 semi 6 semi 6 ))$. Trường hợp này có $1 + 6 + 3 = 10$ (bộ)

#h(4mm)\+ #strong[TH2:] $a_(1) + a_(2) + a_(3) = 16$, gồm các hoán vị của $lr(( 5 comma 5 comma 6 ))$ và $lr(( 4 comma 6 comma 6 ))$. Trường hợp này có $3 + 3 = 6$ (bộ)

#h(4mm)\+ #strong[TH3:] $a_(1) + a_(2) + a_(3) = 17$, gồm các hoán vị của $lr(( 5 comma 6 comma 6 ))$. Trường hợp này có $3$ (bộ).

#h(4mm)\+ #strong[TH4:] $a_(1) + a_(2) + a_(3) = 18$, gồm $lr(( 6 comma 6 comma 6 ))$. Trường hợp này có $1$ (bộ).

Vậy $n( A ) = 20$.

Xác suất cần tìm: $P( A ) = frac(n( A ), n( Ω )) = frac(20, 216) = frac(5, 54) ⇒ a + b = 59$.
]))

#item(12, source-id: "tu-luyen-12", writing-lines: 11, [
Gọi $M$ là tập hợp các số tự nhiên có ba chữ số lập được từ các chữ số 0, 1, 2, 3, 4, 5, 6, 7. Lấy ngẫu nhiên đồng thời 2 số từ tập $M$. Xác suất để cả 2 số lấy được đều có chữ số hàng chục nhỏ hơn các chữ số hàng trăm và hàng đơn vị là

#choices(([$frac(8, 21)$.], [$frac(5, 16)$.], [$frac(296, 2051)$.], [$frac(695, 7152)$.]), columns: 4)
], solution: solution-text([
#strong[Chọn D]

Số tự nhiên có ba chữ số có dạng $overline(a b c)$.

Số các số tự nhiên có ba chữ số được lập từ các chữ số 0, 1, 2, 3, 4, 5, 6, 7 là $7 dot 8 dot 8 = 448$ số.

Số phần tử không gian mẫu $abs(Ω) = C_(448)^(2)$.

Gọi $A$ là biến cố: “2 số lấy được đều có chữ số hàng chục nhỏ hơn các chữ số hàng trăm và hàng đơn vị”.

Trường hợp $b = 0$ có $7 dot 7 = 49$ số.

Trường hợp $b = 1$ có $6 dot 6 = 36$ số.

Trường hợp $b = 2$ có $5 dot 5 dot = 25$ số.

Trường hợp $b = 3$ có $4 dot 4 = 16$ số.

Trường hợp $b = 4$ có $3 dot 3 = 9$ số.

Trường hợp $b = 5$ có $2 dot 2 = 4$ số.

Trường hợp $b = 6$ có $1 dot 1 = 1$ số.

Vậy có $49 + 36 + 25 + 16 + 9 + 4 + 1 = 140$ số thỏa mãn chữ số hàng chục nhỏ hơn chữ số hàng đơn vị và hàng trăm.

$abs(Ω_(A)) = C_(140)^(2)$.

Vậy $P(A) = frac(abs(Ω_(A)), abs(Ω)) = frac(695, 7152)$.
]))

]
