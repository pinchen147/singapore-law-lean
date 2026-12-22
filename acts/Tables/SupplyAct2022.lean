import Law
/-! Supply Act 2022. Act 12 of 2022. Every provision, in the order printed. -/
namespace Law.SupplyAct2022

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "bc170b5a52b7a0bb31903f802a0aed380ae41ce79436678b6a0895dd910a68c4"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 4(3) 5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplyAct2022
