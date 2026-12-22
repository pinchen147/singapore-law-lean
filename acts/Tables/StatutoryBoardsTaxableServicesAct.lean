import Law
/-! Statutory Boards (Taxable Services) Act 1968. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatutoryBoardsTaxableServicesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "136a5b6746ff5a6711bf40a367438dfd9c22ee79b5cc607f4ecdea0a9c9d8457"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(4) 3(5) 4 4(1) 4(2) 5 6 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatutoryBoardsTaxableServicesAct
