#import "/templates/lesson.typ": course-exercise, lesson-section, theory-box
#import "../figures/diagrams.typ" as fig
#import "solutions.typ": solutions

#let questions(variant) = {
  let writing = variant == "de-cach"
  let answer = variant == "dap-an"
  let item = course-exercise.with(
    variant: variant, keep-together: false, question-gap: 4mm,
    writing-keep-together: true, writing-fill-page-end: true, writing-heading-gap: 1.5mm,
    solution-title-above: 3mm, solution-title-below: 3mm, solution-leading: 0.69em,
  )
  let q(n, id, lines, figure, width, body, tail: [], below: false) = {
    let factor = if writing {
      if id in ("bai-hoc-1", "tu-luyen-5", "tu-luyen-6", "tu-luyen-7") { 108% } else { 90% }
    } else if answer {
      (bai-hoc-2: 161%, bai-hoc-3: 123%, bai-hoc-4: 113%, tu-luyen-1: 87%, tu-luyen-2: 90%, tu-luyen-4: 180%, tu-luyen-7: 101%).at(id, default: 100%)
    } else {
      (bai-hoc-1: 122%, bai-hoc-2: 110%, bai-hoc-3: 110%, tu-luyen-5: 80%, tu-luyen-6: 148%, tu-luyen-7: 151%).at(id, default: 100%)
    }
    let picture = scale(factor, reflow: true, figure)
    let prompt = if (below or (answer and id in ("bai-hoc-2", "tu-luyen-4", "tu-luyen-7")) or
      (variant == "de" and id in ("bai-hoc-2", "tu-luyen-6", "tu-luyen-7"))) {[
      #body
      #v(3mm)
      #align(center, picture)
      #v(1mm)
    ]} else {
      grid(columns: (1fr, width * factor), gutter: 4mm, align: (left + horizon, center + horizon),
        body, picture)
    }
    show "Lời giải": it => if answer and id == "tu-luyen-5" { [Hướng dẫn giải] } else { it }
    item(n, [#prompt#tail], source-id: id, writing-lines: lines, writing-line-gap: 6.5mm,
      solution: {
        let compact = id in ("tu-luyen-1", "tu-luyen-2", "tu-luyen-3")
        let gap = if compact { 2mm } else if id == "bai-hoc-4" { 4.6mm } else if id.starts-with("bai-hoc-") { 3.8mm } else { 3mm }
        set par(justify: false, spacing: gap)
        set list(spacing: 1.6mm) if compact
        set list(spacing: 4.8mm) if id == "tu-luyen-4"
        set par(leading: 0.6em) if compact
        if answer { solutions.at(id) }
      },
    )
  }

  theory-box(title: [CÔNG THỨC TRỌNG TÂM:], breakable: false)[
    #set par(spacing: 2mm)
    Tại một thời điểm bất kỳ, tốc độ dâng lên của mực nước được tính bởi công thức: $v_(n d) = frac(v_(t t), S_(m n))$.

    Trong đó:
    - $v_(n d)$ là vận tốc (tốc độ) dâng lên của mực nước tại thời điểm xét.
    - $v_(t t)$ là tốc độ thay đổi thể tích nước (lưu lượng nước chảy vào/ra).
    - $S_(m n)$ là diện tích mặt thoáng (mặt nước) tại thời điểm cần tính.
  ]

  q(1, "bai-hoc-1", 8, fig.cone(), 42mm, [
    Một vòi nước chảy vào một bình không chứa nước hình nón có chiều sâu 45~cm và đường kính 27~cm với tốc độ $11 med "cm"^3"/phút"$. Tốc độ dâng lên của mực nước là bao nhiêu cm/phút khi nước đạt độ sâu 30~cm. (Kết quả làm tròn đến chữ số thập phân thứ 3)
  ])

  q(2, "bai-hoc-2", 7, fig.wide-cone, 67mm, [
    Một cái bể nước hình nón để ngược như hình vẽ, có chiều cao $51 med "cm"$, bán kính đáy bằng $50 med "cm"$. Một vòi nước chảy vào bể sao cho sau mỗi giây chiều cao mực nước tăng đều lên $2 med "cm"$ cho đến khi đầy bể. Hãy tính tốc độ tăng thể tích $("m"^3"/s")$ của nước trong khoảng thời gian một giây ngay trước khi bể đầy. (Kết quả làm tròn đến hàng phần trăm).
  ])

  q(3, "bai-hoc-3", 7, fig.pool(), 64mm, [
    Mặt bể bơi của một dự án chung cư cao cấp có dạng một hình chữ nhật với chiều dài 25~m và chiều rộng 8~m. Bể bơi sâu 1~m ở bên đầu nông và sâu 2~m bên đầu sâu. Biết hai đầu nông, sâu thuộc hai bên theo chiều dài của bề bơi (hình vẽ). Ban đầu bể không có nước, nước bắt đầu được bơm vào bể lúc 7 giờ sáng với tốc độ $1 med "m"^3"/phút"$. Vào lúc 8 giờ 4 phút sáng thì mực nước dâng lên với tốc độ $frac(1, a)$ m/phút. Giá trị của $a$ bằng bao nhiêu?
  ])

  q(4, "bai-hoc-4", 9, fig.tank-pair, 152mm, [
    Một bể chứa nước có mặt đáy và miệng bể đều là hình chữ nhật nằm trên 2 mặt phẳng song song với nhau, miệng bể có chiều ngang $15 med "m"$ và chiều dài $24 med "m"$, đáy bể có kích thước $15 med "m" × 12 med "m"$. Độ sâu của bể nước (tính từ miệng đến đáy) là $6 med "m"$, mặt cắt vuông góc với chiều ngang của bể có hình dạng là hình thang cân (như hình vẽ). Lúc đầu bể không có nước, người ta sử dụng một máy bơm để bơm nước vào bể với tốc độ $50 med "m"^3$ trong một phút. Vào lúc mực nước đúng $5 med "m"$ thì tốc độ dâng lên của mực nước trong bể là bao nhiêu $m$ trên một phút? (Kết quả làm tròn đến hàng phần trăm).
  ], below: true)

  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT", above: 4mm, below: 3mm)

  q(1, "tu-luyen-1", 7, fig.bucket, 65mm, [
    Một cái xô đựng nước có dạng hình nón cụt với bán kính đáy nhỏ là 20~cm, bán kính miệng xô là 40~cm và chiều cao là 60~cm. Ban đầu xô không có nước, người ta mở vòi nước chảy vào xô với tốc độ không đổi 2~lít/phút. Hỏi khi mực nước trong xô đạt độ sâu 30~cm thì tốc độ dâng lên của mực nước là bao nhiêu cm/phút? (Kết quả làm tròn đến chữ số thập phân thứ hai).
  ])

  q(2, "tu-luyen-2", 7, fig.square-tank, 65mm, [
    Một bể chứa nước bê tông có dạng hình chóp cụt tứ giác đều $A B C D.A' B' C' D'$ (đáy nhỏ ở dưới) với cạnh đáy nhỏ $A B = 2 med "m"$, cạnh miệng bể $A' B' = 4 med "m"$ và chiều cao của bể là 3~m. Người ta bơm nước vào bể với tốc độ không đổi $"0,5" med "m"^3"/phút"$. Khi mực nước trong bể đạt độ cao 1,5~m thì mực nước dâng lên với tốc độ bằng $frac(a, b)$ (m/phút), với $frac(a, b)$ là phân số tối giản. Tính giá trị của $a + b$.
  ])

  q(3, "tu-luyen-3", 7, fig.trough, 70mm, [
    Một máng chứa nước có dạng hình lăng trụ đứng với đáy là hình thang cân có đáy nhỏ ở dưới dài 40~cm, đáy lớn ở trên dài 100~cm, chiều cao hình thang là 40~cm và chiều dài của máng là 200~cm. Nước được bơm vào máng với tốc độ 14~lít/phút. Tính tốc độ dâng lên của mực nước (theo đơn vị cm/phút) khi độ sâu của nước trong máng là 20~cm.
  ])

  q(4, "tu-luyen-4", 7, fig.bowl, 65mm, [
    Một bồn chứa nước có dạng hình bán cầu (nửa khối cầu) với bán kính $R = 50 med "cm"$ đặt ngửa lên trên. Người ta xả nước vào bồn với lưu lượng không đổi 3,2~lít/phút. Khi độ sâu của nước trong bồn đạt 20~cm thì mực nước đang dâng lên với tốc độ bao nhiêu cm/phút? (Kết quả làm tròn đến chữ số thập phân thứ hai).
  ])

  q(5, "tu-luyen-5", 14, fig.pot(), 44mm, [
    Một cái chậu đựng nước có dạng hình chóp cụt đều có đáy là các tam giác đều cạnh bằng $1 med "dm"$ và $3 med "dm"$, chiều cao của chậu là $4 med "dm"$. Người ta bơm nước vào chậu với lưu lượng không đổi 0,5~lít/phút.
  ], tail: [
    #v(1mm)
    *a.* Tốc độ dâng lên của nước giảm dần.

    *b.* Thể tích của chậu là $frac(13 sqrt(3), 3) med "dm"^3$.

    *c.* Sau 10 phút bơm thì chiều cao của mực nước băng $"3,27" med "dm"$ (Kết quả làm tròn đến hàng phần trăm).

    *d.* Đến phút thứ 10 thì tốc độ dâng lên của nước là $"4,32" med "dm/phút"$ (Kết quả làm tròn đến hàng phần trăm)
  ])

  q(6, "tu-luyen-6", 12, fig.prism, 70mm, [
    Cho một bể chứa nước có hình dạng là một lăng trụ đứng $A E F B . D H G C$. Mặt đáy của lăng trụ là hình thang vuông $A E F B$ (vuông tại $A$ và $E$). Biết rằng chiều dài của bể $A D = 12 med ("m")$ chiều rộng của mặt bể $A B = 6 med "m"$, chiều rộng của đáy bể $E F = 3 med "m"$ và chiều cao của bể $A E = 4 med "m"$

    Bể được bơm nước vào với lưu lượng không đổi $P = 4 med "m"^3"/giờ"$. Giả sử mặt nước $(I K J L)$ luôn song song với đáy $(H G F E)$ của bể (tham khảo hình vẽ). Tính tốc độ thay đổi chiều cao mực nước tại thời điểm $t = 18$ giờ (đơn vị tính bằng mét trên giờ, làm tròn kết quả đến hàng phần trăm).
  ])

  q(7, "tu-luyen-7", 16, fig.pot(tap: true), 60mm, [
    Một cái chậu đựng nước có dạng hình chóp cụt đều, đáy chậu là tam giác đều cạnh bằng $2 med "dm"$, miệng chậu là tam giác đều cạnh bằng $5 med "dm"$ và chiều cao chậu nước bằng $3 med "dm"$. Người ta bơm nước vào chậu với lưu lượng không đổi $frac(sqrt(3), 3)$ lít/phút. Tại thời điểm $14$ phút sau khi bơm tốc độ dâng lên của nước trong chậu là $frac(1, a)$ dm/phút, giá trị của $a$ bằng bao nhiêu?
  ])
}
