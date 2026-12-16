#import "/templates/components.typ": choices
#import "/templates/lesson.typ": lesson-section

#let solution-text(body, spacing: 4.25mm) = {
  set par(spacing: spacing)
  body
}

#let section = lesson-section.with(above: 3mm, below: 2mm)

// Preserve the italic, unaccented labels used in the MathType diagrams.
#let gap(index, seats: false) = {
  let label = text(font: "Liberation Serif", style: "italic", if seats { "ghe" } else { "so hang" })
  let pad = if seats { 0.94em } else { 0.86em }
  // Match the depth of the first group's semicolon so all captions share a baseline.
  let terms = if index == 1 and not seats {
    $1; 2; dots.h;$
  } else {
    $#h(pad) dots.h #h(pad) #box(width: 0pt, hide($;$))$
  }
  $underbrace(#terms, x_#index thin #label)$
}

#let sequence(count, last, size: 13.5pt) = align(center)[
  #set text(size: size)
  #let terms = range(1, count + 1).map(i => {
    let separator = if i == 1 { $thin$ } else { $;$ }
    $#gap(i) #separator a_#i ;$
  })
  $#terms.join() #gap(count + 1) ; #last$
]

#let material(item, variant) = [

#item(1, source-id: "bai-1", writing-lines: 7, [
Có bao nhiêu cách chia 7 cái kẹo giống nhau cho 3 em nhỏ, mà mỗi em đều có ít nhất 1 cái kẹo.
], solution: solution-text([
Trải 7 cái kẹo thành hàng ngang, ta được 6 khoảng trống ở giữa, khi đó số cách chia kẹo cho 3 em là số cách đặt 2 vách ngăn vào 6 khoảng trống đó, do đó ta có: $C_(6)^(2) = 15$ cách chia kẹo.
]))

#item(2, source-id: "bai-2", writing-lines: 7, [
Có bốn ngăn (trong một giá để sách) được đánh số thứ tự 1, 2, 3, 4 và tám quyển sách khác nhau. Bạn An xếp hết tám quyển sách nói trên vào bốn ngăn đó sao cho mỗi ngăn có ít nhất một quyển sách và các quyển sách được xếp thẳng đứng thành một hàng ngang với gáy sách quay ra ngoài ở mỗi ngăn. Khi đã xếp xong tám quyển sách, hai cách xếp của bạn An được gọi là giống nhau nếu chúng thỏa mãn đồng thời hai điều kiện sau đây:

\+ Với từng ngăn, số lượng quyển sách ở ngăn đó là như nhau trong cả hai cách xếp.

\+ Với từng ngăn, thứ tự từ trái sang phải của các quyển sách được xếp là như nhau trong cả hai cách xếp.

Gọi $T$ là số cách xếp đôi một khác nhau của bạn An. Giá trị của $frac(T, 400)$ bằng bao nhiêu?
], solution: solution-text([
\- Bước 1: Hoán vị 8 quyển sách có 8! cách

\- Bước 2: Là bài toán chia kẹo Euler :” Chia 8 cái kẹo giống nhau cho 4 em nhỏ, mỗi em nhận được ít nhất một cái kẹo”: Cứ mỗi hoán vị (trật tự 8 cuốn sách đã xếp cố định thành hàng cố đinh) cho ta $C_(7)^(3)$ cách xếp sách vào 4 ô.

Vậy $T = 8 ! dot C_(7)^(3)$, suy ra đáp số: $frac(T, 400) = frac(8 ! dot C_(7)^(3), 400) = 3528$
]))

#item(3, source-id: "bai-3", writing-lines: 8, [
Có 100 cái kẹo giống nhau chia cho 4 em nhỏ. Hỏi có bao nhiêu cách chia kẹo mà có thể có em không có kẹo?
], solution: solution-text(spacing: 5.2mm, [
Gọi số kẹo của 4 em lần lượt là a; b; c;d

Khi đó: $cases(display(a + b + c + d = 100), display(a ";" b ";" c ";" d ≥ 0)) ⇔ cases(display(lr(( a + 1 )) + lr(( b + 1 )) + lr(( c + 1 )) + lr(( d + 1 )) = 104), display(a + 1 ≥ 1 ";" b + 1 ≥ 1 ";" c + 1 ≥ 1 ";" d + 1 ≥ 1))$

Từ đây ta đưa về bài toán chia kẹo euler quen thuộc, số bộ (a+1; b+1; c+1; d+1) là số cách chia 104 cái kẹo cho 4 em nhỏ sao cho em nào cũng có ít nhất một cái kẹo, vậy ta có $C_(103)^(3)$ bộ (a+1; b+1; c+1; d+1)

\- Với mỗi bộ (a+1; b+1; c+1; d+1) cho ta một bộ (a; b; c; d) là một cách chia kẹo cho 4 em thỏa mãn yêu cầu bài toán.

Vậy đáp số: Có: $C_(103)^(3) = 176851$ cách chia kẹo.
]))

