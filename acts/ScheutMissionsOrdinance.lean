import Law
import Tables.ScheutMissionsOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Scheut Missions Ordinance 1938. 2020 Revised Edition. 15 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ScheutMissionsOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1:4 | XX | SubXX
Sch1:5 | XXI | SubXXI
Sch1:6 | XXI | SubXXI
4 | 7 | 7"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
5(1) | 48 | 48
6(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:5 | XXI | otherDocument
Sch1:5 | XXI | otherDocument
Sch1:5 | XXI | otherDocument
Sch1:6 | XXI | otherDocument
Sch1:6 | XXI | otherDocument
Sch1:7 | XXI | otherDocument
Sch1:7 | XXI | otherDocument
Sch1:7 | XXI | otherDocument
Sch2:8 | XXV | otherDocument"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨25, 6, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.ScheutMissionsOrdinance
