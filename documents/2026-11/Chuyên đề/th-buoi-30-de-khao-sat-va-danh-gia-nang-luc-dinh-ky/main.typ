#import "/templates/lesson.typ": lesson, lesson-heading
#import "/templates/components.typ": end-mark
#import "content/questions.typ": questions
#let variant=sys.inputs.at("variant",default:"de")
#show:lesson.with([BUỔI 30: ĐỀ KHẢO SÁT VÀ ĐÁNH GIÁ NĂNG LỰC ĐỊNH KỲ],variant:variant,
 heading-content:lesson-heading([KHÓA TINH HOA TOÀN DIỆN 9+ 2027],
 ("BUỔI 30: ĐỀ KHẢO SÁT","VÀ ĐÁNH GIÁ NĂNG LỰC ĐỊNH KỲ"),title-size:27pt,title-tracking:0.2pt,
 subtitle:none))
#set text(size:14pt)
#set par(leading:1em,spacing:3mm,justify:false)
#show math.equation.where(block:true): set block(above:2mm,below:2mm)
#questions(variant)
#end-mark([],note-gap:0pt,above:6mm)
