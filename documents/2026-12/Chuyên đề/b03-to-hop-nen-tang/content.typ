#import "/templates/lesson.typ": lesson-section, theory-box
#import "/templates/components.typ": choices
#import "/templates/theme.typ": palette

#let solution-flow(body) = {
  for part in body.children {
    part
    if part.func() == parbreak { v(1fr, weak: true) }
  }
}

#let material(item, variant) = [
#lesson-section([Lý thuyết cơ bản], badge: "LT")
#theory-box[
#strong[\- Tổ hợp:] Cho tập hợp $A$ gồm $n$ phần tử ($n ≥ 1$). Mỗi tập hợp con của $A$ gồm $k$ phần tử $lr(( 1 ≤ k ≤ n))$ là một tổ hợp chập $k$ của $n$ phần tử trong $A$.

#strong[\- Số tổ hợp chập $bold(k)$ của $bold(n)$: $bold(C_n^k = frac(n!, k! (n-k)!))$]
]

#item(1, source-id: "bai-1", writing-lines: 3, [
  Một lớp có 20 học sinh nam, 15 học sinh nữ. Có bao nhiêu cách để giáo viên chủ nhiệm chọn ra một ban chấp hành Đoàn 3 người sao cho ban chấp hành có ít nhất 1 nữ.
], solution: solution-flow([
  Số cách chọn 3 học sinh tùy ý từ 35 học sinh là: $N = C_(35)^(3) = 6545$ cách.

  Số cách chọn 3 học sinh không có nữ là: $overline(n) = C_(20)^(3) = 1140$ cách.

  Vậy số cách chọn 3 học sinh có ít nhất 1 nữ là: $n = N - overline(n) = C_(35)^(3) - C_(20)^(3) = 5405$ cách.
]))

#item(2, source-id: "bai-2", writing-lines: 4, [
  Từ một bó gồm 5 bông hoa đỏ, 6 bông hoa vàng, 7 bông hoa tím. Có bao nhiêu cách chọn ra $4$ bông hoa có đủ cả 3 màu.
], solution: solution-flow([
  Trường hợp 1: 2 hoa đỏ, 1 hoa vàng, 1 hoa tím: $n_(1) = C_(5)^(2) dot C_(6)^(1) dot C_(7)^(1) = 420$ cách.

  Trường hợp 2: 1 hoa đỏ, 2 hoa vàng, 1 hoa tím: $n_(2) = C_(5)^(1) dot C_(6)^(2) dot C_(7)^(1) = 525$ cách.

  Trường hợp 3: 1 hoa đỏ, 1 hoa vàng, 2 hoa tím: $n_(3) = C_(5)^(1) dot C_(6)^(1) dot C_(7)^(2) = 630$ cách.

  Vậy số cách chọn 4 bông hoa có đủ 3 màu là: $n = n_(1) + n_(2) + n_(3) = 1575$ cách.
]))

#item(3, source-id: "bai-3", writing-lines: 6, [
  Trong một môn học, thầy giáo có 30 câu hỏi khác nhau gồm 5 câu hỏi khó, 10 câu hỏi trung bình, 15 câu hỏi dễ. Từ 30 câu hỏi đó có thể lập được bao nhiêu đề để kiểm tra, mỗi đề gồm 5 câu hỏi khác nhau, sao cho mỗi đề thi nhất thiết phải có đủ 3 loại (khó, trung bình, dễ) và số câu hỏi dễ không ít hơn 2?
], solution: solution-flow([
  Mỗi đề kiểm tra phải có số câu dễ là 2 hoặc 3, nên ta có các trường hợp sau:

  Đề có 2 câu dễ, 2 câu trung bình, 1 câu khó, thì có số cách chọn là: $C_(15)^(2) dot C_(10)^(2) dot C_(5)^(1) = 23625.$

  Đề có 2 câu dễ, 1 câu trung bình, 2 câu khó, thì có số cách chọn là: $C_(15)^(2) dot C_(10)^(1) dot C_(5)^(2) = 10500.$

  Đề có 3 câu dễ, 1 câu trung bình, 1 câu khó, thì có số cách chọn là: $C_(15)^(3) dot C_(10)^(1) dot C_(5)^(1) = 22750.$

  Vì các cách chọn trên đôi một khác nhau, nên số đề kiểm tra có thể lập được là:

  $23625 + 10500 + 22750 = 56875$
]))

#item(4, source-id: "bai-4", writing-lines: 3, [
  Cho tập $A$ gồm $n$ điểm phân biệt trên mặt phẳng sao cho không có $3$ điểm nào thẳng hàng. Tìm $n$ sao cho số tam giác có $3$ đỉnh lấy từ $3$ điểm thuộc $A$ gấp đôi số đoạn thẳng được nối từ $3$ điểm thuộc $A$.

  #choices(([$n = 7.$], [$n = 12.$], [$n = 9.$], [$n = 11.$]), columns: 4)
], solution: solution-flow([
  Theo cụm “gấp đôi” trong đề, ta có $C_n^3 = 2 C_n^2$ với $n ≥ 3$.

  Vì $frac(C_n^3,C_n^2) = frac(n-2,3)$ nên $n=8$. Bốn phương án in trong đề đều không khớp. Lời giải gốc dùng điều kiện “gấp ba”, khi đó $n=11$ (D).
]))

