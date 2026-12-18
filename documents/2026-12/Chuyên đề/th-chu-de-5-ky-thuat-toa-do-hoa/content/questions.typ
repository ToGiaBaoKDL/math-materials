#import "/templates/lesson.typ": course-exercise, lesson-section
#import "../figures/lesson.typ": ao-vuon-hoa, cai-thang, cong-parabol, hanh-lang
#import "../figures/homework.typ": ao-choi, bong-ro, cong-vien, elip-tru, ho-tha-beo, ngo-oto, oto-corolla, san-van-dong
#import "solutions.typ": solutions

#let beside(body, figure, width, gutter: 4mm) = grid(
  columns: (1fr, width),
  gutter: gutter,
  align: (left + top, center + horizon),
  [#set par(justify: false)
   #body],
  figure,
)

#let below(body, figure) = [
  #body
  #v(4mm)
  #align(center, figure)
  #v(2mm)
]

#let questions(variant) = {
  let compact = variant == "de"
  let answers = variant == "dap-an"
  let exercise = course-exercise.with(
    variant: variant,
    question-gap: if compact { 6mm } else { 4mm },
    keep-together: true,
    writing-single-page: true,
    writing-line-gap: 7.4mm,
    solution-title-above: 4mm,
    solution-title-below: 3mm,
    solution-leading: 0.7em,
  )
  let q(number, body, source-id: none, ..options) = {
    show "Lời giải": it => if source-id in ("bai-hoc-4", "tu-luyen-4") {
      [#it:]
    } else if source-id == "tu-luyen-5" {
      [Hướng dẫn giải]
    } else {
      it
    }
    if answers and source-id in ("bai-hoc-3", "bai-hoc-5", "tu-luyen-3", "tu-luyen-4", "tu-luyen-5", "tu-luyen-7") {
      pagebreak(weak: true)
    }
    exercise(
      number,
      body,
      source-id: source-id,
      ..options,
      solution: {
        set par(spacing: 3.1mm, justify: false)
        solutions.at(source-id)
      },
    )
  }

  lesson-section([Bài tập vận dụng:], badge: "VD", above: 3mm, below: 3mm)

  q(1, [
    #let stem = [Một hành lang bằng phẳng có dạng hình chữ L được giới hạn bởi hai bức tường song song $lr(( T_(1) )) "," lr(( T_(3) ))$ và hai bức tường song song $lr(( T_(2) )) "," lr(( T_(4) ))$ (khi nhìn thẳng đứng từ trên xuống ta được hình minh họa như bên dưới). Một người muốn đặt một thanh sào có dạng đoạn thẳng $A B$ để chắn lối đi trên hành lang đó sao cho hai đầu $A "," B$ của thanh sào luôn lần lượt chạm vào chân của hai bức tường $lr(( T_(1) )) "," lr(( T_(2) ))$; đồng thời giao điểm $C$ tạo bởi chân của hai bức tường $lr(( T_(3) )) "," lr(( T_(4) ))$ cũng luôn chạm vào thanh sào. Biết khoảng cách giữa hai hai bức tường $lr(( T_(1) )) "," lr(( T_(3) ))$ là $a = 3$ (mét) và khoảng cách giữa hai bức tường $lr(( T_(2) )) "," lr(( T_(4) ))$ là $b = 2$ (mét). Tính chiều dài tối thiểu của thanh sào $A B$ theo đơn vị mét (làm tròn kết quả đến hàng phần trăm)]
    #if compact {
      below(stem, scale(110%, reflow: true, hanh-lang))
    } else {
      beside(
        stem,
        if variant == "de-cach" { scale(90%, reflow: true, hanh-lang) } else { hanh-lang },
        if variant == "de-cach" { 67mm } else { 72mm },
      )
    }
  ], source-id: "bai-hoc-1", writing-lines: 8)

  q(2, [
    Tìm chiều dài bé nhất của cái thang để nó có thể tựa vào tường và mặt đất, ngang qua cột đỡ cao $4 m$, song song và cách tường $"0,5" m$ kể từ gốc của cột đỡ như hình vẽ. Kết quả làm tròn đến hàng phần trăm.

    #v(4mm)
    #align(center, if variant == "de-cach" { scale(92%, reflow: true, cai-thang) } else { cai-thang })
    #v(2mm)
  ], source-id: "bai-hoc-2", writing-lines: 7)

  q(3, [
    Một thanh dầm hình hộp chữ nhật được cắt từ một khúc gỗ hình trụ có bán kính đáy bằng $20$~cm sao cho thanh dầm có diện tích mặt cắt ngang lớn nhất, tức là thanh dầm có mặt cắt ngang là hình vuông. Sau khi cắt thanh dầm đó, người ta lại cắt bốn tấm ván hình hộp chữ nhật từ bốn phần còn lại của khúc gỗ (tham khảo hình vẽ dưới đây). Xác định diện tích mặt cắt ngang tối đa của mỗi tấm ván (theo đơn vị cm#super[2] và làm tròn kết quả đến hàng phần chục).

    #v(4mm)
    #align(center, grid(
      columns: (auto, auto),
      gutter: 8mm,
      align: center + horizon,
      image("../figures/khuc-go-1.png", width: if compact { 57mm } else if answers { 51mm } else { 40mm }),
      image("../figures/khuc-go-2.png", width: if compact { 57mm } else if answers { 51mm } else { 40mm }),
    ))
    #v(2mm)
  ], source-id: "bai-hoc-3", writing-lines: 7)

  q(4, [
    #let stem = [Một cái ao có hình ABCDE tham khảo hình vẽ dưới đây, ở giữa ao có một mảnh vườn trồng hoa hình tròn bán kính 9 m người ta muốn bắc một cây cầu từ bờ AB của ao đến vườn. Hai bờ AE và BC nằm trên hai đường thẳng vuông góc với nhau, hai đường thẳng này cắt nhau tại điểm O. Bờ AB là một phần của parabol có đỉnh là điểm A và có trục đối xứng là đường thẳng OA. Độ dài đoạn OA và OB lần lượt là 48 m và 20 m, tâm I của mảnh vườn cách đường thẳng AE và BC lần lượt là 48 m và 30 m. Độ dài ngắn nhất có thể của cây cầu là bao nhiêu mét (kết quả làm tròn đến hàng phần chục)?]
    #if compact {
      below(stem, scale(129%, reflow: true, ao-vuon-hoa))
    } else {
      beside(
        stem,
        if variant == "de-cach" { scale(92%, reflow: true, ao-vuon-hoa) } else { ao-vuon-hoa },
        if variant == "de-cach" { 54mm } else { 58mm },
      )
    }
  ], source-id: "bai-hoc-4", writing-lines: 7)

  q(5, [
    Một chiếc cổng hình Parabol có chiều cao $9 m$, khoảng cách giữa hai chân cổng là $6 m$. Để vận chuyển thùng hàng hình chữ nhật qua cổng, người ta dùng một xe kéo có chiều cao $1 m$. Biết rằng mặt cắt của thùng hàng qua cổng là hình chữ nhật, hỏi diện tích hình chữ nhật đó lớn nhất là bao nhiêu $m^(2)$ để xe chở thùng hàng có thể đi qua được cổng (kết quả làm tròn đến hàng phần chục).

    #v(4mm)
    #align(center, grid(
      columns: (auto, auto),
      gutter: 8mm,
      align: center + horizon,
      image("../figures/xe-qua-cong.png", width: if variant == "de-cach" { 58mm } else if compact { 84mm } else { 64mm }),
      if variant == "de-cach" { scale(90%, reflow: true, cong-parabol) } else if compact { scale(135%, reflow: true, cong-parabol) } else { cong-parabol },
    ))
    #v(2mm)
  ], source-id: "bai-hoc-5", writing-lines: 7)

  if variant == "de-cach" { pagebreak(weak: true) }
  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT", above: 3mm, below: 3mm)

  q(1, [
    #let stem = [Một cái hồ rộng có hình chữ nhật. Tại một góc nhỏ của hồ người ta đóng một cái cọc ở vị trí $K$ cách bờ $A B$ là $1$ mét và cách bờ $A C$ là $8$ mét, rồi dùng một cây sào ngăn một góc nhỏ của hồ để thả bèo. Gọi $T$ là chiều dài ngắn nhất của cây sào để cây sào có thể chạm vào $2$ bờ $A B "," A C$ và cây cọc $K$. Giá trị của $T^(2)$ là bao nhiêu?]
    #if compact {
      below(stem, scale(175%, reflow: true, ho-tha-beo))
    } else {
      beside(
        stem,
        if variant == "de-cach" { scale(95%, reflow: true, ho-tha-beo) } else { ho-tha-beo },
        if variant == "de-cach" { 60mm } else { 62mm },
      )
    }
  ], source-id: "tu-luyen-1", writing-lines: 8)

  q(2, [
    #let stem = [Khuôn viên của một công viên có dạng hình chữ nhật $A B C D$ với $A B = 100 "m" ";" A D = 80 "m"$. Người ta muốn chia công viên thành hai khu gồm một khu dành cho trẻ em, một khu dành cho người lớn. Để tạo thiết kế độc đáo và lạ mắt người ta dùng một đường cong chia khuôn viên thành hai phần $H_(1)$ (không tô màu) dành cho trẻ em và $H_(2)$ (tô màu) dành cho người lớn như hình vẽ bên với $A H = 40 "m" ";" A E = 60 "m" ";" A P = 20 "m"$ và $E F ∥ A B ";" P Q ∥ A D$. Biết rằng khi xét trong một hệ toạ độ $O x y$, đường cong trong hình là một phần của một đồ thị hàm số bậc ba. Phần chính giữa của công viên người ta muốn mắc dây đèn trang trí dọc theo đoạn thẳng $M N$ như hình. Biết giá tiền mỗi mét dây trang trí của phần dành cho trẻ em là 140 nghìn đồng và phần dành cho người lớn là 180 nghìn đồng. Tổng số tiền mắc dây đèn trang trí trên đoạn $M N$ là bao nhiêu triệu đồng?]
    #if compact {
      beside(stem, cong-vien, 72mm)
    } else {
      set par(justify: true)
      below(stem, scale(if answers { 145% } else { 110% }, reflow: true, cong-vien))
    }
  ], source-id: "tu-luyen-2", writing-lines: 8)

  q(3, [
    LeBron James là một cầu thủ bóng rổ chuyên nghiệp Mỹ và hiện tại đang chơi cho CLB bóng rổ Cleveland Cavaliers của Hiệp hội Bóng rổ Quốc gia. Trong một cuộc thi bóng rổ để ném bóng vào rổ qua đối thủ, LeBron James đã ném bóng thành công với số liệu đo được như hình vẽ $lr(( O A = 4 "," O B = 5 m "," B C = "1,75" m "," A "D" = 3 m "," O E = 3 m )) .$ Tính độ cao lớn nhất của bóng so với mặt đất trong khi bóng bay tới rổ biết rằng quỹ đạo bay của bóng là một đường cong parabol.

    #v(4mm)
    #align(center, if variant == "de-cach" { bong-ro } else { scale(if answers { 108% } else { 138% }, reflow: true, bong-ro) })
    #v(2mm)
  ], source-id: "tu-luyen-3", writing-lines: 7)

  q(4, [
    #set par(leading: 0.67em) if compact
    Thầy Trương muốn mua một chiếc ôtô. Ngõ từ đường vào sân nhà thầy hình chữ L.

    #v(3mm)
    #align(center, grid(
      columns: if variant == "de-cach" { (74mm, 74mm) } else { (78mm, 80mm) },
      gutter: 6mm,
      align: center + horizon,
      oto-corolla(if variant == "de-cach" { 72mm } else { 76mm }),
      if variant == "de-cach" { scale(92%, reflow: true, ngo-oto) } else { ngo-oto },
    ))
    #v(3mm)

    Đoạn đường đầu tiên có chiều rộng bằng $x lr(( m ))$, đoạn đường thẳng vào sân chiều rộng $"2,6" lr(( m ))$. Biết kích thước xe ôtô như hình vẽ trên (đơn vị milimet) và để ôtô đi qua an toàn thì chiều rộng và chiều dài tương ứng của đoạn đường phải lớn hơn kích thước thiết kế của ô tô một khoảng, cụ thể là $5 m × "1,9" m$ (chiều dài x chiều rộng). Để tính toán và thiết kế đường đi cho ôtô từ ngõ vào sân, thầy Trương coi ôtô như một khối hộp chữ nhật có kích thước chiều dài là $5 lr(( m ))$, chiều rộng $"1,9" lr(( m ))$. Chiều rộng nhỏ nhất của đoạn đường đầu tiên là $x = frac(p, q) ( m )$ (với $p "," q$ là các số nguyên dương và phân số $frac(p, q)$ tối giản) để ôtô của thầy Trương có thể đi vào được sân (giả thiết ôtô không đi ra ngoài đường, không đi nghiêng và ôtô không bị biến dạng). Khi đó $p + q$ bằng bao nhiêu?
  ], source-id: "tu-luyen-4", writing-lines: 8)

  q(5, [
    #set par(leading: 0.67em, spacing: 2.5mm) if compact
    #let intro = [Nhà bác An kinh doanh nhà hàng ăn. Trong vườn có một cái ao hình $A B C D E$.]
    #let details = [
      Bác muốn đổ trụ và đổ bê tông xây dựng một cái chòi ở lòng ao để phục vụ thêm đồ uống cho khách sau khi ăn. Vị trí được xác định như sau :

      *-* Khối bê tông hình tròn bán kính $10 m$, tâm $I$ lần lượt cách đường thẳng $A E$ và $B C$ là $40 m$ và $30 m$.

      *-* Hai bờ $A E$ và $B C$ nằm trên hai đường thẳng vuông góc với nhau, hai đường thẳng này cắt nhau tại điểm $O$.

      *-* Bờ $A B$ là một phần của một parabol có đỉnh là điểm $A$ và có trục đối xứng là đường thẳng $O A$.

      *-* Độ dài đoạn $O A$ và $O B$ lần lượt là $40 m$ và $20 m$.
    ]
    #if compact {
      beside([#intro #parbreak() #details], ao-choi, 61mm)
    } else {
      below(intro, if answers { ao-choi } else { scale(90%, reflow: true, ao-choi) })
      details
    }

    Công đoạn tiếp theo là bắc một câu cầu từ bờ $A B$ của ao đến chòi. Tính gần đúng độ dài tối thiểu $l$ của cây cầu. (Kết quả làm tròn đến hàng phần chục).
  ], source-id: "tu-luyen-5", writing-lines: 8)

  q(6, [
    #let stem = [Trên sân vận động, người ta tổ chức một cuộc thi chạy thông minh. Sân vận động là hình chữ nhật $A B C D$ có kích thước $A B = 100 "m"$ và $C D = 80 "m."$ Ở chính giữa sân người ta vẽ một hình tròn có tâm trùng với tâm của hình chữ nhật, bán kính bằng $25 "m"$ như hình vẽ. Lấy $E$ là một vị trí trên cạnh $A B$ sao cho $E B = 20 "m."$ Mỗi vận động viên cần xuất phát từ một điểm $M$ trên đường tròn và chạy theo cung đường $M D C B E M D .$ Vận động viên thắng cuộc là người chạy với quãng đường ngắn nhất. Tính độ dài quãng đường ngắn nhất vận động viên phải chạy (đơn vị m, kết quả làm tròn đến hàng đơn vị).]
    #if variant != "de-cach" {
      below(stem, scale(if compact { 128% } else { 115% }, reflow: true, san-van-dong))
    } else {
      beside(stem, scale(92%, reflow: true, san-van-dong), 58mm)
    }
  ], source-id: "tu-luyen-6", writing-lines: 8)

  q(7, [
    #set par(leading: 0.61em) if answers
    #let stem = [
      Một quả trứng khủng long đồ chơi bằng nhựa có thiết diện qua trục lớn là một đường elip. Biết độ dài mỗi trục là 12 _cm_ và 8 _cm_.

      Bên trong quả trứng người ta cần thiết kế một chiếc hộp hình trụ để đựng các đồ chơi trẻ con như bóng đèn xanh đỏ, kẹo v.v... Hỏi khối trụ như thế có thể tích tối đa bao nhiêu $c m^(3)$ (làm tròn đến hàng đơn~vị).
    ]
    #let egg = grid(
      columns: (24mm, 46mm),
      gutter: 3mm,
      align: center + horizon,
      image("../figures/trung-khung-long.png", width: 23mm),
      elip-tru,
    )
    #if compact { below(stem, scale(147%, reflow: true, egg)) } else { beside(stem, egg, 73mm) }
  ], source-id: "tu-luyen-7", writing-lines: 8)
}
