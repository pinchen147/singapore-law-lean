import Law
import Tables.SingaporeExaminationsAndAssessmentBoardAct
import Tables.CompaniesAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
/-! Singapore Examinations and Assessment Board Act 2003. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeExaminationsAndAssessmentBoardAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 44 | 44
2 | 3 | 3
2 | the Schedule | Sch
11(2) | (1) | 11(1)
12(2) | (1)(d) | 12(1)(d)
21(a) | 32 | 32
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
34(1) | 33 | 33
34(4) | 33 | 33
35 | 33 | 33
36 | 33 | 33
41(2) | (1) | 41(1)
42(2) | (1) | 42(1)
44 | the Schedule | Sch
45(2) | (1) | 45(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
12(2) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
13 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
27 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
32(6) | regulation 90(1) | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨170, 22, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked

end Law.SingaporeExaminationsAndAssessmentBoardAct