#item(5, source-id: "bai-5", writing-lines: 4, [
  Đội văn nghệ của nhà trường gồm $4$ học sinh lớp 12A, $3$ học sinh lớp 12B và $2$ học sinh lớp 12C. Chọn ngẫu nhiên $5$ học sinh từ đội văn nghệ để biểu diễn trong lễ bế giảng. Hỏi có bao nhiêu cách chọn sao cho lớp nào cũng có học sinh được chọn?

  #choices(([$120$.], [$98$.], [$150$.], [$360$.]), columns: 4, marked: if variant == "dap-an" { "B" }, marked-color: palette.heading)
], solution: solution-flow([
  Số cách chọn ngẫu nhiên $5$ học sinh $C_(9)^(5)$ cách.

  Số cách chọn $5$ học sinh chỉ có $2$ lớp: $C_(7)^(5) + C_(6)^(5) + C_(5)^(5)$

  Vậy số cách chọn $5$ học sinh có cả $3$ lớp là $C_(9)^(5) - lr(( C_(7)^(5) + C_(6)^(5) + C_(5)^(5))) = 98$.
]))

#item(6, source-id: "bai-6", writing-lines: 3, [
  Có bao nhiêu số tự nhiên có ba chữ số dạng $overline(a b c)$ với $a$, $b$, $c$ $∈ lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 \})$ sao cho $a < b < c$.

  #choices(([$35$.], [$56$.], [$294$.], [$45$.]), columns: 4, marked: if variant == "dap-an" { "A" }, marked-color: palette.heading)
], solution: solution-flow([
  Vì số tự nhiên có ba chữ số dạng $overline(a b c)$ với $a$, $b$, $c$ $∈ lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 \})$ sao cho $a < b < c$ ta có duy nhất một cách xếp chúng theo thứ tự tăng dần.

  Do đó các số được lập là $C_(7)^(3) = 35$.
]))

#item(7, source-id: "bai-7", writing-lines: 4, [
  Từ các số 1; 2; 3; 4; 5; 6; 7 lập được bao nhiêu số tự nhiên có 4 chữ số phân biệt trong đó có 2 chữ số lẻ và 2 chữ số chẵn?
], solution: solution-flow([
  Chọn 2 chữ số lẻ từ 7 chữ số đã cho có $C_(4)^(2)$ cách.

  Chọn 2 chữ số chẵn từ 7 chữ số đã cho có $C_(3)^(2)$ cách.

  Với 4 chữ số đã chọn ta xếp vào 4 vị trí có $4!$ cách.

  Do đó có $C_(4)^(2) dot C_(3)^(2) dot 4! = 432$ số.
]))

#item(8, source-id: "bai-8", writing-lines: 6, [
  Từ các chữ số của tập hợp $lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 \})$, có thể lập được bao nhiêu số tự nhiên có $5$ chữ số đôi một khác nhau mà trong đó nhất thiết phải có mặt chữ số $0$?
], solution: solution-flow([
  Giả sử số tự nhiên có $5$ chữ số đôi một khác nhau có dạng: $overline(a_(1) a_(2) a_(3) a_(4) a_(5))$.

  Chọn một số cho $a_(1)$ ta có $5$ cách chọn.

  Tiếp theo ta bỏ số $a_(1)$ và số $0$ thì từ tập hợp đã cho chúng ta còn lại $4$ số. Ta chọn $3$ số từ $4$ số đó ta có $C_(4)^(3)$ cách chọn.

  Chúng ta xếp số $0$ và $3$ số vừa mới chọn vào $4$ vị trí $a_(2) "," a_(3) "," a_(4) "," a_(5)$ ta được $4!$ cách xếp.

  Chọn cho các số cho $a_(2) "," a_(3) "," a_(4) "," a_(5)$ có mặt chữ số $0$ ta có $C_(4)^(3) dot 4!$ cách chọn.

  Số số tự nhiên thỏa yêu cầu đề bài có thể lập được là: $5 dot 4! dot C_(4)^(3) = 480$.
]))

#item(9, source-id: "bai-9", writing-lines: 11, [
  Có bao nhiêu số tự nhiên gồm 4 chữ số đôi một khác nhau, chia hết cho 15 và mỗi chữ số đều không vượt quá 5.
], solution: solution-flow([
  Mỗi chữ số đều không vượt quá 5. Ta lập số từ tập hợp $lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 \})$

  Số chia hết cho 15 là số vừa chia hết cho 3 vừa chia hết cho 5. Do đó tận cùng nó là 0 hoặc 5.

  Trường hợp 1:

  Số cần lập có dạng $overline(a b c 0)$ với $a ";" b ";" c ∈ lr(\{ 1 ";" 2 ";" 3 ";" 4 ";" 5 \})$

  Tổng $a + b + c + 0$ phải chia hết cho 3 $⇒ a + b + c$ chia hết cho 3.

  Có 4 tập hợp $lr(\{ a ";" b ";" c \})$ có tổng các phần tử chia hết cho 3: $lr(\{ 1 ";" 2 ";" 3 \}) ";" lr(\{ 2 ";" 3 ";" 4 \}) ";" lr(\{ 3 ";" 4 ";" 5 \}) ";" lr(\{ 1 ";" 3 ";" 5 \})$.

  Suy ra có $4 dot 3! = 24$ số

  Trường hợp 2:

  Số cần lập có dạng $overline(a b c 5)$ với $a ";" b ";" c ∈ lr(\{ 0 ";" 1 ";" 2 ";" 3 ";" 4 \})$

  Tổng $a + b + c + 5$ phải chia hết cho 3 $⇒ a + b + c$ chia cho 3 dư 1.

  Có 3 tập hợp $lr(\{ a ";" b ";" c \})$ có tổng các phần tử chia 3 dư 1: $lr(\{ 0 ";" 1 ";" 3 \}) ";" lr(\{ 0 ";" 3 ";" 4 \}) ";" lr(\{ 1 ";" 2 ";" 4 \})$

  Có $2 dot lr(( 3! - 2!)) + 3! = 14$ số.

  Vậy có tất cả $24 + 14 = 38$ số thỏa đề bài.
]))