#item(4, source-id: "bai-4", writing-lines: 6, [
Số cách chia $12$ phần quà giống nhau cho $3$ bạn sao cho ai cũng có ít nhất hai phần quà là

#choices(([$28$.], [$36$.], [$56$.], [$72$.]), columns: 4)
], solution: solution-text(spacing: 5.2mm, [
#strong[Chọn A]

Để chia thành 3 phần quà mà mỗi bạn có ít nhất 2 phần quà ta làm như sau:

\+ Chia trước mỗi bạn 1 phần quà có 1 cách.

\+ Còn lại 9 phần quà. Khi đó bài toán trở thành: Có bao nhiêu cách chia 9 phần quà giống nhau cho 3 bạn sao cho mỗi bạn có ít nhất một phần quà. Đó là bài toán chia kẹo euler, ta có: 9 phần quà có 8 khoảng trống, chọn 2 khoảng trống trong 8 khoảng trống đó để chia thành 3 phần quà ta có số cách là $C_(8)^(2) = 28$ cách.
]))

#item(5, source-id: "bai-5", writing-lines: 8, [
#set par(justify: false)
Tìm số nghiệm nguyên của phương trình: $a + b + c + d = 2026$ với $a ≥ 3 "," b ≥ 2 "," c ≥ 5 "," d ≥ 1$.

#strong[#emph[Đáp án:......]]
], solution: solution-text(spacing: 5.2mm, [
#align(center)[$cases(display(a + b + c + d = 2026), display(a ≥ 3 ";" b ≥ 2 ";" c ≥ 5 ";" d ≥ 1)) ⇔ cases(display(lr(( a - 2 )) + lr(( b - 1 )) + lr(( c - 4 )) + d = 2019), display(a - 2 ≥ 1 ";" b - 1 ≥ 1 ";" c - 4 ≥ 1 ";" d ≥ 1))$]

\- Từ đây ta đưa về bài toán chia kẹo euler quen thuộc, số bộ (a-2; b-1; c-4; d) là số cách chia 2019 cái kẹo cho 4 em nhỏ sao cho em nào cũng có ít nhất một cái kẹo, vậy ta có $C_(2018)^(3)$ bộ (a-2; b-1; c-4; d).

\- Với mỗi bộ (a-2; b-1; c-4; d) cho ta một bộ (a; b; c; d) là là 1 nghiệm nguyên của phương trình đã cho.

Vậy đáp số: Có $C_(2018)^(3)$ nghiệm nguyên.
]))

#item(6, source-id: "bai-6", writing-lines: 13, [
Xếp 10 viên bi xanh và 5 viên bi đỏ thành một hàng ngang. Hỏi có bao nhiêu cách xếp sao cho không có hai viên bi đỏ nào đứng cạnh nhau?
], solution: solution-text(spacing: 3.2mm, [
#strong[#emph[Cách 1 (Mô hình chia kẹo Euler):]] Trước hết xếp 10 viên bi xanh giống nhau thành một hàng ngang (có 1 cách xếp). Lúc này 10 viên bi xanh tạo ra 11 khe trống (gồm 1 khe bên trái cùng, 9 khe ở giữa các bi xanh và 1 khe bên phải cùng).

Gọi $x_(1)$, $x_(2)$, …, $x_(11)$ là số viên bi đỏ xếp vào 11 khe đó ($x_(1) + x_(2) + dots.h + x_(11) = 5$).

Để không có hai bi đỏ nào đứng cạnh nhau thì 9 khe ở giữa mỗi khe có tối đa 1 bi đỏ, hay thực chất mỗi bi đỏ chiếm đúng 1 khe trong 11 khe ($x_(i) in \{0 ";" 1\}$). Số cách chọn 5 khe từ 11 khe để đặt 5 bi đỏ là $C_(11)^(5) = 462$.

#strong[#emph[Cách 2 (Đếm khoảng cách giữa các bi đỏ):]] Đánh số vị trí 5 bi đỏ và gọi $y_(1)$, $y_(6) ≥ 0$ là số bi xanh ở hai đầu; $y_(2)$, $y_(3)$, $y_(4)$, $y_(5) ≥ 1$ là số bi xanh nằm xen giữa 5 bi đỏ. Ta có $y_(1) + y_(2) + y_(3) + y_(4) + y_(5) + y_(6) = 10$. Đặt $z_(i) = y_(i) - 1 ≥ 0$ ($i = 2..5$) được phương trình tổng bằng 6 với 6 ẩn không âm $⇒ C_(6 + 6 - 1)^(6 - 1) = C_(11)^(5) = 462$ (cách).
]))

#item(7, source-id: "bai-7", writing-lines: 12, [
Cho đa giác đều (H) có 24 đỉnh. Người ta lập một tứ giác có 4 đỉnh là 4 đỉnh của (H). Tính số tứ giác được lập thành mà không có cạnh nào là cạnh của (H).

