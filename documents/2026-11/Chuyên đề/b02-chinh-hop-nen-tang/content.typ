#import "/templates/lesson.typ": lesson-section, theory-box
#import "/templates/theme.typ": palette

#import "/templates/components.typ": choices

#let material(item, variant) = [
  #let options(values, marked: none, colored: false) = {
    show strong: it => if variant == "dap-an" { text(weight: "bold", it.body) } else { it.body }
    choices(values, marked: if variant == "dap-an" { marked }, marked-color: if colored { palette.heading })
  }

#lesson-section([Lý thuyết cơ bản:], badge: "LT")

#theory-box[
  #strong[\- Chỉnh hợp:] Cho tập hợp A gồm $n$ phần tử ($n ≥ 1$). Mỗi cách sắp xếp $k ( 1 ≤ k ≤ n )$ phần tử nào đó của A theo một thứ tự nhất định (quy luật) cho ta được một chỉnh hợp chập $k$ của $n$ phần tử (gọi tắt là chỉnh hợp chập $k$ của A).

  #strong[\- Số chỉnh hợp chập $k$ của A:] $A _(n)^(k) = n ( n - 1 ) ( n - 2 ) . . . ( n - k + 1 ) = frac(n !, lr(( n - k )) !)$
]

#item("1", source-id: "bai-1", [
  Cho tập hợp #emph[$M$] có $10$ phần tử. Số cách chọn ra hai phần tử của #emph[$M$] và sắp xếp thứ tự hai phần tử đó là.

  #options(([$C _(10)^(2)$.], [$A _(10)^(2)$.], [$C _(10)^(2) + 2 !$.], [$A _(10)^(2) + 2 !$.]), marked: "B", colored: true)
], solution: [
  Mỗi cách chọn $2$ phần tử từ $10$ phần tử và sắp xếp theo một thứ tự là một chỉnh hợp chập $2$ của $10$ phần tử.

  Vậy có $A _(10)^(2)$ cách chọn.
])

#item("2", source-id: "bai-2", [
  Từ tập $X = lr(\{ 2\, 3\, 4\, 5\, 6 \})$ có thể lập được bao nhiêu số tự nhiên có ba chữ số mà các chữ số đôi một khác nhau?

  #options(([$60$.], [$125$.], [$10$.], [$6$.]), marked: "A", colored: true)
], solution: [
  Số các số tự nhiên có ba chữ số mà các chữ số đôi một khác nhau được lập từ tập $X$ là số chỉnh hợp chập $3$ của $5$ phần tử $⇒$ số các số cần lập là $A _(5)^(3) = 60$.
])

#item("3", source-id: "bai-3", [
  Số véctơ khác $arrow(0)$ có điểm đầu, điểm cuối là hai trong $6$ đỉnh của lục giác $A B C D E F$ là

  #options(([$P _(6) .$], [$C _(6)^(2) .$], [$A _(6)^(2) .$], [$36 .$]), marked: "C", colored: true)
], solution: [
  Số véc\-tơ khác $arrow(0)$ có điểm đầu, điểm cuối là hai trong $6$ đỉnh của lục giác $A B C D E F$ là $A _(6)^(2)$.
])

#item("4", source-id: "bai-4", [
  Nhân dịp lễ sơ kết học kì I, để thưởng cho ba học sinh có thành tích tốt nhất lớp cô An đã mua $10$ cuốn sách khác nhau và chọn ngẫu nhiên ra $3$ cuốn để phát thưởng cho $3$ học sinh đó mỗi học sinh nhận $1$ cuốn. Hỏi cô An có bao nhiêu cách phát thưởng.

  #options(([#strong[$C _(10)^(3)$].], [#strong[$A _(10)^(3)$].], [#strong[$10 ^(3)$].], [#strong[$3 . C _(10)^(3)$].]), marked: "B", colored: true)
], solution: [
  Chọn ngẫu nhiên $3$ cuốn sách rồi phát cho $3$ học sinh có: $A _(10)^(3)$ cách.
])

#[
  #show "Lời giải": it => [#it.]
#item("5", source-id: "bai-5", [
  Trong một dạ hội cuối năm ở một cơ quan, ban tổ chức phát ra 100 vé xổ số đánh số từ 1 đến 100 cho 100 người. Xổ số có 4 giải: 1 giải nhất, 1 giải nhì, 1 giải ba, 1 giải tư. Kết quả là việc công bố ai trúng giải nhất, giải nhì, giải ba, giải tư. Hỏi có bao nhiêu kết quả có thể nếu biết rằng người giữ vé số 47 trúng một trong bốn giải?

  #options(([$3766437 .$], [$3764637 .$], [$3764367 .$], [$3764376 .$]), marked: "D")
], solution: [
  Nếu người giữ vé số 47 trúng một trong bốn giải thì:

  $•$ Người giữ vé số 47 có 4 cách chọn giải.

  $•$ Ba giải còn lại ứng với một chỉnh hợp chấp 3 của 99 phần tử, do đó ta có $A _(99)^(3) = 941094$ cách.

  Vậy số kết quả bằng $4 × A _(99)^(3) = 4 × 941094 = 3764376$ kết quả.
])
]

