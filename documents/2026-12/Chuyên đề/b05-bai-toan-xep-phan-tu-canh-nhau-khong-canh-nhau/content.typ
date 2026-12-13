#import "/templates/components.typ": choices
#import "/templates/lesson.typ": lesson-section

#let solution-text(body, spacing: 4.25mm) = {
  set par(spacing: spacing)
  body
}

#let section = lesson-section.with(above: 3mm, below: 2mm)

#let material(item, variant) = [

#section([BÀI TOÁN 1: XẾP PHẦN TỬ CẠNH NHAU], badge: "LT")

#item(1, source-id: "bai-1", writing-lines: 7, [
Có 3 cuốn sách lý, 4 cuốn sách sinh, 5 cuốn sách địa lý. Hỏi có bao nhiêu cách sắp xếp các cuốn sách trên vào giá sách nếu:

#strong[a.] Sắp xếp tùy ý?

#strong[b.] Các cuốn sách cùng môn học đứng cạnh nhau?
], solution: solution-text([
a. Có tất cả 12 cuốn sách nên có 12! cách sắp xếp các cuốn sách trên vào giá sách.

b. Ta phân giá sách làm 3 khu để 3 loại sách toán; lý; hóa có tất cả 3! cách phân như vậy.

Có 3! cách sắp xếp 3 cuốn sách lý vào khu đã được phân.

Có 4! cách sắp xếp 4 cuốn sách sinh vào khu đã được phân.

Có 5! cách sắp xếp 5 cuốn sách địa vào khu đã được phân.

Vậy có tất cả 3!3!4!5! = 103680 cách sắp xếp các cuốn sách cùng môn học đứng cạnh nhau trên giá.
]))

#item(2, source-id: "bai-2", writing-lines: 9, [
Tính số các số tự nhiên đôi một khác nhau có 6 chữ số tạo thành từ các chữ số 0, 1, 2, 3, 4, 5 sao cho 2 chữ số 3 và 4 đứng cạnh nhau
], solution: solution-text([
Xét số có 5 chữ số gồm 0, 1, 2, 5 và chữ số “kép” là (3,4).

\+ Loại 1: chữ số hàng trăm ngàn có thể là 0.

\- Bước 1: sắp 5 chữ số vào 5 vị trí có 5! = 120 cách.

\- Bước 2: với mỗi cách sắp chữ số kép có 2 hoán vị chữ số 3 và 4.

Suy ra có 120.2 = 240 số.

\+ Loại 2: chữ số hàng trăm ngàn là 0.

\- Bước 1: sắp 4 chữ số vào 4 vị trí còn lại có 4! = 24 cách.

\- Bước 2: với mỗi cách sắp chữ số kép có 2 hoán vị chữ số 3 và 4.

Suy ra có 24.2 = 48 số. Vậy có 240 - 48 = 192 số.
]))

#item(3, source-id: "bai-3", writing-lines: 8, [
Có bao nhiêu số tự nhiên có bẩy chữ số khác nhau từng đôi một, trong đó chữ số $2$ đứng liền giữa hai chữ số $1$ và $3$.

#choices(([$3204$ số.], [$249$ số.], [$2942$ số.], [$7440$ số.]), columns: 4)
], solution: solution-text([
Vì chữ số $2$ đứng liền giữa hai chữ số $1$ và $3$ nên số cần lập có bộ ba số $123$ hoặc $321$.

TH1: Số cần lập có bộ ba số $123$.

Nếu bộ ba số $123$ đứng đầu thì số có dạng $overline(123 a b c d)$.

Có $A_(7)^(4) = 840$ cách ốn số $a$, $b$, $c$, $d$ nên có $A_(7)^(4) = 840$ số.

Nếu bộ ba số $123$ không đứng đầu thì số có $4$ vị trí đặt bộ ba số $123$.

Có $6$ cách chọn số đứng đầu và có $A_(6)^(3) = 120$ cách a số $b$, $c$, $d$.

Theo quy tắc nhân có $6 dot 4 dot A_(6)^(3) = 2880$ số

Theo quy tắc cộng có $840 + 2880 = 3720$ số.

TH2: Số cần lập có bộ ba số $321$.

Do vai trò của bộ ba số $123$ và $321$ như nhau nên có $2 lr(( 840 + 2880 )) = 7440$
]))

#section([BÀI TOÁN 2: XẾP PHẦN TỬ KHÔNG CẠNH NHAU VÀ BÀI TOÁN VÁCH NGẮN], badge: "LT")

#item(4, source-id: "bai-4", writing-lines: 5, [
Có $6$ học sinh và $2$ thầy giáo được xếp thành hàng ngang. Hỏi có bao nhiêu cách xếp sao cho hai thầy giáo không đứng cạnh nhau?

#choices(([30240 cách.], [720 cách.], [362880 cách.], [1440 cách.]), columns: 4)
], solution: solution-text([
#strong[Chọn A]

Xếp 8 người thành hàng ngang có $P_(8)$ cách.

Xếp 8 người thành hàng ngang sao cho 2 thầy giáo đứng cạnh nhau có $7 dot 2 ! dot 6 !$ cách.

Vậy số cách xếp cần tìm là: $P_(8) - 7 dot 2 ! dot 6 ! = 30240$ cách.
]))

#item(5, source-id: "bai-5", writing-lines: 5, [
Từ các chữ số $0$, $2$, $3$, $5$, $6$, $8$ có thể lập được bao nhiêu số tự nhiên gồm $6$ chữ số đôi một khác nhau trong đó hai chữ số $0$ và $5$ không đứng cạnh nhau.

#choices(([$384$.], [$120$.], [$216$.], [$600$.]), columns: 4)
], solution: solution-text([
Số các số có $6$ chữ số được lập từ các chữ số $0$, $2$, $3$, $5$, $6$, $8$ là $6 ! - 5 !$.

Số các số có chữ số $0$ và $5$ đứng cạnh nhau: $2 dot 5 ! - 4 !$.

Số các số có chữ số $0$ và $5$ không đúng cạnh nhau là: $6 ! - 5 ! - lr(( 2 dot 5 ! - 4 ! )) = 384$.
]))

