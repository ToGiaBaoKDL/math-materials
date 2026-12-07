#import "/templates/lesson.typ": lesson-section, theory-box
#import "/templates/components.typ": choices
#import "/templates/theme.typ": palette

#let solution-text(body) = {
  set par(spacing: 5.5mm)
  body
}

#let material(item, variant) = [

#lesson-section([I. Hoán vị vòng tròn], badge: "LT")

#theory-box[

Cho $n$ phần tử khác nhau. Số cách xếp n phần tử quanh một bàn tròn là: $lr(( n - 1 )) !$

#strong[Chú ý:] Hai cách sắp xếp mà cách xếp này quay quanh vòng tròn được cách sắp xếp kia thì ta chỉ coi là một cách sắp xếp.

]

#item(1, source-id: "bai-1", writing-lines: 3, [
Có bao nhiêu cách sắp chỗ ngồi cho $6$ người vào $6$ ghế xếp xung quanh một bàn tròn, nếu không có sự phân biệt giữa các ghế này?
], solution: solution-text([
Vì bàn tròn không phân biệt đầu cuối nên để xếp $6$ người ngồi quanh một bàn tròn ta cố định $1$ người và xếp $5$ người còn lại quanh người đã cố định. Vậy có $P_(5) = 5 ! = 120$ cách xếp
]))

#item(2, source-id: "bai-2", writing-lines: 7, [
Trả lời các câu hỏi sau:

a) Hỏi có bao nhiêu cách xếp 6 cặp vợ chồng ngồi xung quanh một chiếc bàn tròn, sao cho nam và nữ ngồi xen kẽ nhau?

b) Hỏi có bao nhiêu cách xếp 6 cặp vợ chồng ngồi xung quanh một chiếc bàn tròn, sao cho mỗi bà đều ngồi cạnh chồng của mình?
], solution: solution-text([
a) Ta tiến hành xếp chỗ ngồi theo hai công đoạn.

Xếp 6 nam ngồi quanh bàn tròn, có $lr(( 6 - 1 )) ! = 5 !$ cách xếp.

Ta xem 6 người nam vừa xếp là 6 vách ngăn, vì 6 người nam ngồi quanh bàn tròn nên có 6 khoảng trống để xếp 6 người nữ nên có 6! cách xếp.

Theo quy tắc nhân có 5!.6! = 86400 cách.

b) Ta tiến hành xếp chỗ ngồi theo hai công đoạn.

Xếp 6 người chồng ngồi quanh bàn tròn, có (6 – 1)! = 5! cách xếp (Vì vợ ngồi gần chồng).

Mỗi cặp vợ chồng có hai cách đổi chỗ cho nhau, nên sáu cặp có $2^6$ cách xếp.

Theo quy tắc nhân có $5! dot 2^6 = 7680$ cách.
]))

#lesson-section([II. Hoán vị lặp], badge: "LT")

#theory-box[

Cho $n$ phần tử, trong đó: Có $n_(1)$ phần tử giống nhau, $n_(2)$ phần tử khác giống nhau, …, $n_(k)$ phần tử khác giống nhau ($n = n_(1) + n_(2) + dots.h + n_(k)$). Khi đó, ta có số hoán vị của $n$ phần tử trên là: $frac(n !, n_(1) ! n_(2) ! dots.h n_(k) !)$.

]

#item(3, source-id: "bai-3", writing-lines: 4, [
Từ các chữ số $2$, $3$, $4$ lập được bao nhiêu số tự nhiên có $9$ chữ số, trong đó chữ số $2$ có mặt $2$ lần, chữ số $3$ có mặt $3$ lần, chữ số $4$ có mặt $4$ lần?

#choices(([$1260$.], [$40320$.], [$120$.], [$1728$.]), columns: 4, marked: if variant == "dap-an" { "A" }, marked-color: palette.heading)
], solution: solution-text([
#strong[Cách 1:]

Chọn vị trí cho $2$ chữ số $2$ có $C_(9)^(2)$ cách.

Chọn vị trí cho $3$ chữ số $3$ có $C_(7)^(3)$ cách.

Chọn vị trí cho $4$ chữ số $4$ có $C_(4)^(4)$ cách.

Vậy số các số tự nhiên thỏa yêu cầu bài toán là $C_(9)^(2) C_(7)^(3) C_(4)^(4) = 1260$ số.

#strong[Cách 2:] Dùng hoán vị lặp: $frac(9 !, 2 ! dot 3 ! dot 4 !) = 1260$
]))