#[
  #show "Lời giải": it => [#it.]
#item("6", source-id: "bai-6", [
  Cho tập $A = lr(\{ 0\, 1\, 2\, dots.h\, 9 \}) .$ Số các số tự nhiên có 5 chữ số đôi một khác nhau lấy ra từ tập $A$ là?

  #options(([$30420 .$], [$27162 .$], [$27216 .$], [$30240 .$]), marked: "C")
], solution: [
  Gọi số cần tìm là $overline(a b c d e)\, a ≠ 0$.

  $•$ Chọn $a$ có 9 cách.

  $•$ Chọn $b\, c\, d\, e$ từ 9 số còn lại có $A _(9)^(4) = 3024$ cách.

  Vậy có $9 × 3024 = 27216$.
])
]

#item("7", source-id: "bai-7", [
  Có bao nhiêu số chẵn mà mỗi số có $4$ chữ số đôi một khác nhau?

  #options(([$2520$.], [$50000$.], [$4500$.], [$2296$.]), marked: "D", colored: true)
], solution: [
  ➔ Số có $4$ chữ số khác nhau đôi một: $9 . A _(9)^(3)$.

  ➔ Số có $4$ chữ số lẻ khác nhau đôi một: $5 . 8 . A _(8)^(2)$.

  Vậy số có $4$ chữ số chẵn khác nhau đôi một: $9 . A _(9)^(3) - 5 . 8 . A _(8)^(2) = 2296$.
])

#item("8", source-id: "bai-8", [
  Gọi $S$ là tập hợp các số tự nhiên có $6$ chữ số. Chọn ngẫu nhiên một số từ $S$, tính xác suất để các chữ số của số đó đôi một khác nhau và phải có mặt chữ số $0$ và $1$.
], solution: [
  Số phần tử của $S$ bằng $9 . 10 ^(5)$.

  Xét phép thử chọn ngẫu nhiên một số từ $S$, ta được $n lr(( Ω )) = 9 . 10 ^(5)$.

  Gọi $A$ là biến cố “ Chọn được số có các chữ số đôi một khác nhau và phải có mặt chữ số $0$ và $1$”. Ta có các trường hợp sau.

  Giả sử số chọn được có dạng: $overline(a _(1) a _(2) . . . a _(6))$

  #strong[Trường hợp 1:] $a _(1) = 1$.

  Số cách chọn vị trí cho số $0$ là $5$ cách.

  Số cách chọn $4$ chữ số còn lại là $A _(8)^(4)$ cách.

  Vậy trường hợp này có $1 . 5 . A _(8)^(4)$ số.

  #strong[Trường hợp 2:] $a _(1) ≠ 1$ $⇒ a _(1)$ có $8$ cách chọn.

  Số cách chọn vị trí cho hai chữ số $0\; 1$ là $A _(5)^(2)$.

  Số cách chọn ba số còn lại là $A _(7)^(3)$.

  Vậy trường hợp này có $8 . A _(5)^(2) . A _(7)^(3)$ số.

  Suy ra $P _(A) = frac(5 . A _(8)^(4) + 8 . A _(5)^(2) . A _(7)^(3), 9 . 10 ^(5)) = frac(7, 150)$.
])

#item("9", source-id: "bai-9", [
  Có bao nhiêu số tự nhiên gồm 5 chữ số khác nhau đôi một, trong đó nhất thiết phải có mặt hai chữ số 1 và 3 ?
], solution: [
  Gọi $A = overline(a _(1) a _(2) a _(3) a _(4) a _(5))$ là số thỏa yêu cầu bài toán. Ta có ba trường hợp sau :

  $∗$ $a _(1) = 1$ : $+$ Xếp số 3 vào 1 trong 4 vị trí $a _(2)\, a _(3)\, a _(4)\, a _(5)$ có 4 cách ;

  \+ Lấy 3 trong 8 số còn lại xếp vào 3 vị trí còn lại có $A _(8)^(3)$ cách ;

  $⇒$ có $4 . A _(8)^(3)$ số có dạng $overline(1 a _(2) a _(3) a _(4) a _(5))$ .

  $∗$ $a _(1) = 3$ : \+ Xếp số 1 vào 1 trong 4 vị trí $a _(2)\, a _(3)\, a _(4)\, a _(5)$ có 4 cách ;

  \+ Lấy 3 trong 8 số còn lại xếp vào 3 vị trí còn lại có $A _(8)^(3)$ cách.

  $⇒$ có $4 . A _(8)^(3)$ số có dạng $overline(3 a _(2) a _(3) a _(4) a _(5))$ .

  $∗$ $a _(1) ≠ 1$ và 3 : \+ $a _(1)$ có 7 cách chọn (bỏ 3 chữ số 0, 1, 3).

  \+ Xếp số 1 và 3 vào 2 trong 4 vị trí còn lại có $A _(4)^(2)$ cách .

  \+ Lấy 2 trong 7 số còn lại xếp vào 2 vị trí còn lại có $A _(7)^(2)$ cách.

  $⇒$ có $7 . A _(4)^(2) . A _(7)^(2)$ số có dạng $overline(a _(1) a _(2) a _(3) a _(4) a _(5))$ trong đó có mặt 1 và 3 và $a _(1) ≠ 1$ và 3.

  Vậy tất cả có $2 . 4 . a _(8)^(3) + 7 . A _(4)^(2) . A _(7)^(2) = 6216$ .
])

