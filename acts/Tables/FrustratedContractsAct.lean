import Law
/-! Frustrated Contracts Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FrustratedContractsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "f96fb09699649ae31964edf9e8abeeef90c0bb4d94e909319e39919ff9a1f848"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(4) 2(4)(a) 2(4)(b) 2(5) 2(6) 2(7) 3 3(1) 3(2) 3(3) 3(4) 3(5) 3(5)(a) 3(5)(b) 3(5)(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FrustratedContractsAct