#strong[#emph[Đáp án:......]]
], solution: solution-text(spacing: 3.2mm, [
Ta đánh số 24 đỉnh từ $A_(1)$ đến $A_(24)$, bản chất bài toán: “Ta chọn một tổ hợp 4 đỉnh sao cho không có đỉnh nào kề nhau”

#emph[T]a xét tứ giác có đỉnh $A_(1)$ là $A_(1) A_(m) A_(n) A_(p)$, gọi a; b; c; d lần lượt là số đỉnh của đa giác đều nằm giữa 2 đỉnh $A_(1) A_(m)$; $A_(m) A_(n)$; $A_(n) A_(p)$; $A_(p) A_(1)$#strong[#emph[.]] Khi đó: $cases(display(a + b + c + d = 20), display(a ";" b ";" c ";" d ≥ 1))$

Theo bài toán toán chia kẹo euler ta có $C_(19)^(3)$ bộ $lr(( a ";" b ";" c ";" d ))$ thỏa mãn. Với mỗi bộ này cho ta một tứ giác có đỉnh $A_(1)$ thỏa mãn.

Ta có 24 đỉnh có vai trò như đỉnh $A_(1)$, nhưng khi đó mỗi tứ giác được tính 4 lần (chẳng hạn như khi xét đỉnh $A_(1)$ ta có tứ giác $A_(1) A_(3) A_(6) A_(11)$ thỏa mãn, nhưng khi xét đỉnh $A_(3) ";" A_(6) ";" A_(11)$ thì tứ giác $A_(1) A_(3) A_(6) A_(11)$ cũng được tính)

Vậy tất cả có: $frac(C_(19)^(3) dot 24, 4) = 5814$ tứ giác thỏa mãn yêu cầu bài toán.
]))

#item(8, source-id: "bai-8", writing-lines: 10, [
Cho một đa giác $lr(( H ))$ có $60$ đỉnh nội tiếp một đường tròn $lr(( O ))$. Người ta lập một tứ giác tùy ý có bốn đỉnh là các đỉnh của $lr(( H ))$. Xác suất để lập được một tứ giác có bốn cạnh đều là đường chéo của $lr(( H ))$ gần với số nào nhất trong các số sau?

#choices(([$"85,40" %$.], [$"83,45" %$.], [$"84,35" %$.], [$"80,70" %$.]), columns: 4)
], solution: solution-text(spacing: 5.6mm, [
\- Số phần tử không gian mẫu: $C_(60)^(4)$

\- Ta đánh số 60 đỉnh từ $A_(1)$ đến $A_(60)$, bản chất bài toán: “Ta chọn một tổ hợp 4 đỉnh sao cho không có đỉnh nào kề nhau”

#emph[T]a xét tứ giác có đỉnh $A_(1)$ là $A_(1) A_(m) A_(n) A_(p)$, gọi a; b; c; d lần lượt là số đỉnh của đa giác đều nằm giữa 2 đỉnh $A_(1) A_(m)$; $A_(m) A_(n)$; $A_(n) A_(p)$; $A_(p) A_(1)$#strong[#emph[.]] Khi đó: $cases(display(a + b + c + d = 56), display(a ";" b ";" c ";" d ≥ 1))$

Theo bài toán toán chia kẹo euler ta có $C_(55)^(3)$ bộ $lr(( a ";" b ";" c ";" d ))$ thỏa mãn. Với mỗi bộ này cho ta một tứ giác có đỉnh $A_(1)$ thỏa mãn.

Ta có 60 đỉnh có vai trò như đỉnh $A_(1)$, nhưng khi đó mỗi tứ giác được tính 4 lần (chẳng hạn như khi xét đỉnh $A_(1)$ ta có tứ giác $A_(1) A_(7) A_(16) A_(31)$ thỏa mãn, nhưng khi xét đỉnh $A_(7) ";" A_(16) ";" A_(31)$ thì tứ giác $A_(1) A_(7) A_(16) A_(31)$ cũng được tính)

Vậy tất cả có: $frac(C_(55)^(3) dot 60, 4) = 393525$ tứ giác thỏa mãn.

\- Vậy xác suất cần tìm bằng: $frac(393525, C_(60)^(4)) dot 100 % ≈ "80.70" %$. #strong[Chọn D]
]))

#section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item(1, source-id: "tu-luyen-1", writing-lines: 4, [
Có bao nhiêu cách chia 11 cái kẹo giống nhau cho 5 em nhỏ, mà mỗi em đều có ít nhất 1 cái kẹo.
], solution: solution-text([
Trải 11 cái kẹo thành hàng ngang, ta được 10 khoảng trống ở giữa, khi đó số cách chia kẹo cho 5 em là số cách đặt 4 vách ngăn vào 10 khoảng trống đó, do đó ta có: $C_(10)^(4) = 210$ cách chia kẹo.
]))

