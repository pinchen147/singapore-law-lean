import Law
/-! Corporate Bodies’ Contracts Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CorporateBodiesContractsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (3 files). -/
def source : String := "b5100f536dd9d835e028ea1e28bf31d8753cd12dc4da7617f764091bee0655d3"

noncomputable def provisions : Table := table% "
1 1(1) 1(1)(a) 1(1)(b) 1(2) 1(3) 1(4) 1(5) 2 3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CorporateBodiesContractsAct
