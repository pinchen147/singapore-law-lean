import Law
import Tables.CommunicableDiseasesAgencyAct2025
import Tables.TownCouncilsAct
import Tables.NationalResearchFundAct
import Tables.PublicSectorGovernanceAct
import Tables.CompaniesAct
import Tables.VariableCapitalCompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.HealthPromotionBoardAct
import Tables.EmploymentAct
import Tables.AccountingStandardsAct
import Tables.AttorneyGeneralAdditionalFunctionsAct
import Tables.CentralProvidentFundAct
import Tables.InfectiousDiseasesAct
import Tables.OfficialSecretsAct
import Tables.StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct
import Tables.StatutoryCorporationsContributionsToConsolidatedFundAct
/-! Communicable Diseases Agency Act 2025. Act 4 of 2025. 107 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommunicableDiseasesAgencyAct2025

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 49 | 49
Sch | 51(6) | 51(6)
Sch | (7) | 51(7)
2 | 3 | 3
2 | 13 | 13
2 | 15 | 15
2 | 33 | 33
2 | 29 | 29
2 | 31 | 31
2 | 13 | 13
2(b) | 11 | 11
2(b) | 15 | 15
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
7(3) | (2) | 7(2)
7(4) | (3) | 7(3)
9(3) | (2) | 9(2)
14(1) | 10 | 10
14(1) | 11 | 11
14(1) | 12 | 12
14(2) | 21(1) | 21(1)
15(3) | 12(2) | 12(2)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
19(1) | 21 | 21
21(1)(c) | 12(2) | 12(2)
21(1)(d) | 16 | 16
21(1)(e) | 17 | 17
26(2) | (1)(b) | 26(1)(b)
26(2) | (c) | 26(1)(c)
29(3) | (1) | 29(1)
30(1) | 18 | 18
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(5) | (1)(d) | 31(1)(d)
32(a) | 31 | 31
35(2) | (1) | 35(1)
38(f) | (a) | 38(a)
38(f) | (e) | 38(e)
43(2) | (3) | 43(3)
45(3) | (2) | 45(2)
45(5) | (2) | 45(2)
46(3) | (2) | 46(2)
46(5) | (2) | 46(2)
49(b) | 1 | Sch:Part1
49(b) | the Schedule | Sch
49(b) | 1 | Sch:Part1
49(b) | the Schedule | Sch
49(b) | 2 | Sch:Part2
49(b) | the Schedule | Sch
49(b) | 2 | Sch:Part2
49(b) | the Schedule | Sch
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
51(4)(a) | (1) | 51(1)
51(4)(b) | (1) | 51(1)
51(6) | the Schedule | Sch
51(7) | the Schedule | Sch
52(1) | 51(1) | 51(1)
53(a) | 50(1) | 50(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(b) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To National Research Fund Act 2006. -/
noncomputable def toNationalResearchFundAct : Tree Ref := refs% "
5(2)(c) | 3(1) | 3(1)"

theorem toNationalResearchFundAct_checked : Checked provisions NationalResearchFundAct.provisions toNationalResearchFundAct .nil :=
  checked NationalResearchFundAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1) | 5 | 5
13(3)(b) | 4 | Part4
21(1)(f) | 1 | Part4Div1
21(1)(f) | 4 | Part4
24(3) | 4 | Part4
26(1)(a) | 4 | Part4
26(1)(b) | 4 | Part4
27(4) | 26 | 26
29(4) | 4 | Part4
54(6) | First | Sch1
54(6) | 1 | Part1"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
12(2)(d)(i) | 154(1) | 154(1)
12(2)(d)(ii) | 149(1) | 149(1)
12(2)(d)(ii) | 149A(1) | 149A(1)
12(2)(d)(ii) | 154(2) | 154(2)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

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
18(1) | 33 | 33
41 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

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
45(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Health Promotion Board Act 2001. -/
noncomputable def toHealthPromotionBoardAct : Tree Ref := refs% "
49(h) | 3 | 3"

theorem toHealthPromotionBoardAct_checked : Checked provisions HealthPromotionBoardAct.provisions toHealthPromotionBoardAct .nil :=
  checked HealthPromotionBoardAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
51(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
54(1) | the Schedule | Sch"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Attorney-General (Additional Functions) Act 2014. -/
noncomputable def toAttorneyGeneralAdditionalFunctionsAct : Tree Ref := refs% "
54(2) | the Schedule | Sch"

theorem toAttorneyGeneralAdditionalFunctionsAct_checked : Checked provisions AttorneyGeneralAdditionalFunctionsAct.provisions toAttorneyGeneralAdditionalFunctionsAct .nil :=
  checked AttorneyGeneralAdditionalFunctionsAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
54(3) | First | Sch1"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
54(4) | 48(2)(b)(i) | 48(2)(b)(i)
54(4) | 49 | 49
54(4) | 50(4) | 50(4)
54(4) | 63(1) | 63(1)"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To Official Secrets Act 1935. -/
noncomputable def toOfficialSecretsAct : Tree Ref := refs% "
54(5) | the Schedule | Sch"

theorem toOfficialSecretsAct_checked : Checked provisions OfficialSecretsAct.provisions toOfficialSecretsAct .nil :=
  checked OfficialSecretsAct.sorted (by decide +kernel)

/-- To Statutory Bodies and Government Companies (Protection of Secrecy) Act 1983. -/
noncomputable def toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct : Tree Ref := refs% "
54(7) | the Schedule | Sch
54(7) | 1 | Part1"

theorem toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct_checked : Checked provisions StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.provisions toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct .nil :=
  checked StatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.sorted (by decide +kernel)

/-- To Statutory Corporations (Contributions to Consolidated Fund) Act 1989. -/
noncomputable def toStatutoryCorporationsContributionsToConsolidatedFundAct : Tree Ref := refs% "
54(8) | the Schedule | Sch"

theorem toStatutoryCorporationsContributionsToConsolidatedFundAct_checked : Checked provisions StatutoryCorporationsContributionsToConsolidatedFundAct.provisions toStatutoryCorporationsContributionsToConsolidatedFundAct .nil :=
  checked StatutoryCorporationsContributionsToConsolidatedFundAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
54(3) | 6 | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨431, 106, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toTownCouncilsAct.size + toNationalResearchFundAct.size + toPublicSectorGovernanceAct.size + toCompaniesAct.size + toVariableCapitalCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toHealthPromotionBoardAct.size + toEmploymentAct.size + toAccountingStandardsAct.size + toAttorneyGeneralAdditionalFunctionsAct.size + toCentralProvidentFundAct.size + toInfectiousDiseasesAct.size + toOfficialSecretsAct.size + toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct.size + toStatutoryCorporationsContributionsToConsolidatedFundAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toTownCouncilsAct_checked
#print axioms toNationalResearchFundAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toVariableCapitalCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toHealthPromotionBoardAct_checked
#print axioms toEmploymentAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toAttorneyGeneralAdditionalFunctionsAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toOfficialSecretsAct_checked
#print axioms toStatutoryBodiesAndGovernmentCompaniesProtectionOfSecrecyAct_checked
#print axioms toStatutoryCorporationsContributionsToConsolidatedFundAct_checked

end Law.CommunicableDiseasesAgencyAct2025