#item(4, source-id: "bai-4", writing-lines: 8, [
Có bao nhiêu số tự nhiên có 5 chữ số được lập từ các số $0 "," 1 "," 2 "," 3 "," 4 "," 5 "," 6 "," 7 "," 8$. Trong đó chữ số 3 có mặt đúng 2 lần. Các chữ số khác, nếu có mặt, chỉ xuất hiện 1 lần?
], solution: solution-text([
#strong[Cách 1:]

\- Xét TH 1 số $3$ đứng đầu, khi đó số $3$ thứ $2$ có $4$ cách chọn và ba vị trí còn lại có $A_(8)^(3)$ cách chọn

Nếu 1 số 3 đứng đầu thì có: $4 A_(8)^(3)$ cách

\- Xét TH 2 không có số $3$ đứng đầu tiên, khi đó

\+ Có $C_(4)^(2)$ cách chọn $2$ số $3$ vào hai vị trí trong$4$ vị trí còn lại.

\+ Có $7$ cách chọn vào vị trí đầu tiên

\+ Có $A_(7)^(2)$ (Chọn $2$ số khác vị trí đầu và số $3$) cách chọn vào $2$ vị trí còn lại

Nếu không có số $3$ đứng đầu thì có $7 dot C_(4)^(2) dot A_(7)^(2)$.

Như vậy có $4 A_(8)^(3) + 7 C_(4)^(2) dot A_(7)^(2) = 3108$ số.

#strong[Cách 2:] Dùng hoán vị lặp

\- Lấy thêm 3 chữ số từ tập các chữ số $0 "," 1 "," 2 "," 4 "," 5 "," 6 "," 7 "," 8$, thành lập số với 2 chữ số 3 (chữ số 0 có thể đứng đầu) ta có: $C_(8)^(3) dot frac(5 !, 2 !)$ số

\- Xét số có chữ số 0 đứng đầu: Lấy thêm 2 chữ số từ tập các chữ số $1 "," 2 "," 4 "," 5 "," 6 "," 7 "," 8$, thành lập số với 2 chữ số 3 ta có: $C_(7)^(2) dot frac(4 !, 2 !)$

\- Đáp số: $C_(8)^(3) dot frac(5 !, 2 !)$ - $1 dot C_(7)^(2) dot frac(4 !, 2 !)$ = 3108 số
]))

#item(5, source-id: "bai-5", writing-lines: 9, [
Từ 3 chữ số 2, 3, 4 có thể tạo ra được bao nhiêu số tự nhiên gồm 5 chữ số, trong đó có đủ mặt 3 chữ số nói trên.
], solution: solution-text([
#strong[Cách 1:]

Các tập hợp các chữ số sử dụng:

#align(center, grid(columns: 2, column-gutter: 7mm, row-gutter: 1mm, [$s_(1) = \{ 2 "," 3 "," 4 "," 2 "," 2 \}$], [$s_(2) = \{ 2 "," 3 "," 4 "," 2 "," 3 \}$], [$s_(3) = \{ 2 "," 3 "," 4 "," 2 "," 4 \}$], [$s_(4) = \{ 2 "," 3 "," 4 "," 3 "," 3 \}$], [$s_(5) = \{ 2 "," 3 "," 4 "," 3 "," 4 \}$], [$s_(6) = \{ 2 "," 3 "," 4 "," 4 "," 4 \}$]))

#align(center, table(columns: (8mm,) * 5, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], []))

$∗$ xét tập $s_(1)$ :xét hộc có 5 ô trống

Bước 1: Chọn 3 vị trí trong 5 vị trí xếp chữ số 2, có $C_(5)^(3)$ cách. Bước 2: 2 vị trí còn lại xếp hai chữ số 3 và 4, có 2! Cách.

Vậy ta có $C_(5)^(3) dot 2 ! = 20$ số

Tương tự cho $s_(4) "," s_(6)$ mỗi trường hợp ta có 20 số

$∗$ $s_(2) = \{ 2 "," 3 "," 4 "," 2 "," 3 \}$ xét hộc 5 ô trống:

#align(center, table(columns: (8mm,) * 5, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], []))

Bước 1: Chọn 2 vị trí trong 5 vị trí để xếp hai chữ số 2, có $C_(5)^(2)$ cách. Bước 2: Chọn 2 vị trí trong 3 vị trí còn lại để xếp hai chữ số 3, có $C_(3)^(2)$ cách. Vị trí còn lại xếp chữ số 4.

Vậy ta có $C_(5)^(2) dot C_(3)^(2) dot 1 = 30$ số

Tương tự cho $s_(3) "," s_(5)$ mỗi trường hợp ta có 30 số .

Theo quy tắc cộng ta có $3 dot 20 + 3 dot 30 = 150$ số.

#strong[Cách 2:]

Trường hợp 1: Số có 5 chữ số, trong đó có 1 chữ số có mặt đúng ba lần, 2 chữ số còn lại mỗi chữ có mặt đúng một lần. (Dạng $overline(a a a b c)$ chữ số a có mặt 3 lần, 2 chữ số b và c có mặt đúng 1 lần).

Bước 1: Chọn 3 vị trí trong 5 vị trí để xếp chữ số a, có $C_(5)^(3)$ cách. Bước 2: Xếp 2 chữ số còn lại vào 2 vị trí còn lại có 2! Cách. Vậy có $C_(5)^(3) dot 2 ! = 20$ số chữ số a có mặt đúng 3 lần.

Tương tự cho chữ số b có mặt đúng 3 lần, và chữ số c có mặt đúng 3 lần.

Các khả năng xảy ra của trường hợp 1: 20.3 = 60 số.

Trường hợp 2: Số có 5 chữ số, trong đó có 2 chữ số có mặt đúng 2 lần, chữ số còn lại có mặt đúng một lần. (Dạng $overline(a a b b c)$)

Bước 1: Chọn 2 vị trí trong 5 vị trí để xếp chữ số a, có $C_(5)^(2)$ cách. Bước 2: Chọn 2 vị trí trong 3 vị trí còn lại để xếp 2 chữ số b, có $C_(3)^(2)$ cách. Vị trí còn lại xếp chữ số c, có 1 cách. Vậy có $C_(5)^(2) dot C_(3)^(2) = 30$ số trong đó có 2 chữ số a, 2 chữ số b và 1 chữ số c.

Hoàn toàn tương tự cho trường hợp : có 2 chữ số a và 2 chữ số c. Có 2 chữ số b và 2 chữ số c.

Các khả năng xảy ra của trường hợp 2: 30.3 = 90 số.

Kết luận có: 60 + 90 = 150 số thỏa yêu cầu.

#strong[Cách 3:] Dùng hoán vị lặp

Các tập hợp các chữ số sử dụng:

#align(center, grid(columns: 2, column-gutter: 7mm, row-gutter: 1mm, [$s_(1) = \{ 2 "," 3 "," 4 "," 2 "," 2 \}$], [$s_(2) = \{ 2 "," 3 "," 4 "," 2 "," 3 \}$], [$s_(3) = \{ 2 "," 3 "," 4 "," 2 "," 4 \}$], [$s_(4) = \{ 2 "," 3 "," 4 "," 3 "," 3 \}$], [$s_(5) = \{ 2 "," 3 "," 4 "," 3 "," 4 \}$], [$s_(6) = \{ 2 "," 3 "," 4 "," 4 "," 4 \}$]))

Có 3 tập số mà 1 phần tử được lặp lại 3 lần và 3 tập số mà có 2 phần tử mà mỗi phần tử lặp lại 2 lần. Vậy có: $frac(5 !, 3 !) dot 3 + frac(5 !, 2 ! dot 2 !) dot 3 = 150$ số
]))

