import Law
import Tables.SmallClaimsTribunalsAct
import Tables.CommunityDisputesResolutionAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.HousingAndDevelopmentAct
import Tables.SingaporeBusinessFederationAct
import Tables.TownCouncilsAct
import Tables.CommunityMediationCentresAct
import Tables.StateCourtsAct
import Tables.LegalProfessionAct
import Tables.SupremeCourtOfJudicatureAct
/-! Small Claims Tribunals Act 1984. 2020 Revised Edition. 137 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SmallClaimsTribunalsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 35(1)(g) | 35(1)(g)
Sch:1 | 5(1)(a) | 5(1)(a)
Sch:2 | 1(a) | Sch:1(a)
2(1) | 15 | 15
2(1) | 13 | 13
2(1) | 47 | 47
2(1) | the Schedule | Sch
2(1) | 4(2) | 4(2)
2(1) | 4(3)(a) | 4(3)(a)
4(1) | (2) | 4(2)
4(1) | (3)(a) | 4(3)(a)
4(4) | (3)(a) | 4(3)(a)
4(5) | (2) | 4(2)
4(5) | (3)(a) | 4(3)(a)
5(1)(b) | 19(1) | 19(1)
5(4) | (1) | 5(1)
5(4) | (2) | 5(2)
5(5) | 15(1) | 15(1)
6(3) | 15 | 15
7 | 5 | 5
9(1) | 5(4) | 5(4)
9(2) | (1) | 9(1)
10(3) | (2)(c) | 10(2)(c)
10(4) | (1) | 10(1)
11(1) | 7 | 7
11(1) | 10 | 10
11(2) | (1) | 11(1)
12(2) | 35 | 35
12(3) | (1) | 12(1)
17(2) | 35 | 35
17(4) | (3) | 17(3)
17(5) | 23(2) | 23(2)
17(5) | 35 | 35
17(6) | 23(2) | 23(2)
17(6) | 35 | 35
17(7) | (6) | 17(6)
17(8) | (5) | 17(5)
17(8) | (7) | 17(7)
17(8) | 35 | 35
17(9) | (5) | 17(5)
17(9) | (6) | 17(6)
17(9) | (7) | 17(7)
17(10) | (9) | 17(9)
17(11) | 23 | 23
17(11) | 18 | 18
17(11) | 23 | 23
18(2) | 23(2) | 23(2)
18(4) | (3) | 18(3)
18A(2) | (1) | 18A(1)
18A(2)(a) | 23(2) | 23(2)
18A(3) | 23 | 23
18A(3) | 23 | 23
19(1) | 17 | 17
19(1) | 18 | 18
19(1) | 18A | 18A
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
20(3) | 23(2) | 23(2)
20(4) | (1) | 20(1)
20(4) | (2) | 20(2)
20(4) | 35 | 35
20(5) | (4) | 20(4)
20(6) | (5) | 20(5)
21(1) | (2) | 21(2)
21(1) | 19(1)(b) | 19(1)(b)
23(2) | (3) | 23(3)
23(3) | (2) | 23(2)
23(4) | (2) | 23(2)
24(1) | (2) | 24(2)
25(2) | 23(2) | 23(2)
25(4) | (3) | 25(3)
26(1) | (2) | 26(2)
26(2)(a) | 5(4) | 5(4)
27(1) | (2) | 27(2)
27(1) | (3) | 27(3)
27(2)(a) | 5(4) | 5(4)
27(5) | (4) | 27(4)
28(4) | (3) | 28(3)
28(5) | (2) | 28(2)
28(7)(a) | 13(2) | 13(2)
29 | 23(2) | 23(2)
29(a)(ii) | 35 | 35
29(b) | 35 | 35
35(1)(g) | 1(c) | Sch:1(c)
35(1)(g) | the Schedule | Sch
35(2) | (1) | 35(1)
35(2)(a) | 5(4) | 5(4)
35(4) | (1)(a) | 35(1)(a)
36(a) | 35(1) | 35(1)
36(b) | 17(2) | 17(2)
36(b) | (5) | 17(5)
36(b) | (7) | 17(7)
36(b) | 20(4) | 20(4)
36(b) | 35(1) | 35(1)
38(1) | 35(1) | 35(1)
38(3) | (1)(a) | 38(1)(a)
38(3) | (b) | 38(1)(b)
38(3) | (2) | 38(2)
38(4) | (2) | 38(2)
38(4) | (3) | 38(3)
39(1) | 38 | 38
39(2) | 38 | 38
39(3) | (1) | 39(1)
40 | 38 | 38
41(1)(a) | 25(3) | 25(3)
41(1)(a) | 29(a)(i) | 29(a)(i)
41(1)(a) | 35(1) | 35(1)
41(1)(a) | 29(a)(ii) | 29(a)(ii)
41(1)(a) | (b) | 29(b)
41(1)(b) | 17(9) | 17(9)
41(1)(b) | 18(3) | 18(3)
41(1)(b) | 20(5) | 20(5)
41(2) | (1) | 41(1)
42(1) | 35 | 35
42(1) | 35 | 35
42(2) | 35 | 35
42(3) | 35 | 35
42(3)(a) | 38(2) | 38(2)
42(3)(a) | 35 | 35
42(3)(b) | 35 | 35
42(4) | 35 | 35
43(1)(d) | 35 | 35
43(2) | (1) | 43(1)
47(2) | (1) | 47(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Community Disputes Resolution Act 2015. -/
noncomputable def toCommunityDisputesResolutionAct : Tree Ref := refs% "
Sch:1(b) | 4 | 4"

theorem toCommunityDisputesResolutionAct_checked : Checked provisions CommunityDisputesResolutionAct.provisions toCommunityDisputesResolutionAct .nil :=
  checked CommunityDisputesResolutionAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
Sch:1(d) | 22(1) | 22(1)
Sch:1(e) | 40(6) | 40(6)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
Sch:1(f) | 83 | 83"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Singapore Business Federation Act 2001. -/
noncomputable def toSingaporeBusinessFederationAct : Tree Ref := refs% "
Sch:1(g) | 12(4) | 12(4)"

theorem toSingaporeBusinessFederationAct_checked : Checked provisions SingaporeBusinessFederationAct.provisions toSingaporeBusinessFederationAct .nil :=
  checked SingaporeBusinessFederationAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
Sch:1(h) | 36 | 36
Sch:1(i) | 73 | 73"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Community Mediation Centres Act 1997. -/
noncomputable def toCommunityMediationCentresAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toCommunityMediationCentresAct_checked : Checked provisions CommunityMediationCentresAct.provisions toCommunityMediationCentresAct .nil :=
  checked CommunityMediationCentresAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1) | 4 | 4
3 | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
4(3)(a) | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
47(1) | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

def counts : Counts := ⟨308, 137, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCommunityDisputesResolutionAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toHousingAndDevelopmentAct.size + toSingaporeBusinessFederationAct.size + toTownCouncilsAct.size + toCommunityMediationCentresAct.size + toStateCourtsAct.size + toLegalProfessionAct.size + toSupremeCourtOfJudicatureAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCommunityDisputesResolutionAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toSingaporeBusinessFederationAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toCommunityMediationCentresAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.SmallClaimsTribunalsAct
