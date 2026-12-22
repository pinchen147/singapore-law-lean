import Law
import Tables.CorporateBodiesContractsAct
/-! Corporate Bodies’ Contracts Act 1960. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CorporateBodiesContractsAct

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
1(5) | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨10, 0, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, 0, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted

end Law.CorporateBodiesContractsAct