#item(6, source-id: "bai-6", writing-lines: 8, [
Có bao nhiêu số tự nhiên gồm 4 chữ số, sao cho không có chữ số nào lặp lại đúng 3 lần.
], solution: solution-text([
#strong[Cách 1:]

Gọi $n = overline(a_(1) a_(2) a_(3) a_(4))$ là số tự nhiên cần lập.

Bước 1: Tìm các số n có bốn chữ số (không chú ý đến điều kiện không có chữ số nào lặp lại đúng 3 lần)

Ta có: 9 cách chọn $a_(1)$ ($a_(1) ≠ 0$). Mỗi chữ số $a_(2) "," a_(3) "," a_(4)$ mỗi số có 10 cách chọn.

Do đó ta có $9 dot 10 ^(3) = 9000$ số có 4 chữ số.

Xét các trường hợp có 1 chữ số lặp lại đúng 3 lần.

Trường hợp 1: Số 0 lặp lại 3 lần. Bắt buộc ba chữ số 0 phải ở vị trí $a_(2) a_(3) a_(4)$, có 1 cách xếp. Chọn 1 số trong 9 số còn lại để xếp vào vị trí a#sub[1] có 9 cách. Vậy có 9 số có ba chữ số 0.

Trường hợp 2: Mỗi số trong các số từ $overline(1 "," 9)$ lặp lại 3 lần. Không mất tính tổng quát giả sử chữ số a lập lại 3 lần, với $a ∈ lr(\{ 1 "," 2 "," 3 "," 4 "," 5 "," 6 "," 7 "," 8 "," 9 \})$.

Bước 1: Chọn 3 trong 4 vị trí của $overline(a_(1) a_(2) a_(3) a_(4))$ để xếp chữ số a, có $C_(4)^(3)$ cách.

Bước 2: Chọn 1 chữ số trong 9 chữ số còn lại (bỏ số a), để xếp vào vị trí còn lại, có 9 cách.

Theo quy tắc nhân có $C_(4)^(3) dot 9 = 36$ số, nhưng trong những số này, có những số có chữ số 0 đứng vị trí a#sub[1]. Trường hợp $a_(1) = 0$ thì 3 vị trí còn lại xếp chữ số a, có 1 cách.

Trong trường hợp 2 có 36 – 1 = 35 số thỏa yêu cầu.

Vậy có $9 + 35 dot 9 = 324$ số có 4 chữ số, trong đó có một chữ số lặp lại đúng 3 lần.

Kết luận vậy có 9000 – 324 = 8676 số có 4 chữ số trong đó không có chữ số nào lặp lại đúng ba lần.

#strong[Cách 2:] Dùng hoán vị lặp và phần bù

\- Số các số tự nhiên gồm 4 chữ số là: $9 dot 10 ^(3) = 9000$

\- Ta đi tính trường hợp có chữ số lặp lại 3 lần:

\+ Xét trường hợp chữ số 0 lặp lại 3 lần, khi đó chữ số 0 sẽ đứng ở 3 vị trí cuối, chữ số đầu sẽ nhận các giá trị từ 1 đến 9, vậy trường hợp này ta có 9 số.

\+ Xét trường hợp một trong các chữ số 1, 2,…,9 xuất hiện 3 lần. Giả sử chữ số 1 hiện 3 lần, khi đó ta số cách là: $C_(9)^(1) dot frac(4 !, 3 !) - 1$ . Vậy trường hợp này có: $lr(( C_(9)^(1) dot frac(4 !, 3 !) - 1 )) dot 9 = 315$ số

\- Vậy đáp số: $9000 - 9 - 315 = 8676$ số.
]))