#item("10", source-id: "bai-10", [
  Có bao nhiêu số tự nhiên chẵn gồm 4 chữ số đôi một khác nhau sao cho trong mỗi số đều có mặt hai chữ số 8 và 9.
], solution: [
  Gọi số cần lập là $n = overline(a b c d)$ , với $d ∈ lr(\{ 0\, 2\, 4\, 6\, 8 \})$. Xét các trường hợp xảy ra sau :

  $•$ Trường hợp 1: $d = 0$, chọn 2 vị trí trong 3 vị trí $overline(a b c)$ để xếp hai chữ số 8 và 9 có $A _(3)^(2)$ cách. Vị trí còn lại có 7 cách (bỏ 3 chữ số là 0,8,9). Vậy có $A _(3)^(2) . 7 = 42$ số.

  $•$ Trường hợp 2 : $d = 8$

  Nếu $a = 9$, chọn 2 chữ số từ tập {0,1,2,3,4,5,6,7} xếp vào hai vị trí $overline(b c)$ có $A _(8)^(2)$ cách.

  Nếu $a ≠ 9$, có 2 cách xếp chữ số 9 vào hai vị trí b,c. Vị trí a có 7 cách chọn (bỏ 3 chữ số là 0,8,9). Vị trí còn lại có 7 cách (bỏ 3 chữ số là 8,9,a). Vậy có $2 . 7 . 7 = 98$ số.

  $•$ Trường hợp 3 : $d ∈ lr(\{ 2\, 4\, 6 \})$ vậy d có 3 cách chọn. Chọn 2 vị trí trong 3 vị trí $overline(a b c)$ để xếp hai chữ số 8 và 9 có $A _(3)^(2)$ cách. Vị trí còn lại có 7 cách chọn (bỏ 3 chữ số là d,8,9). Vậy có $3 . A _(3)^(2) . 7 = 126$ số, trong 126 số này có những số chữ số 0 đứng ở vị trí a. Số trường hợp số 0 ở vị trí a là $3 . 2 = 6$ số.

  Kết luận vậy có $42 + A _(8)^(2) + 98 + 126 - 6 = 316$ số cần tìm.
])

#item("11", source-id: "bai-11", [
  Có thể lập ra được bao nhiêu số điện thoại di động có 10 chữ số bắt đầu là 0908, các chữ số còn lại khác nhau đôi một, khác với 4 chữ số đầu và phải có mặt chữ số 6.
], solution: [
  Gọi số điện thoại có dạng $overline(0908 a b c d e f)$

  Chọn 1 vị trí trong 6 vị trí $overline(a b c d e f)$ để xếp chữ số 6 có 6 cách chọn.

  Chọn 5 chữ số trong 6 chữ số là {1, 2, 3, 4, 5, 7} để xếp vào 5 vị trí còn lại, có $A _(6)^(5)$ cách.

  Kết luận có $6 . A _(6)^(5) = 4320$ số điện thoại thỏa yêu cầu.
])

