#import "/templates/exam-lesson.typ": semester-answer-tables

#let answer-tables(keys) = semester-answer-tables(keys, scoring: (
  I: [_Mỗi câu trả lời đúng thí sinh được 0,25 điểm._],
  II: [_Mỗi ý đúng được 0,25 điểm._],
  III: [_Mỗi câu đúng được 0,5 điểm._],
))
