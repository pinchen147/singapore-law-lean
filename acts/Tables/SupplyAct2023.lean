import Law
/-! Supply Act 2023. Act 6 of 2023. Every provision, in the order printed. -/
namespace Law.SupplyAct2023

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "3636d734fea8823c31c1e64f4ea8ba34a73f70bb357517fea65658a3dc15ad0a"

noncomputable def provisions : Table := table% "
Sch 1 2 2(1) 2(2) 3 3(1) 3(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SupplyAct2023
