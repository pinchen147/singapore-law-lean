import Law
import Tables.SocietyOfSaintMaurIncorporationOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Society of Saint Maur Incorporation Ordinance 1923. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SocietyOfSaintMaurIncorporationOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
6 | First | Sch1
7 | Second | Sch2
7 | Third | Sch3
7 | Second | Sch2
7 | Third | Sch3
7 | Second | Sch2
7 | Third | Sch3
7 | 5(4) | 5(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
5(2) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2 | XI | otherPart"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨25, 9, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.SocietyOfSaintMaurIncorporationOrdinance