#item("12", source-id: "bai-12", [
  Cho các số E \= {0, 1, 2, 3, 4, 5}. Hỏi có thể thành lập được bao nhiêu số có 3 chữ số không chia hết cho 3 mà các chữ số trong mỗi số là khác nhau đôi một.
], solution: [
  Gọi $n = overline(a _(1) a _(2) a _(3))$ là số cần lập. $N = overline(a _(1) a _(2) a _(3))$ là số có 3 chữ số bất kì

  $N ' = overline(a _(1) a _(2) a _(3))$ là số có 3 chữ số chia hết cho 3. Thì $n = N - N ^(",")$

  $∗$ Tính các số N:có 5 cách chọn số cho $a _(1)$(bỏ chữ số 0). Chọn 2 chữ số trong 5 chữ số còn lại (bỏ 1 chữ số a#sub[1] đã chọn) xếp vào 2 vị trí $a _(2) a _(3)$, có $A _(5)^(2)$ cách.

  Theo quy tắc nhân có $5 . A _(5)^(2) = 100$ số N.

  $∗$ Tính các số $N '$ : Các tập hợp con của E có ba phần tử mà tổng ba phần tử chia hết cho 3 là :

  $E _(1) = lr(\{ 0\; 1\; 2 \})\, E _(2) = lr(\{ 0\; 1\; 5 \})\, E _(3) = lr(\{ 0\; 2\; 4 \})\, E _(4) = lr(\{ 0\; 4\; 5 \})$

  $E _(5) = lr(\{ 1\; 2\; 3 \})\, E _(6) = lr(\{ 1\; 3\; 5 \})\, E _(7) = lr(\{ 2\; 3\; 4 \})\, E _(8) = lr(\{ 3\; 4\; 5 \})$

  Từ các tập $E _(1)\, E _(2)\, E _(3)\, E _(4)$, mỗi tập ta lập được $2 . 2 !$ số có ba chữ số khác nhau và chia hết cho 3.

  Từ các tập $E _(5)\, E _(6)\, E _(7)\, E _(8)$, mỗi tập ta lập được $3 !$ số có ba chữ số khác nhau và chia hết cho 3.

  Vậy tất cả ta lập được $4 . 2 . 2 ! + 4 . 3 ! = 40$ số.

  Kết luận có 100 – 40 \= 60 số thỏa yêu cầu.

  \
])

#lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item("1", source-id: "bai-13", [
  Tính số chỉnh hợp chập $4$ của $7$ phần tử?

  #options(([$24$.], [$720$.], [$840$.], [$35$.]), marked: "C")
], solution: [
  Ta có: $A _(7)^(4) = frac(7 !, 3 !) = 840$#strong[.]
])

#item("2", source-id: "bai-14", [
  Công thức tính số chỉnh hợp chập $k$ của $n$ phần tử là:

  #options(([$A _(n)^(k) = frac(n !, lr(( n - k )) !) .$], [$A _(n)^(k) = frac(n !, lr(( n - k )) ! k !) .$], [$C _(n)^(k) = frac(n !, lr(( n - k )) ! k !) .$], [$C _(n)^(k) = frac(n !, lr(( n - k )) !) .$]), marked: "A")
], solution: [
  Câu hỏi lí thuyết.
])

#item("3", source-id: "bai-15", [
  Cho tập hợp $S = lr(\{ 1\; 2\; 3\; 4\; 5\; 6 \})$. Có thể lập được bao nhiêu số tự nhiên gồm bốn chữ số khác nhau lấy từ tập hợp $S$?

  #options(([$360$.], [#strong[$120$].], [#strong[$15$].], [$20$.]), marked: "A")
], solution: [
  Từ tập $S$ lập được $A _(6)^(4) = 360$ số tự nhiên gồm bốn chữ số khác nhau.
])

#item("4", source-id: "bai-16", [
  Có bao nhiêu số tự nhiên có $5$ chữ số, các chữ số khác $0$ và đôi một khác nhau?

  #options(([$5 !$.], [$9 ^(5)$.], [$C _(9)^(5)$.], [$A _(9)^(5)$.]), marked: "D", colored: true)
], solution: [
  Mỗi số tự nhiên có $5$ chữ số, các chữ số khác $0$ và đôi một khác nhau là một chỉnh hợp chập $5$ của $9$ phần tử.

  Vậy số các số tự nhiên thỏa đề bài là $A _(9)^(5)$ số.
])

#item("5", source-id: "bai-17", [
  Một nhóm học sinh có $10$ người. Cần chọn $3$ học sinh trong nhóm để làm $3$ công việc là tưới cây, lau bàn và nhặt rác, mỗi người làm một công việc. Số cách chọn là

  #options(([$10 ^(3)$.], [$3 × 10$.], [$C _(10)^(3)$.], [$A _(10)^(3)$.]), marked: "D")
], solution: [
  Số cách chọn $3$ em học sinh là số cách chọn $3$ phần tử khác nhau trong $10$ phần tử có phân biệt thứ tự nên số cách chọn thỏa yêu cầu là $A _(10)^(3)$.
])

#item("6", source-id: "bai-18", [
  Trong trận chung kết bóng đá phải phân định thắng thua bằng đá luân lưu $11$ mét. Huấn luyện viên của mỗi đội cần trình với trọng tài một danh sách sắp thứ tự $5$ cầu thủ trong $11$ cầu thủ để đá luân lưu $5$ quả $11$ mét. Hỏi huấn luyện viên của mỗi đội sẽ có bao nhiêu cách chọn?

  #options(([$55440$.], [$120$.], [$462$.], [$39916800$.]), marked: "A")
], solution: [
  Số cách chọn của huấn luyện viên của mỗi đội là $A _(11)^(5) = 55440$.
])

