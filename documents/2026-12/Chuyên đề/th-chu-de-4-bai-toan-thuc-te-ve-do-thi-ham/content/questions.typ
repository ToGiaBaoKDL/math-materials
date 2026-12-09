#import "/templates/lesson.typ": course-exercise, lesson-section, theory-box
#import "../figures/lesson.typ": *
#import "../figures/homework.typ": *
#import "solutions.typ": solutions

#let beside(body, figure, width) = grid(columns: (1fr, width), gutter: 4mm, align: (left+top, center+horizon), body, figure)

#let questions(variant) = {
  let exercise = course-exercise.with(variant: variant, question-gap: 4mm, keep-together: false, flow-stem: true,
    writing-single-page: true, writing-line-gap: 7.4mm, solution-title-above: 2.8mm, solution-title-below: 2mm, solution-leading: 0.7em)
  let q(number, body, source-id: none, ..options) = {
    show "Lời giải": it => if source-id in ("bai-hoc-2", "tu-luyen-9") { [#it:] } else { it }
    exercise(number, body, source-id: source-id, ..options,
      solution: {
        set par(spacing: 1.85mm)
        solutions.at(source-id)
      },
    )
  }
  let illustrated(opening, ending, figure, width, layouts: ("below", "below"), workbook-below: false) = {
    if variant == "de-cach" and workbook-below {
      [#opening #ending]
      align(center, figure)
    } else if variant == "de-cach" {
      let w = width * 0.9
      beside([#opening #ending], scale(90%, reflow: true, figure), w)
    } else {
      let mode = layouts.at(if variant == "de" { 0 } else { 1 })
      if mode == "beside" { beside([#opening #ending], figure, width) }
      else if mode == "beside-opening" { beside(opening, figure, width); parbreak(); ending }
      else if mode == "below" { [#opening #ending]; align(center, figure) }
      else { opening; parbreak(); beside(ending, figure, width) }
    }
  }
  let workbook-page() = if variant == "de-cach" { pagebreak(weak: true) }
  let method = [Khai thác các tính chất hàm số quen thuộc như hàm số bậc 3, bậc nhất trên bậc nhất, bậc 2 trên bậc nhất, phương trình tiếp tuyến,... để áp dụng vào giải mô hình các bài toán thực tế.]
  if variant == "dap-an" { [*Phương pháp*: #method] }
  else { theory-box(title: [Phương pháp#text(weight: "regular")[:]], method) }

  q(1, [
    Một phần đường chạy của tàu lượn siêu tốc (hình 1) khi gắn hệ trục toạ độ $"O" x y$ được mô phỏng ở hình 2, đơn vị trên mỗi trục là mét. Biết đường chạy của nó là một phần đồ thị hàm bậc ba $y = a x ^(3) + b x ^(2) + c x + d lr(( 0 ≤ x < 90 ))$; tàu lượn siêu tốc xuất phát từ điểm $A$, đi qua các điểm $C "," D$ đồng thời đạt độ cao nhỏ nhất so với mặt đất là $6 m$. Độ cao lớn nhất mà tàu lượn siêu tốc đạt được là bao nhiêu mét so với mặt đất? _(Kết quả làm tròn đến hàng phần chục)._

    #align(center, grid(columns: if variant == "de" { (84mm, 88mm) } else { (78mm, 78mm) },
      gutter: 4mm, align: center+horizon,
      image("../figures/tau-luon.png", width: if variant == "de" { 83mm } else { 74mm }),
      if variant == "de" { scale(112%, reflow: true, roller) } else { roller }, [*Hình 1*], [*Hình 2*]))
  ], source-id: "bai-hoc-1", writing-lines: 6)

  q(2, [
    #illustrated(
      [Một máy bay trình diễn có đường bay gắn với hệ trục $O x y$ được mô phỏng như hình vẽ, trục $O x$ gắn với mặt đất. Đường bay có dạng là một phần của đồ thị của hàm phân thức bậc hai trên bậc nhất $y = f lr(( x ))$ có đường tiệm cận đứng $x = 2$. Điểm $G$ là giao điểm của đường tiệm cận xiên của đồ thị hàm số $y = f lr(( x ))$ và trục $O x$ được gọi là điểm giới hạn.],
      [Biết rằng máy bay xuất phát tại vị trí $A$ cách gốc tọa độ $O$ một khoảng 2,5 đơn vị và máy bay khi ở vị trí cao nhất cách điểm xuất phát 1,5 đơn vị theo phương song song với trục $O x$ và cách mặt đất 4,5 đơn vị. Vị trí máy bay tiếp đất cách điểm giới hạn một khoảng bằng bao nhiêu?],
      flight, 76mm, layouts: ("below", "beside-opening"),
    )
  ], source-id: "bai-hoc-2", writing-lines: 5)

  q(3, [
    #illustrated(
      [Một doanh nghiệp kinh doanh sản xuất đồng hồ có đồ thị hàm tổng chi phí theo số sản phẩm là một phần đồ thị của hàm số bậc hai trên bậc nhất $f lr(( x )) = frac(a x ^(2) + b x + c, x + e)$ như hình vẽ (mỗi đơn vị trên trục hoành tương ứng 100 sản phẩm và mỗi đơn vị trên trục tung tương ứng 1000USD). Biết rằng tâm đối xứng của đồ thị hàm số $f lr(( x ))$ là $A lr(( - 1 ";" frac(2, 3) ))$ và đường tiệm cận xiên của đồ thị hàm số đi qua điểm $B lr(( 3 ";" 2 ))$.],
      [Theo khảo sát, tổng doanh thu của doanh nghiệp này được mô tả bởi hàm số $R lr(( x )) = x ^(2) + 2 x$ và lợi nhuận thu về khi bán 200 sản phẩm bằng $5250$ USD. Khi chi phí theo số sản phẩm đạt giá trị nhỏ nhất thì số sản phẩm sản xuất được là bao nhiêu? (Kết quả làm tròn đến hàng đơn vị)],
      cost, 76mm, layouts: ("below", "below"),
    )
  ], source-id: "bai-hoc-3", writing-lines: 5)

  q(4, [
    #illustrated(
      [Một khu du lịch được mô hình hóa vào hệ trục tọa độ $O x y$ bằng một phần đồ thị hàm số: $y = frac(2 x - 3, x - 2) lr(( C ))$. Người ta xây dựng một quầy thu vé tại điểm $M lr(( x _(0) ";" y _(0) ))$ thuộc $lr(( C ))$, với hoành độ $x _(0) > 2$. Khu vực này có hai tuyến đường giao thông. Tuyến đường giao thông QLA1 dọc theo đường tiệm cận đứng của đồ thị $lr(( C ))$. Tuyến đường giao thông QLB1 dọc theo đường tiệm cận ngang của đồ thị $lr(( C ))$.],
      [Gọi $I$ là giao điểm của hai tuyến đường giao thông này. Hãy xác định điểm $M$ (từ quầy thu vé) (với $x _(0) > 2$) sao cho tiếp tuyến tại $M$ cắt hai tuyến đường giao thông tại hai điểm $A$ và $B$, tạo thành một tam giác $bold(italic(I A B))$ có chu vi nhỏ nhất. Khi đó, hãy tính khoảng cách từ quầy thu vé đến giao điểm của hai tuyến đường giao thông chính QLA1 và QLB1 _(làm tròn đến hàng phần trăm)_],
      toll, 76mm, layouts: ("below", "beside"),
    )
  ], source-id: "bai-hoc-4", writing-lines: 6)

  workbook-page()
  q(5, [
    #illustrated(
      [Hình dáng phần đất liền của hai xã thuộc tỉnh Đồng Tháp được mô hình hóa bởi đồ thị hàm số $y = frac(x ^(2) + a x + b, x - 2)$; biết đồ thị có một điểm cực trị là $lr(( 1 ";" 1 ))$, với hệ trục tọa độ _Oxy_ như hình vẽ, đơn vị trên mỗi trục là 10 mét. Để thuận tiện cho giao thông hai xã, lãnh đạo tỉnh đã phê duyệt dự án xây một chiếc cầu nối phần đất liền của hai xã này.],
      [Nhằm tiết kiệm chi phí cho công trình, người kỹ sư trưởng thiết kế có nhiệm vụ nghiên cứu để chọn được hai vị trí _A_, _B_ trên phần đất liền hai xã sao cho độ dài chiếc cầu (đoạn _AB_) là ngắn nhất có thể. Hỏi độ dài ngắn nhất của chiếc cầu đó (tính theo đường chim bay) là bao nhiêu mét (làm tròn đến hàng phần chục)?],
      communes, 76mm, layouts: ("below", "beside-end"), workbook-below: true,
    )
  ], source-id: "bai-hoc-5", writing-lines: 5)

  workbook-page()
  q(6, [
    #illustrated(
      [Một khu vực trồng hoa được xây dựng trong khu du lịch sinh thái. Trong mô hình minh họa (như hình vẽ bên), nó được giới hạn bởi các trục tọa độ và đồ thị $lr(( C ))$ của một hàm số bậc ba. Biết rằng đồ thị $lr(( C ))$ đi qua các điểm $A lr(( 0 ";" 8 )) "," B lr(( 2 ";" "5,4" )) "," K lr(( 5 ";" "6,75" ))$ và $H lr(( 8 ";" 0 ))$.],
      [Trong khu du lịch sinh thái có một con đường chạy dọc theo đường thẳng $d : y = - frac(13, 9) x + frac(169, 9)$. Tìm hoành độ của điểm $M$ thuộc $lr(( C ))$ sao cho khoảng cách từ $M$ đến $d$ là nhỏ nhất (làm tròn kết quả đến hàng phần trăm).],
      flowers, 76mm, layouts: ("below", "beside-opening"), workbook-below: true,
    )
  ], source-id: "bai-hoc-6", writing-lines: 5)
  workbook-page()
  lesson-section([BÀI TẬP VỀ NHÀ], badge: "BT")

  q(1, [
    Lát cắt ngang của một vùng đất ven biển được mô hình hóa thành một hàm số bậc ba $y = f lr(( x ))$ có đồ thị như hình vẽ (đơn vị trên các trục là km). Biết khoảng cách hai bên chân đồi $O A = frac(15, 8) "km"$, độ rộng của hồ $A B = frac(9, 8) "km"$ và chiều cao của ngọn đồi là $729 "m"$. Tìm độ sâu của hồ (tính theo mét) tại điểm sâu nhất (làm tròn kết quả đến hàng đơn vị).
  ], source-id: "tu-luyen-1", writing-lines: 5, figure-side: coast, figure-columns: (1fr, 76mm))

  q(2, [
    Ở một vịnh biển, ngoài khơi xa có một hòn đảo nhỏ. Người ta tiến hành lấn biển để xây dựng khu đô thị và làm một tuyến cáp treo nối khu đô thị với hòn đảo để phát triển du lịch. Xét trong hệ tọa độ $O x y$ với đơn vị tương ứng 1km có hòn đảo ở $O$ thì đường bao của phần đất lấn biển có dạng là một phần của đồ thị hàm số $y = frac(- x ^(2) + 1, x)$. Giả sử tuyến cáp treo được thiết kế nối đảo với đường bao của khu đô thị với độ dài ngắn nhất. Độ dài của tuyến cáp treo là bao nhiêu km (_làm tròn kết quả đến hàng phần mười)?_

    #align(center, if variant == "de" { scale(90%, reflow: true, island) } else { island })
  ], source-id: "tu-luyen-2", writing-lines: 5)

  q(3, [
    Trong hệ trục tọa độ $lr(( O x y ))$, cho đồ thị hàm số $lr(( C )) : y = frac(x ^(2) + x + 1, x + 1)$ mô tả chuyển động của hai tàu đánh cá $A$ và $B$ (đơn vị trên mỗi trục tọa độ tính bằng $"km"$). Biết quỹ đạo chuyển động của hai tàu luôn thuộc về hai nhánh khác nhau của đồ thị $lr(( C ))$. Tính khoảng cách ngắn nhất (đơn vị $"km"$) giữa hai tàu đánh cá $A$ và $B$ (kết quả làm tròn đến hàng phần trăm).
  ], source-id: "tu-luyen-3", writing-lines: 5, figure-side: image("../figures/tau-danh-ca.png", width: 63mm), figure-columns: (1fr, 63mm))

  q(4, [
    Một sợi dây kim loại được treo giữa hai bức tường cách nhau 2 mét như hình vẽ. Độ cao so với mặt đất của mỗi điểm trên sợi dây này được cho bởi hàm số $h lr(( x )) = "e" ^(- 2 x) + "e" ^(x) lr(( 0 ≤ x ≤ 2 ))$, trong đó $x$ (mét) là khoảng cách từ mỗi điểm trên sợi dây đến bức tường phía bên trái. Hỏi sợi dây sẽ gần với mặt đất một khoảng ngắn nhất là bao nhiêu mét (làm tròn kết quả đến hang phần trăm)?
  ], source-id: "tu-luyen-4", writing-lines: 5, figure-side: cable, figure-columns: (1fr, 76mm))

  q(5, [
    #illustrated(
      [Ông An có một mảnh đất hình vuông _ABCD_ có cạnh $A B = 12$ _m_. Ông làm một hồ bơi dạng hình thang cong _(phần tô đậm)_ và một lối đi là đoạn thẳng $H B$. Nếu đặt hệ trục toạ độ có gốc tại _A_ như hình vẽ, độ dài đơn vị là 1#emph[m], thì đường cong _EFIG_ là một phần đồ thị của một hàm số bậc ba $y = f ( x )$ có _F_ là điểm cực tiểu và $I$ là điểm cực đại.],
      [Biết $C H = D E = G B = 3$ _m_ và các điểm _F, I_ cách cạnh _AD_ lần lượt là 2#emph[m] và 6#emph[m].],
      pool, 65mm, layouts: ("below", "below"),
    )
  ], source-id: "tu-luyen-5", writing-lines: 10, statements: ([a) Phương trình của đường thẳng _HB_ là $y = - 4 x + 48$.], [b) Tồn tại $a ∈ ℝ$ sao cho $f' ( x ) = a ( x + 2 ) ( x + 6 ) .$], [c) Tiếp tuyến của đồ thị hàm số $y = f ( x )$ tại điểm có hoành độ bằng $7$ song song với đường thẳng _HB_.], [d) Ông An cần đặt một cái thang lên xuống hồ bơi tại một điểm trên đường cong _EFIG_ sao cho khoảng cách từ điểm đặt thang đến lối đi là ngắn nhất, khoảng cách đó bằng 2,56#emph[m] (_kết quả làm tròn đến hàng phần trăm_).]))

  q(6, [
    #illustrated(
      [Trong một công viên có một hồ nước và một đường đi lát gạch hoa. Thiết lập hệ trục $O x y$ như hình vẽ dưới, kiến trúc sư thấy rằng bờ hồ có thể coi một nhánh của đồ thị hàm số $y = frac(2 x + 1, x - 1)$ và đường đi khi đó ứng với đường thẳng $y = - x + 4$.],
      [Để đảm bảo ánh sáng, kiến trúc sư muốn đặt $2$ cột đèn trên bờ hồ và $2$ cột đèn trên đường đi sao cho $4$ cột đèn này tạo thành một hình vuông. Tính khoảng cách giữa $2$ cột đèn trên bờ hồ (làm tròn đến hàng phần trăm).],
      park, 70mm, layouts: ("below", "beside"),
    )
  ], source-id: "tu-luyen-6", writing-lines: 8)

  q(7, [
    #illustrated(
      [Mảnh đất vườn của nhà anh Điệp có một phần ranh giới cũng là một phần đường cong (_C_): $y = frac(x + a, x + b)$, bao quanh nó là sông nước. Với hệ trục tọa độ _Oxy_ thích hợp, đơn vị trên mỗi trục là 10 mét thì đường cong (_C_) đi qua điểm $lr(( 2 ";" 3 ))$ và có đường tiệm cận đứng $x = 1$.],
      [Hàng ngày anh Điệp phải dùng thuyền máy để vận chuyển trái cây từ khu vườn của mình đến hai tuyến đường $Δ _(1) : 2 x + y - 4 = 0$ và $Δ _(2) : x + 2 y - 2 = 0$ cho những người lái buôn từ nơi khác đến. Anh Điệp cần xác định một vị trí $M lr(( x _(0) ";" y _(0) ))$ thuộc khu vườn của mình để tổng các khoảng cách từ vị trí _M_ đó đến hai tuyến đường $Δ _(1) "," Δ _(2)$ là bé nhất. Hỏi khoảng cách từ vị trí được chọn làm gốc tọa độ đến điểm _M_ là bao nhiêu mét (làm tròn đến hàng phần chục)?],
      orchard, 76mm, layouts: ("beside-end", "below"),
    )
  ], source-id: "tu-luyen-7", writing-lines: 8)

  q(8, [
    #illustrated(
      [Thành phố A dự định xây một cây cầu bắc qua một con sông chảy qua hẻm núi. Hẻm có chiều ngang 80 m, một bên cao 40 m và một bên cao 30 m. Mô hình thiết kế của cây cầu được gắn hệ trục tọa độ $O x y$ như hình vẽ bên dưới. Cây cầu $X Y$ xuyên qua hẻm núi được mô hình hóa bằng phương trình: $y = frac(1, 25600) x ^(3) + a x + b$ với $a "," b$ là các số thực.],
      [Hai cáp treo $M N "," P Q$ (cùng song song với trục $O y$) là đoạn nối giữa khung của parabol và cầu $X Y$. Tổng độ dài hai đoạn cáp treo dài bao nhiêu mét (làm tròn kết quả đến hàng chục của đơn vị mét)? Biết rằng $N$ và $Q$ là hai điểm đối xứng qua trục $O y$ và $M N$ là đoạn có độ dài lớn nhất.],
      canyon, 82mm, layouts: ("beside-opening", "beside-opening"),
    )
  ], source-id: "tu-luyen-8", writing-lines: 7)

  let hill-width = if variant == "dap-an" { 64mm } else { 76mm }
  q(9, [
    #illustrated(
      [Một ngọn đồi được giới hạn bởi một đường cong trong hệ tọa độ $O x y$ và được mô tả bằng một phần của đồ thị hàm số bậc ba $f lr(( x ))$ _(tham khảo hình vẽ)_. Vị trí điểm cực đại là $lr(( 4 ";" 8 ))$ với đơn vị của hệ trục là $100 m$ và vị trí điểm cực tiểu là gốc tọa độ $O$.],
      [Một con đường được xây dựng dọc theo đồi có phương trình $d : y = 20 - 2 x$. Người ta muốn xây dựng một cây cầu dạng đoạn thẳng nối từ ngọn đồi ra mặt đường. Biết rằng chi phí xây dựng cầu phụ thuộc vào chiều dài của cây cầu, công thức chi phí xây dựng là $C = 20000 L + 500 H$ (USD), trong đó $L$ là chiều dài cây cầu và $H$ là độ cao chênh lệch giữa hai đầu cầu được tính dựa vào $L _(min)$. Hỏi chi phí xây dựng cây cầu là bao nhiêu nếu người ta muốn tối ưu hóa chiều dài cây cầu $L _(min)$? _(làm tròn đến hàng đơn vị)_],
      hill(width: hill-width), hill-width, layouts: ("below", "beside-opening"),
    )
  ], source-id: "tu-luyen-9", writing-lines: 8)

  q(10, [
    Vịnh Hạ Long là một địa danh du lịch được nhiều người biết đến trên thế giới, nơi đây vẫn còn nhiều quần thể đảo lớn nhỏ chưa được khám phá. Một công ty du lịch quyết định khai thác khu vực có một số đảo nhỏ với hình dáng đặc biệt nếu nhìn từ trên xuống; trong số đó có hai hòn đảo mà phần giới hạn đất liền của nó được mô phỏng như hai đồ thị hàm số trên hình. Với hệ trục tọa độ _Oxy_ thích hợp, đơn vị trên mỗi trục là 100 mét, đường cong mô tả cho hòn đảo thứ nhất có dạng $y = log _(a) x$ đi qua điểm có tọa độ $lr(( 3 ";" 1 ))$.

    #align(center, grid(columns: (76mm, 66mm), gutter: 4mm, align: center+horizon, islands(), image("../figures/vinh-ha-long.png", width: 58mm)))

    Chủ dự án đã thuê một số kỹ sư rất giỏi toán (*_đặc biệt giỏi về hàm số mũ-log_*) đi khảo sát khu vực này và họ nhận thấy có thể bồi đắp thêm cho hòn đảo thứ hai để đường cong giáp biển $y = g lr(( x ))$ của nó đối xứng với đường cong $y = log _(a) x$ qua đường thẳng $y = x + 1$. Chủ dự án định xây một cây cầu nối liền hai hòn đảo, khoảng cách ngắn nhất theo đường chim bay của cây cầu bằng bao nhiêu (làm tròn đến hàng đơn vị của mét).
  ], source-id: "tu-luyen-10", writing-lines: 8)
}
