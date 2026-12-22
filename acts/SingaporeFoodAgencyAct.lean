import Law
import Tables.SingaporeFoodAgencyAct
import Tables.SaleOfFoodAct
import Tables.PublicSectorGovernanceAct
import Tables.CompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.HealthSciencesAuthorityAct
import Tables.NationalEnvironmentAgencyAct
import Tables.EmploymentAct
import Tables.EnvironmentalPublicHealthAct
import Tables.AnimalsAndBirdsAct
/-! Singapore Food Agency Act 2019. 2020 Revised Edition. 135 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeFoodAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2(b) | (a) | 2(a)
2(b) | 12 | 12
2(b) | 14 | 14
2(b) | 31 | 31
2(b) | 27 | 27
2(b) | 29(1) | 29(1)
2(b) | 12 | 12
2(f) | 10 | 10
2(f) | 14 | 14
2(h) | 29(2) | 29(2)
2(h) | 8 | Part8
4(4) | (2) | 4(2)
5(2) | (1) | 5(1)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
7(3) | (2) | 7(2)
7(4) | (3) | 7(3)
13(1) | 9 | 9
13(1) | 10 | 10
13(1) | 11 | 11
13(2) | 20(1) | 20(1)
14(3) | 11(2) | 11(2)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
18(1) | 20 | 20
20(1)(c) | 11(2) | 11(2)
20(1)(d) | 15 | 15
20(1)(e) | 16 | 16
24(2) | (1)(b) | 24(1)(b)
24(2) | (c) | 24(1)(c)
27(3) | (1) | 27(1)
28(1) | 17 | 17
28(2) | 29(1) | 29(1)
29(2) | (1) | 29(1)
29(2)(a) | (1)(a) | 29(1)(a)
29(2)(a) | (b) | 29(1)(b)
29(2)(a) | (c) | 29(1)(c)
29(2)(b) | (1)(d) | 29(1)(d)
29(2)(b) | (e) | 29(1)(e)
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(1)(a) | 29 | 29
30(2) | 29(2) | 29(2)
34(2) | (1) | 34(1)
37(f) | (a) | 37(a)
37(f) | (e) | 37(e)
42(2) | (3) | 42(3)
43(4) | (1) | 43(1)
43(4) | (2) | 43(2)
43(4) | (3) | 43(3)
43(5) | (4) | 43(4)
43(6) | (1) | 43(1)
43(6) | (2) | 43(2)
43(6) | (3) | 43(3)
45(3) | (2) | 45(2)
45(5) | (2) | 45(2)
46(3) | (2) | 46(2)
46(5) | (2) | 46(2)
47(5) | (1) | 47(1)
50(2) | (1) | 50(1)
50(3)(a) | (1) | 50(1)
50(3)(b) | (1) | 50(1)
51(4) | (1) | 51(1)
51(4) | (2) | 51(2)
51(4) | (3) | 51(3)
51(8) | 50(1) | 50(1)
52(1) | 51 | 51
52(9) | 51(8) | 51(8)
53(a)(i) | 50 | 50
53(b)(i) | 50 | 50
53(c)(i) | 50 | 50
54(1)(a) | 50 | 50
54(1)(a) | 53 | 53
54(1)(b) | 50 | 50
54(1)(b) | 53 | 53
54(2) | (1) | 54(1)
70 | 64(1)(n) | 64(1)(n)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
70 | 64(1)(n) | 64(1)(n) | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2(b) | 2A | 2A
2(b) | 2B | 2B
69(7)(a) | 2A | Part2A
70 | 30(3) | 30(3)
70 | (4) | 30(4)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toSaleOfFoodActMissing : Tree Ref := refs% "
70 | 30(3) | 30(3) | old law on purpose
70 | (4) | 30(4) | old law on purpose"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct toSaleOfFoodActMissing :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5
12(3)(b) | 4 | Part4
20(1)(f) | 1 | Part4Div1
20(1)(f) | 4 | Part4
22(3) | 4 | Part4
24(1)(a) | 4 | Part4
24(1)(b) | 4 | Part4
25(4) | 26 | 26
27(4) | 4 | Part4
33 | 20 | 20
33 | 21 | 21"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
11(2)(d)(i) | 154(1) | 154(1)
11(2)(d)(ii) | 149(1) | 149(1)
11(2)(d)(ii) | 149A(1) | 149A(1)
11(2)(d)(ii) | 154(2) | 154(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
11(2)(e) | 10 | 10"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17(1) | 33 | 33
40 | 33A | 33A
71(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
33(b)(ii) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
45(4)(a) | 5 | Chap5
45(4)(a) | 5A | Chap5A
46(4)(a) | 5 | Chap5
46(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
45(6) | 4(1) | 4(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
49(h) | 3 | 3"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
49(h) | 3 | 3"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
51(7) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
68(1)(a) | 4 | Part4
68(1)(a) | 9 | Part9
68(1)(b) | 4 | Part4
68(1)(b) | 9 | Part9
68(3)(a) | 4 | Part4
68(3)(a) | 9 | Part9
68(3)(b) | 4 | Part4
68(3)(b) | 9 | Part9
68(4) | 4 | Part4
68(4) | 9 | Part9
68(5) | 4 | Part4
68(5) | 9 | Part9
68(6)(a) | 84 | 84
68(6)(a) | 4 | Part4
68(6)(a) | 9 | Part9
68(6)(b) | 84 | 84"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Animals and Birds Act 1965. -/
noncomputable def toAnimalsAndBirdsAct : Tree Ref := refs% "
69(1)(a) | 3(1) | 3(1)"

theorem toAnimalsAndBirdsAct_checked : Checked provisions AnimalsAndBirdsAct.provisions toAnimalsAndBirdsAct .nil :=
  checked AnimalsAndBirdsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
49 | 3 | notHeld
68(7) | 4 | earlierVersion
68(7) | 9 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
68(2) | (1) | quotedText
68(4) | (3) | quotedText
69(2) | (1) | quotedText
69(4) | (3) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨530, 128, 3, 3, 4⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfFoodAct.size + toPublicSectorGovernanceAct.size + toCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toFinancialProcedureAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toHealthSciencesAuthorityAct.size + toNationalEnvironmentAgencyAct.size + toEmploymentAct.size + toEnvironmentalPublicHealthAct.size + toAnimalsAndBirdsAct.size, ownMissing.size + toSaleOfFoodActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toEmploymentAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toAnimalsAndBirdsAct_checked

end Law.SingaporeFoodAgencyAct