#item("7", source-id: "bai-19", [
  Giải bóng đá V\-LEAGUE 2018 có tất cả $14$ đội bóng tham gia, các đội bóng thi đấu vòng tròn $2$ lượt. Hỏi giải đấu có tất cả bao nhiêu trận đấu?

  #options(([#strong[$182$].], [#strong[$91$].], [#strong[$196$].], [#strong[$140$].]), marked: "A", colored: true)
], solution: [
  Số trận đấu là $A _(14)^(2) = 182$.
])

#item("8", source-id: "bai-20", [
  Có hai học sinh lớp $A\,$ ba học sinh lớp $B$ và bốn học sinh lớp $C$ xếp thành một hàng ngang sao cho giữa hai học sinh lớp $A$ không có học sinh nào lớp $B .$ Hỏi có bao nhiêu cách xếp hàng như vậy ?

  #options(([$80640$], [$108864$], [$145152$], [$217728$]), marked: "C", colored: true)
], solution: [
  Xét các trường hợp sau :

  TH1: Hai học sinh lớp A đứng cạnh nhau có $2 ! . 8 !$ cách.

  TH2: Giữa hai học sinh lớp A có một học sinh lớp C có $2 ! . A _(4)^(1) . 7 !$ cách.

  TH3: Giữa hai học sinh lớp A có hai học sinh lớp C có $2 ! . A _(4)^(2) . 6 !$ cách.

  TH4: Giữa hai học sinh lớp A có ba học sinh lớp C có $2 ! . A _(4)^(3) . 5 !$ cách.

  TH5: Giữa hai học sinh lớp A có bốn học sinh lớp C có $2 ! . A _(4)^(4) . 4 !$ cách.

  Vậy theo quy tắc cộng có $2 ! lr(( 8 ! + A _(4)^(1) 7 ! + A _(4)^(2) 6 ! + A _(4)^(3) 5 ! + A _(4)^(4) 4 ! )) = 145152$ cách.
])

#item("9", source-id: "bai-21", [
  Từ các chữ số $0\, 1\, 2\, 3\, 4$ có thể lập được bao nhiêu số tự nhiên có ba chữ số khác nhau?
], solution: [
  Gọi số cần tìm có dạng $overline(a b c) lr(( a ≠ 0 ))$.

  Chọn chữ số $a$ từ các chữ số $1\, 2\, 3\, 4$ có $4$ (cách).

  Ứng với mỗi cách chọn $a$ có số cách chọn bộ $overline(b c)$ từ $4$ chữ số còn lại là $A _(4)^(2)$ (cách).

  Áp dụng quy tắc nhân, số các số tự nhiên có ba chữ số khác nhau là: $4 . A _(4)^(2) = 48$ (số).
])

#item("10", source-id: "bai-22", [
  Có bao nhiêu số tự nhiên chia hết cho $5$ mà mỗi số có bốn chữ số khác nhau?
], solution: [
  Gọi số cần tìm có dạng $overline(a b c d)$ trong đó $a ≠ 0\, c\, d ∈ lr(\{ 0\; 5 \})$.

  TH1: $d = 0$

  Chọn chữ số $a$ có $9$ (cách).

  Ứng với mỗi cách chọn $a$ có số cách chọn bộ $overline(b c)$ từ $8$ chữ số còn lại là $A _(8)^(2)$ (cách).

  Số các số lập được là: $9 . A _(8)^(2) = 504$ (số).

  TH1: $d = 5$

  Chọn chữ số $a$ có $8$ (cách).

  Ứng với mỗi cách chọn $a$ có số cách chọn bộ $overline(b c)$ từ $8$ chữ số còn lại là $A _(8)^(2)$ (cách).

  Số các số lập được là: $8 . A _(8)^(2) = 448$ (số).

  Vậy số các số tự nhiên chia hết cho $5$ và có bốn chữ số khác nhau là: $448 + 504 = 952$ (số).
])

#item("11", source-id: "bai-23", [
  a. Có bao nhiêu số tự nhiên có 5 chữ số đôi một khác nhau ?

  b. Có bao nhiêu số tự nhiên có 5 chữ số và số đó là số chẵn ?

  c. Có bao nhiêu số tự nhiên có 5 chữ số đôi một khác nhau và số đó là số lẻ ?
], solution: [
  a . Gọi $M = overline(a b c d e)\, lr(( a ≠ 0 ))$ là số có 5 chữ số khác nhau.

  Ta có a có 9 cách chọn nên có $A _(9)^(4)$ cách chọn 4 số xếp vào 4 vị trí $overline(b c d e)$ .

  Vậy có $9 . A _(9)^(4) = 27216$ số.

  b. Gọi $A = overline(a b c d e)$ là số có 5 chữ số và A là số chẵn.

  Ta có a có 9 cách chọn ; b,c,d mỗi số có 10 cách chọn ; e có 5 cách chọn.

  Vậy có $9 . 10 ^(3) . 5 = 45000$ số.

  c. Gọi $B = overline(a b c d e)$ là số có 5 chữ số và B là số lẻ.

  Ta có e có 5 cách chọn ; a có 8 cách chọn ; có $A _(8)^(3)$ cách chọn chữ số xếp vào ba vị trí b,c,d.

  Vậy có $5 . 8 . A _(8)^(3) = 13440$ số.
])

