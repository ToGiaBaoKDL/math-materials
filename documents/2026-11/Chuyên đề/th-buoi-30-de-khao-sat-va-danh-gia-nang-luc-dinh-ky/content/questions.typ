#import "/templates/lesson.typ": exercise, lesson-section
#import "figures.typ": *
#import "solutions.typ": solutions
#let questions(variant) = [
#let item = exercise.with(variant:variant, question-gap:4mm, keep-together:false, flow-stem:true, writing-lines:7, writing-keep-together:true)
#lesson-section([TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], badge:"I")
Thí sinh trả lời từ câu 1 đến câu 12. Mỗi câu hỏi thí sinh chỉ chọn một phương án.
#item("1", [
Cho hàm số $y = f(x) = frac(2 x - 1, x + 1)$. Giá trị $f' lr(( 3 ))$ bằng
], source-id:"phan-1-cau-1", writing-lines:3, writing-line-gap:7mm, writing-heading-gap:1mm, answers: ([$frac(4, 5)$.], [$frac(3, 16)$.], [$frac(2, 9)$.], [$frac(1, 6)$.]), answer-columns:4, solution: solutions.at("phan-1-cau-1"))
#item("2", [
Cho hình lập phương $A B C D . A' B' C' D'$.

#if variant != "de-cach" { align(center, cube()) }

Vectơ nào dưới đây bằng $arrow(A D)$?
], source-id:"phan-1-cau-2", writing-lines:3, writing-line-gap:7mm, writing-heading-gap:1mm, figure-side: if variant == "de-cach" { scale(73%, reflow:true, cube()) }, figure-columns:(1fr, 62mm), answers: ([$arrow(B C')$.], [$arrow(D C)$.], [$arrow(B' C')$.], [$arrow(A B)$.]), answer-columns:4, solution: solutions.at("phan-1-cau-2"))
#item("3", [
Công bội của cấp số nhân $( u _(n) )$ biết $u _(3) = 4$ và $u _(4) = 8$ là
], source-id:"phan-1-cau-3", answers: ([$q = - 4$.], [$q = 2$.], [$q = frac(1, 2)$.], [$q = 4$.]), answer-columns:4, solution: solutions.at("phan-1-cau-3"))
#item("4", [
Khảo sát thời gian tập thể dục của một số học sinh khối 11 thu được mẫu số liệu ghép nhóm sau:

#block(width: 100%, breakable: false)[#align(center, table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), align:center+horizon, inset:3pt, stroke:0.6pt+rgb("#B00012"), fill:(x,y)=>if y==0 {rgb("#FFE7EB")}, [Thời gian (phút)], [$lr([ 0 ";" 20 ))$], [$lr([ 20 ";" 40 ))$], [$lr([ 40 ";" 60 ))$], [$lr([ 60 ";" 80 ))$], [$lr([ 80 ";" 100 ))$], [Số học sinh], [5], [9], [13], [10], [6]))]

Trung vị mẫu số liệu trên gần số nào nhất?
], source-id:"phan-1-cau-4", answers: ([41,23.], [51,54.], [40,55.], [50,44.]), answer-columns:4, solution: solutions.at("phan-1-cau-4"))
#item("5", [
Cho hàm số $y = - x ^(3) + 3 x ^(2) + 9 x - 1$. Hệ số góc lớn nhất của tiếp tuyến với đồ thị hàm số là
], source-id:"phan-1-cau-5", answers: ([9.], [12.], [6.], [8.]), answer-columns:4, solution: solutions.at("phan-1-cau-5"))
#item("6", [
Cho hình chóp $S . A B C$ có $S A ⊥ lr(( A B C ))$, $S A = frac(3 a, 2)$, đáy $A B C$ là tam giác đều cạnh $a$. Tính số đo của góc nhị diện $lr([ S "," B C "," A ])$.
], source-id:"phan-1-cau-6", answers: ([$30 °$.], [$90 °$.], [$120 °$.], [$60 °$.]), answer-columns:4, solution: solutions.at("phan-1-cau-6"))
#item("7", [
Cho hàm số $y = f lr(( x ))$ có bảng biến thiên như hình bên dưới.

