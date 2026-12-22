import Law
/-! Supplementary Supply (FY 2023) Act 2024. Act 9 of 2024. Every provision, in the order printed. -/
namespace Law.SupplementarySupplyFy2023Act2024

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "bf0e0bcfa4e8cfe120e16914babd1c4fb9c39ce2cd9183bded6f360e17eaafdf"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplementarySupplyFy2023Act2024
