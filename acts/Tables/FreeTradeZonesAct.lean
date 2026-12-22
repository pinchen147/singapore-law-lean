import Law
/-! Free Trade Zones Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FreeTradeZonesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "9b5ba877ccd53dd1d984ab136c58b48a7b04f950b09c3ec52c497e34621d882b"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(4) 6 6(1) 6(2) 6(3) 6(4) 7 7(1) 7(1)(a) 7(1)(a)(i)
7(1)(a)(ii) 7(1)(a)(iii) 7(1)(b) 7(2) 7(3) 8 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 10 10(1) 10(2) 11 11(1) 11(2)
11(3) 11(4) 12 12(1) 12(2) 12(3) 12(4) 13 13(1) 13(2) 13(3) 14 14(1) 14(2) 14(3) 15 16 17 18 19 19(a) 19(b) 20
21 22 23 23(1) 23(2) 24 24(1) 24(2) Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FreeTradeZonesAct
