#import "/templates/exam.typ": exam-question, exam-table
#import "/templates/exam-lesson.typ": exam-section
#import "/templates/variation-table.typ": variation

#import "answers.typ": fig, keys, worked
#import "/templates/theme.typ": palette
#let grouped(unit, bins, counts) = align(center, exam-table(
  columns: (auto,) + (1fr,) * 5, header: ([Thời gian (#unit)],) + bins, [Số học sinh], ..counts))
#let study = grouped([phút], ("[20; 40)", "[40; 60)", "[60; 80)", "[80; 100)", "[100; 120)"), ("5","9","12","10","4"))
#let social = grouped([giờ], ("[0; 2)", "[2; 4)", "[4; 6)", "[6; 8)", "[8; 10)"), ("2","7","12","7","2"))
#let monotonic = variation(($-infinity$,$-1$,$2$,$+infinity$),($-infinity$,$4$,$0$,$+infinity$),
  (0,1,0,1), ((0.5,$+$),(1.5,$-$),(2.5,$+$)), (1,2), width: 102mm)

// Các chỉ số dùng thứ tự của mã 559. Mã 869 hoán vị câu, giữ thứ tự phương án.
#let order(code) = if code == "559" {
  (range(12), range(4), range(6))
} else {
  ((4,0,2,3,1,11,5,6,7,8,9,10), (1,2,0,3), (2,0,3,1,5,4))
}
#let multiple = (
  (body: [Đường tiệm cận ngang và đường tiệm cận đứng của đồ thị hàm số $y=(3x-2)/(x+1)$ lần lượt là],
   answers: ([$y=3$ và $x=-1$.],[$y=-1$ và $x=3$.],[$y=3$ và $x=1$.],[$y=-2$ và $x=-1$.])),
  (body: [Nguyên hàm $F(x)$ của hàm số $f(x)=3e^x-2$ thỏa mãn $F(0)=5$ là], answers: ([$F(x)=3e^x-2x+5$.],[$F(x)=3e^x-2x+2$.],[$F(x)=3e^x-2x+8$.],[$F(x)=3e^x+2$.])),
  (body: [Thống kê thời gian tự học mỗi ngày (đơn vị: phút) của 40 học sinh lớp 12A, ta thu được bảng số liệu ghép nhóm sau.
    #study
    Trung vị $M_e$ của mẫu số liệu ghép nhóm trên bằng], answers: ([$65$.],[$70$.],[$68$.],[$72$.])),
  (body: [Cho hình lăng trụ đứng $A B C.A'B'C'$ (tham khảo hình vẽ). Khẳng định nào sau đây đúng?], figure: fig("lang-tru.svg",34mm), columns: 2,
   answers: ([$arrow(A B)+arrow(C C')=arrow(A C')$.],[$arrow(B A)+arrow(B C)=arrow(A C)$.],[$arrow(A A')+arrow(B'B)=2arrow(C C')$.],[$arrow(A B)+arrow(C C')=arrow(A B')$.])),
  (body: [Giá trị lớn nhất của hàm số $y=x^3-3x+2$ trên đoạn $[0;2]$ bằng], answers: ([$0$.],[$2$.],[$4$.],[$6$.])),
  (body: [Cho hai biến cố $A$ và $B$ với $P(A)=0","4$, $P(B)=0","5$ và $P(A inter B)=0","15$. Xác suất có điều kiện $P(A ∣ B)$ bằng], answers: ([$0","3$.],[$0","375$.],[$0","2$.],[$0","75$.])),
  (body: [Biết $integral_0^2 (3x^2-2m x+1) dif x=2$ (với $m$ là tham số thực). Giá trị của $m$ bằng], answers: ([$m=1$.],[$m=2$.],[$m=3$.],[$m=-2$.])),
  (body: [Trong không gian với hệ tọa độ $O x y z$, cho ba điểm $A(3;1;3)$, $B(1;-1;2)$ và $C(0;1;0)$. Tọa độ điểm $D$ sao cho tứ giác $A B C D$ là hình vuông là], answers: ([$D(4;-1;5)$.],[$D(2;-3;1)$.],[$D(-2;-1;-1)$.],[$D(2;3;1)$.])),
  (body: [Cho hàm số bậc ba $y=f(x)$ có bảng biến thiên như hình vẽ.
    #align(center, monotonic)
    Khoảng cách giữa hai điểm cực trị của đồ thị hàm số $y=f(x)$ bằng], answers: ([$3$.],[$4$.],[$5$.],[$17$.])),
  (body: [Trong không gian với hệ tọa độ $O x y z$, tọa độ của vectơ $arrow(u)=arrow(O M)$ được biểu diễn như hình vẽ là], figure: fig("vectơ.svg",58mm), columns: 2, answers: ([$(3;5;2)$.],[$(5;3;2)$.],[$(3;2;5)$.],[$(2;5;3)$.])),
  (body: [Số nghiệm của phương trình $sin 2x=1/2$ trên đoạn $[0;2pi]$ là], answers: ([$2$.],[$3$.],[$6$.],[$4$.])),
  (body: [Thống kê thời gian sử dụng mạng xã hội trong một tuần (đơn vị: giờ) của 30 học sinh lớp 12B, ta thu được bảng số liệu ghép nhóm sau.
    #social
    Độ lệch chuẩn $s$ của mẫu số liệu ghép nhóm trên bằng], answers: ([$4$.],[$2$.],[$sqrt(5)$.],[$2","5$.])),
)
#let tf = (
  (body: [Trong một báo cáo phân tích kĩ thuật về một đợt phóng gồm hai loại vũ khí đặc trưng của Iran là máy bay không người lái cảm tử (UAV) và tên lửa đạn đạo, tỉ lệ UAV chiếm 60% tổng số mục tiêu, phần còn lại là tên lửa đạn đạo. Khả năng bị hệ thống phòng không đánh chặn thành công của mỗi chiếc UAV là 85%, còn đối với mỗi quả tên lửa đạn đạo là 60%. Chọn ngẫu nhiên một mục tiêu trong đợt phóng đó.
    #fig("xac-suat.png",118mm)],
   statements: ([Biết rằng mục tiêu được chọn là tên lửa đạn đạo, xác suất để mục tiêu đó vượt qua được hệ thống phòng không (không bị đánh chặn) là $0","4$.],[Xác suất để mục tiêu được chọn là tên lửa đạn đạo và vượt qua được hệ thống phòng không là $0","24$.],[Xác suất để mục tiêu được chọn bị hệ thống phòng không đánh chặn thành công là $0","75$.],[Giả sử mục tiêu được chọn đã vượt qua được hệ thống phòng không, xác suất để mục tiêu đó là tên lửa đạn đạo là $0","64$.])),
  (body: [Cho hàm số bậc ba $y=f(x)$ có đồ thị $(C)$ đi qua hai điểm $A(0;4)$, $B(4;0)$ và có điểm cực tiểu là $E(3;-2)$. Đường thẳng $d$ đi qua hai điểm $A$, $B$ cắt đồ thị $(C)$ và tạo thành phần hình phẳng tô đậm như hình vẽ.
    #fig("do-thi-bac-ba.svg",66mm)],
   statements: ([Phương trình đường thẳng $d$ là $y=-x+4$.],[Hàm số bậc ba đã cho là $f(x)=1/3 x^3-4/3 x^2+x+4$.],[Diện tích phần hình phẳng tô đậm giới hạn bởi đồ thị $(C)$ và đường thẳng $d$ bằng $32/9$.],[Gọi $Delta$ là tiếp tuyến của đồ thị $(C)$ tại điểm cực tiểu $E$. Diện tích hình phẳng giới hạn bởi đồ thị $(C)$, hai đường thẳng $d$ và $Delta$ trong miền $x>=3$ bằng $95/36$.])),
  (body: [Trên một vùng biển phẳng được gắn hệ trục tọa độ $O x y$ (đơn vị: hải lý), một con tàu di chuyển trên quỹ đạo là một đường cong $(H)$ nằm ở góc phần tư thứ nhất. Tại mỗi vị trí $M$ của tàu, hệ thống radar nhận thấy tích khoảng cách từ $M$ đến hai trục tọa độ luôn bằng 12 (hải lý vuông). Một trạm hải đăng được đặt cố định tại điểm $I(-7;-3","5)$ (tham khảo hình vẽ).
    #fig("quy-dao-tau.png",102mm)],
   statements: ([Quỹ đạo $(H)$ của tàu là đồ thị hàm số $y=12/x$ với $x>0$ và nhận trục hoành $O x$ làm đường tiệm cận đứng.],[Khi con tàu đi qua vị trí cách trục tung 2 hải lý thì khoảng cách từ trạm hải đăng $I$ đến tàu bằng đúng 13 hải lý.],[Trong suốt quá trình di chuyển, khoảng cách từ con tàu $M$ đến gốc tọa độ $O$ luôn lớn hơn 5 hải lý.],[Khoảng cách ngắn nhất từ trạm hải đăng $I$ đến con tàu $M$ trên quỹ đạo $(H)$ bằng $12","5$ hải lý.])),
  (body: [Trong không gian với hệ trục tọa độ $O x y z$ (đơn vị trên mỗi trục là mét), mặt phẳng $(O x y)$ nằm ngang chứa một tấm chắn mỏng dạng hình tròn tâm $I(4;6;0)$ và bán kính $R=2$ m. Một người đặt mắt tại vị trí $M(1;1;2)$ để quan sát một vật nhỏ đặt cố định tại vị trí $A(7;7;-1)$. Ta có thể xem mắt và vật là các điểm hình học, tia sáng truyền thẳng trong không khí và mắt bắt đầu nhìn thấy vật khi tia nhìn không đi qua phần trong của tấm chắn.
    #fig("tam-chan.png",123mm)],
   statements: ([Khoảng cách từ mắt $M$ đến vật $A$ bằng 9 m.],[Tại vị trí mắt $M$, người quan sát có thể nhìn thấy vật $A$.],[Xét mặt phẳng nằm ngang $(alpha)$ chứa vật $A$ (tập hợp tất cả các điểm có cao độ $z=-1$). Diện tích vùng trên mặt phẳng $(alpha)$ bị tấm chắn che khuất tầm nhìn của mắt $M$ bằng $9pi$ m².],[Giữ nguyên vị trí vật $A$ và tấm chắn. Nếu người quan sát chỉ dịch chuyển mắt theo phương thẳng đứng (giữ nguyên hoành độ, tung độ của $M$ và luôn ở phía trên mặt phẳng $(O x y)$) thì cần dịch chuyển mắt một khoảng ngắn nhất bằng 3 m để bắt đầu nhìn thấy vật $A$.])),
)
#let short = (
  (body: [Một cửa hàng nhập về một mẫu balo du lịch với giá 250 nghìn đồng mỗi chiếc và phải chi trả chi phí cố định hằng tháng (mặt bằng, điện nước, nhân viên) là 15 triệu đồng. Nếu bán với giá 450 nghìn đồng mỗi chiếc thì trung bình mỗi tháng cửa hàng bán được 160 chiếc. Qua khảo sát thị trường, chủ cửa hàng nhận thấy nếu giảm giá bán thì cứ giảm 10 nghìn đồng mỗi chiếc, số lượng balo bán ra mỗi tháng sẽ tăng thêm 20 chiếc. Hỏi lợi nhuận hằng tháng lớn nhất mà cửa hàng có thể thu được là bao nhiêu triệu đồng?], figure: fig("balo.png",40mm)),
  (body: [Một chậu nước có lòng chậu dạng hình chóp cụt tứ giác đều, trong đó cạnh đáy nhỏ bằng 1 dm, cạnh miệng chậu bằng 2 dm và chiều cao lòng chậu bằng 1 dm. Người ta bỏ một viên bi sắt bán kính $0","3$ dm vào chậu đang chứa nước thì thấy mực nước ngập đến $3/4$ đường kính viên bi theo phương thẳng đứng. Biết viên bi chạm đáy chậu, tìm chiều cao mực nước ban đầu trong chậu và làm tròn đến hàng phần trăm của cm.], figure: fig("chau-nuoc.png",34mm)),
  (body: [Trong một khu kho vận tự động, một robot vận chuyển hàng chạy trên đường ray thẳng. Trong 10 giây đầu, robot chạy đều với tốc độ 2 m/s. Từ sau giây thứ 10, robot bắt đầu tăng tốc, biết rằng hàm vận tốc $v(t)$ liên tục tại $t=10$ giây. Tốc độ của robot tại thời điểm $t$ giây được mô hình hóa bởi
    $ v(t)=cases(2 &"khi" 0<=t<=10, a t+b &"khi" t>10), $
    trong đó $v(t)$ tính bằng m/s và $a,b$ là các hằng số. Biết sau 25 giây kể từ lúc xuất phát, robot đi được 65 m. Hỏi sau 40 giây kể từ lúc xuất phát, robot đi được bao nhiêu mét?],),
  (body: [Sau khi phun một loại thuốc trừ sâu lên rau xanh, dư lượng thuốc trừ sâu $C(t)$ (tính theo mg/kg) còn lại trên rau sau $t$ ngày $(t>=0)$ giảm theo công thức $C(t)=C_0 e^(-k t)$, trong đó $C_0$ là dư lượng thuốc ngay tại thời điểm vừa phun $(t=0)$ và $k>0$ là hằng số phân hủy đặc trưng của loại thuốc đó. Biết rằng ngay sau khi phun, dư lượng thuốc trên rau đo được là $7","5$ mg/kg và sau 4 ngày, dư lượng này giảm xuống còn $2","5$ mg/kg. Theo tiêu chuẩn an toàn thực phẩm, rau chỉ được phép thu hoạch khi dư lượng thuốc không vượt quá $0","2$ mg/kg. Theo mô hình trên, hãy tìm số nguyên dương $n_0$ nhỏ nhất sao cho tại thời điểm $t=n_0$ ngày, dư lượng thuốc không vượt quá ngưỡng đã cho.],),
  (body: [Sau khi ngồi làm toán căng thẳng ròng rã suốt 8 phút, Tuấn quyết định rủ bạn đi làm cơ bida phăng xả stress. Ai cũng biết Tuấn là một người thích biểu diễn trong thi đấu. Ở một tình huống gần như có thể kết thúc trận đấu như hình vẽ, Tuấn lại quyết định thực hiện một cú a băng không bỏ ép phê để bi chủ (ban đầu có tâm ở $K$) đi thẳng chạm vào vị trí $H$ thuộc băng $A B$, rồi bật trở lại và tiếp xúc cùng lúc với hai viên bi đứng yên có tâm $I$ và $J$.

    Biết $A B K E$ là hình chữ nhật, trong đó $A B=E K=60$ cm, $A E=B K=50$ cm. Hai điểm $C,D$ lần lượt là trung điểm của $B K$ và $A E$. Hai viên bi có tâm $I$ và $J$ nằm trên đoạn $C D$, trong đó viên bi tâm $I$ tiếp xúc với cạnh $A E$, còn hai viên bi này đang tiếp xúc nhau. Bán kính của cả ba viên bi đều bằng $3","1$ cm. Giả sử bi chủ lăn với tốc độ 7 cm/s và không thay đổi trong thời gian khảo sát. Hỏi sau bao nhiêu giây kể từ lúc đánh thì bi chủ chạm cùng lúc với hai bi còn lại? (Làm tròn đến hàng phần mười.)
    #fig("bida.png",76mm)],),
  (body: [Tô màu ngẫu nhiên 8 đỉnh của một hình bát giác đều (các đỉnh được đánh số lần lượt từ 1 đến 8 theo chiều kim đồng hồ), sao cho mỗi đỉnh được tô độc lập bằng một trong ba màu: xanh, đỏ hoặc vàng với xác suất chọn mỗi màu là như nhau. Sau đó, quay hình bát giác đều này quanh tâm của nó một góc $90°$ theo chiều kim đồng hồ. Biết rằng xác suất để mọi đỉnh màu xanh (nếu có) sau khi quay đều trùng vào vị trí ban đầu của đỉnh màu đỏ nào đó bằng $m/n$ (với $m/n$ là phân số tối giản và $m,n in NN^*$). Tính giá trị của $2m+n$.], figure: fig("bat-giac.svg",37mm)),
)
#let sections = ([TRẮC NGHIỆM NHIỀU PHƯƠNG ÁN LỰA CHỌN], [TRẮC NGHIỆM ĐÚNG SAI], [TRẮC NGHIỆM TRẢ LỜI NGẮN])
#let questions(code) = {
  for (part, bank) in (multiple, tf, short).enumerate() {
    exam-section(("I","II","III").at(part), sections.at(part))
    for (i,id) in order(code).at(part).enumerate() {
      let item = bank.at(id)
      let body = item.remove("body")
      let key = keys.at(part).at(id)
      let answer = if part == 1 {
        key.clusters().enumerate().map(((k, v)) => [#("abcd".at(k))) #if v == "Đ" [Đúng] else [Sai]]).join(h(4mm))
      } else { key }
      block(width: 100%, breakable: part > 0, above: 3mm)[
        #exam-question(i+1, body, ..item, statements-table: true, figure-align: horizon, question-gap: 0pt)
        #block(above: 2mm, below: 0pt, text(weight: "bold", fill: palette.heading)[Đáp án: #answer])
      ]
      if part > 0 {
        block(sticky: true, above: 4mm, below: 3mm, strong[Hướng dẫn giải])
        block(width: 100%)[#set par(justify: false, leading: 1em, spacing: 3.5mm)
          #worked.at(part).at(id)]
      }
    }
  }
}
