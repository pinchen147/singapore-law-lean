import Law
import Tables.GamblingRegulatoryAuthorityOfSingaporeAct2022
import Tables.SingaporeTotalisatorBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.CompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
import Tables.CasinoControlAct
import Tables.PenalCode
import Tables.GamblingDutiesAct2022
import Tables.IncomeTaxAct
import Tables.AccountingStandardsAct
import Tables.AttorneyGeneralAdditionalFunctionsAct
import Tables.CentralProvidentFundAct
import Tables.OfficialSecretsAct
import Tables.OrganisedCrimeAct
import Tables.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct
import Tables.StatutoryCorporationsContributionsToConsolidatedFundAct
/-! Gambling Regulatory Authority of Singapore Act 2022. Act 14 of 2022. 181 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GamblingRegulatoryAuthorityOfSingaporeAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 2 | Part2
2 | 3 | 3
2 | 12 | 12
2 | 14 | 14
2 | 31 | 31
2 | 27 | 27
2 | 29(1) | 29(1)
2 | 12 | 12
2(c) | 10 | 10
2(c) | 14 | 14
2(c) | 29(2) | 29(2)
3 | 48(2) | 48(2)
4(4) | (2) | 4(2)
5(2) | (1) | 5(1)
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
44(3) | (2) | 44(2)
44(5) | (2) | 44(2)
45(3) | (2) | 45(2)
45(5) | (2) | 45(2)
45(6)(b) | 44 | 44
45(6)(b) | 44 | 44
46(5)(b) | 47 | 47
48(1)(a) | 3 | 3
49(1) | 3 | 3
52(2) | 3 | 3
53 | 48 | 48
54(1) | 50(8) | 50(8)
54(1) | 50(8) | 50(8)
54(2) | 50 | 50"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Totalisator Board Act 1987. -/
noncomputable def toSingaporeTotalisatorBoardAct : Tree Ref := refs% "
2(c) | 3 | 3
50(2) | 2 | 2
50(3) | 4 | 4
50(3)(a) | (a) | 4(1)(a)
50(3)(a) | (1) | 4(1)
50(3)(b) | (c) | 4(1)(c)
50(3)(b) | (1) | 4(1)
50(3)(c) | (f) | 4(1)(f)
50(3)(c) | (1) | 4(1)
50(3)(d) | (3) | 4(3)
50(4) | 4 | 4
50(4) | 5 | 5
50(5) | 5 | 5
50(5)(a) | (a) | 5(1)(a)
50(5)(a) | (1) | 5(1)
50(5)(a) | 4 | 4
50(5)(b) | (c) | 5(1)(c)
50(5)(b) | (1) | 5(1)
50(5)(c) | (2) | 5(2)
50(6) | 9(2) | 9(2)
50(6) | (a) | 9(2)(a)
50(7) | 15 | 15
50(7)(a) | (1) | 15(1)
50(7)(b) | (3) | 15(3)
50(8) | 18 | 18
50(8) | 19 | 19
50(8) | 20 | 20
50(8) | 21 | 21
50(8) | 22 | 22
50(9) | 24 | 24
54(1) | 22 | 22"

theorem toSingaporeTotalisatorBoardAct_checked : Checked provisions SingaporeTotalisatorBoardAct.provisions toSingaporeTotalisatorBoardAct .nil :=
  checked SingaporeTotalisatorBoardAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5
