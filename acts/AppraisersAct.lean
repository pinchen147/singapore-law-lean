import Law
import Tables.AppraisersAct
/-! Appraisers Act 1906. 2020 Revised Edition. 4 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AppraisersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4 | 4
Sch | 10 | 10
4 | the Schedule | Sch
6(6) | (4) | 6(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨26, 4, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.AppraisersAct