#item(10, source-id: "bai-10", writing-lines: 8, [
  Một hộp gồm 30 quả cầu được đánh số từ 1 đến 30. Chọn ngẫu nhiên 3 quả cầu từ hộp đó. Tính xác suất để lấy được 3 quả cầu có đúng 1 quả cầu ghi số lẻ và tích 3 số ghi trên ba quả cầu là một số chia hết cho 8?
], solution: solution-flow([
  Ta có số phần tử không gian mẫu là số cách chọn 3 quả cầu từ hộp nên $n lr(( Ω)) = C_(30)^(3)$.

  Gọi $A$ là biến cố thỏa mãn yêu cầu bài toán

  Chọn một số lẻ từ 30 số: có $15$ cách.

  Đặt $A_(1) = lr(\{ 4 ";" 8 ";" 12 ";" 16 ";" 20 ";" 24 ";" 28 \}) "," A_(2) = lr(\{ 2 ";" 6 ";" 10 ";" 14 ";" 18 ";" 22 ";" 26 ";" 30 \})$ trong đó $A_(1)$ gồm những số chia hết cho 4 và $A_(2)$ là những số chẵn không chia hết cho 4

  Do quả cầu đầu tiên mang số lẻ nên để chọn 3 quả cầu thỏa mãn yêu cầu bài toán thì tích 2 số trên 2 quả cầu còn lại phải là số chia hết cho 8

  Trường hợp 1: 2 số từ tập $A_(1)$ có $C_(7)^(2) = 21$ cách.

  Trường hợp 2: 1 số từ tập $A_(1)$ và số còn lại là số tùy ý từ $A_(2)$ có $7 dot 8 = 56$ cách.

  Vậy $n lr(( A)) = 15 lr(( 21 + 56)) = 1155$ nên $P lr(( A)) = frac(n lr(( A)), n lr(( Ω))) = frac(1155, C_(30)^(3)) = frac(33, 116)$.
]))