12(3)(b) | 4 | Part4
20(1)(f) | 1 | Part4Div1
20(1)(f) | 4 | Part4
22(3) | 4 | Part4
24(1)(a) | 4 | Part4
24(1)(b) | 4 | Part4
27(4) | 4 | Part4
33(3) | 20 | 20
33(3) | 21 | 21
51(6) | 1 | Sch1:Part1
51(6) | First | Sch1"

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
11(2)(e)(ii) | 10 | 10"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
17(1) | 33 | 33
40 | 33A | 33A
54(4) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
33(2)(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
34(3) | 192 | 192
48(1) | 2 | 2
48(1)(a) | (1) | 2(1)
48(1)(a) | 6 | 6
48(1)(b) | (1) | 2(1)
48(1)(c) | 13(3) | 13(3)
48(1)(c) | (1) | 2(1)
48(1)(c) | 7 | 7
48(1)(d) | (1) | 2(1)
48(1)(e) | (1) | 2(1)
48(1)(f) | (3) | 2(3)
48(2) | 2 | Part2
48(2)(b) | 5 | 5
48(2)(b) | 13 | 13
48(2)(c) | 6 | Part2Div6
48(3) | 190(1) | 190(1)
48(3) | (e) | 190(1)(e)
48(4) | 192 | 192
48(4)(b) | (f) | 192(f)
48(4)(c) | (g) | 192(g)
48(4)(e) | (h) | 192(h)
48(4)(f) | (i) | 192(i)
48(4)(g) | (j) | 192(j)
48(5) | 193 | 193
48(6) | 196 | 196
48(6) | (4) | 196(4)
48(7) | 197 | 197
48(7) | 54 | 54
48(7) | 93 | 93
48(7) | 110B(6) | 110B(6)
48(7) | 185C | 185C
48(7) | 128(2) | 128(2)
48(7) | 152 | 152
48(7) | 196 | 196
48(8)(a) | (a) | 200(2)(a)
48(8)(a) | (b) | 200(2)(b)
48(8)(a) | 200(2) | 200(2)
48(8)(b) | First | Sch1
53(b) | 12 | 12
53(c) | 13 | 13
53(d) | 13 | 13"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
44(4)(a) | 5 | Chap5
44(4)(a) | 5A | Chap5A
45(4)(a) | 5 | Chap5
45(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Gambling Duties Act 2022. -/
noncomputable def toGamblingDutiesAct2022 : Tree Ref := refs% "
49(1) | 42 | 42
49(2) | 43 | 43"

theorem toGamblingDutiesAct2022_checked : Checked provisions GamblingDutiesAct2022.provisions toGamblingDutiesAct2022 .nil :=
  checked GamblingDutiesAct2022.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
49(1) | 6 | 6
49(1) | 6(12) | 6(12)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
51(1) | The Schedule | Sch"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Attorney-General (Additional Functions) Act 2014. -/
noncomputable def toAttorneyGeneralAdditionalFunctionsAct : Tree Ref := refs% "
51(2) | The Schedule | Sch"

theorem toAttorneyGeneralAdditionalFunctionsAct_checked : Checked provisions AttorneyGeneralAdditionalFunctionsAct.provisions toAttorneyGeneralAdditionalFunctionsAct .nil :=
  checked AttorneyGeneralAdditionalFunctionsAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
51(3) | 6 | Sch1:6
51(3) | First | Sch1"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Official Secrets Act 1935. -/
noncomputable def toOfficialSecretsAct : Tree Ref := refs% "
51(4) | The Schedule | Sch"

theorem toOfficialSecretsAct_checked : Checked provisions OfficialSecretsAct.provisions toOfficialSecretsAct .nil :=
  checked OfficialSecretsAct.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
51(5) | the Schedule | Sch"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Statutory Bodies and Government Companies (Protection of Secrecy) Act 1983. -/
noncomputable def toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct : Tree Ref := refs% "
51(7) | The Schedule | Sch"

theorem toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct_checked : Checked provisions StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.provisions toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct .nil :=
  checked StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.sorted (by decide +kernel)

/-- To Statutory Corporations (Contributions to Consolidated Fund) Act 1989. -/
noncomputable def toStatutoryCorporationsContributionsToConsolidatedFundAct : Tree Ref := refs% "
51(8) | The Schedule | Sch"

theorem toStatutoryCorporationsContributionsToConsolidatedFundAct_checked : Checked provisions StatutoryCorporationsContributionsToConsolidatedFundAct.provisions toStatutoryCorporationsContributionsToConsolidatedFundAct .nil :=
  checked StatutoryCorporationsContributionsToConsolidatedFundAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
50(9) | regulations 24 | subsidiary
54(1) | 22 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
48(2)(a) | 1 | severalDivisions
48(2)(b) | 2 | severalDivisions
48(2)(b) | 3 | severalDivisions
48(2)(b) | (2) | quotedText
48(2)(c) | 4 | severalDivisions
48(2)(c) | 5 | severalDivisions
48(7) | (1)(a) | quotedText
48(7) | (b) | quotedText
49(1) | (2) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨446, 170, 0, 2, 9⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeTotalisatorBoardAct.size + toPublicSectorGovernanceAct.size + toCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toFinancialProcedureAct.size + toCasinoControlAct.size + toPenalCode.size + toGamblingDutiesAct2022.size + toIncomeTaxAct.size + toAccountingStandardsAct.size + toAttorneyGeneralAdditionalFunctionsAct.size + toCentralProvidentFundAct.size + toOfficialSecretsAct.size + toOrganisedCrimeAct.size + toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.size + toStatutoryCorporationsContributionsToConsolidatedFundAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeTotalisatorBoardAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toCasinoControlAct_checked
#print axioms toPenalCode_checked
#print axioms toGamblingDutiesAct2022_checked
#print axioms toIncomeTaxAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toAttorneyGeneralAdditionalFunctionsAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toOfficialSecretsAct_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct_checked
#print axioms toStatutoryCorporationsContributionsToConsolidatedFundAct_checked

end Law.GamblingRegulatoryAuthorityOfSingaporeAct2022
