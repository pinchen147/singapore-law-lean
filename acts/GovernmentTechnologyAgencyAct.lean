import Law
import Tables.GovernmentTechnologyAgencyAct
import Tables.CompaniesAct
import Tables.TownCouncilsAct
import Tables.TelecommunicationsAct
import Tables.PublicSectorGovernanceAct
import Tables.VariableCapitalCompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EmploymentAct
/-! Government Technology Agency Act 2016. 2020 Revised Edition. 102 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GovernmentTechnologyAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 13(1)(a) | 13(1)(a)
2 | 36 | 36
2 | 36 | 36
2 | 38(1) | 38(1)
2 | 13(1)(b) | 13(1)(b)
2(a) | 10 | Part10
2(b) | 11 | 11
2(b) | 15(2) | 15(2)
5(2)(a) | (b) | 5(2)(b)
5(2)(a) | (g) | 5(2)(g)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(2) | (1) | 7(1)
7(3) | (1)(d) | 7(1)(d)
8(4) | (3) | 8(3)
13(2) | (1) | 13(1)
14(1) | 10 | 10
14(1) | 12 | 12
14(2) | 11 | 11
14(2) | (1) | 14(1)
15(3) | 12(2) | 12(2)
16(2) | (1) | 16(1)
21(1)(c) | 12(2) | 12(2)
21(1)(d) | 16 | 16
21(1)(e) | 17 | 17
32(2) | (1)(b) | 32(1)(b)
32(2) | (c) | 32(1)(c)
35(4) | (3)(b) | 35(3)(b)
36(3) | (1) | 36(1)
37(1) | 36 | 36
37(2) | 18 | 18
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(5) | (1)(d) | 38(1)(d)
39(a) | 38 | 38
43(2) | (1) | 43(1)
46(1)(c) | 47 | 47
46(1)(f) | (a) | 46(1)(a)
46(1)(f) | (e) | 46(1)(e)
48(2) | (1) | 48(1)
53(2) | (3) | 53(3)
53(3) | (2) | 53(2)
61(1)(a) | 60 | 60
61(2) | (1) | 61(1)
61(3) | (1) | 61(1)
63(1) | 61 | 61
63(1) | 62 | 62
63(2) | (1) | 63(1)
64 | 66(3) | 66(3)
64 | 66 | 66
66(1) | 65 | 65
66(1) | 67 | 67
66(1)(a) | 67 | 67
66(1)(b) | 67 | 67
66(2) | (1) | 66(1)
67 | 66 | 66
69(3) | (2) | 69(2)
69(5) | (2) | 69(2)
70(3) | (2) | 70(2)
70(5) | (2) | 70(2)
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
76(4)(a) | (1) | 76(1)
76(4)(b) | (1) | 76(1)
76(5) | (1) | 76(1)
77(1) | 76(1) | 76(1)
78(a) | 75(1) | 75(1)
79 | 74 | 74
80(2)(a) | 10 | Part10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2 | 4(1) | 4(1)
7(4) | 5 | 5
12(2)(d)(i) | 154(1) | 154(1)
12(2)(d)(ii) | 149(1) | 149(1)
12(2)(d)(ii) | 149A(1) | 149A(1)
12(2)(d)(ii) | 154(2) | 154(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(b) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
2(b) | 2 | 2"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5
13(4)(b) | 4 | Part4
32(1)(a) | 4 | Part4
32(1)(b) | 4 | Part4
32(1)(b) | 4 | Part4
36(4) | 4 | Part4"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Variable Capital Companies Act 2018. -/
noncomputable def toVariableCapitalCompaniesAct : Tree Ref := refs% "
12(2)(d)(iii) | 58(1) | 58(1)
12(2)(d)(iv) | 56(1) | 56(1)
12(2)(d)(iv) | 57(1) | 57(1)
12(2)(d)(iv) | 58(2) | 58(2)
12(3) | 2(1) | 2(1)"

theorem toVariableCapitalCompaniesAct_checked : Checked provisions VariableCapitalCompaniesAct.provisions toVariableCapitalCompaniesAct .nil :=
  checked VariableCapitalCompaniesAct.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
12(2)(e) | 10 | 10"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
51 | 33A | 33A
80(2)(b) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
69(4)(a) | 5 | Chap5
69(4)(a) | 5A | Chap5A
70(4)(a) | 5 | Chap5
70(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
69(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
76(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
74(g) | 3 | notHeld
79 | 3 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨463, 100, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toTownCouncilsAct.size + toTelecommunicationsAct.size + toPublicSectorGovernanceAct.size + toVariableCapitalCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toEmploymentAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEmploymentAct_checked

end Law.GovernmentTechnologyAgencyAct