#lesson-section([BÀI TẬP VỀ NHÀ], badge: "BT")

#item(1, source-id: "ve-nha-1", writing-lines: 2, [
Có bao nhiêu cách sắp xếp 10 người vào một bàn tròn (Nếu có hai cách sắp xếp mà cách xếp này quay quanh vòng tròn được cách sắp xếp kia thì ta coi chỉ là một cách sắp xếp).
], solution: solution-text([
Đáp án: 9!
]))

#item(2, source-id: "ve-nha-2", writing-lines: 4, [
Có bao nhiêu cách sắp xếp 5 bạn nam và 5 bạn nữ ngồi xung quanh một bàn tròn sao cho nam và nữ ngồi xen kẽ?
], solution: solution-text([
Chọn 1 bạn nam ngồi cố định vào 1 vị trí, 9 bạn còn lại sẽ hoán vị xung quanh bạn này theo nguyên tắc là nam nữ xen kẽ. Khi đó, các bạn nam còn lại sẽ ở vị trí mang số 3,5,7,9 và nữ sẽ ở vị trí số 2, 4, 6, 8, 10 (theo chiều kim đồng hồ). Ở mỗi vị trí của mình, 4 bạn nam có thể hoán vị cho nhau và 5 bạn nữ có thể hoán vị cho nhau. Do đó, có $1 dot 4 ! dot 5 ! = 2880$ cách sắp xếp.
]))

#item(3, source-id: "ve-nha-3", writing-lines: 4, [
Có bao nhiêu cách sắp xếp cho 5 học sinh nam và 3 học sinh nữ ngồi quanh một bàn tròn sao cho không có hai học sinh nữ nào cạnh nhau? (Nếu có hai cách sắp xếp mà cách xếp này quay quanh vòng tròn được cách sắp xếp kia thì ta coi chỉ là một cách sắp xếp).
], solution: solution-text([
\- Xếp chỗ cho 5 học sinh nam quanh bàn tròn, ta chọn trước vị trí cho một học sinh nam nào đó, số hoán vị của 4 học sinh nam còn lại vào các vị trí là 4!

\- Vì ba học sinh nữ không ngồi cạnh nhau nên họ được chọn 3 trong năm vị trí xen kẽ giữa các học sinh nam, số cách chọn là $A_(5)^(3)$.

\- Theo quy tắc nhân, số khả năng phải tìm là  $4! dot A_(5)^(3) = 1440$ (cách)

Vậy số cách xếp thỏa mãn là: 1440 cách.
]))

#item(4, source-id: "ve-nha-4", writing-lines: 3, [
Từ tập $A = lr(\{ 1 ";" 2 ";" 3 ";" 4 ";" 5 \})$ có thể lập được bao nhiêu số có $8$ chữ số sao cho chữ số $2$ xuất hiện $4$ lần, còn các chữ số khác xuất hiện một lần.

#choices(([$120$.], [$840$.], [$576$.], [$1680$.]), columns: 4, marked: if variant == "dap-an" { "D" }, marked-color: palette.heading)
], solution: solution-text([
#strong[Cách 1:] Chọn $4$ trong $8$ vị trí để xếp số $2$: có $C_(8)^(4)$ cách chọn.

Xếp các chữ số $1 ";" 3 ";" 4 ";" 5$ vào $4$ vị trí còn lại: có $4 !$ cách chọn.

Vậy có $C_(8)^(4) dot 4 ! = 1680$ (số).

#strong[Cách 2:] Dùng hoán vị lặp: $frac(8 !, 4 !) = 1680$ số
]))

#item(5, source-id: "ve-nha-5", writing-lines: 3, [
Từ $X = lr(\{ 1 "," 2 "," 3 \})$ có thể lập được bao nhiêu số có 5 chữ số mà chữ số 1 có mặt đúng 3 lần, còn các chữ số khác có mặt đúng 1 lần?

#choices(([60.], [10.], [20.], [30.]), columns: 4, marked: if variant == "dap-an" { "C" }, marked-color: palette.heading)
], solution: solution-text([
#strong[Cách 1:]

Xem số phải lập như một dãy có 5 ô trống.

Đặt số 2 vào có 5 cách.

Đặt số 3 vào có 4 cách.

Đặt 3 chữ số 1 vào có 1 cách.

Vậy có 20 cách.

#strong[Cách 2:] Dùng hoán vị lặp: $frac(5 !, 3 !) = 20$ số
]))

#item(6, source-id: "ve-nha-6", writing-lines: 6, [
Từ các chữ số của tập $A = lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 \})$ lập được bao nhiêu số tự nhiên gồm 7 chữ số trong đó chữ số 2 xuất hiện đúng ba lần, các chữ số còn lại đôi một khác nhau?

