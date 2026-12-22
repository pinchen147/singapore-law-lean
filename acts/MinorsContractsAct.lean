import Law
import Tables.MinorsContractsAct
/-! Minors’ Contracts Act 1987. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MinorsContractsAct

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4 | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨11, 0, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, 0, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted

end Law.MinorsContractsAct
