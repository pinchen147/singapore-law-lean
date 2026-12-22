import Law
import Tables.FranciscanMissionariesOfTheDivineMotherhoodOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Franciscan Missionaries of the Divine Motherhood Ordinance 1954. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FranciscanMissionariesOfTheDivineMotherhoodOrdinance

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
3(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨10, 1, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.FranciscanMissionariesOfTheDivineMotherhoodOrdinance