#item("12", source-id: "bai-24", [
  Có bao nhiêu số gồm 5 chữ số phân biệt có mặt đủ ba chữ số 1, 2, 3.
], solution: [
  Dùng 5 ô sau để xếp số thỏa bài toán :

  #align(center, table(columns: (11mm,) * 5, inset: 2.7mm, stroke: 0.7pt + palette.primary, [], [], [], [], []))

  TH1: Ô 1 là số 1 :

  $-$ Chọn 2 ô để xếp số 2 và số 3 có $A _(4)^(2)$ cách ;

  $-$ Chọn 2 ô trong các số $lr(\{ 0\; 4\; 5\; 6\; 7\; 8\; 9 \})$ xếp vào 2 ô còn lại có $A _(7)^(2)$ cách ;

  $⇒$ ta có $A _(4)^(2) . A _(7)^(2)$ cách.

  TH2 : Ô 1 là số 2 : tương tự, ta cũng có $A _(4)^(2) . A _(7)^(2)$ cách.

  TH3: Ô 1 là số 3 : tương tự, ta cũng có $A _(4)^(2) . A _(7)^(2)$ cách.

  TH4 : Ô 1 là số khác 1, 2, 3:

  $-$ Chọn 3 ô xếp số 1, 2, 3 vào có $A _(4)^(3)$ cách ;

  $-$ Chọn một số thuộc $lr(\{ 0\; 4\; 5\; 6\; 7\; 8\; 9 \})$ xếp vào ô 1 có 6 cách ;

  $-$ Chọn một số xếp vào ô còn lại : có 6 cách ;

  $⇒$ ta có $36 . A _(4)^(3)$ cách.

  Vậy ta có tất cả $3 A _(4)^(3) . A _(7)^(2) + 36 A _(4)^(3) = 2376$ số.

  Cách 2:

  Bước 1: Chọn 3 vị trí trong 5 vị trí để xếp ba chữ số {1, 2, 3}, có $A _(5)^(3)$

  Bước 2: Chọn 2 chữ số trong 7 chữ số còn lại để xếp vào hai vị trí còn lại, có $A _(7)^(2)$ cách.

  Theo quy tắc nhân có $A _(5)^(3) . A _(7)^(2) = 2520$ số, nhưng có những số có chữ số 0 đứng vị trí đầu.

  Trường hợp a#sub[1] \= 0: Bước 1: Chọn 3 vị trí trong 4 vị trí để xếp ba chữ số {1, 2, 3}, có $A _(4)^(3)$ cách.

  Bước 2: Chọn 1 chữ số trong 6 chữ số còn lại để xếp vào một vị trí còn lại, có 6 cách.

  Theo quy tắc nhân có $A _(4)^(3) . 6 = 144$ số có chữ số 0 ở vị trí đầu.

  Kết luận có $2520 - 144 = 2376$ số thỏa yêu cầu.
])

#item("13", source-id: "bai-25", [
  a. Có bao nhiêu số tự nhiên gồm 6 chữ số khác nhau và chia hết cho 5 ?

  b. Có bao nhiêu số tự nhiên có 3 chữ số khác nhau đều là số chẵn ?

  c. Có bao nhiêu số tự nhiên gồm 7 chữ số trong đó các chữ số cách đều số đứng giữa thì giống nhau ?
], solution: [
  a . Gọi $X = overline(a _(1) a _(2) a _(3) a _(4) a _(5) a _(6))$ là số có 6 chữ số và X chia hết cho 5. Ta có hai khả năng sau :

  $∗$ $a _(6) = 0$ : Có $A _(9)^(5)$ cách chọn 5 chữ số còn lại.

  $∗$ $a _(6) = 5$ : Có 8 cách chọn $a _(1)$ ; có $A _(8)^(4)$ cách chọn 4 chữ số còn lại.

  Vậy ta có thể lập được tất cả là $A _(9)^(5) + 8 A _(8)^(4) = 28560$ .

  b. Gọi $Y = overline(a b c)$ là số có ba chữ số đều là số chẵn. Ta có :

  $∗$ $c = 0$ : Có $A _(4)^(2)$ cách chọn a và b.

  $∗$ $c ≠ 0$ : c có 4 cách chọn từ các chữ số {2, 4, 6, 8}, a có 3 cách chọn (bỏ số 0 và một chữ số chẵn c đã chọn, b có 3 cách chọn (bỏ 2 chữ số chẵn mà a và c đã chọn). Vậy có 4.3.3 số

  Kết luận vậy có $A _(4)^(2) + 4 . 3 . 3 = 48$ số thỏa yêu cầu.

  c. Gọi $Z = overline(a _(1) a _(2) a _(3) a _(4) a _(3) a _(2) a _(1))$ là số thỏa mãn yêu cầu bài toán.

  Ta có : Chọn một số khác 0 xếp vào vị trí $a _(1)$ có 9 cách;

  Chọn một số xếp vào vị trí $a _(2)$ có 10 cách;

  Chọn một số xếp vào vị trí $a _(3)$ có 10 cách ;

  Chọn một số xếp vào vị trí $a _(4)$ có 10 cách.

  Vậy có $9 . 10 ^(3) = 9000$ số.
])

