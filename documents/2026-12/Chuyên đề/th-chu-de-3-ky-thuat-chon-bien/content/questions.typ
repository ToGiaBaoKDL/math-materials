#import "../figures/arc.typ": widearc
#import "/templates/lesson.typ": course-exercise, lesson-section
#import "solutions.typ": solutions

#let questions(variant) = {
  let exercise = course-exercise.with(variant: variant, answers-beside-figure: true, question-gap: if variant == "dap-an" { 6mm } else { 3mm }, keep-together: variant == "dap-an", flow-stem: true, writing-single-page: true, writing-line-gap: 8mm, solution-leading: 0.74em)

  let item(number, body, solution: [], new-writing-page: false, ..options) = {
    if variant == "de-cach" and new-writing-page { pagebreak(weak: true) }
    exercise(number, {
      if variant == "dap-an" {
        set par(leading: 0.65em)
        body
      } else { body }
    }, ..options, solution: [
      #set par(spacing: 2mm)
      #solution
    ])
  }

  item(1, [
    Để tạo một kiện hàng dạng hình lăng trụ đứng với đáy là hình chữ nhật có chiều dài gấp đôi chiều rộng, người ta dùng các thanh gỗ ghép khít đóng lại với nhau. Biết rằng, dung tích kiện hàng bằng $9 "m"^(3)$ và giá thành $1 "m"^(2)$ gỗ sử dụng là 200000 đồng. Hỏi sau khi hoàn thành kiện hàng đó, người ta cần bỏ ra ít nhất bao nhiêu triệu đồng? (diện tích các mép giữa hai mặt kề nhau không đáng kể).

    Trả lời:……………………
  ], source-id: "bai-hoc-1", writing-lines: 6, figure-side: image("../figures/kien-go.svg", width: 100%), figure-columns: (1fr, 43mm), solution: solutions.at("bai-hoc-1"))

  item(2, [
    Người ta cần xây một bể chứa nước sản xuất dạng khối hộp chữ nhật không nắp có thể tích bằng $200 "m"^(3)$. Đáy bể là hình chữ nhật có chiều dài gấp đôi chiều rộng. Chi phí để xây bể là $300$ nghìn đồng/ $"m"^(2)$ (chi phí được tính theo diện tích xây dựng, bao gồm diện tích đáy và diện tích xung quanh, không tính chiều dày của đáy và thành bể). Hãy xác định chi phí thấp nhất để xây bể(làm tròn đến đơn vị triệu đồng).

    Trả lời:……………………
  ], source-id: "bai-hoc-2", new-writing-page: true, writing-lines: 5, solution: solutions.at("bai-hoc-2"))

  item(3, [
    Một nhà sản xuất cần làm ra những chiếc bình có dạng hình trụ với dung tích 1000 cm³. Mặt trên và mặt dưới của bình được làm bằng vật liệu có giá 1,2 nghìn đồng/cm², trong khi mặt bên của bình được làm bằng vật liệu có giá 0,75 nghìn đồng/cm². Tìm các kích thước của bình để chi phí vật liệu sản xuất mỗi chiếc bình là nhỏ nhất.
  ], source-id: "bai-hoc-3", writing-lines: 6, solution: solutions.at("bai-hoc-3"))

  item(4, [
    Ông X muốn xây một bình chứa hình trụ có thể tích $72 "m"^(3)$. Đáy làm bằng bêtông giá $100$ nghìn đồng $"/" "m"^(2)$, thành làm bằng tôn giá $90$ nghìn đồng $"/" "m"^(2)$, nắp bằng nhôm giá $140$ nghìn đồng $"/" "m"^(2)$. Vậy đáy của hình trụ có bán kính bằng bao nhiêu để chi phí xây dựng là thấp nhất?
  ], source-id: "bai-hoc-4", new-writing-page: true, writing-lines: 5, solution: solutions.at("bai-hoc-4"), answers: ([$frac(sqrt(3), root(3, π)) lr(( "m" ))$.], [$frac(3, root(3, π)) lr(( "m" ))$.], [$frac(2, root(3, π)) lr(( "m" ))$.], [$frac(3 root(3, 3), 2 root(3, π)) lr(( "m" ))$.]), answer-columns: 4)

  item(5, [
    Một cơ sở sản xuất đồ gia dụng được đặt hàng làm các chiếc cốc hình nón không nắp bằng nhôm có thể tích là $V = 9 π a^(3)$. Để tiết kiệm sản xuất và mang lợi nhuận cao nhất thì cơ sở sẽ sản xuất những chiếc cốc hình nón có bán kính miệng cốc $R$ sao cho diện tích nhôm cần sử dụng là ít nhất. Tính $R$ theo $a ?$
  ], source-id: "bai-hoc-5", writing-lines: 6, keep-together: true, solution: solutions.at("bai-hoc-5"))

  item(6, [
    Anh An chèo thuyền từ điểm $A$ trên bờ một con sông thẳng rộng $3 "km"$ và muốn đến điểm $B$ ở bờ đối diện cách $8 "km"$ về phía hạ lưu càng nhanh càng tốt. Anh An có thể chèo thuyền trực tiếp qua sông đến điểm $C$ rồi chạy bộ đến $B$, hoặc anh có thể chèo thuyền thẳng đến $B$, hoặc anh cũng có thể chèo thuyền đến một điểm $D$ nào đó giữa $C$ và $B$ rồi chạy bộ đến $B$. Nếu vận tốc chèo thuyền là $6 "km/h"$ và vận tốc chạy bộ là $8 "km/h"$ thì anh An phải chèo thuyền sang bờ ở điểm nào để đến được $B$ càng sớm càng tốt? (Giả sử rằng vận tốc của nước là không đáng kể so với vận tốc chèo thuyền của anh An).

    #align(center, image("../figures/schema-82.svg", width: 51.5mm))
  ], source-id: "bai-hoc-6", new-writing-page: true, writing-lines: 8, solution: solutions.at("bai-hoc-6"))

  item(7, [
    Một đường dây điện được nối từ một nhà máy điện ở $A$ đến một hòn đảo ở $C$ như Hình. Khoảng cách từ $C$ đến $B$ là $4 "km"$. Bờ biển chạy thẳng từ $A$ đến $B$ với khoảng cách là $10 "km"$. Tổng chi phí lắp đặt cho 1 km dây điện trên biển là 50 triệu đồng, còn trên đất liền là 30 triệu đồng.

    #align(center, image("../figures/schema-112.svg", width: 80.7mm))

    Xác định vị trí điểm $M$ trên đoạn $A B$ (điểm nối dây từ đất liền ra đảo) để tổng chi phí lắp đặt là nhỏ nhất.
  ], source-id: "bai-hoc-7", new-writing-page: true, writing-lines: 5, solution: solutions.at("bai-hoc-7"))

  item(8, [
    Một bức tường cao $2 "m"$ nằm song song với tòa nhà và cách tòa nhà $2 "m"$. Người ta muốn chế tạo một chiếc thang bắc từ mặt đất bên ngoài bức tường, gác qua bức tường và chạm vào tòa nhà (xem hình vẽ). Hỏi chiều dài tối thiểu của thang bằng bao nhiêu mét ?

    Trả lời:……………………
  ], source-id: "bai-hoc-8", writing-lines: 6, figure-side: image("../figures/thang-131.svg", width: 100%), figure-columns: (1fr, 65mm), solution: solutions.at("bai-hoc-8"))

  item(9, [
    Cho một tấm nhôm hình lục giác đều cạnh $90 lr(( "cm" ))$. Người ta cắt ở mỗi đỉnh của tấm nhôm hai hình tam giác vuông bằng nhau, biết cạnh góc vuông nhỏ bằng $x lr(( "cm" ))$ (cắt phần tô đậm của tấm nhôm) rồi gập tấm nhôm như hình vẽ để được một hình lăng trụ lục giác đều không có nắp. Tìm x để thể tích của khối lăng trụ lục giác đều trên là lớn nhất (đơn vị cm).

    #align(center, image("../figures/gap-lang-tru-luc-giac.svg", width: 149mm))
  ], source-id: "bai-hoc-9", new-writing-page: true, writing-lines: 8, keep-together: true, solution: solutions.at("bai-hoc-9"))

  item(10, [
    (Sở Thái Nguyên 2025) Một hồ nước hình bán nguyệt có đường kính $A B = 150 m .$ Một người chèo thuyền theo một đường thẳng với vận tốc 1,5 $"km/h"$ từ vị trí $A$ đến vị trí $C$ bất kỳ trên cung $widearc(A B)$. Tại vị trí $C$ người đó nghỉ 2 phút rồi tiếp tục đi bộ dọc theo cung nhỏ $widearc(C B)$ đến $B ","$ sau đó đi bộ theo đường thẳng $B A$ để quay về $A$ với vận tốc 3 $"km/h"$ (tham khảo hình vẽ). Hỏi thời gian chậm nhất mà người đó về đến $A$ là bao nhiêu phút? (Kết quả làm tròn đến hàng phần mười)

    #align(center, grid(columns: (57mm, 67mm), gutter: 10mm, align: horizon, image("../figures/anh-ho.png", width: 100%), image("../figures/ho-ban-nguyet.svg", width: 100%)))
  ], source-id: "bai-hoc-10", new-writing-page: true, writing-lines: 8, keep-together: true, solution: solutions.at("bai-hoc-10"))
  if variant == "de-cach" { pagebreak(weak: true) }
  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

  item(1, [
    Từ một tấm bìa carton hình vuông có độ dài cạnh bằng $60 "cm"$, người ta cắt bốn hình vuông bằng nhau ở bốn góc rồi gập thành một chiếc hộp có dạng hình hộp chữ nhật không có nắp. Tính cạnh của các hình vuông bị cắt sao cho thể tích của chiếc hộp là lớn nhất.

    #if variant != "de-cach" { align(center, image("../figures/schema-186.svg", width: 93.9mm)) }

    Trả lời:……………………
  ], figure-side: if variant == "de-cach" { image("../figures/schema-186.svg", width: 100%) }, figure-columns: (1fr, 53mm), source-id: "tu-luyen-1", writing-lines: 5, solution: solutions.at("tu-luyen-1"))

  item(2, [
    Từ một tấm bìa hình chữ nhật có chiều rộng $30 "cm"$ và chiều dài $80 "cm"$ (Hình a), người ta cắt ở bốn góc bốn hình vuông có cạnh $x ( "cm" )$ với $5 ≤ x ≤ 10$ và gấp lại để tạo thành chiếc hộp có dạng hình hộp chữ nhật không nắp như Hình b, tìm $x$ để thể tích chiếc hộp là lớn nhất (kết quả làm tròn đến hàng phần trăm).

    #if variant != "de-cach" { align(center, image("../figures/schema-202.svg", width: 134.1mm)) }

    Trả lời:……………………
  ], figure-side: if variant == "de-cach" { image("../figures/schema-202.svg", width: 100%) }, figure-columns: (1fr, 63mm), source-id: "tu-luyen-2", writing-lines: 5, solution: solutions.at("tu-luyen-2"))

  item(3, [
    Người ta muốn xây một cái bể chứa nước lớn dạng một khối hộp chữ nhật không nắp có thể tích bằng $288 m^(3)$. Đáy bể là hình chữ nhật có chiều dài gấp đôi chiều rộng, tiền chi phí xây bể là $"500.000"$ đồng/ $m^(2)$. Xác định các kích thước của bể hợp lí thì chi phí sẽ thấp nhất. Hỏi chi phí thấp nhất để xây bể là bao nhiêu ?
  ], source-id: "tu-luyen-3", new-writing-page: true, writing-lines: 6, solution: solutions.at("tu-luyen-3"), answers: ([$168$ triệu đồng.], [$54$ triệu đồng.], [$108$ triệu đồng.], [$90$ triệu đồng.]), answer-columns: if variant == "de" { auto } else { 2 })

  item(4, [
    Một người dự định làm một bể chứa nước hình trụ bằng inốc có nắp đậy với thể tích $1$ (m#super[3]). Chi phí mỗi m#super[2] đáy là $600$ nghìn đồng, mỗi m#super[2] nắp là $200$ nghìn đồng và mỗi m#super[2] mặt bên là $400$ nghìn đồng. Hỏi bán kính bể là bao nhiêu để chi phí làm bể ít nhất?
  ], source-id: "tu-luyen-4", writing-lines: 5, solution: solutions.at("tu-luyen-4"), answers: ([$root(3, 2 π)$.], [$root(3, frac(1, 2))$.], [$root(3, frac(1, 2 π))$.], [$root(3, frac(1, π))$.]), answer-columns: 2)

  item(5, [
    Một người bán gạo muốn đóng một thùng tôn đựng gạo có thể tích không đổi bằng $10 m^(3)$. Thùng tôn là hình hộp chữ nhật có chiều dài đáy bằng hai lần chiều rộng và không có nắp. Trên thị trường giá tôn làm đáy thùng là $"75.000" / m^(2)$ và giá tôn làm thành xung quanh thùng là $"55.000" / m^(2)$. Tính chi phí thấp nhất để làm thùng đựng gạo. (Làm tròn đến hàng nghìn)
  ], source-id: "tu-luyen-5", new-writing-page: true, writing-lines: 6, solution: solutions.at("tu-luyen-5"), answers: ([$"1.418.000"$ đồng.], [$"1.403.000"$ đồng.], [$"1.402.000"$ đồng.], [$"1.417.000"$ đồng.]), answer-columns: 2)

  item(6, [
    Ông A dự định sử dụng hết $"5,5" m^(2)$ kính để làm một bể cá có dạng hình hộp chữ nhật không nắp, chiều dài gấp đôi chiều rộng (các mối ghép có kích thước không đáng kể). Bể cá có dung tích lớn nhất bằng bao nhiêu (kết quả làm tròn đến hàng phần trăm) ?:
  ], source-id: "tu-luyen-6", writing-lines: 5, solution: solutions.at("tu-luyen-6"), answers: ([$"1,17" m^(3)$.], [$"1,01" m^(3)$.], [$"1,51" m^(3)$.], [$"1,40" m^(3)$.]), answer-columns: 2)

  item(7, [
    Cho một tấm bìa hình vuông có cạnh $2 m$. Từ tấm bìa này làm một mô hình kim tự tháp Ai Cập, người ta cắt bỏ bốn tam giác cân bằng nhau có cạnh đáy là các cạnh của hình vuông rồi gấp lên và ghép lại thành một hình chóp tứ giác đều.


    Thể tích của mô hình lớn nhất khi cạnh đáy của mô hình bằng $frac(a sqrt(2), b) lr(( m ))$ ( $a "," b ∈ ℤ ";" a "," b$ nguyên tố cùng nhau). Tính tổng $a^(2) + b^(2)$ ?
  ], figure-side: image("../figures/image313.svg", width: 100%), figure-columns: (1fr, 49mm), source-id: "tu-luyen-7", new-writing-page: true, writing-lines: 7, solution: solutions.at("tu-luyen-7"))

  item(8, [
    Cho hình vuông $A B C D$ có cạnh bằng 4, chính giữa có một hình vuông đồng tâm với $A B C D$. Biết rằng bốn tam giác là bốn tam giác cân. Hỏi tổng diện tích của hình vuông ở giữa và bốn tam giác cân nhỏ nhất bằng bao nhiêu?

  ], figure-side: image("../figures/image330.svg", width: 100%), figure-columns: (1fr, 46mm), source-id: "tu-luyen-8", writing-lines: 5, solution: solutions.at("tu-luyen-8"), answers: ([$frac(19, 3)$.], [$frac(17, 3)$.], [$frac(16, 3)$.], [$frac(14, 3)$.]), answer-columns: auto, answer-gap: 2.5mm)

  item(9, [
    Một tấm kẽm hình chữ nhật $A B C D$ có cạnh $A B = 30 "cm"$; $B C = 20 "cm"$. Người ta gập tấm kẽm theo hai cạnh $E F$ và $G H$ cho đến khi $A D$ và $B C$ trùng nhau như hình vẽ để được một hình lăng trụ khuyết hai đáy. Giá trị của $x$ để thể tích khối lăng trụ lớn nhất là:

    #if variant != "dap-an" { align(center, image("../figures/image351.svg", width: 126.4mm)) }
  ], figure-side: if variant == "dap-an" { image("../figures/image351.svg", width: 100%) }, figure-columns: (1fr, 69mm), source-id: "tu-luyen-9", new-writing-page: true, writing-lines: 8, solution: solutions.at("tu-luyen-9"), answers: ([$x = 10 lr(( "cm" ))$.], [$x = 9 lr(( "cm" ))$.], [$x = 8 lr(( "cm" ))$.], [$x = 5 lr(( "cm" ))$.]), answer-columns: 2)

  item(10, [
    Một khúc gỗ có dạng hình khối nón có bán kính đáy bằng $r = 2 "m"$, chiều cao $h = 6 "m"$. Bác thợ mộc chế tác từ khúc gỗ đó thành một khúc gỗ có dạng hình khối trụ như hình vẽ. Gọi $V$ là thể tích lớn nhất của khúc gỗ hình trụ sau khi chế tác. Giá trị của V là:

  ], figure-side: image("../figures/schema-380.svg", width: 100%), figure-columns: (1fr, 57mm), source-id: "tu-luyen-10", new-writing-page: true, writing-lines: 6, flow-stem: variant != "dap-an", solution: solutions.at("tu-luyen-10"), answers: ([$V = frac(32, 9) π lr(( "m"^(3) ))$.], [$V = frac(32, 3) π lr(( "m"^(3) ))$.], [$V = frac(32, 27) π lr(( "m"^(3) ))$.], [$V = frac(32, 5) π lr(( "m"^(3) ))$.]), answer-columns: auto, answer-gap: 2.5mm)

  item(11, [
    Một sợi dây kim loại dài $60 "cm"$ được cắt thành hai đoạn. Đoạn thứ nhất được uốn thành một hình vuông, đoạn thứ hai được uốn thành một vòng tròn. Hỏi khi tổng diện tích của hình vuông và hình tròn ở trên nhỏ nhất thì chiều dài đoạn dây uốn thành hình vuông bằng bao nhiêu (làm tròn đến hàng phần trăm)?
  ], source-id: "tu-luyen-11", writing-lines: 5, solution: solutions.at("tu-luyen-11"), answers: ([$"30,54" "cm"$.], [$"33,61" "cm"$.], [$"40,62" "cm"$.], [$"26,43" "cm"$]), answer-columns: 2)

  item(12, [
    Bác thợ hàn dùng một thanh kim loại dài $4 m$ để uốn thành khung cửa sổ có dạng như hình vẽ.

    Gọi $r$ là bán kính của nửa đường tròn. Tìm $r$ (theo $m$) đẻ diện tích tạo thành đạt giá trị lớn nhất.
  ], figure-side: image("../figures/schema-416.svg", width: 100%), figure-columns: (1fr, 46mm), source-id: "tu-luyen-12", new-writing-page: true, writing-lines: 5, solution: solutions.at("tu-luyen-12"), answers: ([1.], [0,5.], [$frac(4, π + 4)$.], [$frac(2, π + 4)$.]), answer-columns: auto, answer-gap: 2.5mm)

  item(13, [
    Bạn A có một đoạn dây mềm và dẻo không đàn hồi $20 m$, bạn chia đoạn dây thành hai phần, phần đầu gấp thành một tam giác đều. Phần còn lại gập thành một hình vuông. Hỏi độ dài phần đầu bằng bao nhiêu $lr(( m ))$ để tổng diện tích hai hình trên là nhỏ nhất ?
  ], source-id: "tu-luyen-13", writing-lines: 6, solution: solutions.at("tu-luyen-13"), answers: ([$frac(120, 9 + 4 sqrt(3)) m$.], [$frac(40, 9 + 4 sqrt(3)) m$.], [$frac(180, 9 + 4 sqrt(3)) m$.], [$frac(60, 9 + 4 sqrt(3)) m$.]), answer-columns: 2)

  item(14, [
    Tìm chiều dài bé nhất của cái thang để nó có thể tựa vào tường và mặt đất, ngang qua cột đỡ cao $4 m$, song song và cách tường $"0,5" m$ kể từ gốc của cột đỡ như hình vẽ.

    #align(center, grid(columns: if variant == "dap-an" { (61mm, 77mm) } else { (51mm, 61mm) }, gutter: 7mm, align: horizon, image("../figures/minh-hoa-thang.svg", width: 100%), image("../figures/schema-453.svg", width: 100%)))

    Trả lời:……………………
  ], source-id: "tu-luyen-14", new-writing-page: true, writing-lines: 6, solution: solutions.at("tu-luyen-14"))

  item(15, [
    Anh Ba đang trên chiếc thuyền tại vị trí A cách bờ sông $2 "km"$, anh dự định chèo thuyền vào bờ và tiếp tục chạy bộ theo một đường thẳng để đến một địa điểm B tọa lạc ven bờ sông, B cách vị trí O trên bờ gần với thuyền nhất là $4 "km"$ (hình vẽ). Biết rằng anh Ba chèo thuyền với vận tốc $6 "km/h"$ và chạy bộ trên bờ với vận tốc $10 "km/h"$. Khoảng thời gian ngắn nhất để anh Ba từ vị trí xuất phát đến được điểm B là

  ], figure-side: if variant != "dap-an" { image("../figures/schema-474.svg", width: 100%) }, figure-columns: (1fr, 60mm), source-id: "tu-luyen-15", writing-lines: 6, solution: solutions.at("tu-luyen-15"), answers: ([40 phút.], [44 phút.], [30 phút.], [38 phút.]), answer-columns: auto, answer-gap: 2.5mm)

  item(16, [
    Một người cần đi từ khách sạn $A$ bên bờ biển đến hòn đảo $C$. Biết rằng khoảng cách từ đảo $C$ đến bờ biển là $10 "km"$, khoảng cách từ khách sạn $A$ đến điểm $B$ trên bờ gần đảo $C$ nhất là $40 "km"$. Người đó có thể đi đường thủy hoặc đi đường bộ rồi đi đường thủy (như hình vẽ bên). Biết kinh phí đi đường thủy là $5 "USD/km"$, đi đường bộ là $3 "USD/km"$. Hỏi người đó phải đi đường bộ một khoảng bao nhiêu để kinh phí nhỏ nhất? ( $A B = 40 "km"$, $B C = 10 "km"$)
  ], figure-side: image("../figures/image491.svg", width: 100%), figure-columns: (1fr, 55mm), source-id: "tu-luyen-16", new-writing-page: true, writing-lines: 7, flow-stem: variant != "dap-an", solution: solutions.at("tu-luyen-16"), answers: ([$10 "km"$.], [$frac(65, 2) "km"$.], [$40 "km"$.], [$frac(15, 2) "km"$.]), answer-columns: auto, answer-gap: 2.5mm)

  item(17, [
    Hai con tàu $A$ và $B$ đang ở cùng một vĩ tuyến và cách nhau 5 hải lí. Cả hai tàu đồng thời cùng khởi hành. Tàu A chạy về hướng Nam với 6 hải lí/giờ, còn tàu $B$ chạy về vị trí hiện tại của tàu $A$ với vận tốc 7 hải lí/giờ. Hỏi sau bao lâu thì khoảng cách giữa hai tàu là bé nhất?

    #if variant != "de-cach" { align(center, image("../figures/schema-512.svg", width: 87.6mm)) }

    Trả lời:……………………
  ], figure-side: if variant == "de-cach" { image("../figures/schema-512.svg", width: 100%) }, figure-columns: (1fr, 52mm), source-id: "tu-luyen-17", new-writing-page: true, writing-lines: 6, solution: solutions.at("tu-luyen-17"))

  item(18, [
    Hình vẽ bên minh họa một màn hình $B C$ có chiều cao $"1,26" "m"$ được đặt thẳng đứng và mép dưới của màn hình cách mặt đất một khoảng $B A = "1,62" "m" .$ Một chiếc đèn quan sát màn hình được đặt ở vị trí $O$ trên mặt đất. Để góc quan sát $hat(B O C)$ là lớn nhất thì độ dài $O A$ bằng bao nhiêu mét?

    #if variant != "de-cach" { align(center, image("../figures/image537.svg", width: 64.3mm)) }
  ], figure-side: if variant == "de-cach" { image("../figures/image537.svg", width: 100%) }, figure-columns: (1fr, 48mm), source-id: "tu-luyen-18", writing-lines: 6, solution: solutions.at("tu-luyen-18"))

  item(19, [
    Bạn Hoa thường đi bơi ở hồ Sky Garden cạnh nhà, hồ bơi có thiết kế là một hình chữ nhật với chiều dài $25 "m,"$ chiều rộng $"15,5" "m"$ và bên cạnh đó là một hình bán nguyệt đường kính $10 "m."$ Trong một lần bể bơi vắng người nên Hoa đã thực hiện một chu trình là bơi theo đoạn thẳng $A C$ rồi bơi tiếp đoạn thẳng $C M ","$ với $M$ là một vị trí bất kỳ trên hình bán nguyệt. Ngay sau đó bạn đi bộ theo một hướng qua điểm $D$ dọc bờ của hồ bơi để quay lại vị trí $A$ và kết thúc chu trình. (tham khảo hình vẽ).

    #if variant == "de-cach" { align(center, image("../figures/schema-556.svg", width: 74.9mm)) }

    Biết rằng vận tốc bơi của Hoa là $"2,4" "km/h, "$ vận tốc đi bộ là $"4,8" "km/h"$ và tốc độ bơi, vận tốc đi bộ không thay đổi trong một chu trình. Hỏi thời gian chậm nhất để Hoa thực hiện xong chu trình trên là bao nhiêu phút? (kết quả làm tròn đến hàng phần chục).
  ], figure-side: if variant != "de-cach" { image("../figures/schema-556.svg", width: 100%) }, figure-columns: (1fr, 60mm), source-id: "tu-luyen-19", new-writing-page: true, writing-lines: 8, solution: solutions.at("tu-luyen-19"))

  item(20, [
    Cho hình nón có chiều cao $2 R$ và bán kính đáy là $R$. Xét hình trụ nội tiếp hình nón sao cho thể tích trụ lớn nhất. Khi đó bán kính đáy của trụ là

  ], figure-side: image("../figures/schema-578.svg", width: 100%), figure-columns: (1fr, 36mm), source-id: "tu-luyen-20", new-writing-page: true, writing-lines: 5, solution: solutions.at("tu-luyen-20"), answers: ([$frac(2 R, 3)$.], [$frac(R, 3)$.], [$frac(3 R, 4)$.], [$frac(R, 2)$]), answer-columns: auto, answer-gap: 2.5mm)

  item(21, [
    Cho mặt cầu $lr(( S ))$ có bán kính $R$ không đổi, hình nón $lr(( H ))$ bất kì nội tiếp mặt cầu $lr(( S ))$. Thể tích khối nón $lr(( H ))$ là $V_(1)$; và thể tích phần còn lại của khối cầu là $V_(2)$. Giá trị lớn nhất của $frac(V_(1), V_(2))$ bằng:
  ], source-id: "tu-luyen-21", writing-lines: 7, solution: solutions.at("tu-luyen-21"), answers: ([$frac(81, 32)$.], [$frac(19, 8)$.], [$frac(32, 81)$.], [$frac(8, 19)$.]), answer-columns: 2)

  item(22, [
    Một nhà địa chất học đang ở tại điểm A trên sa mạc. Anh ta muốn đến điểm $B$ cách $A$ một đoạn là $70 "km"$. Trong sa mạc thì xe anh ta chỉ có thể di chuyển với vận tốc là $30 "km/h"$. Nhà địa chất ấy phải đến được điểm $B$ sau 2 giờ. Vì vậy, nếu anh ta đi thẳng từ $A$ đến $B$ sẽ không thể đúng giờ. May mắn thay, có một con đường nhựa song song với đường nối $A$ và $B$ và cách $A B$ một đoạn $10 "km"$. Trên đường nhựa này, thì xe của nhà địa chất học có thể di chuyển với vận tốc $50 "km/h"$. Làm thế nào để nhà địa chất học đến sớm nhất (đảm bảo trong khung giờ cho phép)?

    #align(center, grid(columns: if variant == "de" { (96mm, 67mm) } else { (85mm, 57mm) }, gutter: 7mm, align: horizon, image("../figures/schema-639.svg", width: 100%), image("../figures/anh-sa-mac.png", width: 100%)))
  ], source-id: "tu-luyen-22", new-writing-page: true, writing-lines: 8, solution: solutions.at("tu-luyen-22"))

  item(23, [
    Một người muốn tạo một hộp đựng quà khối lăng trụ tam giác đều, không có nắp bằng cách cắt ba góc của một tam giác đều cạnh bằng $a$ các đoạn bằng $x "," lr(( 0 < x < frac(a, 2) ))$ như hình vẽ, rồi gấp lại tạo thành khối lăng trụ tam giác đều. Thể tích khối lăng trụ lớn nhất khi $x = frac(a, b)$. Tìm $b$.

  ], figure-side: image("../figures/schema-669.svg", width: 100%), figure-columns: (1fr, 63mm), source-id: "tu-luyen-23", new-writing-page: true, writing-lines: 5, solution: solutions.at("tu-luyen-23"))

  let volume-question = [Sau đó gấp các hình chữ nhật để tạo thành khối lăng trụ lục giác đều (tham khảo hình vẽ dưới đây). Thể tích của khối lăng trụ lớn nhất bằng bao nhiêu đề - xi – mét khối ( $"dm"^(3)$) (làm tròn kết quả đến hàng phần mười)?]
  item(24, [
    Cho một tấm tôn hình một tam giác đều có cạnh bằng $2 m$. Người ta thiết kế một hình lục giác đều và sáu hình chữ nhật ở phía ngoài lục giác có một cạnh bằng cạnh của lục giác, một cạnh bằng $x$ (mét) với $0 < x < frac(2, 3)$. Sau đó người ta cắt theo nét đứt đoạn để thu được một hình hợp bởi một lục giác đều và sáu hình chữ nhật. #if variant != "dap-an" { volume-question }

    #if variant == "dap-an" {
      grid(columns: (1fr, 65mm), gutter: 4mm, align: (left + horizon, center + horizon),
        volume-question, image("../figures/schema-688.svg", width: 100%))
    }
    #if variant == "de" { align(center, image("../figures/schema-688.svg", width: 110.3mm)) }
  ], figure-side: if variant == "de-cach" { image("../figures/schema-688.svg", width: 100%) }, figure-columns: (1fr, 65mm), source-id: "tu-luyen-24", writing-lines: 7, solution: solutions.at("tu-luyen-24"))

  item(25, [
    Chào đón năm mới $2025$, Thành phố trang trí đèn led cho biểu tượng hình chữ $V$ được ghép từ các thanh $A B = 4$ m, $A C = 5$ m sao cho tam giác $A B C$ vuông tại $B$ (tham khảo hình vẽ)

    Để tăng hiệu ứng các kỹ sư đã thiết kế một chuỗi led chạy từ $B$ xuống $A$ với vận tốc $4$ m/phút và một chuỗi led chạy từ $A$ đến $C$ với vận tốc $10$ m/phút. Sau khi đóng nguồn điện thì cả hai chuỗi led đồng thời xuất phát. Hỏi sau bao giây từ thời điểm đóng nguồn điện thì khoảng cách giữa hai điểm sáng đầu tiên của hai chuỗi led là nhỏ nhất?
  ], figure-side: image("../figures/schema-715.svg", width: 100%), figure-columns: (1fr, 42mm), source-id: "tu-luyen-25", new-writing-page: true, writing-lines: 7, solution: solutions.at("tu-luyen-25"))

  item(26, [
    Để làm một cái hộp đựng quả tặng bạn nhân dịp sinh nhật. Từ một tấm bìa hình chữ nhật với kích thước $40 "cm" "x " 20 "cm"$, bạn Hoa cắt bỏ hai hình vuông có cạnh là $x "cm"$ và hai hình chữ nhật (phần gạch sọc như hình bên) rồi gấp theo đường nét đứt và dán các mép để được một cái hộp có dạng hình hộp chữ nhật. Hỏi bạn Hoa cần cắt bỏ cạnh hình vuông bằng bao nhiêu (làm tròn kết quả đến hàng phần trăm) để phần không gian của hộp đựng nhiều quà nhất?

  ], figure-side: image("../figures/schema-750.svg", width: 100%), figure-columns: (1fr, 64mm), source-id: "tu-luyen-26", new-writing-page: true, writing-lines: 5, solution: solutions.at("tu-luyen-26"))

  item(27, [
    Một người thợ gò làm một cái hòm dạng hình hộp chữ nhật có nắp bằng tôn. Biết rằng độ dài đường chéo hình hộp bằng $3 sqrt(2) "dm"$ và chỉ được sử dụng vừa đủ $18 "dm"^(2)$ tôn. Với yêu cầu như trên người thợ có thể làm được cái hòm có thể tích lớn nhất bằng
  ], figure-side: image("../figures/schema-765.svg", width: 100%), figure-columns: (1fr, 55mm), source-id: "tu-luyen-27", writing-lines: 7, solution: solutions.at("tu-luyen-27"), answers: ([$8 "dm"^(3)$.], [$2 sqrt(2) "dm"^(3)$.], [$6 "dm"^(3)$.], [$4 "dm"^(3)$.]), answer-columns: auto, answer-gap: 2.5mm)
}
