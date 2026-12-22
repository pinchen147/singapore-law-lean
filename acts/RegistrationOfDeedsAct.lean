import Law
import Tables.RegistrationOfDeedsAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.InterpretationAct
/-! Registration of Deeds Act 1988. 2020 Revised Edition. 27 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RegistrationOfDeedsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(4)(b) | 13(1)(c) | 13(1)(c)
7(1) | 13(1) | 13(1)
7(1) | 13(1) | 13(1)
7(1) | (c) | 13(1)(c)
7(1) | 5(2) | 5(2)
7(3) | (2) | 7(2)
7(4) | 13(1) | 13(1)
7(4) | (c) | 13(1)(c)
7(5) | (1) | 7(1)
8(6) | (4) | 8(4)
8(6) | (5) | 8(5)
8(8)(a)(i) | (1)(a) | 8(1)(a)
8(8)(a)(ii) | (1)(b) | 8(1)(b)
10 | 9 | 9
11(1) | 10 | 10
13(2) | (1)(c) | 13(1)(c)
13(4) | (3) | 13(3)
13(5) | (3) | 13(3)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
24(2) | (1) | 24(1)
29(1)(j) | 13(1)(c) | 13(1)(c)
31(3) | 25 | 25"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
10 | 48 | 48
30(2) | 72 | 72"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
31(5) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
13(1)(c) | 21 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨215, 26, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConveyancingAndLawOfPropertyAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toInterpretationAct_checked

end Law.RegistrationOfDeedsAct
