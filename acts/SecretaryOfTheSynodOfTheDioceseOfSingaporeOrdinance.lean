import Law
import Tables.SecretaryOfTheSynodOfTheDioceseOfSingaporeOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Secretary of the Synod of the Diocese of Singapore Ordinance 1959. 2020 Revised Edition. 5 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SecretaryOfTheSynodOfTheDioceseOfSingaporeOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 5 | 5
5(1) | the Schedule | Sch
5(2) | the Schedule | Sch
5(2) | 2 | 2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
3(2) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨18, 5, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.SecretaryOfTheSynodOfTheDioceseOfSingaporeOrdinance
