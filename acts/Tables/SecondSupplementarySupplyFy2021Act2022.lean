import Law
/-! Second Supplementary Supply (FY 2021) Act 2022. Act 13 of 2022. Every provision, in the order printed. -/
namespace Law.SecondSupplementarySupplyFy2021Act2022

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "64213962f0eda9e8a13dcd8795796aa75b7b8a8e404e0b938ea440ada4d19e75"

noncomputable def provisions : Table := table% "
Sch 1 2 2(a) 2(b) 3 3(1) 3(2) 4 4(1) 4(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SecondSupplementarySupplyFy2021Act2022