#align(center, diagram("tien-can", wide:true))

Đồ thị hàm số $y = f lr(( x ))$ có tổng số bao nhiêu đường tiệm cận đứng và ngang?
], source-id:"phan-1-cau-7", answers: ([$2$.], [$0$.], [$1$.], [$3$.]), answer-columns:4, solution: solutions.at("phan-1-cau-7"))
#item("8", [
Phương trình $sin x = - 1$ có nghiệm là
], source-id:"phan-1-cau-8", answers: ([$x = frac(π, 2) + k 2 π "," k ∈ ℤ$.], [$x = π + k 2 π "," k ∈ ℤ$.], [$x = k π "," k ∈ ℤ$.], [$x = - frac(π, 2) + k 2 π "," k ∈ ℤ$.]), answer-columns:2, solution: solutions.at("phan-1-cau-8"))
#item("9", [
Trong không gian $O x y z$, cho điểm $A ( 1 ";" 0 ";" 1 )$. Tìm tọa độ điểm $C$ thỏa mãn $arrow(A C) = ( 3 ";" 3 ";" 0 )$?
], source-id:"phan-1-cau-9", answers: ([$C ( 2 ";" 3 ";" 1 )$.], [$C ( 3 ";" 3 ";" 0 )$.], [$C ( - 3 ";" - 3 ";" - 1 )$.], [$C ( 4 ";" 3 ";" 1 )$.]), answer-columns:4, solution: solutions.at("phan-1-cau-9"))
#item("10", [
Trong không gian $O x y z ","$ hình chiếu vuông góc của điểm $M ( - 2 ";" 3 ";" 4 )$ lên trục $O y$ là điểm nào?
], source-id:"phan-1-cau-10", answers: ([$M _(1) ( - 2 ";" 0 ";" 0 )$.], [$M _(2) ( 0 ";" 3 ";" 0 )$.], [$M _(3) ( 0 ";" 0 ";" 4 )$.], [$M _(4) ( - 2 ";" 0 ";" 4 )$.]), answer-columns:2, solution: solutions.at("phan-1-cau-10"))
#item("11", [
Giá trị lớn nhất của hàm số $y = x ^(3) - 3 x$ trên đoạn $lr([ 0 ";" 3 ])$ bằng
], source-id:"phan-1-cau-11", answers: ([$0$.], [$2$.], [$18$.], [$- 2$.]), answer-columns:4, solution: solutions.at("phan-1-cau-11"))
#item("12", [
Cho hàm số đa thức bậc ba $y = a x ^(3) + b x ^(2) + c x + d lr(( a ≠ 0 ))$ có đồ thị như hình vẽ.

#align(center, cubic())

Hàm số đã cho nghịch biến trên khoảng nào dưới đây?
], source-id:"phan-1-cau-12", answers: ([$lr(( - 2 ";" 0 ))$.], [$lr(( 0 ";" + ∞ ))$.], [$(-1;1)$.], [$lr(( 1 ";" + ∞ ))$.]), answer-columns:4, solution: solutions.at("phan-1-cau-12"))
#lesson-section([TRẮC NGHIỆM ĐÚNG – SAI], badge:"II")
Thí sinh trả lời từ câu 1 đến câu 4. Trong mỗi ý a), b), c), d), ở mỗi câu, thí sinh chọn đúng hoặc sai.
#item("1", [
Bảng dưới đây biểu diễn mẫu số liệu ghép nhóm về cân nặng một số quả dưa được lựa chọn ngẫu nhiên từ một lô hàng:

