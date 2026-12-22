import Law
/-! Supplementary Supply (FY 2025) Act 2026. Act 7 of 2026. Every provision, in the order printed. -/
namespace Law.SupplementarySupplyFy2025Act2026

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "3f870eef51354bf0b235a4a382ec3a025bfe60f25bb736789cf50026d78a256a"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplementarySupplyFy2025Act2026
