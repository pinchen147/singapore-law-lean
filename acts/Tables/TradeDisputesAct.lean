import Law
/-! Trade Disputes Act 1941. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TradeDisputesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "940cdd7fca9b65445e6978a34a9d873b7d10655e7525602feb8afc6ca959914d"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 4 5 5(1) 5(2) 6 7 8 8(1) 8(2) 9 9(a)
9(b) 9(c) 9(d) 9(e) 10 10(a) 10(b) 10(c) 10(d) 10(e) 11 12 13 14 15 15(1) 15(2) 15(3) 15(4) 15(5)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TradeDisputesAct
