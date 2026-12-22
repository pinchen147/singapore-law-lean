import Law
import Tables.StraitsSettlementsAndJohoreTerritorialWatersAgreementAct
/-! Straits Settlements and Johore Territorial Waters (Agreement) Act 1928. 2020 Revised Edition. 4 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StraitsSettlementsAndJohoreTerritorialWatersAgreementAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch:ArtII | I | Sch:ArtI
Sch:ArtIII | I | Sch:ArtI
Sch:ArtIII | II | Sch:ArtII"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch | II | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨7, 3, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.StraitsSettlementsAndJohoreTerritorialWatersAgreementAct
