import Law
import Tables.IntestateSuccessionAct
/-! Intestate Succession Act 1967. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IntestateSuccessionAct

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
7 | Rule 1 | subsidiary
7 | Rule 2 | subsidiary
7 | Rule 3 | subsidiary
7 | Rule 4 | subsidiary
7 | Rule 5 | subsidiary
7 | rule 4 | subsidiary
7 | Rule 6 | subsidiary
7 | Rule 7 | subsidiary
7 | Rule 8 | subsidiary
7 | Rule 9 | subsidiary
7 | rules 1 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨16, 0, 0, 11, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, 0, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted

end Law.IntestateSuccessionAct
