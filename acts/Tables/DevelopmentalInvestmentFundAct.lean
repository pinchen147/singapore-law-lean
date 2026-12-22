import Law
/-! Developmental Investment Fund Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DevelopmentalInvestmentFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "5f47ddf3a0103c60d6e2ce8bf5c5fc67deae5bc6bbb2922a4d4efc79e595b12d"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c)
4(1)(d) 4(1)(e) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 8 8(1) 8(2) 9
9(1) 9(2) 10 10(1) 10(2) 11 12 13 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 15(4) 15(5) 16 16(1) 16(2) 17 17(1)
17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17(3) 17(4) 17(4)(a) 17(4)(b) 18 18(a) 18(b) 19 20 20(a) 20(b) 20(c) Part1
Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DevelopmentalInvestmentFundAct
