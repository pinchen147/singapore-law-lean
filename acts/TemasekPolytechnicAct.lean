import Law
import Tables.TemasekPolytechnicAct
import Tables.InterpretationAct
/-! Temasek Polytechnic Act 1990. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TemasekPolytechnicAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 9(1) | 9(1)
Sch:2(4) | (3) | Sch:2(3)
Sch:6(2) | (1) | Sch:6(1)
2 | the Schedule | Sch
9(1) | the Schedule | Sch
9(3) | (2) | 9(2)
14(2) | (1) | 14(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
Sch:6(2)(b) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨202, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked

end Law.TemasekPolytechnicAct
