import Law
import Tables.BrothersOfStGabrielOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Brothers of St. Gabriel Ordinance 1950. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BrothersOfStGabrielOrdinance

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
4(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨13, 1, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.BrothersOfStGabrielOrdinance
