import Law
import Tables.SupplementarySupplyFy2025Act2026
/-! Supplementary Supply (FY 2025) Act 2026. Act 7 of 2026. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SupplementarySupplyFy2025Act2026

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3(2) | 3(2)
Sch | 4(2) | 4(2)
3(2) | (1) | 3(1)
3(2) | the Schedule | Sch
4(2) | (1) | 4(1)
4(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨9, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SupplementarySupplyFy2025Act2026