#item(6, source-id: "bai-6", writing-lines: 6, [
Có bao nhiêu cách sắp xếp 10 viên bi đỏ và 10 viên bi xanh vào 1 hàng sao không có 2 viên bi nào cùng màu đứng gần nhau?
], solution: solution-text([
Ta đánh số vị trí của hàng bằng các số 1 đến 20. Vì các viên bi cùng màu không đứng gần nhau nên các viên bi cùng màu được đánh số cùng chẵn hoặc cùng lẻ.

Cách sắp xếp 10 viên bị đỏ vào 10 vị trí cùng chẵn hoặc cùng lẻ có 10! cách.

Cách sắp xếp 10 viên bị đỏ vào 10 vị trí cùng chẵn hoặc cùng lẻ có 10! cách.

Vậy có tất cả 2.10! 10! cách sắp xếp 10 viên bi đỏ và 10 viên bi xanh vào 1 hàng sao cho không có 2 viên bi nào cùng màu đứng gần nhau.
]))

#item(7, source-id: "bai-7", writing-lines: 6, [
Có bao nhiêu cách sắp xếp cho 5 học sinh nam và 3 học sinh nữ ngồi quanh một bàn tròn sao cho không có hai học sinh nữ nào cạnh nhau? (Nếu có hai cách sắp xếp mà cách xếp này quay quanh vòng tròn được cách sắp xếp kia thì ta coi chỉ là một cách sắp xếp).
], solution: solution-text([
Giả sử đã xếp chỗ cho 5 học sinh nam. Vì ba học sinh nữ không ngồi cạnh nhau nên họ được chọn 3 trong năm vị trí xen kẽ giữa các họ sinh nam, số cách chọn là $A_(5)^(3)$. Vì hai cách xếp vị trí cho 8 người với cùng một thứ tự quanh bàn tròn được coi là một nên ta có thể chọn trước vị trí cho một học sinh nam nào đó, số hoán vị của 4 học sinh nam còn lại vào các vị trí là 4!

Theo quy tắc nhân, số khả năng phải tìm là 4!$A_(5)^(3) = 1440$ (cách)

Vậy số cách xếp thỏa mãn là: 1440 cách.
]))

#let item = item.with(question-gap: (de: 4.5mm, de-cach: 4mm, dap-an: 4.5mm).at(variant))

#item(8, source-id: "bai-8", writing-lines: 8, [
Xếp $6$ bạn học sinh nam và $3$ bạn học sinh nữ $A "," B "," C$ ngồi trên một hàng ngang có $9$ ghế sao cho mỗi ghế có đúng một học sinh.

a. Số cách xếp chỗ ngồi cho $9$ học sinh đó sao cho mỗi bạn nữ ngồi giữa hai học sinh nam?

b. Số cách xếp chỗ ngồi cho $9$ học sinh đó sao cho không có 2 bạn nữ nào ngồi cạnh nhau?
], solution: solution-text([
a. Xếp $6$ học sinh nam có $6 !$ cách xếp.

Giữa $6$ học sinh nam có $5$ khoảng trống.

Chọn 3 khoảng trống trong 5 khoảng trống trên và xếp $3$ học sinh nữ $A "," B "," C$ vào có: $A_(5)^(3)$ cách.

Vậy số cách xếp thỏa mãn yêu cầu là: $6 ! dot A_(5)^(3) = 43200$ cách.

a. Xếp $6$ học sinh nam có $6 !$ cách xếp.

$6$ học sinh nam có $7$ khoảng trống (tính cả 2 khoảng trống 2 đầu).

Chọn 3 khoảng trống trong 7 khoảng trống trên và xếp $3$ học sinh nữ $A "," B "," C$ vào có: $A_(7)^(3)$ cách.

Vậy số cách xếp thỏa mãn yêu cầu là: $6 ! dot A_(7)^(3) = 151200$ cách.
]))

#item(9, source-id: "bai-9", writing-lines: 6, [
Có bao nhiêu số tự nhiên có tám chữ số trong đó có ba chữ số $0$, không có hai chữ số $0$ nào đứng cạnh nhau và các chữ số khác chỉ xuất hiện nhiều nhất một lần.

#choices(([$786240$.], [$846000$.], [$907200$.], [$151200$.]), columns: 4, marked: if variant == "dap-an" { "D" })
], solution: solution-text([
Chọn ra $5$ chữ số khác $0$ trong $9$ chữ số (từ $1$ đến $9$) và sắp xếp chúng theo thứ tự có $A_(9)^(5)$ cách.

Để hai chữ số $0$ không đứng cạnh nhau ta có $6$ vị trí để xếp (do $5$ chữ số vừa chọn tạo ra $6$ vị trí).

Do chữ số $0$ không thể xếp ở đầu nên còn $5$ vị trí để xếp số $0$.

Khi đó xếp 3 số $0$ vào $5$ vị trí nên có $C_(5)^(3)$ cách.

Vậy có $A_(9)^(5) C_(5)^(3) = 151200$ số cần tìm.
]))

#item(10, source-id: "bai-10", writing-lines: 9, [
Từ $2$ chữ số $1$ và $8$ lập được bao nhiêu số tự nhiên có $8$ chữ số sao cho không có $2$ chữ số $1$ đứng cạnh nhau?

#choices(([$54$.], [$110$.], [$55$.], [$108$.]), columns: 4, marked: if variant == "dap-an" { "C" })
], solution: solution-text([
#strong[TH1:] Có $8$ chữ số $8$: Có 1 số

#strong[TH2]: Có $1$ chữ số $1$, $7$ chữ số $8$: Có $8$ cách xếp chữ số $1$ nên có $8$ số.

#strong[TH3:] Có $2$ chữ số $1$, $6$ chữ số $8$.

Xếp $6$ số $8$ ta có $1$ cách.

Từ 6 số $8$ ta có có 7 chỗ trống để xếp $2$ số $1$.

Nên ta có: $C_(7)^(2) = 21$ số.

#strong[TH4:] Có $3$ chữ số $1$, $5$ chữ số $8$.

Tương tự #strong[TH3], từ $5$ chữ số $8$ ta có 6 chỗ trống để xếp $3$ chữ số $1$.

Nên có: $C_(6)^(3) = 20$ số.

#strong[TH5:] Có 4 chữ số $1$, 4 chữ số $8$.

Từ 4 chữ số 8 ta có $5$ chỗ trống để xếp $4$ chữ số $1$.

Nên có: $C_(5)^(4) = 5$.

Vậy có: $1 + 8 + 21 + 20 + 5 = 55$ số.
]))

