import Law
import Tables.MedicalTherapyEducationAndResearchAct
import Tables.InterpretationAct
import Tables.CoronersAct
/-! Medical (Therapy, Education and Research) Act 1972. 2020 Revised Edition. 25 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MedicalTherapyEducationAndResearchAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(1) | 4(1)
Sch | 14(1) | 14(1)
2 | 2A | 2A
3 | 7 | 7
4(1) | the Schedule | Sch
4(1) | 7 | 7
4(2) | (1) | 4(1)
8 | 3 | 3
10(2) | 7(a) | 7(a)
10(2) | (b) | 7(b)
11(3) | (2) | 11(2)
14(1) | the Schedule | Sch
14(2) | (1) | 14(1)
16(1) | (2) | 16(2)
16(1) | 3 | 3
16(1) | 4 | 4
16(1) | 12 | 12
16(1) | 3 | Part3
17 | 3 | 3
17 | 4 | 4
17 | 13 | 13
17 | 14 | 14
17 | 15 | 15"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16(2)(a) | 2A | 2A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Coroners Act 2010. -/
noncomputable def toCoronersAct : Tree Ref := refs% "
16(2)(b) | 22(3)(c) | 22(3)(c)"

theorem toCoronersAct_checked : Checked provisions CoronersAct.provisions toCoronersAct .nil :=
  checked CoronersAct.sorted (by decide +kernel)

def counts : Counts := ⟨46, 25, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toCoronersAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toCoronersAct_checked

end Law.MedicalTherapyEducationAndResearchAct
