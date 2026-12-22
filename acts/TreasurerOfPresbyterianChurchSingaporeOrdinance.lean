import Law
import Tables.TreasurerOfPresbyterianChurchSingaporeOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Treasurer of Presbyterian Church, Singapore Ordinance 1899. 2020 Revised Edition. 5 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TreasurerOfPresbyterianChurchSingaporeOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
6 | First | Sch1
6 | First | Sch1
6 | First | Sch1
7 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
3(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨21, 5, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.TreasurerOfPresbyterianChurchSingaporeOrdinance
