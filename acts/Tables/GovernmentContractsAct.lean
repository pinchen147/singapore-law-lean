import Law
/-! Government Contracts Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GovernmentContractsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (6 files). -/
def source : String := "eb1677ea7979cddbcc44d9179f513723093447ca7d866c7740ce495284ae17fc"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 3 4 5 6 6(1) 6(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GovernmentContractsAct