#item(11, source-id: "bai-11", writing-lines: 12, [
  (Sở Gia Lai 2025) Tổng kết năm học $2024 - 2025$, đội HSG toán của CLB toán chuyên Gia Lai có $7$ bạn được khen thưởng: Phát, Phong, Đức, Kiên, Dương, Khoa và Hải. Phần thưởng cho tất cả các bạn gồm có $4$ quyển sách Đa thức, $5$ quyển sách tổ hợp và $5$ quyển sách Hình học (các quyển sách cùng chủ đề là giống nhau), sao cho mỗi học sinh được $2$ quyển sách khác chủ đề. Tính xác suất để bạn Khoa và bạn Dương có phần thưởng giống nhau (làm tròn kết quả đến hàng phần trăm).
], solution: solution-flow([
  Đáp án: $"0,24"$.

  Giả sử có $x$ học sinh nhận sách Đa thức và Tổ hợp

  $y$ học sinh nhận sách Đa thức và Hình học

  $z$ học sinh nhận sách Tổ hợp và Hình học.

  Ta có $cases(display(mat(mat(x + y = 4; x + z = 5, delim: #none); y + z = 5, delim: #none))) ⇔ cases(display(mat(mat(x = 2; y = 2, delim: #none); z = 3, delim: #none)))$.

  Vậy có 2 học sinh nhận sách Đa thức và Tổ hợp, 2 học sinh nhận sách Đa thức và Hình học, 3 học sinh nhận sách Tổ hợp và Hình học.

  Số khả năng chia sách cho $7$ bạn là $n lr(( Ω)) = C_(7)^(2) ⋅ C_(5)^(2) ⋅ C_(3)^(3) = 210$.

  Gọi $A$ là biến cố: “Hai bạn Khoa và Dương có phần thưởng giống nhau”.

  TH1. Khoa và Dương cùng nhận sách Đa thức và Tổ hợp, khi đó $5$ bạn còn lại có $2$ bạn nhận sách Đa Thức và Hình học, $3$ bạn nhận sách Tổ hợp và Hình học. Vậy số cách phân chia là: $C_(5)^(2) ⋅ C_(3)^(3) = 10$.

  Tương tự, ta có:

  TH2. Khoa và Dương cùng nhận sách Đa thức và Hình học: $C_(5)^(2) ⋅ C_(3)^(3) = 10$.

  TH3. Khoa và Dương cùng nhận sách Tổ hợp và Hình học: $C_(5)^(2) C_(3)^(2) = 30$.

  Do đó, suy ra $n lr(( A)) = 10 + 10 + 30 = 50$,

  $⇒ P lr(( A)) = frac(n lr(( A)), n lr(( Ω))) = frac(5, 21) ≈ "0,24"$.
]))

#item(12, source-id: "bai-12", writing-lines: 10, figure-side: image("figures/ban-co.svg", width: 100%), figure-columns: (1fr, if variant == "de" { 51mm } else { 34mm }), [
  (Liên trường THPT Ninh Bình 2025) Một bàn cờ vua gồm $8 times 8$ ô vuông, mỗi ô vuông có cạnh bằng 1 đơn vị. Một ô vừa là hình vuông hay hình chữ nhật, hai ô hình chữ nhật,...Chọn ngẫu nhiên một hình chữ nhật trên bàn cờ. Xác suất để hình được chọn là một hình vuông có cạnh lớn hơn $4$ đơn vị là $frac(a, b)$ với $frac(a, b)$ là phân số tối giản và $a "," b ∈ ℤ$. Khi đó $T = 3 a + b$ bằng bao nhiêu?

], solution: solution-flow([
  Đáp số: 231.

  Ta thấy một bàn cờ vua gồm $8 times 8$ ô vuông gồm có $9$ đoạn thẳng nằm dọc và $9$ đoạn thẳng nằm ngang. Một hình chữ nhật được tạo bởi $2$ đoạn thẳng nằm dọc và $2$ đoạn thẳng nằm ngang. Vậy số hình chữ nhật là $C_(9)^(2) dot C_(9)^(2) = 1296$.

  Suy ra số phần tử của không gian mẫu là: $n lr(( Ω)) = 1296$.

  Gọi $A$ là biến cố: “ Hình được chọn là một hình vuông có cạnh lớn hơn $4$ đơn vị”.

  • Trường hợp 1: $a = 5$, suy ra mỗi hình vuông tạo thành từ $2$ đoạn thẳng nằm dọc cách nhau $5$ đơn vị và $2$ đoạn thẳng nằm ngang cách nhau $5$ đơn vị, có: $4 dot 4 = 16$ (hình vuông).

  • Trường hợp 2: $a = 6$, suy ra mỗi hình vuông tạo thành từ $2$ đoạn thẳng nằm dọc cách nhau $6$ đơn vị và $2$ đoạn thẳng nằm ngang cách nhau $6$ đơn vị, có: $3 dot 3 = 9$ (hình vuông).

  • Trường hợp 3: $a = 7$, suy ra mỗi hình vuông tạo thành từ $2$ đoạn thẳng nằm dọc cách nhau $7$ đơn vị và $2$ đoạn thẳng nằm ngang cách nhau $7$ đơn vị, có: $2 dot 2 = 4$ (hình vuông).

  • Trường hợp 4: $a = 8$, suy ra mỗi hình vuông tạo thành từ $2$ đoạn thẳng nằm dọc cách nhau $8$ đơn vị và $2$ đoạn thẳng nằm ngang cách nhau $8$ đơn vị, có: $1 dot 1 = 1$ (hình vuông).

  Suy ra $n lr(( A)) = 16 + 9 + 4 + 1 = 30$.

  Xác suất của biến cố $A$ là $P lr(( A)) = frac(30, 1296) = frac(5, 216) = frac(a, b)$. Suy ra: $a = 5 "," b = 216$.

  Vậy $T = 3 a + b = 3 dot 5 + 216 = 231$.
]))

#item(13, source-id: "bai-13", writing-lines: 8, figure-side: image("figures/luoi-giao-thong.svg", width: 100%), figure-columns: (1fr, 55mm), [
  (HSG Hải Phòng 2025) Mạng lưới giao thông trong một thành phố được bố trí dạng lưới hình chữ nhật kích thước $10 × 12$ như hình vẽ dưới đây. Lần đầu đến thành phố, anh Nam muốn đi từ điểm $A$ đến điểm $B$. Biết rằng tại các điểm giao nhau, anh Nam luôn chọn ngẫu nhiên một trong các hướng đi để quãng đường đi từ $A$ đến $B$ là ngắn nhất. Xác suất để anh Nam không đi qua điểm giao ở vị trí $C$ là bao nhiêu (làm tròn kết quả đến hàng phần trăm)?

], solution: solution-flow([
  Đáp án: $"0,88"$ nếu tại mỗi giao điểm hai hướng còn khả dụng được chọn với xác suất bằng nhau.

  Muốn đến $C$ từ $A$, trong 10 bước đầu anh Nam phải đi đúng 7 bước sang phải và 3 bước xuống. Mỗi thứ tự như vậy nằm hoàn toàn trong lưới, nên ở mỗi bước đều có hai hướng để chọn.

  Có $C_(10)^7$ thứ tự và mỗi thứ tự có xác suất $1/2^10$.

  Xác suất không đi qua $C$ là $1-frac(C_(10)^7,2^10)=frac(113,128)≈"0,88"$.

  Lời giải trong file gốc xét cách chọn đều một đường trong tất cả các đường ngắn nhất. Theo cách chọn này, đường từ $A$ đến $B$ gồm 10 bước xuống và 12 bước sang phải, có $C_(22)^12$ đường.

  Số đường đi qua $C$ là $C_(10)^7 dot C_(12)^5$.

  Theo mô hình chọn đều cả đường đi, xác suất không qua $C$ là $1-frac(C_(10)^7 dot C_(12)^5,C_(22)^12)≈"0,85"$.
]))

#lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

#item(1, source-id: "tu-luyen-1", writing-lines: 3, [
  Một lớp học có $40$ học sinh gồm $15$ nam và $25$ nữ. Giáo viên cần chọn $3$ học sinh tham gia lao động. Hỏi có bao nhiêu cách chọn khác nhau?

  #choices(([$9880$.], [$59280$.], [$2300$.], [$455$.]), columns: 4, marked: if variant == "dap-an" { "A" }, marked-color: palette.heading)
], solution: solution-flow([
  Mỗi cách chọn ra $3$ học sinh để tham gia lao động từ $40$ học sinh là một tổ hợp chập $3$ của $40$ phần tử.

  Vậy có $C_(40)^(3) = 9880$ cách.
]))

#item(2, source-id: "tu-luyen-2", writing-lines: 3, [
  Một tổ có $6$ học sinh nam và $9$ học sinh nữ. Hỏi có bao nhiêu cách chọn $1$ học sinh nam và $1$ học sinh nữ đi lao động?

  #choices(([$C_(6)^(1) + C_(9)^(1)$.], [$C_(6)^(1) C_(15)^(1)$.], [$C_(6)^(1) + C_(15)^(1)$.], [$C_(6)^(1) dot C_(9)^(1)$.]), columns: 4, marked: if variant == "dap-an" { "D" }, marked-color: palette.heading)
], solution: solution-flow([
  Chọn $1$ học sinh nam từ $6$ học sinh nam có: $C_(6)^(1)$ cách chọn.

  Chọn $1$ học sinh nữ từ $9$ học sinh nữ có: $C_(9)^(1)$ cách chọn.

  Vậy có $C_(6)^(1) C_(9)^(1)$ cách chọn $2$ học sinh đi lao động trong đó có đúng $1$ nam và $1$ nữ.
]))

#item(3, source-id: "tu-luyen-3", writing-lines: 4, [
  Có $10$ y tá và $3$ bác sĩ. Hỏi có bao nhiêu cách lập nhóm công tác gồm $1$ bác sĩ làm trưởng đoàn, $1$ y tá làm phó đoàn và $5$ y tá làm thành viên?

  #choices(([$8730$.], [$3780$], [$3870$], [$7830$]), columns: 4, marked: if variant == "dap-an" { "B" }, marked-color: palette.heading)
], solution: solution-flow([
  Chọn một bác sĩ làm trưởng đoàn có $3$ cách chọn.

  Chọn một y tá làm phó đoàn có $10$ cách chọn.

  Chọn $5$ y tá làm thành viên có $C_(9)^(5)$ cách chọn.

  Vậy có $3 dot 10 dot C_(9)^(5) = 3780$ cách chọn.
]))

#item(4, source-id: "tu-luyen-4", writing-lines: 5, [
  Trong kho đèn trang trí đang còn $6$ bóng đèn loại I, $8$ bóng đèn loại II, các bóng đèn đều khác nhau về màu sắc và hình dáng. Lấy ra $5$ bóng đèn bất kỳ. Hỏi có bao nhiêu khả năng xảy ra số bóng đèn loại I nhiều hơn số bóng đèn loại II?

  #choices(([$686$.], [$6480$.], [$680$.], [$6460$.]), columns: 4, marked: if variant == "dap-an" { "A" }, marked-color: palette.heading)
], solution: solution-flow([
  Có 3 trường hợp xảy ra:

  TH1: Lấy được $5$ bóng đèn loại I có $C_(6)^(5)$ cách

  TH2: Lấy được $4$ bóng đèn loại I, $1$ bóng đèn loại II có $C_(6)^(4) dot C_(8)^(1)$ cách

  TH3: Lấy được $3$ bóng đèn loại I, $2$ bóng đèn loại II có $C_(6)^(3) dot C_(8)^(2)$ cách

  Theo quy tắc cộng, có $C_(6)^(5) + C_(6)^(4) dot C_(8)^(1) + C_(6)^(3) dot C_(8)^(2) = 686$ cách
]))