#item(2, source-id: "tu-luyen-2", solution-leading: 0.8em, writing-lines: 6, [
Có 22 cái kẹo giống nhau chia cho 3 em nhỏ. Hỏi có bao nhiêu cách chia kẹo cho 3 em mà có thể có em không có kẹo?
], solution: solution-text(spacing: 2.7mm, [
Gọi số kẹo của 3 em lần lượt là a; b; c.

Khi đó: $cases(display(a + b + c = 22), display(a ";" b ";" c ≥ 0)) ⇔ cases(display(lr(( a + 1 )) + lr(( b + 1 )) + lr(( c + 1 )) = 25), display(a + 1 ≥ 1 ";" b + 1 ≥ 1 ";" c + 1 ≥ 1))$

Từ đây ta đưa về bài toán chia kẹo euler quen thuộc, số bộ (a+1; b+1; c+1) là số cách chia 25 cái kẹo cho 3 em nhỏ sao cho em nào cũng có ít nhất một cái kẹo, vậy ta có $C_(21)^(2)$ bộ (a+1; b+1; c+1)

\- Với mỗi bộ (a+1; b+1; c+1) cho ta một bộ (a; b; c) là một cách chia kẹo cho 3 em thỏa mãn yêu cầu bài toán.

Vậy đáp số: Có: $C_(21)^(2) = 210$ cách chia kẹo.
]))

#item(3, source-id: "tu-luyen-3", solution-leading: 0.8em, writing-lines: 5, [
Chia ngẫu nhiên 20 hộp bánh giống nhau thành 4 phần quà cho 4 bạn. Có bao nhiêu cách chia để mỗi phần quà đều có ít nhất 3 hộp bánh.

#choices(([220.], [495.], [330.], [165.]), columns: 4)
], solution: solution-text(spacing: 2.7mm, [
#strong[Chọn D]

Để chia thành 4 phần quà mà mỗi phần có ít nhất 3 hộp bánh ta làm như sau:

\+ Chia mỗi phần là 2 hộp bánh.

\+ Còn lại 12 hộp bánh. Khi đó bài toán trở thành: Có bao nhiêu cách chia 12 hộp bánh thành 4 phần quà sao cho mỗi phần có ít nhất 1 hộp bánh. Để làm bài toán này ta xếp 12 hộp bánh thành hàng ngang, khi đó có 11 khoảng trống. Chọn 3 trong 11 khoảng trống để đặt vách ngăn. Khi đó ta có $C_(11)^(3) = 165$ cách chia.
]))

#item(4, source-id: "tu-luyen-4", solution-leading: 0.8em, writing-lines: 6, [
Tìm số nghiệm nguyên của phương trình: $a + b + c = 2025$ với $a ≥ 1 "," b ≥ 2 "," c ≥ 3$.
], solution: solution-text(spacing: 2.7mm, [
#align(center)[$cases(display(a + b + c = 2025), display(a ≥ 1 ";" b ≥ 2 ";" c ≥ 3)) ⇔ cases(display(a + lr(( b - 1 )) + lr(( c - 2 )) = 2022), display(a ≥ 1 ";" b - 1 ≥ 1 ";" c - 2 ≥ 1))$]

\- Từ đây ta đưa về bài toán chia kẹo euler quen thuộc, số bộ (a; b-1; c-2) là số cách chia 2022 cái kẹo cho 3 em nhỏ sao cho em nào cũng có ít nhất một cái kẹo, vậy ta có $C_(2021)^(2)$ bộ (a; b-1; c-2).

\- Với mỗi bộ (a; b-1; c-2) cho ta một bộ (a; b; c) là là 1 nghiệm nguyên thỏa mãn yêu cầu bài toán.

Vậy đáp số: Có $C_(2021)^(2)$ nghiệm nguyên.
]))

#item(5, source-id: "tu-luyen-5", solution-leading: 0.8em, writing-lines: 7, [
Có bao nhiêu cách chọn ra 4 số $a_(1) ";" a_(2) ";" a_(3) ";" a_(4)$ từ tập $lr(\{ 1 ";" 2 ";" 3 ";" dots.h ";" 200 \})$ sao cho $abs(a_(i) - a_(j)) > 1 ";" ∀ i ≠ j$
], solution: solution-text(spacing: 3mm, [
#strong[#emph[Bản chất:]] Có bao cách chọn ra 4 số từ tập $lr(\{ 1 ";" 2 ";" 3 ";" dots.h ";" 200 \})$ sao cho không có 2 số nào liên tiếp.

#sequence(4, 200)

Gọi $x_(1) ";" x_(2) ";" x_(3) ";" x_(4) ";" x_(5)$ là số các số hạng ở các khoảng trống trên, khi đó ta có:

#align(center)[$cases(display(x_(1) + x_(2) + x_(3) + x_(4) + x_(5) = 196), display(x_(2) ";" x_(3) ";" x_(4) ≥ 1), display(x_(1) ≥ 0 ";" x_(5) ≥ 0)) ⇒ cases(display(lr(( x_(1) + 1 )) + x_(2) + x_(3) + x_(4) + lr(( x_(5) + 1 )) = 198), display(x_(2) ";" x_(3) ";" x_(4) ≥ 1), display(x_(1) + 1 ≥ 1 ";" x_(5) + 1 ≥ 1))$]

Theo bài toán toán chia kẹo euler ta có đáp số: $C_(197)^(4)$ cách chọn 4 số thỏa mãn.
]))

