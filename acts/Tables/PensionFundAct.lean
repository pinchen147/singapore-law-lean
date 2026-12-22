import Law
/-! Pension Fund Act 1995. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PensionFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "d86af1ac6e1eb933e012987fc9952c1620bdf5a0813b9b585eae16210b25475e"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 6 6(1) 6(1)(a)
6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(2) 7 8 8(1) 8(2) 8(2)(a) 8(2)(b) 9 9(1) 9(2) 9(3) 10 10(1) 10(2) 11 12 12(1)
12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4) 14 15 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PensionFundAct
