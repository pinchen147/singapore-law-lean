import Law
import Tables.SingaporePolytechnicAct
import Tables.InterpretationAct
/-! Singapore Polytechnic Act 1954. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporePolytechnicAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4 | 4
2 | 13 | 13
2 | 7 | 7
7(3) | (2) | 7(2)
7(6) | (4) | 7(4)
15(1) | 23(1) | 23(1)
16(1) | 23(1) | 23(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
11(2) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

def counts : Counts := ⟨89, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked

end Law.SingaporePolytechnicAct
