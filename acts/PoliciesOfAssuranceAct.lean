import Law
import Tables.PoliciesOfAssuranceAct
/-! Policies of Assurance Act 1867. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PoliciesOfAssuranceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5 | 5
5 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨9, 2, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.PoliciesOfAssuranceAct