#choices(([31203.], [12600.], [181440.], [27000]), columns: 4, marked: if variant == "dap-an" { "D" }, marked-color: palette.heading)
], solution: solution-text([
#strong[Cách 1:] Chọn D

\*Ý tưởng: Đầu tiên, ta chọn 7 chữ số gồm 3 chữ số 2 và 4 chữ số bất kì từ tập $lr(\{ 0 ";" 1 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 \})$ rồi xếp vào 7 vị trí. Sau đó, ta trừ đi những trường hợp mà chữ số 0 đứng đầu.

Bước 1: Ta xếp 3 chữ số 2 vào 3 trong 7 vị trí $⇒$ Có $C_(7)^(3)$ cách.

Chọn 4 chữ số còn lại từ tập $lr(\{ 0 ";" 1 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 \})$ và xếp vào 4 vị trí còn lại$⇒$ Có $A_(7)^(4)$ cách.

Bước 2: Chọn chữ số đầu tiên bên trái là 0.

Ta xếp 3 chữ số 2 vào 3 trong 6 vị trí còn lại $⇒$ Có $C_(6)^(3)$ cách 3 chữ số còn lại có $A_(6)^(3)$ cách chọn.

Kết luận: tổng cộng có $C_(7)^(3) × A_(7)^(4) - C_(6)^(3) × A_(6)^(3) = 27000$ số tự nhiên thỏa mãn đề bài.

#strong[Cách 2:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu: Lấy 4 chữ số từ 7 chữ số 0;1;3;4;5;6;7 kết hợp với 3 chữ số 2 ta lập được: $C_(7)^(4) dot frac(7 !, 3 !)$ số

\- Xét chữ số 0 đứng đầu: Lấy 3 chữ số từ 6 chữ số 1;3;4;5;6;7 kết hợp với 3 chữ số 2 ta lập được: $C_(6)^(3) dot frac(6 !, 3 !)$ số

\- Vậy tất cả lập được: $C_(7)^(4) dot frac(7 !, 3 !)$ - $C_(6)^(3) dot frac(6 !, 3 !)$= 27000 số theo yêu cầu bài toán.
]))

#item(7, source-id: "ve-nha-7", writing-lines: 5, [
Từ các chữ số $0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5$ có thể lập được bao nhiêu số tự nhiên gồm $8$ chữ số trong đó chữ số $1$ xuất hiện 3 lần, các chữ số còn lại xuất hiện đúng $1$ lần.
], solution: solution-text([
Gọi $overline(n) = overline(a_(1) a_(2) dots.h a_(8))$ thỏa mãn đề bài.

#strong[Cách 1:]

TH1: Nếu $a_(1) = 1$ thì có $C_(7)^(2)$ cách sắp $2$ chữ số $1$ vào $7$ vị trí $overline(a_(2) dots.h a_(8))$.

Có $5 !$ cách sắp $5$ chữ số $0 ";" 2 ";" 3 ";" 4 ";" 5$.

Trường hợp này có $C_(7)^(2) dot 5 !$ số.

TH2: Nếu $a_(1) ≠ 1$ thì có $C_(7)^(3)$ cách sắp $3$ chữ số $1$ vào $7$ vị trí $overline(a_(2) dots.h a_(8))$.

Có $4$ cách chọn $a_(1)$, có $4 !$ cách sắp $4$ còn lại.

Trường hợp này có $C_(7)^(3) dot 4 dot 4 !$ số.

Vậy có $C_(7)^(2) dot 5 ! + C_(7)^(3) dot 4 dot 4 ! = 5880$ số.

#strong[Cách 2:]

Có $C_(8)^(3) dot 5 !$ số có $8$ chữ số tính cả $a_(1) = 0$. Trong đó có $C_(7)^(3) dot 4 !$ số có $a_(1) = 0$.

Vậy có $C_(8)^(3) dot 5 ! - C_(7)^(3) dot 4 ! = 5880$.

#strong[Cách 3:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu ta lập được: $frac(8 !, 3 !)$ số.

\- Xét chữ số 0 đứng đầu ta lập được: $1 dot frac(7 !, 3 !)$ số

\- Vậy tất cả lập được: $frac(8 !, 3 !) - 1 dot frac(7 !, 3 !) = 5880$ số theo yêu cầu bài toán.
]))

#item(8, source-id: "ve-nha-8", writing-lines: 4, [
Từ các chữ số $1$, $2$,$3$,$4$,$5$, $6$ lập được bao nhiêu số tự nhiên gồm tám chữ số sao cho trong mỗi số đó có đúng ba chữ số $1$, các chữ số còn lại đôi một khác nhau và không có hai chữ số chẵn nào đứng cạnh nhau?
], solution: solution-text([
Bước 1: Dùng hoán vị lặp ta xếp các số lẻ $1$, $1$, $1$,$3$,$5$ có $frac(5 !, 3 !)$ cách xếp.

Bước 2: 5 số lẻ đã xếp tạo ra 6 khoảng trống, ta xếp 3 số chẵn $2$,$4$,$6$ xen kẽ 5 số lẻ nên có 6 vị trí để xếp 3 số chẵn, vậy có $A_(6)^(3)$ cách xếp.

Vậy có $frac(5 !, 3 !) dot A_(6)^(3) = 2400$ thỏa mãn yêu cầu bài toán.
]))