#item("14", source-id: "bai-26", [
  Tập hợp $E = lr(\{ 1\, 2\, 5\, 7\, 8 \})$ . Có bao nhiêu cách lập ra một số có 3 chữ số khác nhau lấy từ E sao cho :

  a. Số tạo thành là số chẵn ?

  b. Số tạo thành là một số không có chữ số 5 ?

  c. Số tạo thành là một số nhỏ hơn 278 ?
], solution: [
  a . Gọi $x = overline(a b c)$ là số cần lập. Ta có :

  $∗$ c có 2 cách chọn ;

  $∗$ $overline(a b)$ có $A _(4)^(2)$ cách chọn.

  Vậy có tất cả là $2 . A _(4)^(2)$ số thỏa yêu cầu bài toán.

  b. Mỗi số thỏa yêu cầu bài toán là một chỉnh hợp chập ba của các số sau : $1\; 2\; 7\; 8$ nên số các số lập được là $A _(4)^(3)$ số.

  c. Gọi $x = overline(a b c)$ là số cần lập. Ta có :

  $∗$ $a = 1$ : $overline(b c)$ có $A _(4)^(2)$ cách chọn $⇒$ lập được $A _(4)^(2)$ số .

  $∗$ $a = 2$ : nếu $b = 7$ thì $c$ có 2 cách chọn $⇒$ lập được 2 số ;

  nếu $b < 7$ thì $b$ có hai cách chọn và $c$ có 3 cách chọn $⇒$ lập được $2 . 3$ số .

  Vậy ta lập được $A _(4)^(2) + 2 + 2 . 3 = 20$ số thỏa yêu cầu bài toán.
])

#item("15", source-id: "bai-27", [
  Từ 10 chữ số 0, 1, 2, 3, 4, 5, 6, 7, 8, 9 có thể lập được bao nhiêu số gồm 6 chữ số khác nhau, sao cho trong các chữ số đó có mặt chữ số 0 và 1.
], solution: [
  Gọi số cần lập $n = overline(a _(1) a _(2) a _(3) a _(4) a _(5) a _(6)) lr(( a _(1) ≠ 0 ))$

  Bước 1: Xếp chữ số 0 vào 1 trong 5 vị trí từ a#sub[2] đến a#sub[6], có 5 cách xếp.

  Bước 2: Xếp chữ số 1 vào 1 trong 5 vị trí còn lại (bỏ 1 vị trí chữ số 0 đã chọn), có 5 cách xếp.

  Bước 3: Chọn 4 chữ số trong 8 chữ số {2, 3, 4, 5, 6 , 7, 8, 9}để xếp vào 4 vị trí còn lại, có $A _(8)^(4)$ cách.

  Theo quy tắc nhân có $5 . 5 . A _(8)^(4) = 42000$ số thỏa yêu cầu.
])

#item("16", source-id: "bai-28", [
  Tính tổng tất cả các số tự nhiên gồm 5 chữ số khác nhau đôi một được lập từ 6 chữ số 1, 3, 4, 5, 7, 8.
], solution: [
  Gọi X là tập hợp tất cả các số tự nhiên gồm 5 chữ số khác nhau đôi một lập từ 6 chữ số 1, 2, 3, 4, 5, 7, 8. Xét $x = overline(a _(1) a _(2) a _(3) a _(4) a _(5)) ∈ X$.

  Nếu chọn $a _(5) = 1$ thì $overline(a _(1) a _(2) a _(3) a _(4))$ ứng với một chỉnh hợp chập 4 của 5 phần tử 3, 4, 5, 7, 8 $⇒$ có $A _(5)^(4)$ số có chữ số hàng đơn vị là 1.

  Tương tự có $A _(5)^(4)$ số có chữ số hàng đơn vị là 3, có $A _(5)^(4)$ số có chữ số hàng đơn vị là 4, #text("...")

  Suy ra tổng tất cả chữ số hàng đơn vị của các phần tử $x ∈ X$ là:$lr(( 1 + 3 + 4 + 5 + 7 + 8 )) . A _(5)^(4) = 3360$

  Lập luận tương tự, tổng tất cả chữ số hàng chục của các phần tử $x ∈ X$ là: 3360.10,#text("...")

  Vậy tổng tất cả các phần tử của X là :

  $S = 3360 + 3360 . 10 + 3360 . 100 + 3360 . 1000 + 3360 . 10000 = 3360 . 11111 = 3732960$.
])