#item(5, source-id: "tu-luyen-5", writing-lines: 7, [
  Từ 5 bông hồng vàng, 3 bông hồng trắng, 4 bông hồng đỏ (các bông hồng xem như đôi một khác nhau). Người ta muốn chọn ra 1 bó hoa hồng gồm 7 bông. Có bao nhiêu cách chọn:

  a) 1 bó hoa trong đó có đúng một bông hồng đỏ.

  b) 1 bó hoa trong đó có ít nhất 3 bông hồng vàng và ít nhất 3 bông hồng đỏ.
], solution: solution-flow([
  a) Chọn 1 bó hoa gồm 7 bông, trong đó có đúng 1 bông hồng đỏ, 6 bông hồng còn lại chọn trong 8 bông (gồm vàng và trắng). Số cách chọn: $C_(4)^(1) dot C_(8)^(6) = 112$ cách.

  b) Có các trường hợp sau xảy ra thỏa yêu cầu bài toán:

  Trường hợp 1: Chọn 3 bông hồng vàng, 3 bông hồng đỏ và 1 bông hồng trắng

  Khi đó có $C_(5)^(3) dot C_(4)^(3) dot C_(3)^(1)$ cách.

  Trường hợp 2: Chọn 4 bông hồng vàng và 3 bông hồng đỏ có $C_(5)^(4) dot C_(4)^(3)$ cách.

  Trường hợp 3: Chọn 3 bông hồng vàng và 4 bông hồng đỏ có $C_(5)^(3) dot C_(4)^(4)$ cách.

  Theo quy tắc cộng có: $C_(5)^(3) dot C_(4)^(3) dot C_(3)^(1)$ + $C_(5)^(4) dot C_(4)^(3)$ + $C_(5)^(3) dot C_(4)^(4)$ cách.
]))

#item(6, source-id: "tu-luyen-6", writing-lines: 8, [
  Có 9 viên bi xanh, 5 viên bi đỏ, 4 bi vàng có kích thước đôi một khác nhau.

  a) Có bao nhiêu cách chọn ra 6 viên bi, trong đó có đúng 2 viên bi đỏ.

  b) Có bao nhiêu cách chọn ra 6 viên bi, trong đó số bi xanh bằng số bi đỏ.
], solution: solution-flow([
  a) Ta lần lượt thực hiện các công đoạn sau:

  Chọn 2 bi đỏ trong 5 bi đỏ, có $C_(5)^(2)$ cách chọn.

  Có $C_(13)^(4)$ cách chọn 4 bi trong 13 viên bi xanh và vàng.

  Vậy ta có $C_(5)^(2) dot C_(13)^(4) = 7150$ cách.

  b) Số bi xanh, đỏ, vàng được chọn có 3 trường hợp là:

  Trường hợp 1: Chọn 3 xanh, 3 đỏ, ta có $C_(9)^(3) C_(5)^(3)$ cách.

  Trường hợp 2: Chọn 2 xanh, 2 đỏ, 2 vàng, ta có $C_(9)^(2) C_(5)^(2) C_(4)^(2)$ cách.

  Trường hợp 3: Chọn 1 xanh, 1 đỏ, 4 vàng, ta có $C_(9)^(1) C_(5)^(1) C_(4)^(4)$ cách.

  Theo quy tắc cộng ta có: $C_(9)^(3) dot C_(5)^(3) + C_(9)^(2) dot C_(5)^(2) dot C_(4)^(2) + C_(9)^(1) dot C_(5)^(1) dot C_(4)^(4) = 3045$ cách.
]))

#item(7, source-id: "tu-luyen-7", writing-lines: 9, [
  Có một hộp đựng 5 viên bi xanh, 6 viên bi đỏ và 4 viên bi vàng.

  a) Có bao nhiêu cách lấy ra 6 viên bi, trong đó có 2 viên bi xanh và có nhiều nhất 2 viên bi vàng và phải có đủ 3 màu.

  b). Có bao nhiêu cách lấy ra 9 viên bi có đủ 3 màu.
], solution: solution-flow([
  a) Các trường hợp xảy ra theo yêu cầu đề:

  Trường hơp 1: 2 xanh, 2 vàng, 2 đỏ, có: $C_(5)^(2) dot C_(4)^(2) dot C_(6)^(2)$ cách.

  Trường hợp 2: 2 xanh,1 vàng, 3 đỏ, có: $C_(5)^(2) dot C_(4)^(1) dot C_(6)^(3)$ cách.

  Vậy có: $C_(5)^(2) dot C_(4)^(2) dot C_(6)^(2)$ + $C_(5)^(2) dot C_(4)^(1) dot C_(6)^(3)$ $= 1700$ cách.

  b) Sử dụng phương pháp gián tiếp: Lấy ra 9 viên bi trong 15 viên bi bất kỳ, có $C_(15)^(9)$ cách.

  Trường hợp 1: lấy 9 viên bi chỉ có 2 màu là xanh và đỏ, có $C_(11)^(9)$ cách.

  Trường hợp 2: lấy 9 viên bi chỉ có 2 màu là xanh và vàng, có $C_(9)^(9)$ cách.

  Trường hợp 3: lấy ra 9 viên bi chỉ có màu đỏ và vàng, có $C_(10)^(9)$ cách.

  Vậy có $C_(15)^(9) - lr(( C_(11)^(9) + C_(9)^(9) + C_(10)^(9))) = 4939$ cách.
]))

#item(8, source-id: "tu-luyen-8", writing-lines: 3, [
  Từ các chữ số $0 ";" 1 ";" 2 ";" 3 ";" 4 ";" 5 ";" 6 ";" 7 ";" 8$ có thể lập được bao nhiêu số tự nhiên gồm có 5 chữ số dạng $overline(a_(1) a_(2) a_(3) a_(4) a_(5))$ mà $a_(1) < a_(2) < a_(3) < a_(4) < a_(5)$.

  #choices(([$52$.], [$26$], [$282$], [$56$]), columns: 4, marked: if variant == "dap-an" { "D" }, marked-color: palette.heading)
], solution: solution-flow([
  Vì $a_(1) < a_(2) < a_(3) < a_(4) < a_(5)$ nên $a_(1) ";" a_(2) ";" a_(3) ";" a_(4) ";" a_(5) ∈ lr(\{ 1 ";" 2 ";" dots.h ";" 8 \})$.

  Mỗi cách chọn $5$ số thuộc tập trên cho ta duy nhất số thỏa yêu cầu bài toán. Vậy có $C_(8)^(5) = 56$ số thỏa mãn yêu cầu bài toán.
]))