#item(9, source-id: "ve-nha-9", writing-lines: 6, [
Có bao nhiêu số tự nhiên có 7 chữ số có nghĩa, biết rằng chữ số 2 có mặt đúng 2 lần, chữ số 3 có mặt đúng 3 lần, các chữ số còn lại có mặt không quá một lần?
], solution: solution-text([
#strong[Cách 1:]

Bước 1: Chọn 2 vị trí trong 7 vị trí để xếp hai chữ số 2, có $C_(7)^(2)$ cách.

Bước 2: Chọn 3 vị trí trong 5 vị trí còn lại để xếp ba chữ số 3, có $C_(5)^(3)$ cách.

Bước 3: Chọn 2 số trong 8 số còn lại là {0, 1, 4, 5, 6, 7, 8, 9} để xếp vào hai vị trí còn lại có $A_(8)^(2)$ cách chọn.

Theo quy tắc nhân có $C_(7)^(2) dot C_(5)^(3) dot A_(8)^(2)$ số thỏa mãn, nhưng trong những số này có những số có chữ số 0 đứng vị trí đầu tiên.

Trường hợp chữ số 0 đứng vị trí đầu tiên.

Bước 1: Chọn 2 vị trí trong 6 vị trí để xếp hai chữ số 2, có $C_(6)^(2)$ cách.

Bước 2: Chọn 3 vị trí trong 4 vị trí còn lại để xếp ba chữ số 3, có $C_(4)^(3)$ cách.

Bước 3: Chọn 1 số trong 7 số còn lại là {1, 4, 5, 6, 7, 8, 9} để xếp vào một vị trí còn lại có 7 cách chọn.

Theo quy tắc nhân có $C_(6)^(2) dot C_(4)^(3) dot 7 = 420$ số có chữ số 0 đứng vị trí đầu tiên.

Kết luận có $C_(7)^(2) dot C_(5)^(3) dot A_(8)^(2) - C_(6)^(2) dot C_(4)^(3) dot 7 = 11340$ số thỏa mãn yêu cầu.

#strong[Cách 2:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu: Lấy 2 chữ số từ 8 chữ số 0;1;4;5;6;7;8;9 kết hợp với 2 chữ số 2 và 3 chữ số 3 ta lập được: $C_(8)^(2) dot frac(7 !, 2 ! dot 3 !)$ số

\- Xét chữ số 0 đứng đầu: Lấy 1 chữ số từ 7 chữ số 1;4;5;6;7;8;9 kết hợp với 2 chữ số 2 và 3 chữ số 3 ta lập được: $1 dot C_(7)^(1) frac(6 !, 2 ! dot 3 !)$ số

\- Vậy tất cả lập được: $C_(8)^(2) dot frac(7 !, 2 ! dot 3 !)$ - $1 dot C_(7)^(1) frac(6 !, 2 ! dot 3 !)$= 11340 số theo yêu cầu bài toán.
]))

#item(10, source-id: "ve-nha-10", writing-lines: 9, [
Từ các chữ số 0; 1; 2; 3; 4 có thể lập được bao nhiêu số:

a) Có 8 chữ số sao cho chữ số 1 có mặt 3 lần, chữ số 4 có mặt 2 lần, các chữ số còn lại có mặt đúng một lần.

b) Có 9 chữ số sao cho chữ số 0 có mặt 2 lần, chữ số 2 có mặt 3 lần, chữ số 3 có mặt 2 lần các chữ số còn lại có mặt đúng một lần.
], solution: solution-text([
a)

#strong[Cách 1:]

#align(center, table(columns: (8mm,) * 8, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], [], [], [], []))

Xếp số vào 8 ô trống thỏa yêu cầu đề bài.

Bước 1: Chọn 3 ô trong 8 ô để xếp 3 chữ số 1, có $C_(8)^(3)$ cách.

Bước 2: Chọn 2 ô trong 5 ô còn lại để xếp 2 chữ số 4, có $C_(5)^(2)$ cách.

Bước 3: Xếp 3 chữ số số còn lại vào 3 ô còn lại, có $3 !$ cách.

Vậy có $C_(8)^(3) dot C_(5)^(2) dot 3 !$ số thỏa yêu cầu, nhưng có những số có chữ số 0 đứng vị trí đầu tiên.

Trường hợp số 0 ở ô thứ nhất.

Bước 1: Chọn 3 ô trong 7 ô còn lại, xếp 3 chữ số 1, có $C_(7)^(3)$ cách.

Bước 2: Chọn 2 ô trong 4 ô còn lại, xếp 2 chữ số 4, có $C_(4)^(2)$ cách.

Bước 3: Xếp hai chữ số còn lại vào 2 ô còn lại, có $2 !$ cách.

Vậy có: $C_(7)^(3) dot C_(4)^(2) dot 2 !$ số mà chữ số 0 ở vị trí đầu tiên.

Kết luận có: $C_(8)^(3) dot C_(5)^(2) dot 3 ! - C_(7)^(3) dot C_(4)^(2) dot 2 ! = 2940$ số thỏa yêu cầu.

#strong[Cách 2:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu ta lập được: $frac(8 !, 3 ! dot 2 !)$ số.

\- Xét chữ số 0 đứng đầu ta lập được: $1 dot frac(7 !, 3 ! dot 2 !)$ số

\- Vậy tất cả lập được: $frac(8 !, 3 ! dot 2 !) - 1 dot frac(7 !, 3 ! dot 2 !) = 2940$ số theo yêu cầu bài toán.

b)

#strong[Cách 1:]

#align(center, table(columns: (8mm,) * 10, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], [], [], [], [], [], []))

Xếp số vào 9 ô trống thỏa yêu cầu đề bài:

Bước 1: Chọn 2 ô trong 8 ô (bỏ ô đầu tiên) để xếp hai chữ số 0, có $C_(8)^(2)$ cách chọn.

Bước 2: Chọn 3 ô trong 7 ô còn lại để xếp ba chữ số 2, có $C_(7)^(3)$ cách.

Bước 3: Chọn 2 ô trống trong 4 ô còn lại để xếp 2 chữ số 3, có $C_(4)^(2)$ cách chọn.

Bước 4: Hai ô còn lại xếp 2 chữ số còn lại, có 2! Cách xếp.

Theo quy tắc nhân có:

$C_(8)^(2) dot C_(7)^(3) dot C_(4)^(2) dot 2 ! = 11760$ số thỏa yêu cầu bài toán.

#strong[Cách 2:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu ta lập được: $frac(9 !, 2 ! dot 3 ! dot 2 !)$ số.

\- Xét chữ số 0 đứng đầu ta lập được: $1 dot frac(8 !, 3 ! dot 2 !)$ số

\- Vậy tất cả lập được: $frac(9 !, 2 ! dot 3 ! dot 2 !) - 1 dot frac(8 !, 3 ! dot 2 !) = 11760$ số theo yêu cầu bài toán.
]))

#item(11, source-id: "ve-nha-11", writing-lines: 4, [
Từ các chữ số 1; 2; 3; 4; 5; 6; 7; 8 có thể lập được bao nhiêu số có 12 chữ số trong đó chữ số 5 có mặt đúng 2 lần; chữ số 6 có mặt đúng 4 lần, các chữ số còn lại có mặt đúng một lần.
], solution: solution-text([
#strong[Cách 1:]

#align(center, table(columns: (8mm,) * 12, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], [], [], [], [], [], [], [], []))

Xếp số vào 12 ô trống thỏa yêu cầu bài toán:

Bước 1: Chọn 2 ô trong 12 ô để xếp hai chữ số 5, có $C_(12)^(2)$ cách.

Bước 2: Chọn 4 ô trong 10 ô còn lại để xếp 4 chữ số 6, có $C_(10)^(4)$ cách.

Bước 3: 6 ô còn lại được xếp bởi 6 chữ số còn lại, có 6! Cách xếp.

Theo quy tắc nhân có:$C_(12)^(2) dot C_(10)^(4) dot 6 ! = 9979200$ số thỏa yêu cầu đề bài.

#strong[Cách 2:] Dùng hoán vị lặp: $frac(12 !, 2 ! dot 4 !) = 9979200$ số thỏa mãn.
]))

#item(12, source-id: "ve-nha-12", writing-lines: 5, [
Từ các chữ số 0; 1; 2; 3; 4; 5 có thể lập được bao nhiêu số có 8 chữ số trong đó chữ số 5 có mặt 3 lần, các chữ số còn lại có mặt đúng một lần.
], solution: solution-text([
#strong[Cách 1:]

#align(center, table(columns: (8mm,) * 8, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], [], [], [], []))

Xếp số vào 8 ô trống thỏa yêu cầu đề:

Bước 1: Chọn 3 ô trong 8 ô để xếp ba chữ số 5, có $C_(8)^(3)$ cách.

Xếp năm chữ số còn lại vào năm ô trống có $5!$ cách. Nếu cố định chữ số 0 ở đầu thì có $C_7^3 dot 4!$ cách.

Vậy có: $C_(8)^(3) dot 5 ! - C_(7)^(3) dot 4 ! = 5880$ số thỏa yêu cầu đề bài.

#strong[Cách 2:] Dùng hoán vị lặp

\- Xét chữ số 0 có thể đứng đầu ta lập được: $frac(8 !, 3 !)$ số.

\- Xét chữ số 0 đứng đầu ta lập được: $1 dot frac(7 !, 3 !)$ số

\- Vậy tất cả lập được: $frac(8 !, 3 !) - 1 dot frac(7 !, 3 !) = 5880$ số theo yêu cầu bài toán.
]))