#item(6, source-id: "tu-luyen-6", solution-leading: 0.8em, writing-lines: 11, [
Có bao nhiêu cách xếp 5 chàng trai và 2 cô gái vào 1 dãy ghế có 7 ghế thỏa mãn các điều kiện sau:

\- Mỗi ghế có 1 người ngồi.

\- Các cô gái không ngồi ở 2 ghế đầu.

\- Ở giữa 2 cô gái có không quá 2 người.
], solution: solution-text(spacing: 3mm, [
#align(center)[$#gap(1, seats: true) ; G_1; #gap(2, seats: true) ; G_2; #gap(3, seats: true)$]

Gọi $G_(1) ";" G_(2)$ là vị trí 2 cô gái, $x_(1) ";" x_(2) ";" x_(3)$ là số ghế còn lại ở các khoảng trống, khi đó ta có: $cases(display(x_(1) + x_(2) + x_(3) = 5), display(x_(1) ";" x_(3) ≥ 1), display(x_(2) ≤ 2))$

Ta xét 3 trường hợp sau đây của $x_(2)$

\- Trường hợp 1: $x_(2) = 0$ có $C_(4)^(1)$ bộ $( x_(1) ";" x_(2) ";" x_(3) )$

\- Trường hợp 2: $x_(2) = 1$ có $C_(3)^(1)$ bộ $( x_(1) ";" x_(2) ";" x_(3) )$

\- Trường hợp 3: $x_(2) = 2$ có $C_(2)^(1)$ bộ $( x_(1) ";" x_(2) ";" x_(3) )$

Vậy ta có $C_(4)^(1) + C_(3)^(1) + C_(2)^(1) = 9$ bộ $( x_(1) ";" x_(2) ";" x_(3) )$.

Cứ 1 bộ $( x_(1) ";" x_(2) ";" x_(3) )$ cho ta $5 ! dot 2 !$ cách xếp 7 người thỏa mãn yêu cầu bài toán (5! là số hoán vị vị trí 5 chàng trai, còn 2! là số hoán vị vị trí 2 cô gái).

Vậy ta có đáp số: $9 dot 5 ! dot 2 !$ cách xếp.
]))

#item(7, source-id: "tu-luyen-7", solution-leading: 1.04em, writing-lines: 11, [
Cho đa giác đều (H) có 15 đỉnh. Người ta lập một tứ giác có 4 đỉnh là 4 đỉnh của (H). Tính số tứ giác được lập thành mà không có cạnh nào là cạnh của (H).

#strong[#emph[Đáp án:......]]
], solution: solution-text(spacing: 6.35mm, [
Ta đánh số 15 đỉnh từ $A_(1)$ đến $A_(15)$, bản chất bài toán: “Ta chọn tổ hợp 4 đỉnh sao cho không có đỉnh nào kề nhau”

#emph[T]a xét tứ giác có đỉnh $A_(1)$ là $A_(1) A_(m) A_(n) A_(p)$, gọi a; b; c; d lần lượt là số đỉnh của đa giác đều nằm giữa 2 đỉnh $A_(1) A_(m)$; $A_(m) A_(n)$; $A_(n) A_(p)$; $A_(p) A_(1)$#strong[#emph[.]] Khi đó:

#align(center)[$cases(display(a + b + c + d = 11), display(a ";" b ";" c ";" d ≥ 1))$]

Theo bài toán toán chia kẹo euler ta có $C_(10)^(3)$ bộ $lr(( a ";" b ";" c ";" d ))$ thỏa mãn. Với mỗi bộ này cho ta một tứ giác có đỉnh $A_(1)$ thỏa mãn.

Ta có 15 đỉnh có vai trò như đỉnh $A_(1)$, nhưng khi đó mỗi tứ giác được tính 4 lần (chẳng hạn như khi xét đỉnh $A_(1)$ ta có tứ giác $A_(1) A_(3) A_(6) A_(11)$ thỏa mãn, nhưng khi xét đỉnh $A_(3) ";" A_(6) ";" A_(11)$ thì tứ giác $A_(1) A_(3) A_(6) A_(11)$ cũng được tính)

Vậy tất cả có:\
$frac(C_(10)^(3) dot 15, 4) = 450$ tứ giác thỏa mãn yêu cầu bài toán.
]))

#item(8, source-id: "tu-luyen-8", solution-leading: 1.04em, writing-lines: 11, [
Cho một đa giác $lr(( H ))$ có $100$ đỉnh nội tiếp một đường tròn $lr(( O ))$. Lấy 3 đỉnh bất kì từ các đỉnh của $lr(( H ))$. Tính xác suất để 3 đỉnh lấy được tạo thành 1 tam giác không có cạnh nào là cạnh của đa giác đã cho (kết quả làm tròn đến chữ số hàng phần trăm).
], solution: solution-text(spacing: 5.8mm, [
\- Số phần tử không gian mẫu: $C_(100)^(3)$

\- Ta đánh số 100 đỉnh từ $A_(1)$ đến $A_(100)$, bản chất bài toán: “Ta chọn một tổ hợp 3 đỉnh sao cho không có 2 đỉnh nào kề nhau”

#block(breakable: false)[
#emph[T]a xét tam giác có đỉnh $A_(1)$ là $A_(1) A_(m) A_(n)$, gọi a; b; c lần lượt là số đỉnh của đa giác nằm giữa 2 đỉnh $A_(1) A_(m)$; $A_(m) A_(n)$; $A_(n) A_(1)$#strong[#emph[.]] Khi đó:

#align(center)[$cases(display(a + b + c = 97), display(a ";" b ";" c ≥ 1))$]
]

Theo bài toán toán chia kẹo euler ta có $C_(96)^(2)$ bộ $lr(( a ";" b ";" c ))$ thỏa mãn. Với mỗi bộ này cho ta một tam giác có đỉnh $A_(1)$ thỏa mãn.

Ta có 100 đỉnh có vai trò như đỉnh $A_(1)$, nhưng khi đó mỗi tam giác được tính 3 lần (chẳng hạn như khi xét đỉnh $A_(1)$ ta có tam giác $A_(1) A_(7) A_(16)$ thỏa mãn, nhưng khi xét đỉnh $A_(7) ";" A_(16)$ thì tam giác $A_(1) A_(7) A_(16)$ cũng được tính)

Vậy tất cả có: $frac(C_(96)^(2) dot 100, 3) = 152000$ tứ giác thỏa mãn.

\- Vậy xác suất cần tìm bằng: $frac(152000, C_(100)^(3)) ≈ "0,94"$.
]))

#let item = if variant == "de" { item.with(question-gap: 3.2mm) } else { item }

#item(9, source-id: "tu-luyen-9", solution-leading: 1.04em, writing-lines: 7, [
Có bốn ngăn (trong một giá để sách) được đánh số thứ tự 1, 2, 3, 4 và bảy quyển sách khác nhau. Bạn An xếp hết bảy quyển sách nói trên vào bốn ngăn đó sao cho mỗi ngăn có ít nhất một quyển sách và các quyển sách được xếp thẳng đứng thành một hàng ngang với gáy sách quay ra ngoài ở mỗi ngăn. Khi đã xếp xong bảy quyển sách, hai cách xếp của bạn An được gọi là giống nhau nếu chúng thoả mãn đồng thời hai điều kiện sau đây:

\+ Với từng ngăn, số lượng quyển sách ở ngăn đó là như nhau trong cả hai cách xếp;

\+ Với từng ngăn, thứ tự từ trái sang phải của các quyển sách được xếp là như nhau trong cả hai cách xếp.

Gọi $T$ là số cách xếp đôi một khác nhau của bạn An. Giá trị của $frac(T, 100)$ bằng bao nhiêu?
], solution: solution-text(spacing: 5.8mm, [
\- Bước 1: Hoán vị 7 quyển sách có 7! cách

\- Bước 2: Là bài toán chia kẹo Euler :” Chia 7 cái kẹo giống nhau cho 4 em nhỏ, mỗi em nhận được ít nhất một cái kẹo”: Cứ mỗi hoán vị (trật tự 7 cuốn sách đã xếp cố định thành hàng cố đinh) cho ta $C_(6)^(3)$ cách xếp sách vào 4 ô.

Vậy $T = 7 ! dot C_(6)^(3)$, suy ra đáp số: $frac(T, 100) = frac(7 ! dot C_(6)^(3), 100) = 1008$
]))

#item(10, source-id: "tu-luyen-10", writing-lines: 9, [
Có 10 người đang đứng đợi tàu ở sân ga. Nhà ga thông báo đoàn tàu mang số hiệu #strong[QH15] đang tiến vào sân ga chỉ còn 4 toa hành khách có thể lên tàu, mỗi toa tàu trong số 4 toa này đều có thể chứa thêm tối đa 10 hành khách. Để lên tàu hành khách đang đứng đợi tàu ở sân ga cần chọn một trong các cửa ga mang số 1, 2, 3, 4, xếp thành một hàng dọc ở trước đó, khi tàu dừng hẳn từ các cửa ga 1, 2, 3, 4 hành khách đã xếp hàng lần lượt theo thứ tự từ đầu hàng đến cuối hàng bước lên tàu. Gọi $T$ là số cách 10 hành khách đang đứng đợi tàu ở sân ga lên tàu #strong[QH15], biết rằng mỗi toa tàu đều phải có ít nhất một khách lên tàu. Giá trị của $frac(T, 76800)$ bằng bao nhiêu?
], solution: solution-text([
\- Bước 1: Hoán vị 10 người xếp thành 1 hàng có 10! cách

\- Bước 2: Là bài toán chia kẹo Euler :” Chia 10 cái kẹo giống nhau cho 4 em nhỏ, mỗi em nhận được ít nhất một cái kẹo”: Cứ mỗi hoán vị (trật tự 10 người đã xếp cố định thành hàng cố đinh) cho ta $C_(9)^(3)$ cách xếp 10 người vào 4 toa tàu.

Vậy $T = 10 ! dot C_(9)^(3)$, suy ra đáp số: $frac(T, 76800) = frac(10 ! dot C_(9)^(3), 76800) = 3969$
]))

