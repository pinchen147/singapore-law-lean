import Law
import Tables.DestitutePersonsAct
/-! Destitute Persons Act 1989. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DestitutePersonsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
6(2) | (3) | 6(3)
16(b) | 3 | 3
16(b) | 5 | 5
18 | 16 | 16
18 | 17 | 17
19 | 16 | 16
19 | 17 | 17"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨59, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.DestitutePersonsAct
