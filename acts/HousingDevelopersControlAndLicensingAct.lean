import Law
import Tables.HousingDevelopersControlAndLicensingAct
import Tables.CompaniesAct
import Tables.BuildingControlAct
import Tables.InsuranceAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.FinancialProcedureAct
import Tables.StatisticsAct
import Tables.PartnershipAct
import Tables.SocietiesAct
import Tables.CoOperativeSocietiesAct
/-! Housing Developers (Control and Licensing) Act 1965. 2020 Revised Edition. 97 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HousingDevelopersControlAndLicensingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3(5) | 3(5)
2(1) | 3(1) | 3(1)
2(1) | 3(3)(a) | 3(3)(a)
2(1)(c) | 3(3)(b) | 3(3)(b)
2(1)(c) | 4(5) | 4(5)
2(1)(c) | 3 | 3
3(6) | (5) | 3(5)
4(2) | (4) | 4(4)
4(3) | (2) | 4(2)
4(4) | (2) | 4(2)
4(5) | (2) | 4(2)
4(5) | 5 | 5
4(8) | (1) | 4(1)
4(10) | (5) | 4(5)
4(10) | (6) | 4(6)
5(1) | 4(5) | 4(5)
5(1)(c) | 4(2) | 4(2)
5(2) | (1)(a) | 5(1)(a)
5(2) | (b) | 5(1)(b)
6(2) | (1) | 6(1)
7(1)(e) | 25(1) | 25(1)
7(1)(e) | (2) | 25(2)
7(1)(h) | 11(2) | 11(2)
7(1)(i) | 4(2) | 4(2)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
9(1) | (10) | 9(10)
9(5) | (6)(b) | 9(6)(b)
9(6) | (5) | 9(5)
9(6)(b) | (a) | 9(6)(a)
9(8) | (7) | 9(7)
9(11) | (1) | 9(1)
9(11) | (3) | 9(3)
9(11) | (4) | 9(4)
9(12) | (3) | 9(3)
9(12) | (11) | 9(11)
10(1) | (2) | 10(2)
10(1)(b) | 13 | 13
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
11(1)(b) | (3) | 11(3)
11(1)(c) | (4) | 11(4)
11(3) | (4) | 11(4)
11(5) | (4) | 11(4)
12(3) | (2) | 12(2)
12(4) | (1) | 12(1)
13(3) | (1) | 13(1)
13(6) | 16 | 16
13(6) | 14 | 14
13(6) | 15 | 15
17(1) | 14 | 14
17(1) | 15 | 15
17(1) | 16 | 16
17(2) | (1) | 17(1)
17A(1) | 4(5) | 4(5)
17A(1) | (3) | 17A(3)
17A(2) | (1) | 17A(1)
17A(3) | 4(5) | 4(5)
17A(4)(a) | (1) | 17A(1)
17A(4)(b) | (2) | 17A(2)
17A(5) | (3) | 17A(3)
18(1)(c) | 14 | 14
18(1)(c) | 15 | 15
18(1)(c) | 16 | 16
18(1)(d) | 7(1) | 7(1)
18(2) | (1) | 18(1)
18(2) | (1) | 18(1)
19(1) | 18(2)(c) | 18(2)(c)
19(1) | (2) | 19(2)
19(2) | 18(2)(c) | 18(2)(c)
20(a) | 18(2)(a) | 18(2)(a)
20(b) | 18(2)(b) | 18(2)(b)
20(c) | 18(2)(d) | 18(2)(d)
21(1) | 18(2)(c) | 18(2)(c)
21(2) | (1) | 21(1)
22(2) | (1) | 22(1)
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
27(2) | (1) | 27(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1) | 4(1) | 4(1)
13A(1) | 162 | 162
13A(1) | 163 | 163
13A(1) | 162 | 162
13A(1) | 163 | 163
13A(2) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(1) | 2(1) | 2(1)"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
2(1)(g) | 11 | 11"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(c) | 2(1) | 2(1)
2(1)(c) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
3(8)(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Statistics Act 1973. -/
noncomputable def toStatisticsAct : Tree Ref := refs% "
11(4)(c) | 6 | 6
11(4)(c) | 6(2) | 6(2)"

theorem toStatisticsAct_checked : Checked provisions StatisticsAct.provisions toStatisticsAct .nil :=
  checked StatisticsAct.sorted (by decide +kernel)

/-- To Partnership Act 1890. -/
noncomputable def toPartnershipAct : Tree Ref := refs% "
25(2)(b) | 33 | 33
25(2)(b) | 34 | 34
25(2)(b) | 35 | 35"

theorem toPartnershipAct_checked : Checked provisions PartnershipAct.provisions toPartnershipAct .nil :=
  checked PartnershipAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
25(2)(b) | 24 | 24"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- To Co-Operative Societies Act 1979. -/
noncomputable def toCoOperativeSocietiesAct : Tree Ref := refs% "
25(2)(c) | 83 | 83"

theorem toCoOperativeSocietiesAct_checked : Checked provisions CoOperativeSocietiesAct.provisions toCoOperativeSocietiesAct .nil :=
  checked CoOperativeSocietiesAct.sorted (by decide +kernel)

def counts : Counts := ⟨290, 97, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toBuildingControlAct.size + toInsuranceAct.size + toLimitedLiabilityPartnershipsAct.size + toFinancialProcedureAct.size + toStatisticsAct.size + toPartnershipAct.size + toSocietiesAct.size + toCoOperativeSocietiesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toInsuranceAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toStatisticsAct_checked
#print axioms toPartnershipAct_checked
#print axioms toSocietiesAct_checked
#print axioms toCoOperativeSocietiesAct_checked

end Law.HousingDevelopersControlAndLicensingAct