#item(13, source-id: "ve-nha-13", writing-lines: 6, [
Từ các chữ số 1; 2; 3; 4; 5; 6 có thể lập được bao nhiêu số có 7 chữ số trong đó chữ số 4 có mặt đúng 2 lần, các chữ số còn lại có mặt đúng một lần và các số này không bắt đầu bằng số 12.
], solution: solution-text([
#strong[Cách 1:]

#align(center, table(columns: (8mm,) * 7, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [], [], [], [], [], [], []))

Xếp số vào 7 ô thỏa yêu cầu đề:

Bước 1: Chọn 2 ô trong 7 ô để xếp 2 chữ số 4, có $C_(7)^(2)$ cách.

Bước 2: Xếp 5 chữ số còn lại vào 5 ô còn lại có 5! Cách xếp.

Theo quy tắc nhân có :$C_(7)^(2) dot 5 ! = 2520$ số cần tìm, nhưng trong những số này có những số bắt đầu bằng 12.

\*Những số bắt đầu bằng 12:

#align(center, table(columns: (8mm,) * 7, rows: 6mm, align: center + horizon, stroke: 0.6pt + palette.heading, [1], [2], [], [], [], [], []))

Bước 1: Chọn 2 ô trong 5 ô còn lại để xếp 2 chữ số 4, có $C_(5)^(2)$ cách.

Bước 2: Xếp 3 chữ số còn lại gồm $lr(\{ 3 "," 5 "," 6 \})$ vào 3 vị trí còn lại, có 3! Cách.

Vậy có: $C_(5)^(2) dot 3 !$ số bắt đầu bởi 12.

Kết luận: có $C_(7)^(2) dot 5 ! - C_(5)^(2) dot 3 ! = 2460$ thỏa yêu cầu đề bài.

#strong[Cách 2:] Dùng hoán vị lặp và phần bù

\- Từ các chữ số 1; 2; 3; 4; 5; 6 theo hoán vị lặp ta có thể lập được $frac(7 !, 2 !)$ số có 7 chữ số trong đó chữ số 4 có mặt đúng 2 lần, các chữ số còn lại có mặt đúng một lần.

\- Xét trường hợp số lập được bắt đầu bằng 12: ta lập được $frac(5 !, 2 !)$ số.

\- Vậy đáp số: $frac(7 !, 2 !)$-$frac(5 !, 2 !)$= 2460 số.
]))

#item(14, source-id: "ve-nha-14", writing-lines: 8, [
Từ các chữ số 1; 2; 3; 4; 5; 6; 7; 8; 9 có thể lập được bao nhiêu số:

a) Có 8 chữ số sao cho chữ số 1 có mặt 3 lần, chữ số 4 có mặt 2 lần, các chữ số còn lại nếu có mặt thì có mặt không quá 1 lần.

b) Có 10 chữ số sao cho chữ số 1 có mặt 1 lần, chữ số 2 có mặt 3 lần, chữ số 3 có mặt 2 lần các chữ số còn lại nếu có mặt thì có mặt không quá 1 lần.
], solution: solution-text([
a) #strong[Cách 1:] Gọi số cần tìm có dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7) a_(8))$ .

Bước 1: Chọn 3 vị trí trong 8 vị trí để xếp ba chữ số 1, có $C_(8)^(3)$ cách.

Bước 2: Chọn 2 vị trí trong 5 vị trí còn lại để xếp hai chữ số 4, có $C_(5)^(2)$ cách.

Bước 3: Chọn 3 chữ số trong 7 chữ số $lr(\{ 2 "," 3 "," 5 "," 6 "," 7 "," 8 "," 9 \})$ để xếp vào 3 vị trí còn lại, có $A_(7)^(3)$ cách.

Theo quy tắc nhân có: $C_(8)^(3) dot C_(5)^(2) dot A_(7)^(3) = 117600$ số thỏa yêu cầu đề.

#strong[Cách 2:] Dùng hoán vị lặp. Lấy 3 chữ số từ tập 2; 3; 5; 6; 7; 8; 9 kết hợp với 3 chữ số 1 và 2 chữ số 4 ta lập được: $C_(7)^(3) dot frac(8 !, 3 ! dot 2 !) = 117600$ số

b) Gọi số cần tìm có dạng: $overline(a_(1) a_(2) a_(3) a_(4) a_(5) a_(6) a_(7) a_(8) a_(9) a_(10))$ .

Bước 1: Chọn 1 vị trí trong 10 vị trí để xếp chữ số 1, có 10 cách chọn.

Bước 2: Chọn 3 vị trí trong 9 vị trí còn lại để xếp 3 chữ số 2, có $C_(9)^(3)$ cách.

Bước 3: Chọn 2 vị trí trong 6 vị trí còn lại để xếp hai chữ số 3, có $C_(6)^(2)$ cách.

Bước 4: Chọn 4 chữ số trong 6 chữ số $lr(\{ 4 "," 5 "," 6 "," 7 "," 8 "," 9 \})$ để xếp vào 4 vị trí còn lại, có $A_(6)^(4)$ cách.

Theo quy tắc nhân có: $10 dot C_(9)^(3) dot C_(6)^(2) dot A_(6)^(4) = 4536000$ số thỏa yêu cầu đề.

#strong[Cách 2:] Dùng hoán vị lặp. Lấy 4 chữ số từ tập 4; 5; 6; 7; 8; 9 kết hợp với 1 chữ số 1 và 3 chữ số 2 và 2 chữ số 3 ta lập được: $C_(6)^(4) dot frac(10 !, 1 ! 3 ! dot 2 !) = 4536000$ số
]))

]
