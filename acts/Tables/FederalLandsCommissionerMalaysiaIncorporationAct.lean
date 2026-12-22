import Law
/-! Federal Lands Commissioner, Malaysia (Incorporation) Act 1959. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.FederalLandsCommissionerMalaysiaIncorporationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "5b5d9b4741a5856429b20d7c3ec29f4ac3f4694517d10d2a2e75323dce41877c"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 5 5(1) 5(2) 6 7 7(1) 7(2) 8 9 10 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.FederalLandsCommissionerMalaysiaIncorporationAct
