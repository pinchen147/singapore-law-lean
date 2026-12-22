import Law
/-! Supply Act 2026. Act 6 of 2026. Every provision, in the order printed. -/
namespace Law.SupplyAct2026

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "69d29fdbd2c057aa7555e18ed500e18caa0e3f94834a7d6119aadfe44b551a31"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 3 3(1) 3(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplyAct2026
