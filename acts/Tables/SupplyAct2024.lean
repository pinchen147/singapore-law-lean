import Law
/-! Supply Act 2024. Act 8 of 2024. Every provision, in the order printed. -/
namespace Law.SupplyAct2024

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "7b459e599039584df5ad1b4d819dc819692321542002e003d14a893be03a0994"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 3 3(1) 3(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplyAct2024
