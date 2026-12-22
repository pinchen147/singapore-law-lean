import Law
import Tables.ChristianBrothersSchoolsVisitorOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Christian Brothers’ Schools Visitor Ordinance 1915. 2020 Revised Edition. 2 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ChristianBrothersSchoolsVisitorOrdinance

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
2(4) | 48 | 48
3(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨12, 2, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, toConveyancingAndLawOfPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.ChristianBrothersSchoolsVisitorOrdinance
