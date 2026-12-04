#let fig(name, w) = align(center, image("figures/" + name, width: w))
#let keys = (
  ("A","B","B","D","C","A","B","D","C","A","D","B"),
  ("ĐSĐĐ","ĐSSĐ","SSSĐ","ĐSĐS"),
  ("24,2","4,03","140","14","11,9","8873"),
)
#let worked = (
  (),
  (
    [Gọi $A$ là biến cố chọn UAV và $B$ là biến cố bị đánh chặn. Các nhánh của sơ đồ được ghi theo xác suất tương ứng.
     #fig("cay-xac-suat.svg",74mm)
     *a)* $P(overline(B) ∣ overline(A))=1-0","6=0","4$. *b)* $P(overline(A) inter overline(B))=0","4 dot 0","4=0","16$.
     *c)* $P(B)=0","6 dot 0","85+0","4 dot 0","6=0","75$.
     *d)* Theo công thức Bayes, $P(overline(A) ∣ overline(B))=frac(0","16,1-0","75)=0","64$.],
    [*a)* Đường thẳng qua $A(0;4)$ và $B(4;0)$ có phương trình $y=4-x$.

     *b)* Viết $f(x)=a x^3+b x^2+c x+4$. Từ $f(4)=0$, $f(3)=-2$, $f'(3)=0$ ta có hệ phương trình
     $ cases(64a+16b+4c=-4, 27a+9b+3c=-6, 27a+6b+c=0) quad <=> quad cases(a=1/3, b=-4/3, c=-1). $
     Suy ra $f(x)=1/3 x^3-4/3 x^2-x+4$.
     
     *c)* Hiệu $(4-x)-f(x)=frac(x^2(4-x),3)$ không âm trên $[0;4]$, nên diện tích là $integral_0^4 frac(x^2(4-x),3) dif x=64/9$.

     *d)* Tiếp tuyến tại cực tiểu là $y=-2$, cắt $d$ tại $K(6;-2)$. Diện tích là $integral_3^4 (f(x)+2) dif x+integral_4^6 (6-x) dif x=95/36$.
     #fig("do-thi-tiep-tuyen.svg",81mm)],
    [*a)* Với $M(x;y)$ ta có $x y=12$, $x>0$, $y>0$. Đường $y=12/x$ có tiệm cận ngang $O x$ và tiệm cận đứng $O y$.

     *b)* Khi $x=2$ thì $M(2;6)$, do đó $I M=sqrt(9^2+9","5^2)=sqrt(171","25) approx 13","09$ hải lý.

     *c)* $O M^2=x^2+y^2>=2x y=24$, đạt dấu bằng tại $x=y=sqrt(12)$. Giá trị nhỏ nhất $sqrt(24)$ bé hơn 5.

     *d)* Đặt $g(x)=(x+7)^2+(12/x+3","5)^2=I M^2$. Ta có $g'(3)=0$ và $g''(x)=2+168/x^3+864/x^4>0$ với $x>0$. Do đó $g$ đạt cực tiểu toàn cục tại $x=3$. Khi ấy $M(3;4)$ và $I M=12","5$ hải lý.],
    [*a)* $M A=sqrt(6^2+6^2+(-3)^2)=9$ m.

     *b)* Đường thẳng $M A$ cắt $(O x y)$ tại $K(5;5;0)$. Vì $I K=sqrt(2)<2$, tia nhìn đi qua phần trong tấm chắn.

     *c)* Phép chiếu từ $M$ qua tấm chắn xuống mặt phẳng $z=-1$ có tỉ số $3/2$. Hình chiếu là hình tròn bán kính $3/2 dot 2=3$ m, diện tích $9pi$ m².
     #fig("bong-chieu.png",135mm)
     *d)* Đặt mắt ở $M'(1;1;h)$ với $h>0$. Giao điểm $K'$ của $A M'$ với $z=0$ có tọa độ $(7-6t;7-6t;0)$, trong đó $t=1/(h+1)$. Điều kiện nhìn thấy là $I K'^2=(3-6t)^2+(1-6t)^2>=4$, tương đương $t<=1/6$ hoặc $t>=1/2$. Suy ra $h>=5$ hoặc $0<h<=1$. Từ độ cao ban đầu 2 m, có thể nâng ít nhất 3 m hoặc hạ ít nhất 1 m. Khoảng dịch chuyển nhỏ nhất là 1 m.
     #fig("diem-quan-sat.png",117mm)],
  ),
  (
    [Gọi $x$ là số lần giảm giá 10 nghìn đồng. Lợi nhuận tháng (nghìn đồng) là
     $ L(x)=(450-10x-250)(160+20x)-15000=24200-200(x-6)^2. $
     Giá trị lớn nhất đạt tại $x=6$, bằng $24","2$ triệu đồng.],
    [Ở độ cao $z$ dm, thiết diện là hình vuông cạnh $1+z$. Thể tích chậu tính từ đáy đến độ cao $x$ là $V(x)=integral_0^x (1+z)^2 dif z=x+x^2+x^3/3$.
     
     Mực nước sau khi thả bi là $h=3/4 dot 0","6=0","45$ dm. Phần chìm là chỏm cầu có thể tích $V_c=frac(pi h^2(3 dot 0","3-h),3)=0","030375pi$ dm³. Độ cao ban đầu $h_0$ thỏa $V(h_0)=V(0","45)-V_c$. Giải được $h_0 approx 0","403$ dm, tức $4","03$ cm.],
    [Tính liên tục cho $10a+b=2$. Sau 10 giây đầu, $v(t)=2+a(t-10)$. Từ $65=2 dot 25+a/2 dot 15^2$ suy ra $a=2/15$. Sau 40 giây, quãng đường bằng $2 dot 40+1/15 dot 30^2=140$ m.],
    [Từ $C(0)=7","5$ và $C(4)=2","5$ suy ra $e^(-4k)=1/3$, nên $C(t)=7","5 dot 3^(-t/4)$. Điều kiện $C(t)<=0","2$ tương đương $t>=frac(4 ln(37","5),ln(3)) approx 13","20$. Ngày nguyên đầu tiên là ngày 14.
     #fig("du-luong.png",83mm)],
    [Chọn $E(0;0)$, $K(60;0)$, $A(0;50)$ và $B(60;50)$ theo đơn vị cm. Hai tâm bi đứng yên là $I(3","1;25)$ và $J(9","3;25)$. Tâm bi chủ khi tiếp xúc đồng thời với hai bi là $M$, với $M I=M J=6","2$. Từ tam giác đều $I J M$ suy ra $M(6","2;25+3","1sqrt(3))$ ở phía băng $A B$.

     Khi bi chạm băng, tâm của nó ở trên đường $y=46","9$. Phản chiếu $M$ qua đường này thành $M'(6","2;68","8-3","1sqrt(3))$. Quãng đường tâm bi đi bằng $K M'=sqrt((60-6","2)^2+(68","8-3","1sqrt(3))^2) approx 83","17$ cm. Thời gian bằng $frac(K M',7) approx 11","9$ giây.],
    [Phép quay đưa mỗi đỉnh sang đỉnh cách nó hai vị trí, tạo hai chu trình độc lập gồm bốn đỉnh. Trong mỗi chu trình, ngay sau một đỉnh xanh phải là một đỉnh đỏ.
     #fig("chu-trinh.svg",155mm)
     Nếu có 0 đỉnh xanh, có $2^4=16$ cách tô. Nếu có 1 đỉnh xanh, có $4 dot 2^2=16$ cách. Nếu có 2 đỉnh xanh, chúng phải đối diện nhau, hai đỉnh còn lại đều đỏ, nên có 2 cách. Vậy mỗi chu trình có 34 cách hợp lệ. Xác suất là $34^2/3^8=1156/6561$, đã tối giản. Suy ra $2m+n=2 dot 1156+6561=8873$.],
  ),
)
