import Law
import Tables.PublicSectorGovernanceAct
import Tables.TownCouncilsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.PersonalDataProtectionAct
import Tables.GovernmentTechnologyAgencyAct
import Tables.FinancialProcedureAct
/-! Public Sector (Governance) Act 2018. 2020 Revised Edition. 107 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicSectorGovernanceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 42 | 42
Sch2 | 2 | 2
Sch2 | 42 | 42
Sch3 | 2 | 2
Sch3 | 42 | 42
2(1) | 2 | Part2
2(1) | (3) | 2(3)
2(1) | 4 | 4
2(1) | First | Sch1
2(1) | 1 | Sch1:Part1
2(1) | First | Sch1
2(1) | 2 | Sch1:Part2
2(1) | First | Sch1
2(1) | 3 | Sch1:Part3
2(1) | First | Sch1
2(1) | Second | Sch2
2(1) | 1 | Sch2:Part1
2(1) | Second | Sch2
2(1) | 2 | Sch2:Part2
2(1) | Second | Sch2
2(1) | Third | Sch3
2(1) | 1 | Sch3:Part1
2(1) | Third | Sch3
2(1) | 2 | Sch3:Part2
2(1) | Third | Sch3
4(1) | (2) | 4(2)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(4)(a) | (3)(a) | 4(3)(a)
4(4)(b) | (3)(b) | 4(3)(b)
4(4)(c) | (3)(c) | 4(3)(c)
4(4)(d) | (3)(d) | 4(3)(d)
4(4)(e) | (3)(e) | 4(3)(e)
5(2) | (1) | 5(1)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
7(5) | (3) | 7(3)
7(5) | (4) | 7(4)
7(6) | (2) | 7(2)
7(6) | (5) | 7(5)
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | 7(7) | 7(7)
9(1) | 4 | 4
9(1) | 5 | 5
9(1)(a)(ii) | (i) | 9(1)(a)(i)
9(2) | 4 | 4
9(2) | 5 | 5
10(1) | 4 | 4
10(1) | 5 | 5
10(2) | 4 | 4
10(2) | 5 | 5
11(1) | 4 | 4
11(1) | 5 | 5
11(2) | 4 | 4
11(2) | 5 | 5
11(4) | (3) | 11(3)
15(1) | (2) | 15(2)
15(3) | (2) | 15(2)
16(1) | (2) | 16(2)
16(2) | (1) | 16(1)
16(2)(a) | 15(3) | 15(3)
16(2)(b) | 17 | 17
18(2) | (1) | 18(1)
21(1) | 20 | 20
23(5)(d) | (c) | 23(5)(c)
24(1) | 25 | 25
24(2)(b) | 25 | 25
27(1) | 25 | 25
27(1) | 26 | 26
28(3) | 23 | 23
28(3) | 27 | 27
28(3)(a) | 23 | 23
28(3)(c) | 25 | 25
28(3)(d) | 26 | 26
28(3)(e) | 27 | 27
30(2) | (1)(b)(i) | 30(1)(b)(i)
34(2) | (1) | 34(1)
35(2) | (1) | 35(1)
37(2) | (1)(b) | 37(1)(b)
37(3) | (1) | 37(1)
38(2) | (1) | 38(1)
38(3)(a) | (2) | 38(2)
39(1) | 38(1) | 38(1)
40(1) | 39(1) | 39(1)
40(2) | 39(1) | 39(1)
40(3) | (1) | 40(1)
41(2) | (1) | 41(1)
41(3) | (2) | 41(2)
42(2) | (1) | 42(1)
43(2) | (1) | 43(1)
45(1) | 5 | 5
45(2) | 15 | 15
45(3) | 16 | 16
45(3) | 18 | 18
45(4) | 17 | 17
45(5) | 4 | Part4"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(1)(b) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2(1)(e) | 105 | 105"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Personal Data Protection Act 2012. -/
noncomputable def toPersonalDataProtectionAct : Tree Ref := refs% "
7(7)(b) | 2(1) | 2(1)
8(4) | 2(1) | 2(1)
8(4) | Eleventh | Sch11"

theorem toPersonalDataProtectionAct_checked : Checked provisions PersonalDataProtectionAct.provisions toPersonalDataProtectionAct .nil :=
  checked PersonalDataProtectionAct.sorted (by decide +kernel)

/-- To Government Technology Agency Act 2016. -/
noncomputable def toGovernmentTechnologyAgencyAct : Tree Ref := refs% "
8(4) | 3 | 3"

theorem toGovernmentTechnologyAgencyAct_checked : Checked provisions GovernmentTechnologyAgencyAct.provisions toGovernmentTechnologyAgencyAct .nil :=
  checked GovernmentTechnologyAgencyAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
21(1)(c) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
19 | Fifth | treaty
33(2)(a) | Fifth | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨400, 105, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toTownCouncilsAct.size + toConstitutionOfTheRepublicOfSingapore.size + toPersonalDataProtectionAct.size + toGovernmentTechnologyAgencyAct.size + toFinancialProcedureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toTownCouncilsAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toPersonalDataProtectionAct_checked
#print axioms toGovernmentTechnologyAgencyAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.PublicSectorGovernanceAct
