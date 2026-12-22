import Law
import Tables.SkillsDevelopmentLevyAct
import Tables.SkillsfutureSingaporeAgencyAct
import Tables.CompaniesAct
import Tables.VariableCapitalCompaniesAct
import Tables.InterpretationAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Skills Development Levy Act 1979. 2020 Revised Edition. 51 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SkillsDevelopmentLevyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 20 | 20
Sch1:4(2) | (1) | Sch1:4(1)
Sch1:8(2) | (1) | Sch1:8(1)
Sch2 | 25 | 25
2(b) | 5 | 5
3(1)(a) | (2) | 3(2)
3(2) | (1)(a) | 3(1)(a)
5(2)(c) | 6 | 6
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
13(1) | 12 | 12
13(2) | (1) | 13(1)
15(2)(c) | (1) | 15(1)
15(3) | (2)(c) | 15(2)(c)
20 | First | Sch1
21(2) | 19 | 19
21(4) | (1) | 21(1)
25 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Skillsfuture Singapore Agency Act 2016. -/
noncomputable def toSkillsfutureSingaporeAgencyAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toSkillsfutureSingaporeAgencyAct_checked : Checked provisions SkillsfutureSingaporeAgencyAct.provisions toSkillsfutureSingaporeAgencyAct .nil :=
  checked SkillsfutureSingaporeAgencyAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(a) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
24(4)(c) | 29(3) | 29(3)"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
10 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
24(1) | 352 | 352
24(2) | 203 | 203
24(3)(b) | 203 | 203
24(4)(b) | 203 | 203"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
24(3)(a) | 328 | earlierVersion
24(3)(a) | 130 | earlierVersion
24(3)(b) | 130 | earlierVersion
24(4)(a) | 328 | earlierVersion
24(4)(a) | 33(2) | earlierVersion
24(4)(a) | First | earlierVersion
24(4)(b) | 33(2) | earlierVersion
24(4)(b) | First | earlierVersion
24(5) | 17(b) | amendingAct
24(5) | (i) | amendingAct
24(5) | 18 | amendingAct
24(5) | 21 | amendingAct
24(5) | 29 | amendingAct
24(5) | 30 | amendingAct
24(5) | 43 | amendingAct
24(5) | 48 | amendingAct
24(5) | 50 | amendingAct
24(5) | 53 | amendingAct
24(5) | 56 | amendingAct
24(5) | 58 | amendingAct
24(5) | 59 | amendingAct
24(5) | 62 | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨147, 29, 0, 22, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSkillsfutureSingaporeAgencyAct.size + toCompaniesAct.size + toVariableCapitalCompaniesAct.size + toInterpretationAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSkillsfutureSingaporeAgencyAct_checked
#print axioms toCompaniesAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toInterpretationAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.SkillsDevelopmentLevyAct
