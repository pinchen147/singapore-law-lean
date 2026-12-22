import Law
import Tables.JudgesRemunerationAct
/-! Judges’ Remuneration Act 1994. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.JudgesRemunerationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(4) | (1) | 2(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
3 | 2(2)(b) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨31, 1, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.JudgesRemunerationAct