#item(9, source-id: "tu-luyen-9", writing-lines: 4, [
  (Cụm Hưng Yên 2025) Một hộp đựng $7$ quả cầu màu trắng và $3$ quả cầu màu đỏ. Lấy ngẫu nhiên từ hộp ra $4$ quả cầu. Tính xác suất để trong $4$ quả cầu lấy được có đúng $2$ quả cầu màu đỏ.
], solution: solution-flow([
  Đáp án: 0,3.

  Số phần tử của không gian mẫu là $n lr(( Ω)) = C_(10)^(4) = 210$

  Số cách lấy $4$ quả cầu có đúng $2$ quả cầu màu đỏ bằng $C_(3)^(2) dot C_(7)^(2) = 63$.

  Xác suất để trong $4$ quả cầu lấy được có đúng $2$ quả cầu màu đỏ bằng $frac(63, 210) = frac(3, 10) = "0,3"$.
]))

#item(10, source-id: "tu-luyen-10", writing-lines: 12, [
  (THPT Triệu Sơn 4 - Thanh Hóa 2025) Một đoàn tàu gồm $3$ toa đỗ ở sân ga. Có $5$ hành khách bước lên tàu, mỗi hành khách độc lập với nhau chọn ngẫu nhiên $1$ toa. Tính xác suất để mỗi toa có ít nhất $1$ hành khách bước lên tàu (kết quả làm tròn đến hàng phần trăm).
], solution: solution-flow([
  Đáp án: $"0,62"$.

  Không gian mẫu là số cách sắp xếp $5$ hành khách lên $3$ toa tàu. Vì mỗi hành khách có $3$ cách chọn toa nên có $3^(5)$ cách xếp.

  Suy ra số phần tử của không gian mẫu là $n lr(( Ω)) = 3^(5) = 243$.

  Gọi $A$ là biến cố “ $5$ hành khách bước lên tàu mà mỗi toa có ít nhất $1$ hành khách ”. Để tìm số phần tử của biến cố $A$ ta đi tìm số phần tử của biến cố $overline(A)$, tức có toa không có hành khách nào bước lên tàu, có $2$ khả năng sau:

  ● Trường hợp thứ nhất: Có $2$ toa không có hành khách bước lên.

  +) Chọn $2$ trong $3$ toa để không có khách bước lên, có $C_(3)^(2)$ cách.

  +) Sau đó cả $5$ hành khách lên toa còn lại, có $1$ cách.

  Do đó trường hợp này có $C_(3)^(2) dot 1 = 3$ cách.

  ● Trường hợp thứ hai: Có $1$ toa không có hành khách bước lên.

  +) Chọn $1$ trong $3$ toa để không có khách bước lên, có $C_(3)^(1)$ cách.

  +) Hai toa còn lại ta cần xếp $5$ hành khách lên và mỗi toa có ít nhất $1$ hành khách, có $2^(5) - C_(2)^(1) dot 1 = 30$.

  Do đó trường hợp này có $C_(3)^(1) dot 30 = 90$ cách.

  Suy ra số phần tử của biến cố $overline(A)$ là $n lr(( overline(A))) = 3 + 90 = 93$.

  Suy ra số phần tử của biến cố $A$ là $n lr(( A)) = n lr(( Ω)) - n lr(( overline(A))) = 243 - 93 = 150$.

  Vậy xác suất cần tính $P lr(( A)) = frac(n lr(( A)), n lr(( Ω))) = frac(150, 243) = frac(50, 81) ≈ "0,62"$.
]))

#item(11, source-id: "tu-luyen-11", writing-lines: 6, [
  (Sở Vĩnh Phúc 2025) Một hộp chứa 5 viên bi màu đỏ được đánh số từ 1 đến 5, 6 viên bi màu xanh được đánh số từ 1 đến 6, 7 viên bi màu vàng được đánh số từ 1 đến 7. Lấy ngẫu nhiên 3 viên bi trong hộp. Gọi $p$ là xác suất 3 viên bi lấy được vừa khác màu vừa khác số. Tính $8160 p$?
], solution: solution-flow([
  Đáp án: $1250$.

  $n lr(( Ω)) = C_(18)^(3) = 816$.

  Gọi $A$ là biến cố 3 viên bi lấy được vừa khác màu vừa khác số.

  - Chọn 1 viên bi màu đỏ: 5 cách.

  - Chọn 1 viên bi màu xanh được đánh số thứ tự khác số thứ tự của viên bi đỏ đã chọn: 5 cách.

  - Chọn 1 viên bi màu vàng được đánh số thứ tự khác số thứ tự của viên bi đỏ và xanh đã chọn: 5 cách

  Suy ra $n lr(( A)) = 5 dot 5 dot 5 = 125$.

  Xác suất 3 viên bi lấy được vừa khác màu vừa khác số là $p = frac(125, 816)$.

  Vậy $8160 p = 1250$.
]))