#let item = item.with(solution-title-above: 4mm, solution-title-below: 4mm)

#section([BÀI TẬP VỀ NHÀ], badge: "BT")

#[
#show "Lời giải": it => [#it:]
#item(1, source-id: "ve-nha-1", writing-lines: 4, [
Tính số cách sắp xếp $6$ nam sinh và $4$ nữ sinh vào một dãy ghế hàng ngang có $10$ chỗ ngồi sao cho các nữ sinh luôn ngồi cạnh nhau.

#choices(([$10 !$.], [$7 ! × 4 ! .$], [$6 ! × 4 ! .$], [$6 ! × 5 ! .$]), columns: 4)
], solution: solution-text(spacing: 6.5mm, [
#strong[Chọn B]

Sắp xếp $4$ nữ sinh vào $4$ ghế: $4 !$ cách.

Xem $4$ nữ sinh lập thành nhóm X, sắp xếp nhóm X cùng với $6$ nam sinh: có $7 !$ cách

vậy có $7 ! × 4 !$ cách sắp xếp.
]))
]

#item(2, source-id: "ve-nha-2", writing-lines: 6, [
Có một con mèo vàng, $1$ con mèo đen, $1$ con mèo nâu, 1 con mèo trắng, 1 con mèo xanh, 1 con mèo tím. Xếp 6 con mèo thành hàng ngang vào $6$ cái ghế, mỗi ghế một con. Hỏi có bao nhiêu cách xếp chỗ sao cho mèo vàng và mèo đen ở cạnh nhau.

#choices(([$720$.], [$120$.], [$144$.], [$240$.]), columns: 4)
], solution: solution-text(spacing: 6.5mm, [
#strong[Chọn D]

Số cách xếp con mèo vàng và con mèo đen ở cạnh nhau là: $2$.

Xem nhóm con mèo vàng và đen này là một phần tử, cùng với $1$ con mèo nâu, 1 con mèo trắng, 1 con mèo xanh, 1 con mèo tím, ta được $5$ phần tử. Xếp $5$ phần tử này là: $5 !$.

Vậy có: $2 dot 5 ! = 240$.
]))

#item(3, source-id: "ve-nha-3", writing-lines: 7, [
Sắp xếp năm bạn học sinh An, Bình, Chi, Dũng, Lệ vào một chiếc ghế dài có 5 chỗ ngồi. Hỏi có bao nhiêu cách sắp xếp sao cho bạn An và bạn Dũng không ngồi cạnh nhau?

#choices(([$24$.], [$72$.], [$12$.], [$48$.]), columns: 4)
], solution: solution-text(spacing: 6.5mm, [
#strong[Chọn B]

\+) Xếp $5$ bạn vào $5$ chỗ ngồi có $5 !$ cách.

\+) Xếp An và Dũng ngồi cạnh nhau có $2$ cách. Xem An và Dũng là $1$ phần tử cùng với $3$ bạn còn lại là $4$ phần tử xếp vào $4$ chỗ. Suy ra số cách xếp $5$ bạn sao cho An và Dũng luôn ngồi cạnh nhau là: $2 dot 4 !$ cách.

Vậy số cách xếp $5$ bạn vào $5$ ghế sao cho An và Dũng không ngồi cạnh nhau là:

$5 ! - 2 dot 4 ! = 72$.
]))

#item(4, source-id: "ve-nha-4", writing-lines: 6, [
Có $3$ viên bi đen khác nhau, $4$ viên bi đỏ khác nhau, $5$ viên bi xanh khác nhau. Hỏi có bao nhiêu cách xếp các viên bi trên thành dãy sao cho các viên bi cùng màu ở cạnh nhau?

#choices(([$345600$.], [$518400$.], [$725760$.], [$103680$.]), columns: 4)
], solution: solution-text(spacing: 6.5mm, [
Số cách xếp $3$ viên bi đen khác nhau thành một dãy bằng: $3 !$.

Số cách xếp $4$ viên bi đỏ khác nhau thành một dãy bằng: $4 !$.

Số cách xếp $5$ viên bi đen khác nhau thành một dãy bằng: $5 !$.

Số cách xếp $3$ nhóm bi thành một dãy bằng: $3 !$.

Vậy số cách xếp thỏa yêu cầu đề bài bằng $3 ! dot 4 ! dot 5 ! dot 3 ! = 103680$ cách.
]))

#item(5, source-id: "ve-nha-5", writing-lines: 4, [
Có bao nhiêu cách xếp 5 sách Văn khác nhau và 7 sách Toán khác nhau trên một kệ sách dài nếu các sách Văn phải xếp kề nhau?

#choices(([$5 ! dot 8 !$.], [$5 ! dot 7 !$.], [$2 dot 5 ! dot 7 !$.], [$12 !$.]), columns: 4)
], solution: solution-text(spacing: 6.5mm, [
#strong[Chọn A]

Vì các sách Văn phải xếp kề nhau nên ta xem $5$ cuốn sách Văn là một phần tử.

Xếp $7$ cuốn sách toán lên kệ có $7 !$ cách.

Giữa $7$ cuốn sách Toán có 8 khoảng trống, ta xếp phần tử chứa $5$ cuốn sách Văn vào $8$ vị trí đó có $8$ cách.

$5$ cuốn sách Văn có thể hoán đổi vị trí cho nhau ta được $5 !$ cách.

Vậy số cách sắp xếp thỏa mãn yêu cầu bài toán là: $8 dot 7 ! dot 5 ! = 8 ! dot 5 !$.
]))

#item(6, source-id: "ve-nha-6", writing-lines: 8, [
Xếp $6$ chữ số $1$, $1$, $2$, $2$, $3$, $4$ thành hàng ngang sao cho hai chữ số giống nhau thì không xếp cạnh nhau. Hỏi có bao nhiêu cách

