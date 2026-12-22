import Law
/-! National Symbols Act 2022. Act 29 of 2022. Every provision, in the order printed. -/
namespace Law.NationalSymbolsAct2022

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (21 files). -/
def source : String := "a364e2598ca0069fed80febb064a558aaa3ae1dd8998c9b148b8ec8ecfd8cecc"

noncomputable def provisions : Table := table% "
Sch1 Sch1:Part1 Sch1:Part2 Sch1:Part3 Sch1:Part4 Sch1:Part5 Sch1:Part6 Sch1:Part7 Sch1:1 Sch1:2 Sch2
Sch2:Part1 Sch2:Part2 Sch2:Part3 Sch2:1 Sch2:2 1 2 3 3(1) 3(2) 4 4(1) 4(2) 5 5(1) 5(2) 6 6(1) 6(2) 6(3) 7 7(1)
7(2) 7(3) 8 9 9(1) 9(2) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 12 12(1) 12(2) 12(3) 13 14 14(1) 14(2) 14(2)(a)
14(2)(b) 14(2)(c) 14(2)(d) 15 16 17 18 19 19(a) 19(b) 19(c) 19(d) Part7 Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalSymbolsAct2022
