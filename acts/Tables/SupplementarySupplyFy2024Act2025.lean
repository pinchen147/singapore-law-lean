import Law
/-! Supplementary Supply (FY 2024) Act 2025. Act 12 of 2025. Every provision, in the order printed. -/
namespace Law.SupplementarySupplyFy2024Act2025

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "b5e34ae73cd2f7e444c74506b72a21c07bc5ffad9187cecd3f0905a89a0ec611"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplementarySupplyFy2024Act2025