#item(12, source-id: "tu-luyen-12", writing-lines: 4, [
  (THPT Nông Cống 3 - Thanh Hóa 2025) Một túi chứa $10$ tấm thẻ đỏ và $6$ thẻ xanh. Bạn Nam rút ngẫu nhiên từ trong túi ra $3$ thẻ. Giả sử rút mỗi tấm thẻ xanh thì được $8$ điểm và rút mỗi tấm thẻ đỏ thì được $5$ điểm. Tính xác suất để bạn Nam được $18$ điểm. (làm tròn kết quả đến hàng phần trăm)
], solution: solution-flow([
  Đáp án: $"0,48"$.

  Gọi $Ω$ là không gian mẫu của phép thử. Ta có $n lr(( Ω)) = C_(16)^(3)$.

  Gọi $A$: “Bạn Nam rút được $18$ điểm”.

  Bạn Nam được $18$ điểm tức là rút được $2$ thẻ đỏ và $1$ thẻ xanh $⇒ n lr(( A)) = C_(10)^(2) C_(6)^(1)$.

  Vậy xác suất cần tính là $P lr(( A)) = frac(C_(10)^(2) C_(6)^(1), C_(16)^(3)) = frac(27, 56) ≈ "0,48"$.
]))

#item(13, source-id: "tu-luyen-13", writing-lines: 8, [
  (Sở Bắc Giang 2025) Một thầy giáo có 16 cuốn sách khác nhau gồm 4 cuốn sách Toán, 5 cuốn sách Lý và 7 cuốn sách Hóa. Thầy lấy ra ngẫu nhiên 8 cuốn sách để tặng cho học sinh. Tính xác suất để số sách còn lại của thầy có đủ cả ba môn ( làm tròn kết quả đến hàng phần trăm)
], solution: solution-flow([
  Đáp án: $"0,95"$.

  Chọn 8 cuốn sách trong 16 cuốn sách để tặng học sinh có $C_(16)^(8) = 12870$ cách.

  Chọn 8 cuốn sách trong 16 cuốn để sau khi chọn số sách còn lại không đủ 3 môn ta có 3 trường hợp.

  - Trường hợp 1: Chọn 4 cuốn sách Toán và chọn 4 cuốn sách trong 12 cuốn Lý + Hóa còn lại có $C_(12)^(4) = 495$ cách.

  - Trường hợp 2: Chọn 5 cuốn sách Lí và chọn 3 cuốn sách trong 11 cuốn còn lại có $C_(11)^(3) = 165$ cách.

  - Trường hợp 3: Chọn 7 cuốn sách Hóa và chọn 1 cuốn sách trong 9 cuốn còn lại có $C_(9)^(1) = 9$ cách.

  Do đó xác suất chọn 8 cuốn sách trong 16 cuốn để sau khi chọn số sách còn lại có đủ cả 3 môn là

  $1 - frac(495 + 165 + 9, 12870) = frac(4067, 4290) ≈ "0,95"$.
]))

#item(14, source-id: "tu-luyen-14", writing-lines: 12, [
  (Sở Phú Thọ 2025) Có $8$ bạn cùng ngồi xung quanh một cái bàn tròn, mỗi bạn cầm một đồng xu cân đối, đồng chất giống nhau. Tất cả $8$ bạn cùng tung đồng xu của mình, bạn có đồng xu ngửa thì đứng, bạn có đồng xu sấp thì ngồi. Tính xác suất để không có hai bạn liền kề cùng đứng ( Kết quả làm tròn đến hàng phần trăm).
], solution: solution-flow([
  Đáp án: $"0,18"$.

  Gọi $A$ là biến cố không có hai người liền kề cùng đứng.

  Số phần tử của không gian mẫu là $n lr(( Ω)) = 2^(8) = 256$.

  Rõ ràng nếu nhiều hơn $4$ đồng xu ngửa thì biến cố $A$ không xảy ra.

  Để biến cố $A$ xảy ra có các trường hợp sau:

  TH1: Có nhiều nhất $1$ đồng xu ngửa. Kết quả của trường hợp này là $1 + 8 = 9$.

  TH2: Có $2$ đồng xu ngửa.

  Hai đồng xu ngửa kề nhau: có $8$ khả năng.

  Suy ra số kết quả của trường hợp này là $C_(8)^(2) - 8 = 20$.

  TH3: Có $3$ đồng xu ngửa.

  Cả $3$ đồng xu ngửa kề nhau: có 8 kết quả.

  Trong $3$ đồng xu ngửa, có đúng một cặp kề nhau: có $8 dot 4 = 32$ kết quả.

  Suy ra số kết quả của trường hợp này là $C_(8)^(3) - 8 - 32 = 16$.

  TH4: Có $4$ đồng xu ngửa.

  Trường hợp này có $2$ kết quả thỏa mãn biến cố $A$ xảy ra.

  Như vậy $n lr(( A)) = 9 + 20 + 16 + 2 = 47$.

  Xác suất để không có hai bạn liền kề cùng đứng là $P lr(( A)) = frac(n lr(( A)), n lr(( Ω))) = frac(47, 256) ≈ "0,18"$
]))
]
