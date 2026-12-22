import Law
import Tables.ForeshoresAct
/-! Foreshores Act 1920. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ForeshoresAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4 | 4
4(1)(c) | (2) | 4(2)
7(1) | (2) | 7(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨36, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ForeshoresAct
