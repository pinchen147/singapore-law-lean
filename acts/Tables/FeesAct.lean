import Law
/-! Fees Act 1920. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FeesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "116cdf8172a2b4899c5feee3959db0459d10bafa3fac2a366b82f7d72e15a72b"

noncomputable def provisions : Table := table% "
1 2 3 4 5 5(1) 5(2) 6 7 8 9"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FeesAct
