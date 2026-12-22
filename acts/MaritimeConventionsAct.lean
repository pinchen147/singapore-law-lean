import Law
import Tables.MaritimeConventionsAct
/-! Maritime Conventions Act 1911. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MaritimeConventionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨34, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MaritimeConventionsAct
