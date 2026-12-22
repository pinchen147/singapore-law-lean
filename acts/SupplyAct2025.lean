import Law
import Tables.SupplyAct2025
/-! Supply Act 2025. Act 11 of 2025. 6 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SupplyAct2025

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(2) | 2(2)
Sch | 3(2) | 3(2)
2(2) | (1) | 2(1)
2(2) | the Schedule | Sch
3(2) | (1) | 3(1)
3(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨8, 6, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SupplyAct2025
