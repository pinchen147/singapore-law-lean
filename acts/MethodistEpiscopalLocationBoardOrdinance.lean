import Law
import Tables.MethodistEpiscopalLocationBoardOrdinance
import Tables.ConveyancingAndLawOfPropertyAct
/-! Methodist Episcopal Location Board Ordinance 1908. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MethodistEpiscopalLocationBoardOrdinance

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(1) | the Schedule | Sch
5(1) | the Schedule | Sch
5(1) | the Schedule | Sch
5(2) | the Schedule | Sch
5(2) | 2 | 2
6 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
3(1) | 48 | 48"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:9(i) | III | otherDocument
Sch:9(i) | II | otherDocument
Sch:9(ii) | IV | otherDocument
Sch:9(ii) | III | otherDocument
Sch:17 | XVII | otherDocument
Sch:18 | XVII | otherDocument
Sch:19 | XVII | otherDocument
Sch:20 | III | otherDocument
Sch:21 | XVII | otherDocument"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨62, 7, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked

end Law.MethodistEpiscopalLocationBoardOrdinance
