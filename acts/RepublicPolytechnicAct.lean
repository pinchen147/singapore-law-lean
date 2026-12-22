import Law
import Tables.RepublicPolytechnicAct
import Tables.InterpretationAct
import Tables.CompaniesAct
/-! Republic Polytechnic Act 2002. 2020 Revised Edition. 14 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RepublicPolytechnicAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 10(1) | 10(1)
Sch:2(4) | (3) | Sch:2(3)
Sch:6(2) | (1) | Sch:6(1)
Sch:19(4) | (3) | Sch:19(3)
2 | the Schedule | Sch
2 | 9 | 9
2 | 3 | 3
5(3) | (2)(e) | 5(2)(e)
9(4) | (3) | 9(3)
10(1) | the Schedule | Sch
13(2) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
Sch:6(2)(b) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
5(3)(a) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

def counts : Counts := ⟨200, 14, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toCompaniesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toCompaniesAct_checked

end Law.RepublicPolytechnicAct
