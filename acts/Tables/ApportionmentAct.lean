import Law
/-! Apportionment Act 1928. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ApportionmentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "25799e9eda9d5344033a8e48b17742af7b041ede71bd7316c069d60db823b321"

noncomputable def provisions : Table := table% "
1 2 3 4 4(a) 4(b) 5 5(1) 5(2) 6 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ApportionmentAct
