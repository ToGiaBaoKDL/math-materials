#import "/templates/variation-table.typ": variation

#let up-down = ((0.5, $+$), (1.5, $-$))
#let down-up = ((0.5, $-$), (1.5, $+$))
#let tables = (
  "minh-hoa-2": variation(
    ($-infinity$, $1$, $1000/3$, $500$, $1000$, $+infinity$),
    ([], [], [], [], [], []), (0, 0, 1, 0, 0, 0),
    ((1.5, $+$), (2.5, $-$)), (2, 4), domain: (1, 3), width: 154mm,
  ),
  "minh-hoa-3": variation(($0$, $5$, $+infinity$), ($20000$, $22500$, $-infinity$),
    (0.45, 1, 0), up-down, (1,), function: $Q(x)$, derivative: $Q'(x)$),
  "minh-hoa-4": variation(($-20$, $-6$, $+infinity$), ($6000$, $f(-6)$, $-infinity$),
    (0.45, 1, 0), up-down, (1,)),
  "tu-luyen-7": variation(($0$, $16$, $+infinity$), ([], $6400$, []),
    (1, 0, 1), down-up, (1,), function: $P(x)$, derivative: $P'(x)$),
  "tu-luyen-8": variation(($1$, $52$, $300$), ([], $38416$, []),
    (0, 1, 0), up-down, (1,), function: $h(x)$, derivative: $h'(x)$),
  "tu-luyen-9a": variation(($0$, $"196,98"$, $200$), ([], $"79,834" dot 10^6$, []),
    (0, 1, 0), up-down, (1,), domain: (0, 2)),
  "tu-luyen-9b": variation(($200$, $"253,11"$, $400$), ([], $"83,894" dot 10^6$, []),
    (0, 1, 0), up-down, (1,), domain: (0, 2)),
  "tu-luyen-10": variation(($0$, $10 thin 000$, $30 thin 000$),
    ($+infinity$, $f(10 thin 000)$, $f(30 thin 000)$), (1, 0, 0.8), down-up, (1,)),
  "tu-luyen-13a": variation(($0$, $(560-t)/4$, $2000$), ([], [Max], []), (0, 1, 0), up-down, (1,)),
  "tu-luyen-13b": variation(($0$, $280$, $300$), ([], [Max], []), (0, 1, 0), (), (),
    variable: $t$, function: $g(t)$, derivative: none),
  "tu-luyen-18": variation(($0$, $14$, $44/3$, $15$, $16$),
    ($0$, $6300$, $f(44/3)$, $"6307,5"$, []), (0, 0.52, 1, 0.57, 0.16),
    ((1, $+$), (3, $-$)), (2,), width: 152mm),
)
