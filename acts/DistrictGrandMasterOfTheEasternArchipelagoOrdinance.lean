import Law
import Tables.DistrictGrandMasterOfTheEasternArchipelagoOrdinance
import Tables.TrusteesAct
import Tables.ConveyancingAndLawOfPropertyAct
/-! District Grand Master of the Eastern Archipelago Ordinance 1939. 2020 Revised Edition. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DistrictGrandMasterOfTheEasternArchipelagoOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5 | 4 | 4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
3(2) | 15 | 15"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
6(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨16, 3, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toTrusteesAct.size + toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toTrusteesAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.DistrictGrandMasterOfTheEasternArchipelagoOrdinance
