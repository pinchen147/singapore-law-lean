import Law
/-! Bills of Lading Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BillsOfLadingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "d149ab8bba45d8483fb4b6684f9de6b75cf1bf7bd8a707ff5df9b8a1327123e0"

noncomputable def provisions : Table := table% "
1 1(1) 1(1)(a) 1(1)(b) 1(1)(c) 1(2) 1(2)(a) 1(2)(b) 1(3) 1(3)(a) 1(3)(b) 1(4) 1(4)(a) 1(4)(b) 2 2(1) 2(1)(a)
2(1)(b) 2(1)(c) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(3)(a) 2(3)(b) 2(4) 2(4)(a) 2(4)(b) 2(5) 2(5)(a) 2(5)(b) 3 3(1)
3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 4 4(a) 4(b) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(3) 5(4)
5(4)(a) 5(4)(b) 5(5) 6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BillsOfLadingAct