#item(11, source-id: "tu-luyen-11", writing-lines: 8, [
Số các nghiệm nguyên không âm của bất phương trình $x_(1) + x_(2) + x_(3) + x_(4) ≤ 11$ là bao nhiêu?

#strong[Đáp án:] \_\_\_\_\_\_\_
], solution: solution-text(spacing: 4.8mm, [
#strong[Đáp án:] 1365

#strong[Giải thích]

#emph[Nhận xét]: Đứng trước bài toán này nhiều học sinh sẽ đưa về việc xét 12 phương trình dạng

#align(center)[$x_(1) + x_(2) + x_(3) + x_(4) = i lr(( i = overline("0,11") ))$]

Số nghiệm cần tìm bằng $sum_(i = 0)^(11) C_(3 + i)^(3) = 1365$ (nghiệm).

Ta vẫn giải được theo cách trên nếu thay số 11 bởi một số nguyên lớn hơn nhưng mất thời gian vào việc tính toán. Sau đây là cách giải có tính sáng tạo hơn.

Số nghiệm cần tìm bằng số nghiệm nguyên không âm của phương trình\
$x_(1) + x_(2) + x_(3) + x_(4) + x_(5) = 11$

Vậy phương trình có $C_(15)^(4) = 1365$ (nghiệm).
]))

#item(12, source-id: "tu-luyen-12", writing-lines: 13, [
Nếu một số được chọn ngẫu nhiên từ một tập hợp các số gồm 5 chữ số trong đó tổng các chữ số bằng 4. Tính xác suất để số được chọn chia hết cho 11.
], solution: solution-text(spacing: 6mm, [
Gọi số cần tìm có dạng $n=overline(x_1 x_2 x_3 x_4 x_5 )$

Ta có phương trình $x_1 +x_2 +x_3 +x_4 +x_5 =4$, $1≤x_1 ≤4$ và $0≤x_2 ";"x_3 ";"x_4 ";"x_5 ≤3$.

Suy ra $y_1 +y_2 +y_3 +y_4 +y_5 =3$, $0≤y_i ≤3","i=overline(1","5)$.

Suy ra số phần tử của không gian mẫu là $C_(7)^(4) = 35$.

Để $n$ chia hết cho 11 thì $(x_2 +x_4 )-(x_1 +x_3 +x_5 )$ chia hết cho 11. Suy ra $x_2 +x_4 =x_1 +x_3 +x_5$.

TH1: $x_1 =1$ thì $x_2 +x_4 =2$ và $x_3 +x_5 =1.$ Suy ra có $C_(3)^(1) dot C_(2)^(1) = 6$ nghiệm.

TH2: $x_1 =2$ thì $x_2 +x_4 =2$ và $x_3 +x_5 =0.$ Suy ra có $C_(3)^(1) dot C_(1)^(1) = 3$ nghiệm.

TH3,4: $x_1 =3";"x_1 =4$ thì các số không chia hết cho 11. Do đó, số các số chia hết cho 11 là 9 số. Vậy xác suất cần tính là $frac(9, 35).$
]))

#item(13, source-id: "tu-luyen-13", writing-lines: 10, [
Có bao nhiêu cách chọn ra 7 số $a_(1) ";" a_(2) ";" a_(3) ";" dots.h ";" a_(7)$ từ tập $lr(\{ 1 ";" 2 ";" 3 ";" dots.h ";" 2026 \})$ sao cho $abs(a_(i) - a_(j)) > 1 ";" ∀ i ≠ j$
], solution: solution-text(spacing: 6mm, [
#strong[#emph[Bản chất:]] Có bao cách chọn ra 7 số từ tập $lr(\{ 1 ";" 2 ";" 3 ";" dots.h ";" 2026 \})$ sao cho không có 2 số nào kề nhau.

#sequence(7, 2026, size: 12.2pt)

Gọi $x_(1) ";" x_(2) ";" x_(3) ";" x_(4) ";" x_(5) ";" x_(6) ";" x_(7) ";" x_(8)$ là số các số hạng ở các khoảng trống trên, khi đó ta có:

#align(center)[$cases(display(x_(1) + x_(2) + dots.h + x_(8) = 2019), display(x_(2) ";" x_(3) ";" dots.h ";" x_(7) ≥ 1), display(x_(1) ≥ 0 ";" x_(8) ≥ 0)) ⇒ cases(display(lr(( x_(1) + 1 )) + x_(2) + dots.h + x_(7) + lr(( x_(8) + 1 )) = 2021), display(x_(2) ";" x_(3) ";" dots.h ";" x_(7) ≥ 1), display(x_(1) + 1 ≥ 1 ";" x_(8) + 1 ≥ 1))$]

Theo bài toán chia kẹo euler ta có đáp số: $C_(2020)^(7)$ cách chọn 7 số thỏa mãn.
]))