#choices(([$bold(120)$ cách.], [$bold(96)$ cách.], [$bold(180)$ cách.], [$bold(84)$ cách.]), columns: 4)
], solution: solution-text(spacing: 3.85mm, [
#strong[Chọn D.]

#text(font: "Liberation Serif", weight: "bold", style: "italic")[Ta cần dùng kiến thức về hoán vị lặp và bài toán xếp phần tử không cạnh nhau để giải]

Số cách xếp sáu chữ số thành hàng một cách tùy ý là $frac(6 !, 2 ! dot 2 !) = 180$.

\*) Tìm số cách xếp sáu chữ số sao cho có hai chữ số giống nhau đứng cạnh nhau

\+) TH1: Số cách xếp sao cho có hai chữ số $1$ đứng cạnh nhau $frac(5 !, 2 !) = 60$.

\+) TH2: Số cách xếp sao cho có hai chữ số $2$ đứng cạnh nhau $frac(5 !, 2 !) = 60$.

\+) TH3: Số cách xếp sao cho có hai chữ số $1$ đứng cạnh nhau và hai chữ số $2$ đứng cạnh nhau: $4 ! = 24$

Vậy số cách xếp hai chữ số giống nhau đứng cạnh nhau là $60 + 60 - 24 = 96$.

$⇒$ Số cách xếp không có hai chữ số giống nhau nào đứng cạnh nhau là $180 - 96 = 84$.
]))

#item(7, source-id: "ve-nha-7", writing-lines: 8, [
Xếp ngẫu nhiên 10 học sinh gồm 2 học sinh lớp 12A, 3 học sinh lớp 12B và 5 học sinh lớp 12C thành một hàng ngang. Xác suất để 10 học sinh trên không có 2 học sinh cùng lớp đứng cạnh nhau bằng

#choices(([$frac(11, 630)$], [$frac(1, 126)$], [$frac(1, 105)$], [$frac(1, 42)$]), columns: 4)
], solution: solution-text(spacing: 3.85mm, [
#strong[Chọn A]

$n lr(( Ω )) = 10 !$

Gọi $H$ là biến cố “không có 2 học sinh cùng lớp đứng cạnh nhau”

\+ Đầu tiên xếp 5 học sinh lớp 12C thì có $5 !$ cách xếp

\+ Giữa 5 học sinh lớp C và ở hai đầu có 6 khoảng trống

TH1: Xếp 5 học sinh của hai lớp A và B vào 4 khoảng trống ở giữa và 1 khoảng trống ở 1 đầu thì có $2 dot 5 !$ cách xếp

TH2: Xếp 5 học sinh vào 4 khoảng trống giữa 5 học sinh lớp C sao cho có đúng một khoảng trống có 2 học sinh thuộc 2 lớp A, B thì có $2 ! dot 2 dot 3 dot 4 !$ cách xếp.

Suy ra, $n lr(( H )) = 5 ! lr(( 2 dot 5 ! + 2 ! dot 2 dot 3 dot 4 ! )) ⇒ p lr(( H )) = frac(11, 630) .$
]))

#item(8, source-id: "ve-nha-8", writing-lines: 7, [
Một chồng sách gồm 4 quyển sách Toán khác nhau, 3 quyển sách Vật Lý khác nhau, 5 quyển sách Hóa Học khác nhau. Hỏi có bao nhiêu cách xếp các quyển sách trên thành một hàng ngang sao cho

a) Các quyển sách cùng môn thì đứng cạnh nhau.

b) Các quyển sách toán đứng gần nhau.
], solution: solution-text(spacing: 3.85mm, [
a) Xếp 4 quyển sách toán thành một nhóm đứng gần nhau có $P_(4) = 4 ! = 24$ cách xếp.

Xếp 3 quyển sách Vật Lí thành một nhóm gần nhau có $P_(3) = 3 ! = 6$ cách xếp

Xếp 5 quyển sách Hóa Học thành một nhóm gần nhau có $P_(5) = 5 ! = 120$ cách xếp.

Xếp 3 nhóm sách trên lên giá sách có $P_(3) = 3 ! = 6$ cách xếp.

Vậy có 24.6.120.6 = 103680 cách xếp các cuốn sách cùng môn thì đứng cạnh nhau.

b) Xếp 4 quyển sách Toán thành một nhóm đứng gần nhau có $P_(4) = 4 ! = 24$ cách xếp.

Coi nhóm sách Toán là một quyển sách lớn, xếp quyển sách lớn đó và 8 quyển sách còn lại có $P_(9) = 9 !$ cách xếp.

Vậy có $24 dot 9 ! = 8709120$ cách xếp các cuốn sách Toán đứng gần nhau.
]))

#item(9, source-id: "ve-nha-9", writing-lines: 8, [
Trên giá sách dài có 5 quyển sách Toán, 4 quyển sách Văn và 3 quyển sách Tiếng Anh. Các quyển sách đều khác nhau. Hỏi có bao nhiêu cách sắp xếp các quyển sách trên sao cho:

a) Các quyển sách xếp một cách tuỳ ý?

b) Các quyển sách xếp theo từng môn liền nhau?

c) Các quyển sách xếp theo từng môn và sách Toán xếp ở giữa?
], solution: solution-text(spacing: 3.85mm, [
a) Trên giá sách có tổng cộng: $5 + 4 + 3 = 12$ quyển sách.

Mỗi một cách xếp tuỳ ý các quyển sách trên giá là một hoán vị của 12 phần tử.

Vậy có $P_(12) = 12 ! = 479001600$ cách xếp.

b) Xem mỗi loại sách là một khối thống nhất (“buộc” mỗi loại thành 1 bó), ta có $3 !$ cách xếp 3 khối này. Có $5 !$ cách xếp sách Toán, có $4 !$ cách xếp sách Văn, có $3 !$ cách xếp sách Tiếng Anh.

Theo quy tắc nhân : có $3 ! dot 5 ! dot 4 ! dot 3 ! = 103680$ cách xếp.

c) Xem mỗi loại sách là một khối thống nhất (như trên), ta có $2 !$ cách xếp 2 môn còn lại ở hai bên sách Toán.

Ứng với mỗi cách, có $5 !$ cách xếp sách Toán, có $4 !$ cách xếp sách Văn, có $3 !$ cách xếp sách Tiếng Anh.

