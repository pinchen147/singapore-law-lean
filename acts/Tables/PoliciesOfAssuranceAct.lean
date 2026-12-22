import Law
/-! Policies of Assurance Act 1867. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PoliciesOfAssuranceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (9 files). -/
def source : String := "ebd2e502ac18e3eca00852becdb44e04ddaf50aae07a028a52ab3a184ba48593"

noncomputable def provisions : Table := table% "
Sch 1 2 3 4 5 6 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PoliciesOfAssuranceAct
