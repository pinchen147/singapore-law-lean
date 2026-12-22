import Law
import Tables.NgeeAnnPolytechnicAct
import Tables.InterpretationAct
import Tables.NgeeAnnKongsiIncorporationOrdinance
/-! Ngee Ann Polytechnic Act 1967. 2020 Revised Edition. 18 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NgeeAnnPolytechnicAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
2 | 3 | 3
2 | 13(1) | 13(1)
2 | 5 | 5
6 | 4 | 4
9(2) | (1) | 9(1)
13(5) | (3) | 13(3)
15(2) | (1) | 15(1)
19(3)(b)(iv) | 10(2)(b) | 10(2)(b)
19(3)(b)(iv) | (c) | 10(2)(c)
19(4) | (3) | 19(3)
19(5) | 17(1) | 17(1)
22(1) | 24(1) | 24(1)
23(1) | 24(1) | 24(1)
24(2) | (1) | 24(1)
24(2)(g) | 17(1) | 17(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
11(e) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Ngee Ann Kongsi (Incorporation) Ordinance 1933. -/
noncomputable def toNgeeAnnKongsiIncorporationOrdinance : Tree Ref := refs% "
20(2) | 20 | 20"

theorem toNgeeAnnKongsiIncorporationOrdinance_checked : Checked provisions NgeeAnnKongsiIncorporationOrdinance.provisions toNgeeAnnKongsiIncorporationOrdinance .nil :=
  checked NgeeAnnKongsiIncorporationOrdinance.sorted (by decide +kernel)

def counts : Counts := ⟨125, 18, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toNgeeAnnKongsiIncorporationOrdinance.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toNgeeAnnKongsiIncorporationOrdinance_checked

end Law.NgeeAnnPolytechnicAct