Theo quy tắc nhân: có $2 ! dot 5 ! dot 4 ! dot 3 ! = 34560$ cách xếp.
]))

#item(10, source-id: "ve-nha-10", writing-lines: 4, [
Có bao nhiêu cách sắp xếp $5$ viên bi đỏ khác nhau và $5$ viên bi đen khác nhau thành một dãy sao cho hai viên bi cùng màu không xếp cạnh nhau?
], solution: solution-text(spacing: 5.1mm, [
Sắp xếp 5 bi đỏ, có 5! cách.

Chọn vị trí để sắp xếp bi đen xen giữa các bi đỏ, có 2 cách (bi đen đứng đầu hoặc bi đỏ đứng đầu).

Sắp xếp 5 bi đen vào vị trí đã chọn, có 5! cách.

Vậy số cách sắp xếp thỏa mãn yêu cầu bài toán là 5!.2.5! = 28800 cách.
]))

#item(11, source-id: "ve-nha-11", writing-lines: 6, [
Một trường trung học phổ thông có 4 học sinh giỏi khối 12, có 5 học sinh giỏi khối 11, có 6 học sinh giỏi khối 10. Hỏi có bao nhiêu cách sắp xếp 15 học sinh trên thành một hàng ngang để đón đoàn đại biểu, nếu:

a) Các học sinh được xếp bất kì.

b) Các học sinh trong cùng một khối phải đứng kề nhau.
], solution: solution-text(spacing: 5.1mm, [
a) Mỗi cách sắp xếp 15 học sinh thành một hàng ngang là một hoán vị của 15 phần tử.

Vậy có $15 !$ cách xếp 15 học sinh thành một hàng ngang.

b) Xếp các khối có 3! cách xếp.

Xếp các bạn trong khối 12 có $4 !$ cách.

Xếp các bạn trong khối 11 có $5 !$ cách.

Xếp các bạn trong khối 10 có $6 !$ cách.

Theo quy tắc nhân có $3 ! dot 4 ! dot 5 ! dot 6 ! = 12441600$ cách xếp thỏa yêu cầu.
]))

#item(12, source-id: "ve-nha-12", writing-lines: 4, [
Hỏi có bao nhiêu cách xếp 5 cặp vợ chồng ngồi xung quanh một chiếc bàn tròn, sao cho mỗi bà đều ngồi cạnh chồng của mình?
], solution: solution-text(spacing: 5.1mm, [
Ta tiến hành xếp chỗ ngồi theo hai công đoạn.

Xếp 5 cặp vợ chồng ngồi quanh bàn tròn, có (5 – 1)! = 4! cách xếp (bài toán hoán vị bàn tròn).

Mỗi cặp vợ chồng đổi chổ cho nhau có 1 cách xếp mới nên có 2#super[5] cách .

Theo quy tắc nhân có 4!.2#super[5] = 768 cách.
]))

#item(13, source-id: "ve-nha-13", writing-lines: 10, [
Xếp 5 bạn nam và 5 bạn nữ thành một hàng dọc. Hỏi có bao nhiêu cách xếp:

a) Nam nữ đứng xen kẻ

b) Nữ luôn đứng cạnh nhau

c) Không có 2 nam nào đứng cạnh nhau
], solution: solution-text(spacing: 3.85mm, [
a) #strong[Trường hợp 1:] Bạn nam đứng đầu có 5 cách chọn, kế đến là bạn nữ có 5 cách chọn, kế đến là bạn nam có 4 cách chọn, kế đến là 1 bạn nữ có 4 cách chọn , ... cuối cùng xếp 1 bạn nữ có 1 cách chọn.

Suy ra tổng số cách xếp 5!.5! cách .

#strong[Trường hợp 2:] Bạn nữ đứng đầu, xếp hoàn toàn tương tự như trường hợp 1, suy ra tổng số cách sếp của trường hợp này là 5!.5!

Kết luận theo quy tắc cộng tổng số cách xếp nam nữ xen kẽ nhau là $5 ! dot 5 ! + 5 ! dot 5 ! = 28 800$ cách

b) Gọi nhóm bạn nữ là nhóm X. Số cách xếp 5 bạn nam và X là 6! cách

ứng với mỗi cách xếp trên có 5! cách xếp 5 bạn nữ trong nhóm X .

Theo quy tắc nhân có $6 ! dot 5 ! = 86400$ cách xếp .

c) Bước đầu tiên xếp 5 bạn nữ đứng kề nhau có 5! cách xếp. Để các bạn nam không đứng kế nhau ta xen các bạn nam vào giữa các bạn nữ.

Giữa 5 bạn nữ có 4 vị trí và thêm 2 vị trí đầu và cuối, tổng cộng có 6 vị trí để xếp 5 bạn nam. Chọn 5 vị trí trong 6 vị trí để xếp các bạn nam có $A_(6)^(5)$ cách.

Theo quy tắc nhân có $5 ! dot A_(6)^(5) = 86400$ cách xếp thỏa yêu cầu bài toán .
]))

#item(14, source-id: "ve-nha-14", writing-lines: 12, [
Cho một bàn dài có 10 ghế và 10 học sinh trong đó có 5 học sinh nữ. Hỏi có bao nhiêu cách sắp xếp chỗ ngồi cho 10 học sinh sao cho:

a) Nam, nữ ngồi xen kẽ nhau ?

b) Những học sinh cùng giới thì ngồi cạnh nhau ?
], solution: solution-text(spacing: 3.85mm, [
a) #strong[Cách 1:] Xếp 5 học sinh nam ngồi vào vị trí chẵn có $5 !$ cách, sau đó xếp 5 học sinh nữ vào 5 vị trí còn lại có $5 !$ cách $⇒$ có $5 ! dot 5 !$ cách.

#strong[Cách 2:] Xếp 5 học sinh nam ngồi vào vị trí lẻ có $5 !$ cách, sau đó xếp 5 học sinh nữ vào 5 vị trí còn lại có $5 !$ cách $⇒$ có $5 ! dot 5 !$ cách.

Vậy tất cả có $2 dot 5 ! dot 5 ! = 28800$ cách.

b) Xem 5 nam là 1 tổ và 5 nữ là một tổ, ta có 2 tổ. Xếp 2 tổ ngồi vào bàn ta có $2 !$ cách.

