#import "/templates/lesson.typ": lesson-section, exercise
#import "/templates/theme.typ": rhythm
#import "solutions.typ": solutions

#let questions(variant) = {
  let item = exercise.with(
    variant: variant,
    question-gap: if variant == "de" { 4.5mm } else { rhythm.question },
    keep-together: false,
    flow-stem: true,
    solution-leading: 0.78em,
    writing-flow-prompt: true,
    writing-keep-together: true,
    writing-fill-page-end: true,
    writing-line-gap: 8mm,
  )

  lesson-section([BÀI TẬP MINH HỌA], badge: "BT")

  item(1, [
    Nếu một doanh nghiệp sản xuất $x$ sản phẩm trong một tháng $lr((x ∈ ℕ^(*) ";" 1 ≤ x ≤ 4500))$ thì doanh thu nhận được khi bán hết số sản phẩm đó là $F (x) = - "0,01" x^(2) + 450 x$ (nghìn đồng), trong khi chi phí sản xuất bình quân cho mỗi sản phẩm là $G (x) = frac(30000, x) + 340$ (nghìn đồng). Giả sử số sản phẩm sản xuất ra luôn được bán hết. Trong một tháng, doanh nghiệp đó cần sản xuất ít nhất bao nhiêu sản phẩm để lợi nhuận thu được lớn hơn 100 triệu đồng?
  ], writing-lines: 4, source-id: "minh-hoa-1", solution: solutions.at("minh-hoa-1"))

  item(2, [
    Một doanh nghiệp dự định sản xuất không quá 500 sản phẩm. Nếu doanh nghiệp sản xuất $x$ sản phẩm ($1 ≤ x ≤ 500$) thì doanh thu nhận được khi bán hết số sản phẩm đó là $F(x) = x^(3) - 1999 x^(2) + 1001000 x + 250000$ (đồng), trong khi chi phí sản xuất bình quân cho một sản phẩm là $G(x) = x + 1000 + frac(250000, x)$ (đồng). Doanh nghiệp cần sản xuất bao nhiêu sản phẩm để lợi nhuận thu được là lớn nhất?
  ], writing-lines: 9, source-id: "minh-hoa-2", solution: solutions.at("minh-hoa-2"))

  item(3, [
    Trong trung tâm thương mại Lotte thành phố Vinh, có một nhà hàng bán buffet hải sản. Khi nhà hàng bán với giá 200 ngàn đồng một suất thì mỗi ngày nhà hàng bán được 100 suất. Nhà hàng dự định có đợt giảm giá bán để kích cầu trong dịp cuối năm. Theo khảo sát từ thị trường thì mỗi lần giảm giá 10 ngàn đồng một suất thì nhà hàng bán thêm được 10 suất, hỏi nhà hàng cần bán với giá mới là bao nhiêu ngàn đồng một suất để doanh thu trong một ngày là lớn nhất, đơn vị ngàn đồng.
  ], writing-lines: 6, source-id: "minh-hoa-3", solution: solutions.at("minh-hoa-3"))

  item(4, [
    Giám đốc một nhà hát A đang phân vân trong việc xác định mức giá vé xem các chương trình được trình chiếu trong nhà hát. Việc này rất quan trọng nó sẽ quyết định nhà hát thu được bao nhiêu lợi nhuận từ các buổi trình chiếu. Theo những cuốn sổ ghi chép của mình, ông ta xác định được rằng: nếu giá vé vào cửa là $20$ USD/người thì trung bình có $1000$ người đến xem. Nhưng nếu tăng thêm $1$ USD/người thì sẽ mất $100$ khách hàng hoặc giảm đi $1$ USD/người thì sẽ có thêm $100$ khách hàng trong số trung bình. Biết rằng, trung bình, mỗi khách hàng còn đem lại $2$ USD lợi nhuận cho nhà hát trong các dịch vụ đi kèm. Hãy giúp giám đốc nhà hát này xác định xem cần tính giá vé vào cửa là bao nhiêu để thu nhập là lớn nhất.
  ], writing-lines: 7, source-id: "minh-hoa-4", solution: solutions.at("minh-hoa-4"), answers: ([$18$ USD/người.], [$19$ USD/người.], [$14$ USD/người.], [$25$ USD/người.]), answer-columns: 4)

  item(5, [
    Một trang trại rau sạch ở Đà Lạt mỗi ngày thu hoạch được 1 tấn rau. Mỗi ngày, nếu giá bán rau là 30000 đồng/kg thì bán hết rau, nếu giá bán rau tăng 1000 đồng/kg thì số rau thừa tăng 20 kg. Số rau thừa này được thu mua hết để làm thức ăn chăn nuôi với giá 2000 đồng/kg. Hỏi để mỗi ngày thu được số tiền bán rau lớn nhất thì trang trại đó nên bán rau với giá bao nhiêu nghìn đồng?
  ], writing-lines: 7, source-id: "minh-hoa-5", solution: solutions.at("minh-hoa-5"))

  item(6, [
    Một công ty sản xuất mỹ phẩm ước tính chi phí để sản xuất $x$ (sản phẩm) là $C (x) = 300 x + 50$ (nghìn đồng). Khi đó $f (x) = frac(C (x), x)$ là chi phí sản xuất trung bình cho mỗi sản phẩm. Hỏi chi phí sản xuất trung bình cho mỗi sản phẩm không thấp hơn bao nhiêu nghìn đồng?
  ], writing-lines: 5, source-id: "minh-hoa-6", solution: solutions.at("minh-hoa-6"))

  item(7, [
    Một doanh nghiệp sản xuất độc quyền một loại sản phẩm. Giả sử khi sản xuất và bán hết $x$ sản phẩm $lr((0 < x ≤ 2500))$, tổng số tiền doanh nghiệp thu được là $f (x) = 2006 x - x^(2)$ (đơn vị: nghìn đồng) và tổng chi phí là $g (x) = x^(2) + 1438 x - 1209$ (đơn vị: nghìn đồng). Giả sử mức thuế phụ thu trên một đơn vị sản phẩm bán được là $t$ (nghìn đồng) $lr((0 < t < 320))$. Giá trị của $t$ bằng bao nhiêu nghìn đồng để nhà nước nhận được số tiền thuế phụ thu lớn nhất và doanh nghiệp cũng nhận được lợi nhuận lớn nhất theo mức thuế phụ thu đó?
  ], writing-lines: 9, source-id: "minh-hoa-7", solution: solutions.at("minh-hoa-7"))

  lesson-section([BÀI TẬP TỰ LUYỆN], badge: "BT")

  item(1, [
    Hằng tháng nhà máy $A$ cung cấp cho nhà máy $B$ số lượng sản phẩm theo đơn đặt hàng của $B$ (tối đa $100$ tấn sản phẩm). Nếu số lượng đặt hàng là $x$ tấn sản phẩm một tháng thì giá bán cho mỗi tấn sản phẩm được biểu diễn bởi công thức: $P(x) = 50 - "0,001" x^(2)$ (triệu đồng). Chi phí để $A$ sản xuất $x$ tấn sản phẩm trong một tháng là $C (x) = 95 + 35 x$ (triệu đồng). Hỏi lợi nhuận lớn nhất nhà máy $A$ có thể thu được trong một tháng khi bán hàng cho nhà máy $B$ là bao nhiêu triệu đồng (kết quả làm tròn đến hàng đơn vị).
  ], writing-lines: 7, source-id: "tu-luyen-1", solution: solutions.at("tu-luyen-1"))

  item(2, [
    Người quản lí của một khu chung cư có 100 căn hộ cho thuê nhận thấy rằng tất cả các căn hộ sẽ có người thuê nếu giá thuê một căn hộ là 8 triệu đồng một tháng. Một cuộc khảo sát thị trường cho thấy rằng, trung bình cứ mỗi lần tăng giá thuê căn hộ thêm 100 nghìn đồng thì sẽ có thêm một căn hộ bị bỏ trống. Người quản lí nên đặt giá thuê mỗi căn hộ là bao nhiêu để doanh thu là lớn nhất?
  ], writing-lines: 6, source-id: "tu-luyen-2", solution: solutions.at("tu-luyen-2"))

  item(3, [
    Công ti truyền hình cáp Vista hiện có 100000 thuê bao. Mỗi thuê bao đang trả cước thuê bao 40\$/ tháng. Một cuộc khảo sát cho thấy cứ mỗi lần giảm $"0,25" \$$ cước thuê bao, công ti có thể có thêm 1000 thuê bao. Để doanh thu thu được là tối đa, công ti cần xác định mức cước thuê bao mỗi tháng là bao nhiêu?
  ], writing-lines: 8, source-id: "tu-luyen-3", solution: solutions.at("tu-luyen-3"))

  item(4, [
    Gia đình ông Thanh nuôi tôm với diện tích ao nuôi là $100 "m"^(2)$. Vụ tôm vừa qua ông nuôi với mật độ là $1 ("kg/m"^(2))$ tôm giống và sản lượng tôm khi thu hoạch được 2 tấn tôm. Với kinh nghiệm nuôi tôm nhiều năm, ông cho biết cứ thả giảm đi $200 "g/m"^(2)$ tôm giống thì sản lượng tôm thu hoạch được 2,4 tấn tôm. Vậy vụ tới ông phải thả bao nhiêu kg tôm giống để sản lượng tôm cho thu hoach là lớn nhất? (Giả sử không có dịch bệnh, hao hụt khi nuôi tôm giống).
  ], writing-lines: 8, source-id: "tu-luyen-4", solution: solutions.at("tu-luyen-4"))

  item(5, [
    Hãng Xtul Air – Công ty chuyên về các chuyến bay thuê chuyến vừa có hoạt động thâm nhập thị trường Việt Nam. Hãng đã cho ra mắt dịch vụ sử dụng máy bay riêng của Xtul Air, trong đó có chiếc Gulfstream G650 là máy bay phản lực thương mại lớn, sức chứa tối đa 20 người, có thể bay từ Hà Nội về TP. Hồ Chí Minh trong 1 tiếng, có giá 8000 USD/giờ. Hãng cho biết với mỗi lần bay, hãng sẽ tốn 4000 USD bao gồm tiền nhiên liệu và bảo hành máy móc. Ngoài ra tốn thêm 1000 USD cho mỗi khách hàng do trọng lượng tăng thêm và các dịch vụ trên máy bay. Để khuyến khích khách hàng trải nghiệm, hãng Xtul Ari áp dụng chính sách giảm giá vé cho các chuyến bay, cứ mỗi chuyến bay mọi người sẽ được giảm giá vé theo tỷ lệ phần trăm dựa trên số lượng khách hàng. Cụ thể, nếu chuyến bay có 5 người thì mỗi hành khách được giảm 15% giá vé, chuyến bay có 6 người thì mỗi khách được giảm 18% giá vé, và cứ thế ứng với n người thì vé được giảm 3n% giá vé, tối đa 20 hành khách (từ 5 người thì có thể bay). Hỏi lợi nhuận của hãng cao nhất khi số khách hàng trên máy bay là bao nhiêu?

    #align(center, image("../figures/may-bay.png", width: 112mm))
  ], writing-lines: 8, source-id: "tu-luyen-5", solution: solutions.at("tu-luyen-5"))

  item(6, [
    Một doanh nghiệp kinh doanh một loại sản phẩm $T$ được sản xuất trong nước. Qua nghiên cứu thấy rằng nếu chi phí sản xuất mỗi sản phẩm $T$ là $x lr(("USD"))$ thì số sản phẩm $T$ các nhà máy sản xuất sẽ là $R (x) = 30 x - 200$ và số sản phẩm $T$ mà doanh nghiệp bán được trên thị trường trong nước sẽ là $Q (x) = 3000 - 10 x$.

    Số sản phẩm còn dư doanh nghiệp xuất khẩu ra thị trường quốc tế với giá bán mỗi sản phẩm ổn định trên thị trường quốc tế là $150 lr(("USD"))$. Nhà nước đánh thuế trên mỗi sản phẩm xuất khẩu là $a lr(("USD"))$ và luôn đảm bảo tỉ lệ giữa lợi nhuận từ việc xuất khẩu của doanh nghiệp và thuế thu được của nhà nước tương ứng là 4:1. Hãy tìm giá trị của $a$ biết lợi nhuận mà doanh nghiệp thu được từ việc xuất khẩu là nhiều nhất.
  ], writing-lines: 9, source-id: "tu-luyen-6", solution: solutions.at("tu-luyen-6"))

  item(7, [
    Một công ty sản xuất dụng cụ thể thao nhận được một đơn đặt hàng sản xuất $8000$ quả bóng tennis. Công ty này sở hữu một số máy móc, mỗi máy có thể sản xuất $30$ quả bóng trong một giờ. Chi phí thiết lập các máy này là $200$ nghìn đồng cho mỗi máy. Khi được thiết lập, hoạt động sản xuất sẽ hoàn toàn diễn ra tự động dưới sự giám sát. Số tiền phải trả cho người giám sát là $192$ nghìn đồng một giờ. Số máy móc công ty nên sử dụng là bao nhiêu để chi phí hoạt động là thấp nhất?
  ], writing-lines: 6, source-id: "tu-luyen-7", solution: solutions.at("tu-luyen-7"))

  item(8, [
    Một doanh nghiệp dự định sản xuất không quá $300$ sản phầm. Nếu doanh nghiệp sản xuất $x$ sản phẩm $lr((1 ≤ x ≤ 300))$ thì doanh thu nhận được khi bán hết số sản phẩm đó là $F (x) = - 2 x^(2) + 1312 x$ (nghìn đồng), trong khi chi phí sản xuất bình quân cho một sản phẩm là $G (x) = x^(2) - 77 x + 1000 + frac(40000, x)$ (nghìn đồng). Lợi nhuận thu được của doanh nghiệp (tính theo đơn vị triệu đồng) đạt giá trị lớn nhất bằng bao nhiêu (làm tròn kết quả đến hàng đơn vị).
  ], writing-lines: 7, source-id: "tu-luyen-8", solution: solutions.at("tu-luyen-8"))

  item(9, [
    Một doanh nghiệp dự định sản xuất không quá 400 sản phẩm. Nếu doanh nghiệp sản xuất $x$ sản phẩm $(1 ≤ x ≤ 400)$ thì doanh thu nhận được khi bán hết số sản phẩm là $F (x) = x^(3) - 1999 x^(2) + 1001000 x + 250000$ (đồng).Trong đó, chi phí vận hành máy móc cho mỗi sản phẩm là $G(x) = frac(100000 x, frac(3, 2) x + 1)$ đồng. Tổng chi phí mua nguyên vật liệu là $H(x) = 2 x^(3) + 100000 x - 50000$ (đồng) nhưng do doanh nghiệp mua với số lượng lớn nên được giảm 1% cho 200 sản phẩm đầu tiên doanh nghiệp sản xuất và giảm 2% cho sản phẩm tiếp theo. Doanh nghiệp cần sản xuất bao nhiêu sản phẩm để lợi nhuận thu được là lớn nhất?
  ], writing-lines: 12, source-id: "tu-luyen-9", solution: solutions.at("tu-luyen-9"))

  item(10, [
    Giả sử chi phí cho xuất bản $x$ cuốn tạp chí (gồm: lương cán bộ, công nhân viên, giấy in,...) được cho bởi công thức:

    $C(x) = "0,0001" x^(2) - "0,2" x + 10000 ","$ trong đó $C(x)$ được tính theo đơn vị là vạn đồng. Chi phí phát hành cho mỗi cuốn là 4 nghìn đồng.

    a) Tính tổng chi phí $T(x)$ (xuất bản và phát hành) cho $x$ cuốn tạp chí.

    b) Tỉ số $M(x) = frac(T(x), x)$ được gọi là chi phí trung bình cho một cuốn tạp chí khi xuất bản $x$ cuốn. Tính $M(x)$ theo $x$ và tìm số lượng tạp chí cần xuất bản sao cho chi phí trung bình là thấp nhất, biết rằng nhu cầu hiện tại xuất bản không quá 30000 cuốn. Khi đó chi phí trung bình cho một cuốn tạp chí là bao nhiêu?
  ], writing-lines: 9, source-id: "tu-luyen-10", solution: solutions.at("tu-luyen-10"))

  item(11, [
    Công viên Sun World Đà Nẵng có 200 vé vào cửa mỗi ngày, giá vé hiện tại là 200 nghìn đồng/vé và luôn bán hết vé. Qua khảo sát, ban quản lý công viên nhận thấy rằng khi giá vé tăng lên $y %$ (với $y ≥ 0$) số lượng vé bán ra sẽ giảm đi $frac(3, 4) y %$. Ban quản lý muốn tăng giá vé để tối ưu hóa doanh thu. Biết rằng khi giá vé tăng, doanh thu sẽ có sự thay đổi phụ thuộc vào số lượng vé bán ra. Ban quản lý cần tìm mức tăng giá vé $y %$ sao cho doanh thu hàng ngày của công viên đạt mức tối đa. Hỏi ban quản lý nên tăng giá vé thêm bao nhiêu phần trăm để doanh thu hàng ngày của công viên đạt mức cao nhất? Khi đó hãy tính giá vé mới là bao nhiêu (đơn vị nghìn đồng, làm tròn đến hàng nghìn)

    #align(center, image("../figures/ve-cong-vien.jpeg", width: 83mm))
  ], writing-lines: 7, source-id: "tu-luyen-11", solution: solutions.at("tu-luyen-11"))

  item(12, [
    Anh Nam có một cái ao với diện tích $50 "m"^(2)$ để nuôi cá diêu hồng. Vụ vừa qua, anh nuôi với mật độ 40 con/m² và thu được 3 tấn cá thành phẩm. Theo kinh nghiệm nuôi cá của mình anh thấy cứ thả giảm đi 8 con/m² thì mỗi con cá thành phẩm thu được tăng thêm $"0,5" "kg"$. Để tổng năng suất cao nhất thì vụ tới anh Nam nên mua bao nhiêu cá giống để thả? (giả sử không có hao hụt trong quá trình nuôi)
  ], writing-lines: 7, source-id: "tu-luyen-12", solution: solutions.at("tu-luyen-12"))

  item(13, [
    Một doanh nghiệp sản xuất độc quyền một loại sản phẩm. Giả sử khi sản xuất và bán hết $x$ sản phẩm $(0 < x < 2000)$, tổng số tiền doanh nghiệp thu được là $F (x) = 2000 x - x^(2)$ (chục nghìn đồng) và tổng chi phí doanh nghiệp bỏ ra là $G (x) = x^(2) + 1440 x + 50$ (chục nghìn đồng). Công ty cũng phải chịu mức thuế phụ thu cho 1 đơn vị sản phẩm bán được là t (chục nghìn đồng) $(0 < x < 300)$. Mức thuế phụ thu t (trên một đơn vị sản phẩm) là bao nhiêu sao cho nhà nước thu được số tiền thuế phụ thu lớn nhất và doanh nghiệp cũng thu được lợi nhuận nhiều nhất theo đúng mức thuế phụ thu đó (Kết quả làm tròn đến hàng đơn vị).
  ], writing-lines: 9, source-id: "tu-luyen-13", solution: solutions.at("tu-luyen-13"))

  item(14, [
    Công ty A dự định tổ chức cho nhân viên đi tham quan Huế trong hai ngày. Công ty A dự định nếu đặt giá tua của công ty du lịch $B$ là 2,1 triệu đồng một người thì sẽ có khoảng 142 người tham gia. Để kích thích mọi người tham gia, công ty du lịch B quyết định giảm giá và cứ mỗi lần giảm giá tua 100 nghìn đồng thì sẽ có thêm 20 người tham gia. Hỏi công ty du lịch B phải bán giá tua là bao nhiêu triệu đồng một người để doanh thu từ tua là lớn nhất (kết quả làm tròn đến hàng phần trăm)?
  ], writing-lines: 6, source-id: "tu-luyen-14", solution: solutions.at("tu-luyen-14"))

  item(15, [
    Đầu năm mới 2025, công ty $A$ vừa kí hợp đồng sản xuất và cung cấp linh kiện theo đơn đặt hàng của nhà máy $B$. Theo hợp đồng, nhà máy $B$ mua không quá 1500 linh kiện. Nếu số lượng đặt hàng là $x$ thì giá bán mỗi linh kiện là $p(x) = 40000 - "0,01" x^(2)$ đồng. Chi phí để công ty sản xuất $x$ linh kiện là $C(x) = 10000000 + 10000 x$. Hỏi công ty $A$ nên sản xuất và cung cấp bao nhiêu linh kiện cho nhà máy $B$ để thu được lợi nhuận lớn nhất?
  ], writing-lines: 7, source-id: "tu-luyen-15", solution: solutions.at("tu-luyen-15"))

  item(16, [
    Trước sự phát triển của ngành vật liệu bán dẫn, anh Khoa mở nhà máy sản xuất vi mạch với thiết kế của vi mạch có dạng hình chữ nhật có kích thước $a lr(("pm")) × b lr(("pm"))$ với $1 "pm" = 10^(- 12) "m"$. Biết rằng chi phí để sản xuất vi mạch bao gồm 50 (triệu đồng) chi phí cho nguyên vật liệu ban đầu, 15 (triệu đồng) /1pm chi phí gia công lắp màng Silic xung quanh thành vi mạch (xem như độ dày khi gia công là không đáng kể) và 32 (triệu đồng)/ $1 "pm"^(2)$ tiền gia công phủ chất làm mát bao quanh cả 2 bề mặt vi mạch (xem như cả bề mặt là hình chữ nhật có kích thước như trên). Biết rằng đơn giá bán ra mỗi chiếc vi mạch là 428 (triệu đồng $slash "pm"^(2)$) và nếu cả 2 kích thước thành phần của vi mạch giảm đi 15 pm thì lợi nhuận thu được mỗi chiếc bẳng chi phí sản xuất của mỗi chiếc vi mạch đó. Khi lợi nhuận đạt giá trị nhỏ nhất thì chu vi của vi mạch là bao nhiêu pm. (Kết quả làm tròn đến số thập phân thứ nhất)
  ], writing-lines: 10, source-id: "tu-luyen-16", solution: solutions.at("tu-luyen-16"))

  item(17, [
    Anh An thành lập một công ty sản xuất in ấn Sách Giáo Khoa chương trình "Chân trời sáng tạo". Nhằm tạo điều kiện cho các nhà sách tiêu thụ giá hợp lí, đơn giá mỗi bộ sách ban đầu được biểu diễn theo hàm $p (x) = 200 - 3 x$ (nghìn đồng) với $x$ là số lượng từng bộ sách bán ra và tổng chi phí sản xuất được biểu diễn theo hàm $C (x) = 75 + lr((80 + T)) x - x^(2)$ (nghìn đồng) với mọi $x$ thỏa $0 ≤ x ≤ 40$, trong đó $T$ (nghìn đồng) là mức thuế giá trị gia tăng VAT phải đóng trên từng số lượng bộ sách sản xuất ra mà công ty anh An phải chi trả. Xem như công ty anh An sản xuất đều đặn trong điều kiện lí tưởng, khi lợi nhuận của công ty đạt giá trị cao nhất thì tổng mức thuế phải chi trả cũng đồng thời cao nhất. Khi đó mức thuế của mỗi bộ sách mà công ty phải trả là bao nhiêu (Đơn vị: nghìn đồng)?
  ], writing-lines: 8, source-id: "tu-luyen-17", solution: solutions.at("tu-luyen-17"))

  item(18, [
    (KHÓA HỌC CHUYÊN SÂU TOÁN THỰC TẾ HÀM SỐ)

    Một xe ô tô chở khách du lịch có sức chứa tối đa là $16$ hành khách. Trong một khu du lịch, một đoàn khách gồm $24$ người đang đi bộ và muốn thuê xe về khách sạn. Lái xe đưa ra thỏa thuận với đoàn khách du lịch như sau: Nếu một chuyến xe chở $x$ (người) thì giá tiền cho mỗi người là $frac((44 - x)^(2), 2)$ (nghìn đồng). Với thỏa thuận như trên thì lái xe có thể thu được nhiều nhất bao nhiêu triệu đồng từ một chuyến chở khách (làm tròn kết quả đến hàng phần trăm)?
  ], writing-lines: 8, source-id: "tu-luyen-18", solution: solutions.at("tu-luyen-18"))
}