#align(center, table(columns: (auto, 1fr, 1fr, 1fr, 1fr, 1fr), align:center+horizon, inset:3pt, stroke:0.6pt+rgb("#B00012"), fill:(x,y)=>if y==0 {rgb("#FFE7EB")}, [Cân nặng (g)], [$lr([ 750 ";" 770 ))$], [$lr([ 770 ";" 790 ))$], [$lr([ 790 ";" 810 ))$], [$lr([ 810 ";" 830 ))$], [$lr([ 830 ";" 850 ))$], [Số lượng], [12], [25], [38], [20], [5]))
], source-id:"phan-2-cau-1", statements: ([a) Khoảng tứ phân vị của mẫu số liệu ghép nhóm trên là $Δ _(Q) = "29,6"$.], [b) Khoảng biến thiên của mẫu số liệu ghép nhóm trên là 80 g.], [c) Tứ phân vị thứ ba của mẫu số liệu ghép nhóm trên là $Q _(3) = 830$.], [d) Số phần tử của mẫu (cỡ mẫu) là $n = 100$.]), solution: solutions.at("phan-2-cau-1"))
#item("2", [
Cho hàm số $y = frac(x ^(2) - 3 x + 6, x - 1)$.
], source-id:"phan-2-cau-2", statements: ([a) Đường tiệm cận xiên của đồ thị hàm số là đường thẳng $y = a x + b$. Khi đó $a - 2 b = 5$.], [b) Đường thẳng đi qua 2 điểm cực trị của đồ thị hàm số có phương trình là $y = 2 x - 3$], [c) Gọi $A "," B$ lần lượt là các điểm cực đại, cực tiểu của đồ thị hàm số và $O$ là gốc tọa độ. Diện tích tam giác $O A B$ bằng 6.], [d) Hàm số nghịch biến trên khoảng $lr(( - 1 ";" 3 ))$.]), solution: solutions.at("phan-2-cau-2"))
#item("3", [
Cho hàm số $y = f lr(( x ))$ có bảng biến thiên như sau.

#align(center, diagram("xet-dau", wide:true))
], source-id:"phan-2-cau-3", statements: ([a) Hàm số đồng biến trên khoảng $lr(( - ∞ ";" - 2 ))$.], [b) Biết rằng hàm số $y = f lr(( x ))$ có đồ thị đi qua điểm $A lr(( 1 ";" 3 ))$ và đạt giá trị nhỏ nhất trên đoạn $lr([ - 1 ";" 2 ])$ tại $x = 1$. Khi đó: $f lr(( - 1 )) + f lr(( 2 )) - 2 f lr(( 1 )) > 0$.], [c) Hàm số $y = f lr(( x ))$ có $2$ điểm cực tiểu.], [d) Hàm số đạt cực đại tại $x = 2$.]), solution: solutions.at("phan-2-cau-3"))
#item("4", [
Cho lăng trụ đứng $A B C . A' B' C'$ có $A C = a "," B C = 2 a "," hat(A C B) = 120 °$. Biết số đo góc nhị diện $lr([ C' "," A B "," C ])$ bằng $60 °$.
], source-id:"phan-2-cau-4", statements: ([a) Diện tích tam giác $A B C$ là $frac(a ^(2) sqrt(3), 2)$.], [b) $C C' = frac(a sqrt(21), 7)$.], [c) Khoảng cách từ điểm $C$ đến mặt phẳng $lr(( A B C' ))$ là $frac(a sqrt(7), 14)$.], [d) Khoảng cách giữa hai đường thẳng $B C$ và $A C'$ là $frac(3 a sqrt(19), 19)$.]), solution: solutions.at("phan-2-cau-4"))
#if variant == "de-cach" { pagebreak(weak: true) }
#lesson-section([TRẮC NGHIỆM TRẢ LỜI NGẮN], badge:"III")
Thí sinh trả lời từ câu 1 đến câu 6.
#item("1", [
Cho hình chóp $S . A B C$ có đáy $A B C$ là tam giác đều cạnh bằng $1$, cạnh bên $S A$ vuông góc với đáy. Gọi $M$ là trung điểm của $S A$ (hình vẽ bên dưới). Biết hai đường thẳng $C M$ và $S B$ hợp nhau một góc $45 °$, khoảng cách giữa hai đường thẳng $C M$ và $S B$ bằng bao nhiêu? (Kết quả làm tròn tới hàng phần trăm)

#align(center, diagram("chop"))
], source-id:"phan-3-cau-1", solution: solutions.at("phan-3-cau-1"))
#item("2", [
Một gia đình đan lưới đánh cá, mỗi ngày đan được $x$ mét lưới ($1 ≤ x ≤ 18$). Tổng chi phí sản xuất $x$ mét lưới, tính bằng nghìn đồng, cho bởi hàm chi phí:$C ( x ) = x ^(3) - 3 x ^(2) - 20 x + 500$