#item(14, source-id: "tu-luyen-14", writing-lines: 8, [
Có bao nhiêu bộ số nguyên không âm ($x_(1)$, $x_(2)$, $x_(3)$) thỏa mãn $x_(1) + x_(2) + x_(3) ≤ 9$?
], solution: solution-text(spacing: 3mm, [
Với mỗi bộ số nguyên không âm ($x_(1)$, $x_(2)$, $x_(3)$) thỏa mãn $x_(1) + x_(2) + x_(3) ≤ 9$, ta đặt phần chênh lệch là:

#h(9mm)$x_4 = 9 - (x_1 + x_2 + x_3)$.

Vì $x_(1)$, $x_(2)$, $x_(3) in N$ và $x_(1) + x_(2) + x_(3) ≤ 9$ nên $x_(4)$ cũng là một số nguyên không âm ($x_(4) ≥ 0$).

Khi đó, bài toán quy về tìm số nghiệm nguyên không âm của phương trình:

#h(9mm)$x_(1) + x_(2) + x_(3) + x_(4) = 9$ (với $x_(1)$, $x_(2)$, $x_(3)$, $x_(4) ≥ 0$).

Áp dụng công thức chia kẹo Euler với $n = 9$, $k = 4$, số bộ số thỏa mãn là:

#h(9mm)$C_(9 + 4 - 1)^(4 - 1) = C_(12)^(3) = 220$ (bộ).
]))

#item(15, source-id: "tu-luyen-15", writing-lines: 15, [
Một kỹ sư có 12 giờ làm việc thêm trong tuần để phân bổ cho 3 dự án A, B, C, mỗi dự án được phân bổ theo từng mốc 1 giờ (có thể không làm dự án nào trong tuần). Biết dự án A cần ít nhất 2 giờ và dự án B tối đa 5 giờ, tính xác suất để chọn ngẫu nhiên một phương án hợp lệ thì dự án C được phân bổ số giờ lớn hơn hoặc bằng 4.
], solution: solution-text(spacing: 3mm, [
Gọi $x_(A)$, $x_(B)$, $x_(C)$ (đơn vị: giờ, $x_(A)$, $x_(B)$, $x_(C) in N$) là số giờ phân bổ cho 3 dự án. Ta có hệ điều kiện:

#h(9mm)$x_(A) + x_(B) + x_(C) = 12$   với $x_(A) ≥ 2$, $0 ≤ x_(B) ≤ 5$, $x_(C) ≥ 0$.

Đặt $y_(A) = x_(A) - 2 ≥ 0$, phương trình trở thành: $y_(A) + x_(B) + x_(C) = 10$ (với $y_(A)$, $x_(B)$, $x_(C) ≥ 0$ và $x_(B) ≤ 5$).

• Tính không gian mẫu $n(Ω)$ (số phương án hợp lệ):

#pad(left: 4mm)[\- Số nghiệm không âm tổng quát của $y_(A) + x_(B) + x_(C) = 10$ là: $C_(10 + 3 - 1)^(3 - 1) = C_(12)^(2) = 66$.]

#pad(left: 4mm)[\- Số nghiệm vi phạm điều kiện ($x_(B) ≥ 6$): Đặt $z_(B) = x_(B) - 6 ≥ 0 ⇒ y_(A) + z_(B) + x_(C) = 4$, có $C_(4 + 3 - 1)^(3 - 1) = C_(6)^(2) = 15$ nghiệm.]

#pad(left: 4mm)[$⇒ n(Ω) = 66 - 15 = 51$.]

• Tính số kết quả thuận lợi $n(C)$ (thêm điều kiện $x_(C) ≥ 4$):

#pad(left: 4mm)[Đặt $y_(C) = x_(C) - 4 ≥ 0$, ta có phương trình: $y_(A) + x_(B) + y_(C) = 6$ (với $y_(A)$, $x_(B)$, $y_(C) ≥ 0$ và $x_(B) ≤ 5$).]

#pad(left: 4mm)[\- Số nghiệm không âm tổng quát là $C_(6 + 3 - 1)^(3 - 1) = C_(8)^(2) = 28$.]

#pad(left: 4mm)[\- Số nghiệm vi phạm ($x_(B) ≥ 6$): Khi $x_(B) = 6$ thì $y_(A) = y_(C) = 0$, chỉ có duy nhất 1 nghiệm ($C_(2)^(2) = 1$).]

#pad(left: 4mm)[$⇒ n(C) = 28 - 1 = 27$.]

• Xác suất cần tìm là: $P(C) = frac(n(C), n(Ω)) = frac(27, 51) = frac(9, 17)$.
]))

]
