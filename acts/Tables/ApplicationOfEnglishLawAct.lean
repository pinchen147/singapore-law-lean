import Law
/-! Application of English Law Act 1993. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ApplicationOfEnglishLawAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "38cbb00b5656a4aa5a857d7dd98fb08da241c088e69c61598b8da776662c1df6"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Part1 Sch1:Part2 Sch1:Part3 Sch1:1 Sch1:2 Sch1:3 Sch1:3(1) Sch1:3(1)(a) Sch1:3(1)(b) Sch1:3(2)
Sch1:3(3) Sch1:3(4) Sch1:4 Sch1:4(1) Sch1:4(2) Sch1:4(2)(a) Sch1:4(2)(b) Sch1:4(2)(c) Sch1:4(3) Sch1:4(3)(a)
Sch1:4(3)(b) Sch1:4(4) Sch1:5 Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:1(c) Sch2:2 Sch2:2(a) Sch2:2(b) Sch2:2(c)
Sch2:3 Sch2:3(a) Sch2:3(b) Sch2:4 Sch2:5 1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b)
4(4)(c) 4(4)(d) 4(4)(e) 4(4)(f) 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 7 8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 9(8)
9(9) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ApplicationOfEnglishLawAct
