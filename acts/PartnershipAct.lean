import Law
import Tables.PartnershipAct
/-! Partnership Act 1890. 2020 Revised Edition. 4 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PartnershipAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3 | 2 | 2
12 | 10 | 10
12 | 11 | 11
32(2) | (1)(c) | 32(1)(c)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨116, 4, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.PartnershipAct
