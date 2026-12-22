import Law
/-! Supplementary Supply (FY 2022) Act 2023. Act 7 of 2023. Every provision, in the order printed. -/
namespace Law.SupplementarySupplyFy2022Act2023

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "e2b932320a76a77d4f2535b522609bb0afa0990261f200a4f43926ed467e10a7"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplementarySupplyFy2022Act2023
