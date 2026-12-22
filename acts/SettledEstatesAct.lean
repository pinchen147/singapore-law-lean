import Law
import Tables.SettledEstatesAct
/-! Settled Estates Act 1934. 2020 Revised Edition. 5 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SettledEstatesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
20 | 5 | 5
25(1) | 24 | 24
28 | 27 | 27
29(1) | 27 | 27
31 | 5 | 5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨88, 5, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SettledEstatesAct
