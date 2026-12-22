import Law
/-! Supply Act 2025. Act 11 of 2025. Every provision, in the order printed. -/
namespace Law.SupplyAct2025

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "9f60c30157eb0086088c55a592a5461dc2f445ea17d3a7863c1a060be93dcd93"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 3 3(1) 3(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplyAct2025
