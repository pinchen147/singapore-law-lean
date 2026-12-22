import Law
import Tables.SkillsfutureSingaporeAgencyAct
import Tables.CompaniesAct
import Tables.InstituteOfTechnicalEducationAct
import Tables.PublicSectorGovernanceAct
import Tables.VariableCapitalCompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.PrivateEducationAct
import Tables.FinancialProcedureAct
import Tables.SkillsDevelopmentLevyAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EmploymentAct
/-! Skillsfuture Singapore Agency Act 2016. 2020 Revised Edition. 114 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SkillsfutureSingaporeAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 12 | 12
2 | 14 | 14
2 | 34 | 34
2(b) | 36(1) | 36(1)
2(b) | 12 | 12
2(b) | 10 | 10
2(b) | 14 | 14
2(b) | 36(2) | 36(2)
4(4) | (2) | 4(2)
5(2) | (1) | 5(1)
5(5)(g) | (b) | 5(5)(b)
5(5)(g) | (f) | 5(5)(f)
5(5)(h) | (a) | 5(5)(a)
5(5)(h) | (g) | 5(5)(g)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(3) | (2) | 7(2)
7(4) | (3) | 7(3)
13(1) | 9 | 9
13(1) | 10 | 10
13(1) | 11 | 11
14(3) | 11(2) | 11(2)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
18(1) | 20 | 20
20(1)(c) | 11(2) | 11(2)
20(1)(d) | 15 | 15
20(1)(e) | 16 | 16
30(2) | (1)(b) | 30(1)(b)
30(2) | (c) | 30(1)(c)
34(3) | (1) | 34(1)
35(1) | 17 | 17
35(2) | 34(1) | 34(1)
36(2) | (1) | 36(1)
36(2)(a) | (1)(a) | 36(1)(a)
36(2)(a) | (b) | 36(1)(b)
36(2)(a) | (c) | 36(1)(c)
36(2)(b) | (1)(d) | 36(1)(d)
36(2)(b) | (e) | 36(1)(e)
36(3) | (1) | 36(1)
36(3) | (2) | 36(2)
36(4) | 34(3)(b) | 34(3)(b)
37(1)(a) | 36 | 36
37(2) | 36(2) | 36(2)
41(1)(c) | 58 | 58
41(2) | (1) | 41(1)
44(1)(g) | (a) | 44(1)(a)
44(1)(g) | (f) | 44(1)(f)
47(3) | (1) | 47(1)
47(3) | (2) | 47(2)
50(2) | (3) | 50(3)
57(2)(c) | (1) | 57(1)
57(3) | (2)(c) | 57(2)(c)
58(1)(b) | 57 | 57
58(1)(c) | 57 | 57
58(2) | (1) | 58(1)
58(3) | (2) | 58(2)
58(3) | (1)(a) | 58(1)(a)
59(2) | (1) | 59(1)
60(2) | (1) | 60(1)
61(3) | (2) | 61(2)
61(5) | (2) | 61(2)
62(3) | (2) | 62(2)
62(5) | (2) | 62(2)
63(5) | (1) | 63(1)
66(2) | (1) | 66(1)
68(1) | 67 | 67
68(7) | 38 | 38
68(8) | 67(6) | 67(6)
69(b)(i) | 66 | 66
70(1)(a) | 66 | 66
70(1)(a) | 67 | 67
70(1)(a) | 69 | 69
70(1)(b) | 66 | 66
70(1)(b) | 67 | 67
70(1)(b) | 69 | 69
70(2) | (1) | 70(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(a) | 4(1) | 4(1)
11(2)(d)(i) | 154(1) | 154(1)
11(2)(d)(ii) | 149(1) | 149(1)
11(2)(d)(ii) | 149A(1) | 149A(1)
11(2)(d)(ii) | 154(2) | 154(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Institute of Technical Education Act 1992. -/
noncomputable def toInstituteOfTechnicalEducationAct : Tree Ref := refs% "
5(5)(a) | 3 | 3"

theorem toInstituteOfTechnicalEducationAct_checked : Checked provisions InstituteOfTechnicalEducationAct.provisions toInstituteOfTechnicalEducationAct .nil :=
  checked InstituteOfTechnicalEducationAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5
12(3)(b) | 4 | Part4
30(1)(a) | 4 | Part4
30(1)(b) | 4 | Part4
34(4) | 4 | Part4
40 | 20 | 20
40 | 21 | 21
56 | 5 | Part5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
11(2)(d)(iii) | 58(1) | 58(1)
11(2)(d)(iv) | 56(1) | 56(1)
11(2)(d)(iv) | 57(1) | 57(1)
11(2)(d)(iv) | 58(2) | 58(2)
11(3) | 2(1) | 2(1)"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
11(2)(e) | 10 | 10"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17(1) | 33 | 33
48 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Private Education Act 2009. -/
noncomputable def toPrivateEducationAct : Tree Ref := refs% "
40(b)(i) | 21 | 21
40(b)(i) | 37 | 37
40(b)(ii) | 40 | 40"

theorem toPrivateEducationAct_checked : Checked provisions PrivateEducationAct.provisions toPrivateEducationAct .nil :=
  checked PrivateEducationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
40(b)(ii) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Skills Development Levy Act 1979. -/
noncomputable def toSkillsDevelopmentLevyAct : Tree Ref := refs% "
56 | 20 | 20
56 | 21 | 21
56 | First | Sch1"

theorem toSkillsDevelopmentLevyAct_checked : Checked provisions SkillsDevelopmentLevyAct.provisions toSkillsDevelopmentLevyAct .nil :=
  checked SkillsDevelopmentLevyAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
61(4)(a) | 5 | Chap5
61(4)(a) | 5A | Chap5A
62(4)(a) | 5 | Chap5
62(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
61(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
67(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
65(h) | 3 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨486, 113, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toInstituteOfTechnicalEducationAct.size + toPublicSectorGovernanceAct.size + toVariableCapitalCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toPrivateEducationAct.size + toFinancialProcedureAct.size + toSkillsDevelopmentLevyAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toEmploymentAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toInstituteOfTechnicalEducationAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPrivateEducationAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toSkillsDevelopmentLevyAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEmploymentAct_checked

end Law.SkillsfutureSingaporeAgencyAct