Giả sử gia đình làm nghề đan lưới bán hết sản phẩm mỗi ngày với giá 220 nghìn đồng/mét.

Gọi $L lr(( x ))$ là lợi nhuận thu được khi bán $x$ mét lưới. Hỏi lợi nhuận tối đa của gia đình đan lưới trong một ngày (đơn vị tính nghìn đồng)?
], source-id:"phan-3-cau-2", solution: solutions.at("phan-3-cau-2"))
#item("3", [
Một phần đường chạy của tàu lượn siêu tốc khi gắn hệ trục tọa độ $O x y$ được mô phỏng như hình vẽ dưới đây. Biết đường chạy của nó có dạng đồ thị hàm số bậc ba $f lr(( x )) = a x ^(3) + b x ^(2) + c x + d$

với $0 ≤ x ≤ 80$, tàu lượn xuất phát từ điểm $A$ đồng thời đi qua các điểm $B "," C "," D$. Đơn vị trên mỗi trục là mét. Gọi $h$ là độ cao lớn nhất mà tàu lượn siêu tốc đạt được so với mặt đất (xem trục $O x$ là mặt đất). Vận tốc của tàu lượn phụ thuộc vào vị trí của nó và cho bởi công thức: $v lr(( x )) = sqrt(2 g ⋅ lr(( h - f lr(( x )) ))) lr(( "m" / "s" ))$ với $g = "9,8" "m" / "s" ^(2)$. Tính vận tốc cực đại của tàu lượn khi nó xuống dốc (làm tròn kết quả đến hàng phần mười).

#align(center, coaster())
], source-id:"phan-3-cau-3", solution: solutions.at("phan-3-cau-3"))
#item("4", [
Trong không gian $O x y z$, cho hai điểm $A lr(( - 2 ";" 0 ";" - 3 )) "," B lr(( - 4 ";" 1 ";" - 1 ))$. Biết $M lr(( a ";" b ";" c ))$ thuộc mặt phẳng $lr(( O y z ))$ sao cho $M A + M B$ đạt giá trị nhỏ nhất. Khi đó $a + b + c$ bằng bao nhiêu?
], source-id:"phan-3-cau-4", solution: solutions.at("phan-3-cau-4"))
#item("5", [
Hai chiếc flycam được điều khiển cùng bay lên tại một địa điểm. Sau một thời gian bay, chiếc flycam thứ nhất cách điểm xuất phát về phía Bắc $20 lr(( m ))$ và về phía Tây $10 lr(( m ))$, đồng thời cách mặt đất $"0,7" lr(( m ))$. chiếc flycam thứ hai cách điểm xuất phát về phía Nam $30 lr(( m ))$ và về phía Đông $25 lr(( m ))$, đồng thời cách mặt đất $1 lr(( m ))$. Trên mặt đất người ta xác định một vị trí sao cho tổng khoảng cách từ đó đến hai chiếc flycam ngắn nhất. Tính khoảng cách $lr(( m ))$ từ điểm xuất phát đến vị trí vừa xác định được. (Kết quả làm tròn đến hàng phần trăm).
], source-id:"phan-3-cau-5", solution: solutions.at("phan-3-cau-5"))
#item("6", [
Một đa giác đều có $20$ đỉnh, tất cả các cạnh của đa giác sơn màu xanh và tất cả các đường chéo của đa giác đó sơn màu đỏ. Gọi $X$ là tập hợp tất cả các tam giác có ba đỉnh là các đỉnh của đa giác đều trên. Người ta chọn ngẫu nhiên từ $X$ một tam giác. Xác suất để chọn được tam giác có ba cạnh cùng màu là $frac(a, b)$ ($a ∈ ℕ$, $b ∈ ℕ ^(*)$; $frac(a, b)$ là phân số tối giản). Khi đó $a + b$ bằng
], source-id:"phan-3-cau-6", solution: solutions.at("phan-3-cau-6"))
]
