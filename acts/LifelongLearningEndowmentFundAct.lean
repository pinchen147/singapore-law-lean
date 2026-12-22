import Law
import Tables.LifelongLearningEndowmentFundAct
/-! Lifelong Learning Endowment Fund Act 2001. 2020 Revised Edition. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LifelongLearningEndowmentFundAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 6(3) | 6(3)
2 | 6 | 6
2 | 3 | 3
6(3) | The Schedule | Sch
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨87, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.LifelongLearningEndowmentFundAct
