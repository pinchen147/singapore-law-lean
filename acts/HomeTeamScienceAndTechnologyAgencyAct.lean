import Law
import Tables.HomeTeamScienceAndTechnologyAgencyAct
import Tables.PublicOrderAndSafetySpecialPowersAct
import Tables.PublicSectorGovernanceAct
import Tables.CompaniesAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InterpretationAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EmploymentAct
/-! Home Team Science and Technology Agency Act 2019. 2020 Revised Edition. 71 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HomeTeamScienceAndTechnologyAgencyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3 | 3
2 | 12 | 12
2 | 14 | 14
2 | 29 | 29
2 | 27 | 27
2 | 12 | 12
2(d) | 10 | 10
2(d) | 14 | 14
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
31(2) | (1) | 31(1)
34(f) | (a) | 34(a)
34(f) | (e) | 34(e)
39(2) | (3) | 39(3)
40(3) | (2) | 40(2)
40(5) | (2) | 40(2)
41(3) | (2) | 41(2)
41(5) | (2) | 41(2)
42(5) | (1) | 42(1)
45(2) | (1) | 45(1)
47(1) | 46 | 46
47(7) | 46(6) | 46(6)
48(a) | 45 | 45
49(1)(a) | 45 | 45
49(1)(a) | 48 | 48
49(1)(b) | 45 | 45
49(1)(b) | 48 | 48
49(2) | (1) | 49(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Order and Safety (Special Powers) Act 2018. -/
noncomputable def toPublicOrderAndSafetySpecialPowersAct : Tree Ref := refs% "
2(c) | 3 | 3"

theorem toPublicOrderAndSafetySpecialPowersAct_checked : Checked provisions PublicOrderAndSafetySpecialPowersAct.provisions toPublicOrderAndSafetySpecialPowersAct .nil :=
  checked PublicOrderAndSafetySpecialPowersAct.sorted (by decide +kernel)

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
27(4) | 4 | Part4"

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
37 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
40(4)(a) | 5 | Chap5
40(4)(a) | 5A | Chap5A
41(4)(a) | 5 | Chap5
41(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
40(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
46(5) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(5) | 8(1) | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨385, 70, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicOrderAndSafetySpecialPowersAct.size + toPublicSectorGovernanceAct.size + toCompaniesAct.size + toMentalHealthCareAndTreatmentAct.size + toInterpretationAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toEmploymentAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicOrderAndSafetySpecialPowersAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInterpretationAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEmploymentAct_checked

end Law.HomeTeamScienceAndTechnologyAgencyAct