#item("17", source-id: "bai-29", [
  Cho tập hợp $A = lr(\{ 0\, 1\, 2\, 3\, 4\, 5\, 6 \}) .$

  a). Tìm số tập hợp con của A chứa 0 và không chứa 1.

  b). Tìm các số tự nhiên chẵn có chứa 4 chữ số đôi một khác nhau lấy từ A.

  c). Tìm các số tự nhiên có 3 chữ số đôi một khác nhau lấy từ A và chia hết cho 3.
], solution: [
  a). Gọi $B = A \\ lr(\{ 0\; 1 \}) = lr(\{ 2\; 3\; 4\; 5\; 6 \}) .$

  Số tập hợp con của B không có phần tử nào là: $C _(5)^(0) = 1$ ; Số tập hợp con của B có 1 phần tử là: $C _(5)^(1) = 5$

  Số tập hợp con của B có 2 phần tử là: $C _(5)^(2) = 10$ ; Số tập hợp con của B có 3 phần tử là: $C _(5)^(3) = 10$

  Số tập hợp con của B có 4 phần tử là : $C _(5)^(4) = 5$; Số tập hợp con của B có 5 phần tử là: $C _(5)^(5) = 1$

  Mỗi tập hợp con của B ta thêm phần tử 0 thì được tập hợp con của A chứa 0 và không chứa 1.

  Vậy: Số tập hợp con của A chứa 0 và không chứa 1 là:$1 + 5 + 10 + 10 + 5 + 1 = 32$.

  b). Gọi số tự nhiên chẵn có 4 chữ số lấy từ A là: $x = overline(a b c d .) lr(( a\, b\, c\, d ∈ A ))$. Vì x chẵn nên $d ∈ lr(\{ 0\; 2\; 4\; 6 \})$

  . Trường hợp I: d\=0: có 1 cách chọn;

  Có $A _(6)^(3)$ cách chọn $a\, b\, c\, d ∈ lr(\{ 1\; 2\; 3\; 4\; 5\; 6 \})$ theo thứ tự $⇒$ số các số chẵn trong TH này là: $1 . A _(6)^(3) = 120$ số

  .Trường hợp II: $d ≠ 0 : d ∈ lr(\{ 2\; 4\; 6 \})$ có 3 cách chọn. Có 5 cách chọn a (vì $a ≠ 0$ và $a ≠ d )$

  Có $A _(5)^(2)$ cách chọn b,c $∈ A \\ lr(\{ a\; d \})$ theo thứ tự $⇒$ số các số chẵn trong TH này là: 3.5.$A _(5)^(2) = 300$

  Vậy: số các số chẵn có 4 chữ số khác nhau lấy từ A là: 120\+300\=420 số.

  c). Gọi số có 3 chữ số lấy từ A là: x\=$overline(a b c) lr(( a\, b\, c ∈ A ))$ . Số có 3 chữ số chia hết cho 3 có tổng 3 chữ số chia hết cho 3. Các tập con 3 phần tử của A có tổng chia hết cho 3 là: $lr(\{ 0\; 1\; 2 \})$; $lr(\{ 0\; 1\; 5 \})$; $lr(\{ 0\; 2\; 4 \})$; $lr(\{ 0\; 3\; 6 \})$; $lr(\{ 0\; 4\; 5 \})\;$

  $lr(\{ 1\; 2\; 3 \})$; $lr(\{ 1\; 2\; 6 \})$; $lr(\{ 1\; 3\; 5 \})$; $lr(\{ 1\; 5\; 6 \})$; $lr(\{ 2\; 3\; 4 \})$; $lr(\{ 2\; 4\; 6 \})$; $lr(\{ 3\; 4\; 5 \})$; $lr(\{ 4\; 5\; 6 \})$

  . Xét các tập có chữ số 0: có 5 tập hợp. Số cách chọn a là 2(vì $a ≠ 0 )$ . Số cách chọn b,c là 2!\=2 (còn 2 chữ số $≠ 0 )$

  $⇒$ số các số có 3 chữ số lấy từ mỗi tập 3 chữ số có chữ số 0 là $2 × 2 = 4$

  $⇒$ số các số chia hết cho 3 trong TH này là: $5 × 4 = 20$

  . Xét các tập không có chữ số o: có 8 tập hợp. Số các số có 3 chữ số lấy từ tập 3 chữ số không có chữ số 0 là 3!\=6

  $⇒$ số các số chia hết cho 3 trong TH này là: $8 × 6 = 48$

  Vậy: số các số có 3 chữ số khác nhau lấy từ A và chia hết cho 3 là: 20\+48\=68
])

]