Đổi chỗ 5 nam cho nhau có $5 !$ cách, đổi chỗ 5 nữ cho nhau có $5 !$ cách.

Vậy ta có $2 ! dot 5 ! dot 5 ! = 28800$ cách.
]))

#let item = item.with(question-gap: (de: 7.5mm, de-cach: 4mm, dap-an: 3mm).at(variant))

#item(15, source-id: "ve-nha-15", writing-lines: 9, [
Có $6$ học sinh và $3$ thầy giáo $A$, $B$, $C$. Hỏi có bao nhiêu cách xếp chỗ $9$ người đó ngồi trên một hàng ngang có $9$ chỗ sao cho mỗi thầy giáo ngồi giữa hai học sinh.

#choices(([$4320$.], [$90$.], [$43200$.], [$720$.]), columns: 4, marked: if variant == "dap-an" { "C" })
], solution: solution-text(spacing: 3.85mm, [
Sắp $6$ học sinh thành một hàng ngang, giữa $6$ học sinh có $5$ khoảng trống, ta chọn $3$ khoảng trống và đưa $3$ giáo viên vào được cách sắp thỏa yêu cầu bài toán.

Vậy tất cả có : $6 ! dot A_(5)^(3) = 43200$ cách.
]))

#item(16, source-id: "ve-nha-16", writing-lines: 7, [
Có bao nhiêu số gồm 7 chữ số khác nhau đôi một được lập bằng cách dùng 7 chữ số $"1,2" "," "3,4" "," "5,7" "," 9$ sao cho hai chữ số chẵn không đứng liền nhau?

#choices(([3600.], [1440.], [5040.], [4320.]), columns: 4, marked: if variant == "dap-an" { "A" })
], solution: solution-text(spacing: 3.85mm, [
Dùng 7 chữ số đã cho, ta lập được tất cả $7 !$ số có 7 chữ số.

Trong đó số các số có 2 chữ số chẵn đứng liền nhau là $2 dot 6 !$ số.

Vậy: số cần tìm có $7 ! - ( 2 dot 6 ! ) = 3600$ số.
]))

#item(17, source-id: "ve-nha-17", writing-lines: 6, [
Một nhóm học sinh gồm $4$ học sinh nam và $5$ học sinh nữ. Hỏi có bao nhiêu cách sắp xếp $9$ học sinh trên thành $1$ hàng dọc sao cho nam nữ đứng xen kẽ?
], solution: solution-text(spacing: 3.85mm, [
Xếp $4$ học sinh nam thành hàng dọc có $4 !$ cách xếp.

Giữa $4$ học sinh nam có $5$ khoảng trống ta xếp các bạn nữ vào vị trí đó nên có $5 !$ cách xếp.

Theo quy tắc nhân có $4 ! 5 ! = 2880$ cách xếp thoả mãn bài ra.
]))

#item(18, source-id: "ve-nha-18", writing-lines: 6, [
Có bao nhiêu cách sắp xếp 5 bạn nam và 5 bạn nữ ngồi xung quanh một bàn tròn sao cho nam và nữ ngồi xen kẽ?
], solution: solution-text(spacing: 3.85mm, [
Chọn 1 bạn nam ngồi cố định vào 1 vị trí, 9 bạn còn lại sẽ hoán vị xung quanh bạn này theo nguyên tắc là nam nữ xen kẽ. Khi đó, các bạn nam còn lại sẽ ở vị trí mang số $3,5,7,9$ và nữ sẽ ở vị trí số 2, 4, 6, 8, 10 (theo chiều kim đồng hồ). Ở mỗi vị trí của mình, các nam và nữ được hoán vị cho nhau. Do đó, có $1 dot 4 ! dot 5 ! = 2880$ cách sắp xếp.
]))

#let item = item.with(solution-title-above: 3mm, solution-title-below: 3mm)

#item(19, source-id: "ve-nha-19", writing-lines: 16, [
Cho tập $S = lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 ";" 6 \})$. Xét tính đúng sai của các khẳng định sau:

a) Có $6 dot 6 !$ số tự nhiên có 7 chữ số đôi một khác nhau được lấy từ tập $S$.

b) Có $144$ số tự nhiên có 7 chữ số đôi một khác nhau được lấy từ tập $S$ sao cho 3 chữ số 1, 2, 3 luôn đứng cạnh nhau

c) Có $6 !$ số tự nhiên có 6 chữ số khác nhau được lấy từ tập $S without lr(\{ 0 \})$

d) Có $3 dot 5 dot 5 !$ số tự nhiên có 7 chữ số đôi một khác nhau sao cho số đó là số chẵn
], solution: solution-text(spacing: 3.4mm, [
#strong[a) Đúng:] Gọi số cần tìm có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7))$ trong đó $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6) ";" a_(7) ∈ S$

Chọn $a_(1) ( a_(1) ≠ 0 )$: có $6$ cách chọn

Ta có: $a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6) ";" a_(7)$ có số cách chọn là số hoán vị của 6 phần tử: $6 !$

Vậy có $6 dot 6 !$ số

b) Sai: Gọi số cần tìm có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7))$ trong đó $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6) ";" a_(7) ∈ S$

#strong[TH1:] Chọn $a_(1) ";" a_(2) ";" a_(3) ∈ lr(\{ 1 ";" 2 ";" 3 \})$,$( a_(1) ≠ 0 )$ có $3 !$ cách chọn

Chọn $a_(4) ";" a_(5) ";" a_(6) ";" a_(7)$ có số cách chọn là số hoán vị của 4 phần tử còn lại: $4 !$ cách chọn

Do vậy ta được $3 !$.$4 !$=144 số

#strong[TH2:] Các số $1 ";" 2 ";" 3$ nằm ở ba trong 4 vị trí $a_(4) ";" a_(5) ";" a_(6) ";" a_(7)$ có: $4 dot 3 dot 2 = 24$ cách sắp xếp

Chọn $a_(1) ∈ lr(\{ 4 ";" 5 ";" 6 \})$ có: 3 cách chọn

Còn 3 vị trí còn lại có số cách chọn là số hoán vị của 3 phần tử còn lại từ tập $S$: $3 !$ cách chọn

