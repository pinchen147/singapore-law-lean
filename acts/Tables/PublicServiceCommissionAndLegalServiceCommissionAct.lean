import Law
/-! Public Service Commission and Legal Service Commission Act 1956. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PublicServiceCommissionAndLegalServiceCommissionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "a258de1fde60c9a66b93493deaf14fa9d68bf48b2129b0b694e479c145a9b1eb"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 5 6 6(1) 6(2) 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PublicServiceCommissionAndLegalServiceCommissionAct
