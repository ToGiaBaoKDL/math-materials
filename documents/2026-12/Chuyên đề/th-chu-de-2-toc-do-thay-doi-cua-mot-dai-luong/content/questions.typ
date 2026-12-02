#import "/templates/lesson.typ": course-exercise, lesson-section
#import "../figures/diagrams.typ": figures
#import "solutions.typ": solutions

#let questions(variant) = {
  let item = course-exercise.with(
    variant: variant, keep-together: false, flow-stem: true,
    writing-flow-prompt: true, writing-keep-together: true,
    writing-fill-page-end: true, writing-line-gap: 8mm,
    solution-leading: 0.78em,
  )

  lesson-section([Bài toán chuyển động], number: 1)

  item(1, [
    Một vật chuyển động theo quy luật $s = - 2 t^(3) + 24 t^(2) + 9 t - 3$ với $t$ là khoảng thời gian tính từ lúc bắt đầu chuyển động và $s$ là quãng đường vật đi được trong khoảng thời gian đó. Hỏi trong khoảng thời gian $10$ giây, kể từ lúc bắt đầu chuyển động, vận tốc lớn nhất của vật đạt được bằng bao nhiêu?
  ], source-id: "bai-hoc-1", writing-lines: 6, solution: solutions.at("bai-hoc-1"))

  item(2, [
    Một chất điểm chuyển động theo quy luật $s (t) = t^(2) - frac(1, 6) t^(3) (m) .$ Tìm thời điểm $t$ (giây) mà tại đó vận tốc $v lr(( "m/s" ))$ của chuyển động đạt giá trị lớn nhất.
  ], source-id: "bai-hoc-2", writing-lines: 5, answers: ([$t = 2$.], [$t = "0,5"$.], [$t = "2,5"$.], [$t = 1$.]), answer-columns: 4, solution: solutions.at("bai-hoc-2"))

  item(3, [
    Một chất điểm chuyển động có phương trình $S = t^(3) - 3 t^(2) - 9 t + 2$, trong đó t được tính bằng giây và S được tính bằng mét. Gia tốc tại thời điểm vận tốc bị triệt tiêu là:
  ], source-id: "bai-hoc-3", writing-lines: 5, answers: ([$- 9 "m/s"^(2)$.], [$9 "m/s"^(2)$.], [$- 12 "m/s"^(2)$.], [$12 "m/s"^(2)$]), answer-columns: 4, solution: solutions.at("bai-hoc-3"))

  item(4, [
    Hiệu quả nhiên liệu E, tính bằng số kilômét đi được trên mỗi lít xăng $lr(( "km/l" ))$, của một mẫu xe ôtô được mô hình hóa theo tốc độ $v lr(( "km/h" ))$ bằng công thức sau: $E (v) = - "0,000025" v^(3) + "0,003" v^(2) + "13,5"$. Mô hình này được áp dụng cho các tốc độ $v$ từ $20 "km/h"$ đến $120 "km/h"$ $lr(( 20 ≤ v ≤ 120 ))$. Tìm giá trị nhiên liệu hiệu quả nhất (tức là đi được nhiều km nhất trên mỗi lít xăng, làm tròn đến hàng phần mười)?
  ], source-id: "bai-hoc-4", writing-lines: 7, solution: solutions.at("bai-hoc-4"))

  item(5, [
    Trong vật lý, một dao động điều hòa là dao động có phương trình chuyển động $x (t) = A cos lr(( ω t + φ ))$ trong đó $A$ là biên độ của dao động, $ω lr(( "rad/s" ))$ là tần số góc, $φ lr(( "rad" ))$ là pha ban đầu. Động năng (Tiếng Anh: Kinetic energy) của một vật là năng lượng nó có được từ chuyển động của nó, được xác định bởi công thức $W = frac(1, 2) m dot v^(2) (t)$ (đơn vị $J$). Trong đó $m ("kg")$ là khối lượng của vật, $v (t) lr(( "m/s" ))$ là vận tốc của vật tại thời điểm $t (s)$. Giả sử một vật có khối lượng $m = 100 g$ dao động điều hòa với phương trình chuyển động $x (t) = 40 cos lr(( 200 π t - frac(π, 3) )) lr(( "cm" ))$. Khi đó, động năng vật đó đạt giá trị lớn nhất bằng bao nhiêu $(J)$ (làm tròn kết quả đến hàng đơn vị)?
  ], source-id: "bai-hoc-5", writing-lines: 8, solution: solutions.at("bai-hoc-5"))

  item(6, [
    Xét một chất điểm chuyển động trên một trục số nằm ngang, chiều dương từ trái sang phải. Giả sử vị trí $s(t)$ (mét) của chất điểm trên trục số đã chọn tại thời điểm $t$ (giây) được cho bởi công thức $s(t) = t^(3) - 9 t^(2) + 15 t "," t ≥ 0 .$

    #align(center, figures.at("truc-so"))

    Hỏi trong khoảng thời gian nào thì chất điểm chuyển động sang phải, trong khoảng thời gian nào thì chất điểm chuyển động sang trái?
  ], source-id: "bai-hoc-6", writing-lines: 7, solution: solutions.at("bai-hoc-6"))

  item(7, [
    Một tàu đổ bộ tiếp cận Mặt Trăng theo cách tiếp cận thẳng đứng và đốt cháy các tên lửa hãm ở độ cao $250 "km"$ so với bề mặt của Mặt Trăng. Trong khoảng 50 giây đầu tiên kể từ khi đốt cháy các tên lửa hãm, độ cao $h$ của con tàu so với bề mặt của Mặt Trăng được tính (gẩn đúng) bởi hàm $h(t) = - "0,01" t^(3) + "1,1" t^(2) - 30 t + 250 ","$ trong đó $t$ là thời gian tính bằng giây và $h$ là độ cao tính bằng kilômét

    a) Gọi $v(t)$ là vận tốc tức thời của con tàu ở thời điểm $t$ (giây) kể từ khi đốt cháy các tên lửa hãm với $0 ≤ t ≤ 50$. Xác định hàm số $v(t)$.

    b) Tại thời điểm $t = 25$ (giây), vận tốc tức thời của con tàu vẫn giảm hay đang tăng trở lại?
  ], source-id: "bai-hoc-7", writing-lines: 9, solution: solutions.at("bai-hoc-7"))

  lesson-section([Bài toán dân số - quần thể], number: 2)

  item(8, [
    Giả sử dân số Việt Nam được dự báo theo mô hình logistic, giai đoạn từ năm 2023 đến hết năm 2035 là hàm số: $P (t) = frac(120, 1 + "0,2" e^(- "0,06" t))$ (triệu người), trong đó $t$ là số năm tính từ đầu năm 2023. Chi phí an sinh xã hội bình quân theo đầu người được mô hình hoá bởi hàm số $C (t) = 25 - 20 e^(- "0,05" t)$ (triệu đồng/người/năm). Tính tốc độ thay đổi của tổng chi phí an sinh xã hội toàn quốc (nghìn tỷ đồng/năm) vào đầu năm 2030. (làm tròn kết quả đến hàng đơn vị)
  ], source-id: "bai-hoc-8", writing-lines: 9, solution: solutions.at("bai-hoc-8"))

  item(9, [
    Giả sử số lượng của một quần thể nấm men tại môi trường nuôi cấy trong phòng thí nghiệm được mô hình hóa bằng hàm số $P (t) = frac(a, b + e^(- "0,75" t))$; trong đó: $a$, $b$ là các số thực và thời gian $t$ được tính bằng giờ. Tại thời điểm ban đầu $t = 0$, quần thể có $20$ tế bào và không ngừng tăng lên với tốc độ $12$ tế bào/giờ. Số lượng của quần thể này tại thời điểm $t = 8$ giờ là bao nhiêu tế bào (làm tròn đến hàng đơn vị)?
  ], source-id: "bai-hoc-9", writing-lines: 7, solution: solutions.at("bai-hoc-9"))

  item(10, [
    Giả sử doanh số (tính bằng số sản phẩm) của một sản phẩm mới (trong vòng một số năm nhất định) tuân theo quy luật logistic được mô hình hoá bằng hàm số $f(t) = frac(5000, 1 + 5 e^(- t)) "," t ≥ 0$ trong đó thời gian $t$ được tính bằng năm, kể từ khi phát hành sản phẩm mới. Khi đó, đạo hàm $f ′ ( t )$ sẽ biểu thị tốc độ bán hàng. Hỏi sau khi phát hành bao nhiêu năm thì tốc độ bán hàng là lớn nhất?
  ], source-id: "bai-hoc-10", writing-lines: 8, solution: solutions.at("bai-hoc-10"))

  lesson-section([Bài toán nồng độ dung dịch], number: 3)

  item(11, [
    Một bể chứa 5000 lít nước tinh khiết. Người ta bơm vào bể đó nước muối có nồng độ 30 gam muối cho mỗi lít nước với tốc độ 25 lít/phút.

    a) Chứng tỏ nồng độ muối trong bể sau $t$ phút (tính bằng tỉ số của khối lượng muối trong bể và thể tích nước trong bể, đơn vị: gam/lít) là $f(t) = frac(30 t, 200 + t)$.

    b) Xem $y = f(t)$ là một hàm số xác định trên nửa khoảng $[ 0 ";" + ∞ )$, hãy tìm tiệm cận ngang của đồ thị hàm số đó.

    c) Nêu nhận xét về nồng độ muối trong bể sau thời gian $t$ ngày càng lớn.
  ], source-id: "bai-hoc-11", writing-lines: 7, solution: solutions.at("bai-hoc-11"))

  item(12, [
    Một cốc chứa $30 "ml"$ dung dịch $"KOH"$ (potassium hydroxide) với nồng độ $100 "mg/ml"$. Một bình chứa dung dịch $"KOH"$ khác với nồng độ $8 "mg/ml"$ được trộn vào cốc.

    a) Tính nồng độ $"KOH"$ trong cốc sau khi trộn $x ( "ml" )$ từ bình chứa, kí hiệu là $C(x)$.

    b) Coi $C(x)$ là hàm số xác định với $x ≥ 0$. Giải thích tại sao nồng độ $"KOH"$ trong cốc giảm theo $x$ nhưng luôn lớn hơn 8 mg/ml.
  ], source-id: "bai-hoc-12", writing-lines: 9, solution: solutions.at("bai-hoc-12"))

  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

  item(1, [
    Trong 5 giây đầu tiên, một chất điểm chuyển động theo phương trình $s(t) = - t^(3) + 6 t^(2) + t + 5$ trong đó $t$ tính bằng giây và $s$ tính bằng mét. Chất điểm có vận tốc tức thời lớn nhất bằng bao nhiêu trong 5 giây đầu tiên đó?
  ], source-id: "tu-luyen-1", writing-lines: 5, solution: solutions.at("tu-luyen-1"))

  item(2, [
    Một chất điểm chuyển động có phương trình chuyển động là $s = - t^(3) + 6 t^(2) + 17 t$, với $t (s)$ là khoảng thời gian tính từ lúc vật bắt đầu chuyển động và $s (m)$ là quãng đường vật đi được trong khoảng thời gian đó. Trong khoảng thời gian 8 giây đầu tiên, vận tốc $v lr(( "m/s" ))$ của chất điểm đạt giá trị lớn nhất bằng?
  ], source-id: "tu-luyen-2", writing-lines: 6, solution: solutions.at("tu-luyen-2"))

  item(3, [
    Một tên lửa bay vào không trung với quãng đường đi được là $s(t) ( "km" )$ là hàm phụ thuộc theo biến $t$ (giây) tuân theo biểu thức sau: $s(t) = e^(t^(2) + 3) + 2 t e^(3 t + 1) ( "km" )$. Hỏi vận tốc của tên lửa sau 1 giây là bao nhiêu (biết hàm biểu thị vận tốc là đạo hàm cấp một của hàm biểu thị quãng đường theo thời gian)?
  ], source-id: "tu-luyen-3", writing-lines: 5, solution: solutions.at("tu-luyen-3"))

  item(4, [
    Một vật được phóng thẳng đứng lên trên từ độ cao $2 m$ với vận tốc ban đầu là $"24,5" "m/s"$. Trong Vật lí, ta biết rằng khi bỏ qua sức cản của không khí thì độ cao $h$ (mét) của vật sau $t$ (giây) được cho bởi công thức $h(t) = 2 + "24,5" t - "4,9" t^(2) .$ Hỏi sau bao nhiêu giây thì vật đạt độ cao lớn nhất?
  ], source-id: "tu-luyen-4", writing-lines: 6, solution: solutions.at("tu-luyen-4"))

  item(5, [
    Kính viễn vọng không gian Hubble được đưa vào vũ trụ ngày 24/4/1990 bằng tàu con thoi Discovery. Vận tốc của tàu con thoi trong sứ mệnh này, từ lúc cất cánh tại thời điểm $t = 0 ( s )$ cho đến khi tên lửa đẩy được phóng đi tại thời điểm $t = 126 ( s )$, cho bởi hàm số sau: $v(t) = "0,001302" t^(3) - "0,09029" t^(2) + 23 ","$ ( $v$ được tính bằng $"ft/s" "," 1$ feet $= "0,3048" m$). Hỏi gia tốc của tàu con thoi sẽ tăng trong khoảng thời gian nào tính từ thời điểm cất cánh cho đến khi tên lửa đẩy được phóng đi?
  ], source-id: "tu-luyen-5", writing-lines: 7, solution: solutions.at("tu-luyen-5"))

  item(6, [
    Độ giảm huyết áp của một bệnh nhân được cho bởi công thức $G (x) = "0,035" x^(2) lr(( 15 - x ))$, trong đó $x$ là liều lượng thuốc được tiêm cho bệnh nhân ( $x$ được tính bằng miligam). Tính liều lượng thuốc cần tiêm (đơn vị miligam) cho bệnh nhân để huyết áp giảm nhiều nhất.
  ], source-id: "tu-luyen-6", writing-lines: 6, solution: solutions.at("tu-luyen-6"))

  item(7, [
    Gia tốc $a(t)$ ( $t$ tính theo giây) của một vật chuyển động là một hàm số liên tục có đồ thị từ giây thứ nhất đến giây thứ ba như hình vẽ sau:

    #align(center, figures.at("do-thi-gia-toc"))

    Tại thời điểm nào vật có vận tốc lớn nhất?
  ], source-id: "tu-luyen-7", writing-lines: 7, answers: ([$t = 1$.], [$t = 3$.], [$t = 2$.], [$t = "1,5"$.]), answer-columns: 4, solution: solutions.at("tu-luyen-7"))

  item(8, [
    Giả sử sự lây lan của một loại virus ở một địa phương có thể được mô hình hoá bằng hàm số $N(t) = - t^(3) + 12 t^(2) "," 0 ≤ t ≤ 12$, trong đó $N$ là số người bị nhiễm bệnh (tính bằng trăm người) và $t$ là thời gian (tuần).

    a) Hãy ước tính số người tối đa bị nhiễm bệnh ở địa phương đó.

    b) Đạo hàm $N ' ( t )$ biểu thị tốc độ lây lan của virus (còn gọi là tốc độ truyền bệnh). Hỏi virus sẽ lây lan nhanh nhất khi nào?
  ], source-id: "tu-luyen-8", writing-lines: 9, solution: solutions.at("tu-luyen-8"))

  item(9, [
    Giả sử số lượng $x$ sản phẩm bán ra của một loại hàng hóa phụ thuộc vào giá bán $p$ (nghìn đồng, $p < 250$) của nó theo công thức $x = frac(250 - p, "0,01" p)$. Khẳng định nào sau đây đúng?
  ], source-id: "tu-luyen-9", writing-lines: 5, answers: ([Số lượng sản phẩm bán ra luôn tăng khi giá bán tăng.], [Số lượng sản phẩm bán ra không đổi khi giá bán giảm.], [Số lượng sản phẩm bán ra luôn giảm khi giá bán giảm.], [Số lượng sản phẩm bán ra luôn giảm khi giá bán tăng.]), answer-columns: 1, solution: solutions.at("tu-luyen-9"))

  item(10, [
    Thể tích nước của một bề bơi sau t phút bơm tính theo công thức $V (t) = frac(1, 100) lr(( 30 t^(3) - frac(t^(4), 4) ))$ $lr(( 0 ≤ t ≤ 90 ))$

    Tốc độ bơm nước tại thời điểm t được tính bởi $v (t) = V ' (t)$. Trong các khẳng định sau, khẳng định nào đúng.
  ], source-id: "tu-luyen-10", writing-lines: 6, answers: ([Tốc độ bơm giảm từ phút 60 đến phút thứ 90.], [Tốc độ bơm luôn giảm.], [Tốc độ bơm tăng từ phút 0 đến phút thứ 75.], [Cả A, B, C đều sai.]), answer-columns: 1, solution: solutions.at("tu-luyen-10"))

  item(11, [
    Số dân của một thị trấn sau $t$ năm kể từ năm 1970 được ước tính bởi công thức $f(t) = frac(26 t + 10, t + 5) ( f(t)$ được tính bằng nghìn người) (Nguồn: Giải tích 12 Nâng cao, NXBGD Việt Nam, 2020).

    a) Tính số dân của thị trấn vào năm 2022 (làm tròn kết quả đến hàng phần nghìn).

    b) Xem $y = f(t)$ là một hàm số xác định trên nửa khoảng $[ 0 ";" + ∞ )$. Khảo sát và vẽ đồ thị hàm số $f(t)$.

    c) Đạo hàm của hàm số $y = f(t)$ biểu thị tốc độ tăng dân số của thị trấn (tính bằng nghìn người/năm).

    - Tính tốc độ tăng dân số vào năm 2022 của thị trấn đó.

    - Vào năm nào thì tốc độ tăng dân số là 0,192 nghìn người/năm?
  ], source-id: "tu-luyen-11", writing-lines: 11, solution: solutions.at("tu-luyen-11"))

  item(12, [
    Số dân của một thị trấn sau $t$ năm kể từ năm 1990 được ước tính bởi công thức $f(t) = frac(27 t + 10, t + 10)$ $( f(t)$ được tính bằng nghìn người).

    a) Số dân của thị trấn vào đầu năm 2005 là 19,57 nghìn người.

    b) Xem $f$ là một hàm số xác định trên nửa khoảng $[ 0 ";" + ∞ )$. Khi đó $f ' ( t ) = frac(260, ( t + 10 )^(2))$

    c) Đạo hàm của hàm số $f$ biểu thị tốc độ tăng dân số của thị trấn (tính bằng nghìn người/năm).

    Khi đó tốc độ tăng dân số được dự kiến vào năm 2008 của thị trấn là $≈ "0,33"$

    d) Đạo hàm của hàm số $f$ biểu thị tốc độ tăng dân số của thị trấn (tính bằng nghìn người/năm).

    Khi đó vào năm 2026 thì tốc độ tăng dân số là 0,125 nghìn người/năm
  ], source-id: "tu-luyen-12", writing-lines: 11, solution: solutions.at("tu-luyen-12"))

  item(13, [
    Sau khi phát hiện một bệnh dịch lở mồm long móng của đàn gia súc của một xã vùng cao, cán bộ y tế ước tính số gia xúc nhiễm bệnh. Kể từ ngày xuất hiện gia súc nhiễm bệnh đầu tiên đến ngày thứ $t$ là $G(t) = 45 t^(2) - t^(3) ","$ (kết quả khảo sát được trong $10$ ngày vừa qua).

    a) $G' ( t ) = 90 t - 3 t^(2)$

    b) $G(0) = 0 ";" G (15) = 625$

    c) Tốc độ truyền bệnh giảm trong khoảng $lr(( 0 ";" 30 ))$

    d) Nếu xem $G' ( t )$ là tốc độ truyền bệnh (con/ngày) tại thời điểm $t$ thì tốc độ truyền bệnh lớn nhất sẽ vào ngày thứ $15$.
  ], source-id: "tu-luyen-13", writing-lines: 10, solution: solutions.at("tu-luyen-13"))

  item(14, [
    Xét một chất điểm chuyển động trên một trục số nằm ngang, chiều dương từ trái sang phải như hình vẽ bên dưới.

    #align(center, figures.at("truc-so"))

    Giả sử vị trí $s (t)$ (mét) của chất điểm trên trục số đã chọn tại thời điểm $t$ (giây) được cho bởi công thức $s (t) = t^(3) - 7 t^(2) + 11 t + 8 "," t ≥ 0$.

    a) Vận tốc tức thời của vật tại thời điểm 4 giây là số dương.

    b) Vận tốc chất điểm giảm trong khoảng $lr(( frac(7, 3) ";" + ∞ ))$.

    c) Trong khoảng 10 giây đầu tiên, vận tốc lớn nhất đạt 11 (mét/giây).

    d) Vị trí của chất điểm tại thời điểm gia tốc triệt tiêu là $frac(223, 27)$ (mét).
  ], source-id: "tu-luyen-14", writing-lines: 10, solution: solutions.at("tu-luyen-14"))

  item(15, [
    Khi bỏ qua sức cản của không khi, độ cao (mét) của một vật được phóng thẳng đứng lên trên từ điểm cách mặt đất $2 "m"$ với vận tốc ban đầu $"88,2" "km/h"$ là $h (t) = a t^(2) + b t + c lr(( a < 0 ))$ trong đó $t$ là thời gian tính bằng giây kể từ khi bắt đầu vật được phóng lên. Biết sau 1 giây kể từ lúc được phóng lên vận tốc của vật đạt được là $"14,7" "m/s"$.

    a) Độ cao đạt được của vật sau 2 giây kể từ lúc bắt đầu được phóng lên là $"31,4" "m"$.

    b) Sau 3 giây vật đạt độ cao lớn nhất.

    c) Vật tốc của vật tăng trong khoảng thời gian $t ∈ lr([ 0 ";" 3 ])$.

    d) Vận tốc của vật lúc chạm đất làm tròn đến hàng phần trăm là $- "25,29" lr(( "m/s" ))$.
  ], source-id: "tu-luyen-15", writing-lines: 11, solution: solutions.at("tu-luyen-15"))

  item(16, [
    Giả sử sự lây lan của một loại virus ở một địa phương có thể được mô hình hóa bằng hàm số $N (t) = - t^(3) + 15 t^(2)$, $0 ≤ t ≤ 15$, trong đó $N$ là số người bị nhiễm bệnh (tính bằng trăm người) và $t$ là thời gian (tuần).

    a) Ở tuần thứ $4$, có $176$ người bị nhiễm bệnh ở địa phương đó.

    b) Số người tối đa bị nhiễm bệnh ở địa phương đó là $50000$ người.

    c) Tốc độ lây lan của virus (còn gọi là tốc độ truyền bệnh) ở tuần thứ $3$ lớn hơn tuần thứ $2$.

    d) Virus lây lan nhanh nhất ở tuần thứ $10$.
  ], source-id: "tu-luyen-16", writing-lines: 11, solution: solutions.at("tu-luyen-16"))

  item(17, [
    Sự phân hủy của rác thải hữu cơ có trong nước sẽ làm tiêu hao oxy hòa tan trong nước. Nồng độ oxy (mg/l) trong một hồ nước sau t giờ ( $t ≥ 0$) khi một lượng rác thải hữu cơ bị xả vào hồ xấp xỉ bởi hàm số $f (t) = 5 - frac(15 t, 9 t^(2) + 1)$.

    a) Sau 1 giờ, nồng độ oxy trong nước là $"3,5" lr(( "mg/l" ))$

    b) Nồng độ oxy trong hồ nước có thời điểm vượt quá $5 lr(( "mg/l" ))$

    c) Ban đầu, nồng độ oxy trong nước là cao nhất.

    d) Nồng độ oxy trong hồ nước thấp nhất là $"2,5" lr(( "mg/l" ))$
  ], source-id: "tu-luyen-17", writing-lines: 10, solution: solutions.at("tu-luyen-17"))
}
