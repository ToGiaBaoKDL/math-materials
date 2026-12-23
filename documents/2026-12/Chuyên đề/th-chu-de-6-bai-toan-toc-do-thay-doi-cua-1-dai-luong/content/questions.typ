#import "/templates/lesson.typ": course-exercise, lesson-section
#import "../figures/diagrams.typ": gravel, spotlight, pulley, aircraft, reservoir, radar, ladder, balloon
#import "solutions.typ": solutions

#let questions(variant) = {
  let writing = variant == "de-cach"
  let compact = variant == "de"
  let item = course-exercise.with(
    variant: variant, keep-together: false, keep-solution-start: false,
    question-gap: 4mm, answer-gap: 2mm,
    writing-keep-together: true, writing-fill-page-end: true, writing-heading-gap: 1.5mm,
    solution-title-above: 3mm, solution-title-below: 3mm, solution-leading: 0.75em,
  )
  let q(n, id, lines, figure, body, options: (), width: 64mm) = {
    let intro = id in ("bai-hoc-1", "bai-hoc-2")
    let factor = if id == "bai-hoc-4" {
      if writing { 92% } else if compact { 120% } else { 110% }
    } else if writing {
      if intro { 74% } else if id == "tu-luyen-5" { 100% } else { 86% }
    } else if compact {
      100%
    } else if id == "bai-hoc-1" {
      147%
    } else if id == "tu-luyen-1" {
      115%
    } else if id == "tu-luyen-5" {
      91%
    } else if id in ("tu-luyen-2", "tu-luyen-3", "tu-luyen-4") {
      92%
    } else { 100% }
    let below = id == "bai-hoc-4" or (variant == "dap-an" and id == "bai-hoc-1") or (writing and id == "tu-luyen-5")
    item(n, if below {[
      #body
      #v(3mm)
      #align(center, scale(factor, reflow: true, figure))
      #v(1mm)
    ]} else {[
      #grid(
        columns: (1fr, width * factor), gutter: 4mm, align: (left + horizon, center + horizon),
        body, scale(factor, reflow: true, figure),
      )
    ]}, source-id: id, writing-lines: lines,
      writing-line-gap: if intro { 6mm } else if id == "tu-luyen-5" { 8mm } else { 6.5mm },
      answers: options, answer-columns: 4,
      solution: {
        set par(justify: false, spacing: if id == "tu-luyen-5" { 2.3mm } else if id == "tu-luyen-2" { 3mm } else { 3.8mm })
        solutions.at(id)
      },
    )
  }

  q(1, "bai-hoc-1", 7, gravel, [
    Sỏi được đổ xuống từ một băng chuyền với tốc độ $1.15 med "m"^3"/phút"$, tạo thành một đống hình nón có đường kính đáy luôn bằng với chiều cao của nó. Hỏi chiều cao của đống sỏi tăng nhanh như thế nào khi đống sỏi cao $4 med "m"$ (làm tròn kết quả đến hàng phần nghìn)?
  ], options: ([$0.072 med "m/phút"$], [$0.092 med "m/phút"$], [$0.123 med "m/phút"$], [$0.145 med "m/phút"$]))

  q(2, "bai-hoc-2", 7, spotlight, [
    Một người đàn ông đi bộ dọc theo một con đường thẳng với tốc độ $1.2 med "m/s"$. Một đèn pha được đặt trên mặt đất cách con đường $15 med "m"$ và luôn chiếu sáng theo người đàn ông. Tốc độ quay của đèn pha là bao nhiêu khi người đàn ông cách điểm trên con đường gần nhất với đèn pha $4.5 med "m"$? (làm tròn kết quả đến hàng phần nghìn)
  ], options: ([$0.052 med "rad/s"$], [$0.066 med "rad/s"$], [$0.073 med "rad/s"$], [$0.082 med "rad/s"$]))

  q(3, "bai-hoc-3", 8, pulley, [
    Có hai thùng hàng $A$ và $B$ được đặt trên sàn nhà kho. Hai thùng được nối với nhau bằng một sợi dây dài $15 med "m"$, sợi dây luôn căng và được kéo qua một ròng rọc gắn tại điểm $P$ trên trần nhà. Biết trần nhà cao $4 med "m"$ so với mặt sàn (đoạn $P Q = 4 med "m"$) và trong quá trình di chuyển, hai thùng hàng luôn nằm trên mặt sàn (bỏ qua lực ma sát). Nếu thùng $A$ cách $Q$ khoảng $3 med "m"$ và đang được kéo ra xa $Q$ với tốc độ không đổi $"0,5" med "m/s"$, hỏi thùng $B$ đang di chuyển về phía $Q$ với tốc độ bao nhiêu $"m/s"$? (Làm tròn kết quả đến hàng phần trăm).
  ], width: 78mm)

  q(4, "bai-hoc-4", 7, aircraft, [
    Một máy bay đang bay ở độ cao $10 med "km"$ so với mặt đất, thu phát tín hiệu qua một ăng-ten ra đa như hình vẽ. Khi máy bay cách ra đa $16 med "km"$, ra đa phát hiện khoảng cách giữa máy bay và ra đa thay đổi với tốc độ $546 med "km/h"$. Tìm vận tốc của máy bay (đơn vị $"km/h"$, kết quả làm tròn đến hàng đơn vị).
  ])

  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT", above: 4mm, below: 3mm)

  q(1, "tu-luyen-1", 7, reservoir, [
    Nước được bơm vào một bể chứa có dạng hình nón ngược (đỉnh ở phía dưới) với tốc độ không đổi $2 med "m"^3"/phút"$. Biết rằng bể có bán kính đáy trên là $3 med "m"$ và chiều cao là $6 med "m"$. Hỏi mực nước trong bể dâng lên nhanh như thế nào tại thời điểm mực nước cao $4 med "m"$ (làm tròn kết quả đến hàng phần nghìn)?
  ], options: ([$"0,125" med "m/phút"$], [$"0,159" med "m/phút"$], [$"0,184" med "m/phút"$], [$"0,212" med "m/phút"$]))

  q(2, "tu-luyen-2", 7, radar, [
    Một chiếc máy bay đang bay theo phương ngang ở độ cao $1200 med "m"$ với tốc độ không đổi $150 med "m/s"$, rời xa dần một trạm radar đặt trên mặt đất. Trạm radar luôn quay theo để bám sát máy bay. Gọi $θ$ là góc hợp bởi tia nhìn từ trạm radar đến máy bay và phương thẳng đứng. Tốc độ quay của trạm radar (tức $θ'(t)$) là bao nhiêu khi khoảng cách theo phương ngang từ máy bay đến trạm radar là $1600 med "m"$?
  ], options: ([$"0,036" med "rad/s"$], [$"0,045" med "rad/s"$], [$"0,054" med "rad/s"$], [$"0,075" med "rad/s"$]))

  q(3, "tu-luyen-3", 8, ladder, [
    Một chiếc thang dài $5 med "m"$ đang tựa vào một bức tường thẳng đứng trên mặt đất nằm ngang. Do mặt đất trơn, chân thang bắt đầu trượt ra xa tường với tốc độ không đổi $"0,6" med "m/s"$. Hỏi đỉnh thang đang trượt xuống dưới với tốc độ bao nhiêu $("m/s"$) tại thời điểm chân thang cách tường $3 med "m"$?
  ], options: ([$"0,35" med "m/s"$], [$"0,45" med "m/s"$], [$"0,50" med "m/s"$], [$"0,80" med "m/s"$]))

  q(4, "tu-luyen-4", 7, balloon, [
    Một khinh khí cầu đang bay thẳng đứng lên cao với tốc độ không đổi $5 med "m/s"$. Một máy quay (camera) được đặt cố định trên mặt đất cách vị trí xuất phát của khinh khí cầu $100 med "m"$ và luôn ngẩng lên theo dõi khinh khí cầu. Gọi $θ$ là góc nâng (góc hợp bởi tia nhìn của máy quay đến khinh khí cầu và phương nằm ngang). Tốc độ tăng của góc nâng $θ$ (tức $θ'(t)$) là bao nhiêu khi khinh khí cầu ở độ cao $100 med "m"$?
  ], options: ([$"0,025" med "rad/s"$], [$"0,035" med "rad/s"$], [$"0,040" med "rad/s"$], [$"0,050" med "rad/s"$]))

  q(5, "tu-luyen-5", 11, image("../figures/thang.png", width: 49mm), [
    Một chiếc thang dài $9$ mét tựa vào một bức tường thẳng đứng trên một mặt đất bằng phẳng. Khi đầu dưới của thang di chuyển (trên mặt đất) ra xa bức tường với vận tốc không đổi là $2$ $("m/s"$) thì đầu trên cùng của thang sẽ trượt xuống dọc theo bức tường. Khi điểm đầu thang cách mặt đất $3$ mét thì tốc độ di chuyển của nó bằng bao nhiêu? (đơn vị: $("m/s"$) và kết quả làm tròn đến hàng phần trăm).
  ], width: 52mm)
}
