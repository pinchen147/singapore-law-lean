import Law
import Tables.SeditionAct
/-! Sedition Act 1948. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SeditionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
5(1) | 4 | 4
5(2) | 4 | 4
6(1) | 4 | 4
6(2) | 4(1)(c) | 4(1)(c)
6(2) | (d) | 4(1)(d)
8(2) | (1) | 8(1)
10(8) | (7) | 10(7)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨50, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SeditionAct
