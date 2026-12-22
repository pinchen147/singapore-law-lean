import Law
/-! Minors’ Contracts Act 1987. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MinorsContractsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "0b8216c0c7d574754b9e0a9c53b55dbe6e7e215f21a00ed75789d482147f81c8"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 4 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MinorsContractsAct