Do vậy ta có: $24 dot 3 dot 3 ! = 432$ số

Tổng cộng có 576 số

c) Đúng: Gọi số cần tìm có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6))$ trong đó $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6) ∈ S without lr(\{ 0 \})$

Ta có: $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6)$ có số cách chọn là số hoán vị của 6 phần tử: $6 !$

Do vậy ta có $6 !$ số

d) Sai: Gọi số cần tìm có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7))$ trong đó $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6) ";" a_(7) ∈ S$

TH1: Chọn $a_(7) = 0$: có 1 cách chọn

Chọn $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6)$ có số cách chọn là số hoán vị của 6 phần tử: $6 !$

Do vậy ta có $6 !$ số

TH2: Chọn $a_(7) ∈ lr(\{ "2,4" "," 6 \})$: có 3 cách chọn

Chọn $a_(1) ( a_(1) ≠ 0 ";" a_(1) ≠ a_(7) )$: có 5 cách chọn

Chọn $a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ";" a_(6)$ có số cách chọn là số hoán vị của 5 phần tử: $5 !$

Do vậy ta có: $3 dot 5 dot 5 !$ số

Vậy tổng có: $6 ! + 3 dot 5 dot 5 !$
]))

#item(20, source-id: "ve-nha-20", writing-lines: 11, [
Sắp xếp $5$ bạn học sinh An, Bình, Chi, Dũng, Lan vào một chiếc ghế dài có 5 chỗ ngồi. Xét tính đúng sai của các khẳng định sau:

a) Có $120$ cách sắp xếp tùy ý.

b) Có $16$ cách sắp xếp sao cho bạn Chi luôn ngồi chính giữa.

c) Có $12$ cách sắp xếp sao cho bạn An và bạn Dũng luôn ngồi ở hai đầu ghế

d) Có $48$ cách sắp xếp sao cho An và Bình ngồi cạnh nhau.
], solution: solution-text(spacing: 3.4mm, [
a) Đúng: Số cách sắp xếp $5$ bạn vào ghế dài 5 chỗ ngồi là: $P_(5) = 5 ! = 120$.

b) Sai: Xếp bạn Chi ngồi giữa có 1 cách.

Số cách xếp 4 bạn sinh An, Bình, Dũng, Lệ vào 4 chỗ còn lại là một hoán vị của 4 phần tử nên có có $4 !$ cách.

Vậy có 24 cách xếp.

c) Đúng: Xếp An và Dũng ngồi hai đầu ghế có $2 !$ cách xếp.

Số cách xếp 3 bạn Bình, Chi, Lệ vào 3 ghế còn lại là một hoán vị của 3 phần tử nên có có $3 !$ cách.

Vậy có $2 ! dot 3 ! = 12$ cách.

d) Đúng: Coi An và Bình là một phần tử, 3 học sinh còn lại mỗi bạn là một phần tử.

Xếp 4 phần tử này vào ghế dài thì có $4 !$ cách

Tương ứng với mỗi cách xếp ở trên thì sẽ có $2 !$ cách xếp An và Bình ngồi cạnh nhau.

Theo quy tắc nhân ta có: $4 ! dot 2 ! = 48$ cách sắp xếp An và Bình ngồi cạnh nhau.
]))

#item(21, source-id: "ve-nha-21", writing-lines: 10, [
Có 5 nam sinh và 3 nữ sinh cần được xếp vào một hàng dọc. Xét tính đúng sai của các khẳng định sau:

a) Có 40320 cách xếp tùy ý.

b) Có 720 cách xếp học sinh cùng giới đứng cạnh nhau.

c) Có 4320 cách xếp học sinh nữ luôn đứng cạnh nhau.

d) Có 2880 cách xếp học sinh nam luôn đứng cạnh nhau.
], solution: solution-text(spacing: 3.4mm, [
a) Đúng: Số cách xếp 8 học sinh theo một hàng dọc: $P_(8) = 8 ! = 40320$ (cách).

b) Sai: Gọi $X$ là nhóm 3 học sinh nữ, $Y$ là nhóm 5 học sinh nam. Số cách xếp trong $X : 3 ! ";"$ số cách xếp trong $Y : 5   ! .$ Số cách hoán đổi $X ","   Y : 2 ! .$

Vậy số cách xếp thỏa mãn đề bài: $3 ! 5 ! 2 ! = 1440$ (cách).

c) Đúng: Gọi $X$ là nhóm 3 học sinh nữ. Khi ấy số cách xếp trong $X : 3 ! .$ Số cách xếp nhóm $X$ với 5 học sinh nam: 6 !.

Vậy số cách xếp thỏa mãn đề bài: $3 ! 6 ! = 4320$(cách).

d) Đúng: Gọi $X$ là nhóm 5 học sinh nam. Khi ấy số cách xếp trong $X :   5 ! .$ Số cách xếp nhóm $X$ với 3 học sinh nữ: 4 !.

Vậy số cách xếp thỏa mãn đề bài: $5 ! 4 ! = 2880$(cách).
]))

#item(22, source-id: "ve-nha-22", writing-lines: 10, [
An và Bình cùng 7 bạn khác rủ nhau đi xem bóng đá. Cả 9 bạn được xếp vào 9 ghế theo hàng ngang. Xét tính đúng sai của các khẳng định sau:

a) Có 5040 cách xếp chỗ ngồi.

b) Có 40320 cách xếp bạn An ngồi chính giữa.

c) Có 80640 cách xếp An và Bình ngồi cạnh nhau.

d) Có 282240 cách xếp An và Bình không ngồi cạnh nhau.
], solution: solution-text(spacing: 3.4mm, [
a) Sai: Xếp tùy ý 9 bạn lên hàng ghé nằm ngang, ta có $9 ! = 362880$ (cách).

b) Đúng: Xếp bạn An ngồi chính giữa, hoán vị 8 bạn còn lại ta có $8 ! = 40320$ (cách).

c) Đúng: Xếp chỗ cho An và Bình ngồi cạnh nhau (thành nhóm $X$), số cách xếp trong $X$ là 2 !.

Số cách xếp nhóm $X$ với 7 người còn lại (ta xem là hoán vị của 8 phần từ), số cách xếp là 8 !.

Số cách xếp hàng thỏa mãn là $2 ! 8 ! = 80640$ (cách).

d) Đúng: Số cách xếp 9 bạn vào 9 chỗ là 9 ! cách. Vậy số cách xếp để An và Binh không ngồi cạnh nhau là: $9 ! - 2 ! 8 ! = 282240$ (cách).
]))

#item(23, source-id: "ve-nha-23", writing-lines: 10, [
Xếp $5$ học sinh nam và $2$ học sinh nữ vào một ghế dài. Xét tính đúng sai của các khẳng định sau:

a) Có $5040$ cách xếp ngẫu nhiên.

b) Có $240$ cách xếp để học sinh cùng giới ngồi cạnh nhau.

c) Có $240$ cách xếp để $2$ học sinh nữ ngồi ở $2$ đầu ghế.

d) Có $3600$ cách xếp để $2$ học sinh nữ không ngồi cạnh nhau.
], solution: solution-text(spacing: 3.4mm, [
a) Đúng: Số cách xếp ngẫu nhiên $7$ học sinh không kể nam nữ lên ghế là: $P_(7) = 5040$.

b) Sai: Các học sinh cùng giới ngồi cạnh nhau, ta coi các bạn nam là nhóm A, các bạn nữ là nhóm B. Xếp $2$ nhóm này lên ghế có: $2 ! = 2$ cách.

Hoán vị $5$ học sinh nam có: $5 ! = 120$ cách

Hoán vị $2$ học sinh nữ có: $2 ! = 2$ cách

Vậy số cách xếp để học sinh cùng giới ngồi cạnh nhau là $2 dot 120 dot 2 = 480$ cách.

c) Đúng: Xếp $2$ học sinh nữ vào $2$ đầu ghế có: $2 ! = 2$ cách.

Xếp $5$ học sinh nam vào $5$ vị trí ở giữa có: $5 ! = 120$ cách

Vậy số cách xếp để $2$ học sinh nữ ngồi ở $2$ đầu ghế là $2 dot 120 = 240$ cách.

d) Đúng: Để $2$ học sinh nữ ngồi cạnh nhau ta coi $2$ học sinh nữ là nhóm A

Xếp nhóm $A$ và $5$ học sinh nam ghế có: $6 ! = 720$ cách.

Hoán vị $2$ học sinh nữ có: $2 ! = 2$ cách

Vậy số cách xếp để $2$ học sinh nữ ngồi cạnh nhau là $720 dot 2 = 1440$ cách.

Suy ra xếp $7$ học sinh vào ghế, số cách xếp để $2$ học sinh nữ không ngồi cạnh nhau là

$5040 - 1440 = 3600$.
]))

#item(24, source-id: "ve-nha-24", writing-lines: 7, [
Từ các chữ số $1$, $2$,$3$,$4$,$5$, $6$ lập được bao nhiêu số tự nhiên gồm tám chữ số sao cho trong mỗi số đó có đúng ba chữ số $1$, các chữ số còn lại đôi một khác nhau và hai chữ số chẵn không đứng cạnh nhau?
], solution: solution-text(spacing: 3.4mm, [
Bước 1: ta xếp các số lẻ: có các số lẻ là $1$, $1$, $1$,$3$,$5$ vậy có $frac(5 !, 3 !)$ cách xếp.

Bước 2: ta xếp 3 số chẵn $2$,$4$,$6$ xen kẽ 5 số lẻ trên có 6 vị trí để xếp 3 số vậy có $A_(6)^(3)$ cách xếp.

Vậy có $frac(5 !, 3 !) dot A_(6)^(3) = 2400$ thỏa mãn yêu cầu bài toán.
]))

#item(25, source-id: "ve-nha-25", writing-lines: 13, [
Xếp 7 bạn nam và 6 bạn nữ thành một hàng ngang. Xét tính đúng sai của các khẳng định sau:

a) Có $13 !$ cách sắp xếp các bạn thành 1 hàng ngang

b) Nam nữ đứng xen kẻ thì có $7 ! dot 6 !$ cách sắp xếp.

b) Nữ luôn đứng cạnh nhau thì có 3628800 cách sắp xếp.

c) Có $7 ! dot A_(8)^(6)$ cách xếp không có 2 nữ nào đứng cạnh nhau.
], solution: solution-text(spacing: 3.4mm, [
a) Đúng: Có 13 bạn nên có 13! Cách xếp 13 bạn thành 1 hàng ngang

b) Sai: #strong[Trường hợp 1:] Bạn nam đứng đầu có 7 cách chọn, kế đến là bạn nữ có 6 cách chọn, kế đến là bạn nam có 6 cách chọn, kế đến là 1 bạn nữ có 5 cách chọn,. cuối cùng xếp 1 bạn nữ có 1 cách chọn. Suy ra tổng số cách xếp $7 ! dot 6 !$ cách.

#strong[Trường hợp 2:] Bạn nữ đứng đầu, xếp hoàn toàn tương tự như trường hợp 1, suy ra tổng số cách sếp của trường hợp này là 6!.7!

Kết luận theo quy tắc cộng tổng số cách xếp nam nữ xen kẽ nhau là 7!.6! + 6!.7! = 2.$7 ! dot 6 !$

c) Sai: Gọi nhóm bạn nữ là nhóm X. Số cách xếp 7 bạn nam và X là 8! cách

ứng với mỗi cách xếp trên có 6! cách xếp 6 bạn nữ trong nhóm X.

Theo quy tắc nhân có 8!.6! = 29030400 cách xếp.

d) Đúng: Bước đầu tiên xếp 7 bạn nam đứng kề nhau có 7! cách xếp. Để các bạn nữ không đứng kế nhau ta xen các bạn nữ vào giữa các bạn nam, giữa 7 bạn nam có 6 vị trí và thêm 2 vị trí đầu và cuối, tổng cộng có 8 vị trí để xếp 6 bạn nữ. Chọn 6 vị trí trong 8 vị trí để xếp các bạn nam, có $A_(8)^(6)$ cách.

Theo quy tắc nhân có $7 ! dot A_(8)^(6)$ cách xếp thỏa yêu cầu bài toán.
]))

]
