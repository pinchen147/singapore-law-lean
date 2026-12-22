import Law
import Tables.HousingAndDevelopmentAct
import Tables.CentralProvidentFundAct
import Tables.RegistrationOfDeedsAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.PublicSectorGovernanceAct
import Tables.RoadTrafficAct
import Tables.TownCouncilsAct
import Tables.PenalCode
import Tables.LandTitlesAct
import Tables.LegalProfessionAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.InterpretationAct
import Tables.FinancialProcedureAct
/-! Housing and Development Act 1959. 2020 Revised Edition. 346 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HousingAndDevelopmentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 39(1)(a) | 39(1)(a)
Sch2 | 39(1)(b) | 39(1)(b)
Sch2 | (3) | 39(3)
Sch2:(A) | 1 | Sch2:Part1
Sch2:(B) | 1 | Sch2:Part1
Sch2:(C) | 1 | Sch2:Part1
Sch2:(D) | 1 | Sch2:Part1
Sch2:(E) | 1 | Sch2:Part1
2(1)(a) | 4 | Part4
2(1)(b) | 3 | 3
4(2) | (3) | 4(3)
4(4) | (2) | 4(2)
4(4) | (3) | 4(3)
6(1)(b) | (10) | 6(10)
6(2) | (10) | 6(10)
6(3) | (10) | 6(10)
6(8) | (10) | 6(10)
6(9) | (10) | 6(10)
6(11) | 4(2) | 4(2)
7(2)(c) | (1) | 7(1)
10 | 9(1) | 9(1)
11(1) | (2) | 11(2)
12(d)(i) | 4B | Part4B
14(3) | (2) | 14(2)
15(2) | (1) | 15(1)
20(1) | 12 | 12
20(1) | 18 | 18
20(1) | 19 | 19
26(3) | 37 | 37
27(1) | 25 | 25
27(2) | (1) | 27(1)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (1) | 28(1)
28(8) | (7) | 28(7)
28(8) | (7) | 28(7)
28(9) | (4) | 28(4)
28(10) | (1) | 28(1)
28(10) | (4) | 28(4)
28(12) | (11) | 28(11)
28(12) | (10)(b) | 28(10)(b)
28(14) | (13) | 28(13)
28(15) | 29 | 29
29(2) | (1) | 29(1)
29(4) | (3) | 29(3)
29(4) | (3) | 29(3)
29(7) | (6) | 29(6)
29(7) | (5)(e) | 29(5)(e)
29(9) | (8) | 29(8)
31(2) | (1) | 31(1)
31(2)(f) | (c) | 31(2)(c)
31(3) | (2)(c) | 31(2)(c)
31(3)(d) | (c) | 31(3)(c)
31(3)(g) | (2)(c) | 31(2)(c)
31(4) | (3)(f) | 31(3)(f)
31(4) | (3)(c) | 31(3)(c)
31(4) | (3)(d) | 31(3)(d)
31(5) | (3) | 31(3)
31(5) | (4) | 31(4)
32(1) | 31 | 31
33(1) | 31 | 31
33(3) | (1) | 33(1)
33(4) | (3)(a) | 33(3)(a)
33(5) | (3)(a) | 33(3)(a)
33(6)(c) | 31 | 31
35(3) | (2) | 35(2)
35(5) | (4) | 35(4)
35(6)(d) | 31 | 31
35(7) | (6) | 35(6)
37(2) | (1) | 37(1)
37(3) | (2) | 37(2)
38(2) | (1) | 38(1)
39(1)(a) | First | Sch1
39(1)(b) | Second | Sch2
39(3) | Second | Sch2
39(4) | (1) | 39(1)
39(7) | 4 | Part4
39(8) | (7) | 39(7)
40(1)(a) | 39(1)(a) | 39(1)(a)
40(1)(b) | 39(1)(b) | 39(1)(b)
40(2) | (1) | 40(1)
41 | 39(1)(a) | 39(1)(a)
42(4) | (3) | 42(3)
42(5) | (4) | 42(4)
43(2) | (1) | 43(1)
43(3)(b) | (2) | 43(2)
45(1) | 99(1) | 99(1)
50(2) | (1) | 50(1)
50(3)(a) | (5) | 50(5)
50(5) | (4) | 50(4)
50(6) | (5) | 50(5)
50(8)(a) | (7) | 50(7)
50(9) | (1) | 50(1)
50(11) | (1) | 50(1)
51(2) | (1) | 51(1)
51(3) | (2) | 51(2)
52(1) | (3) | 52(3)
52(1)(b)(i) | (a)(i) | 52(1)(a)(i)
52(1)(b)(i) | (ii) | 52(1)(a)(ii)
52(1)(b)(i) | (iii) | 52(1)(a)(iii)
52(1)(b)(ii) | (a)(i) | 52(1)(a)(i)
52(1)(b)(ii) | (ii) | 52(1)(a)(ii)
52(1)(b)(ii) | (iii) | 52(1)(a)(iii)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
53(1)(a) | 12(d) | 12(d)
53(2) | (1) | 53(1)
53(3) | (1) | 53(1)
53(4) | (3) | 53(3)
54(2) | (1) | 54(1)
54(2)(b) | (1) | 54(1)
54(4) | (1) | 54(1)
55(3) | (1) | 55(1)
55(3) | (2) | 55(2)
56(4) | 62 | 62
56(4) | 63 | 63
57(1) | 50 | 50
57(2) | (1) | 57(1)
58(1) | (4) | 58(4)
58(1) | (5) | 58(5)
58(2) | (1) | 58(1)
58(3) | (2) | 58(2)
58(3)(b) | (a) | 58(3)(a)
58(4) | (1) | 58(1)
58(4)(c) | (1) | 58(1)
58(5) | (1) | 58(1)
58(8) | (6) | 58(6)
58(8) | (7) | 58(7)
59(3)(c) | (b) | 59(3)(b)
59(5) | (2) | 59(2)
59(5) | (3) | 59(3)
59(5) | (4) | 59(4)
59(5)(b) | (2) | 59(2)
59(5)(b) | (3) | 59(3)
59(7) | (6) | 59(6)
59(7) | (2) | 59(2)
59(7) | (3) | 59(3)
59(8) | (2) | 59(2)
59(8) | (3) | 59(3)
59(9) | (8)(a) | 59(8)(a)
59(9) | (b) | 59(8)(b)
59(10) | (5) | 59(5)
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
60(4) | (3) | 60(3)
60(7) | (5) | 60(5)
60(9) | (8) | 60(8)
60(10) | (13) | 60(13)
60(10) | (9) | 60(9)
60(10)(b) | 61 | 61
60(12) | (10) | 60(10)
60(14) | (13) | 60(13)
60(15) | (5) | 60(5)
61(a)(i) | 60(5) | 60(5)
61(a)(ii) | 60(5) | 60(5)
61(a)(ii) | 60(15) | 60(15)
61(b) | 60(3) | 60(3)
62(1)(e) | 74(1)(g) | 74(1)(g)
62(2) | (1) | 62(1)
63(2) | (1)(b) | 63(1)(b)
63(4)(a) | (3) | 63(3)
63(4)(a) | (7) | 63(7)
63(5) | (3) | 63(3)
63(11) | (1)(ga) | 63(1)(ga)
64(1)(a) | 4 | Part4
64(1)(c) | 63(1) | 63(1)
64(1)(d) | 65(1)(d) | 65(1)(d)
64(4) | (6) | 64(6)
64(4) | (3) | 64(3)
64(6)(b) | (4) | 64(4)
64(7) | (6) | 64(6)
64(10) | (9) | 64(9)
64(10) | (9) | 64(9)
64(12) | (11) | 64(11)
64(13) | (11) | 64(11)
65(1) | 63(1) | 63(1)
65(2) | (1)(a) | 65(1)(a)
65(2) | (b) | 65(1)(b)
65(5) | (1) | 65(1)
65(6) | (1)(c) | 65(1)(c)
65(6) | (d) | 65(1)(d)
65(7) | (1)(d) | 65(1)(d)
66(1) | 63 | 63
66(1)(a)(i) | 63(5) | 63(5)
66(1)(a)(i) | 63(3) | 63(3)
66(2) | (1) | 66(1)
66(3) | (2)(a) | 66(2)(a)
66(3) | (b) | 66(2)(b)
67(3) | (2) | 67(2)
67(4) | (2) | 67(2)
67(6) | (2) | 67(2)
67(6) | (4) | 67(4)
68(1) | 50 | 50
68(1) | 59 | 59
68(1) | 66 | 66
69(1) | 68 | 68
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
69(4) | (1) | 69(1)
69(8) | (7) | 69(7)
69(9) | (7) | 69(7)
71(2) | (1) | 71(1)
72(2) | (1) | 72(1)
74(1)(b) | 56 | 56
74(1)(i) | 50 | 50
74(1)(i) | 50 | 50
74(1)(j) | 62 | 62
74(1)(j) | 62 | 62
74(1)(k) | 63(1) | 63(1)
74(1)(k) | 63 | 63
75(b)(ii) | 78(2) | 78(2)
75(b)(ii) | (3) | 78(3)
75(b)(ii) | 76 | 76
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
77(1) | 76 | 76
77(4) | (1)(a) | 77(1)(a)
77(5) | (4) | 77(4)
77(5)(a) | (1)(a) | 77(1)(a)
77(5)(b)(i) | (1)(a) | 77(1)(a)
77(5)(b)(ii) | (1)(a) | 77(1)(a)
77(6) | (5) | 77(5)
77(6) | (5)(b) | 77(5)(b)
77(6) | (5) | 77(5)
77(7) | (5)(b)(ii) | 77(5)(b)(ii)
77(7) | (5)(b)(i) | 77(5)(b)(i)
77(8)(a) | (2) | 77(2)
77(8)(b) | (4) | 77(4)
77(9) | (3) | 77(3)
78(1) | 77(4) | 77(4)
78(1) | (5) | 77(5)
78(1) | (8) | 77(8)
78(1) | (9) | 77(9)
78(3)(a) | 77(2) | 77(2)
78(3)(a) | 77(3) | 77(3)
78(4) | (2) | 78(2)
78(4) | (3) | 78(3)
78(5) | 80 | 80
78(5)(a) | (4) | 78(4)
79(2) | (1) | 79(1)
80(1) | 78 | 78
81(2) | (1) | 81(1)
81(5) | 78 | 78
81(5) | 79 | 79
82(1) | 78 | 78
82(1) | 80(1) | 80(1)
82(2) | (1) | 82(1)
82(3) | (1) | 82(1)
82(4) | (5) | 82(5)
82(4)(a) | (1) | 82(1)
82(5) | (4) | 82(4)
82(6) | (4) | 82(4)
82(7) | (4) | 82(4)
82(8) | (4) | 82(4)
82(8) | (3) | 82(3)
82(9) | (1) | 82(1)
82(9)(b) | (4) | 82(4)
84(2) | (1) | 84(1)
84(8) | 77(4) | 77(4)
84(8) | (5) | 77(5)
84(9) | (8) | 84(8)
84(10) | (9) | 84(9)
84(15) | 66 | 66
84(15) | 67 | 67
84(15) | 68 | 68
87 | 88 | 88
90(2) | (1) | 90(1)
90(2)(a) | (1)(a)(i) | 90(1)(a)(i)
90(2)(b) | (1)(a)(ii) | 90(1)(a)(ii)
90(2)(b) | (iii) | 90(1)(a)(iii)
90(2)(c) | (1)(b) | 90(1)(b)
90(3) | (1) | 90(1)
90(4) | (1) | 90(1)
90(5)(b) | (1) | 90(1)
91(1) | 4 | Part4
91(1) | 4 | Part4
91(1) | 4 | Part4
91(1) | 4B | Part4B
91(2) | 4 | Part4
91(2) | 4 | Part4
91(2) | 4B | Part4B
91(3) | 4 | Part4
91(3) | 4 | Part4
91(3) | 4B | Part4B
92(1)(b) | 4 | Part4
92(2)(a) | (1) | 92(1)
92(2)(b) | (1) | 92(1)
92(3) | (1) | 92(1)
92(3)(a) | (6) | 92(6)
92(4) | (3) | 92(3)
92(5) | (3) | 92(3)
92(6) | (5) | 92(5)
92(7) | (6) | 92(6)
92(8) | (6) | 92(6)
92(9) | 4 | Part4
94(2) | (1) | 94(1)
94(2)(c) | 4 | Part4
95(1)(b) | (3) | 95(3)
95(3) | (1) | 95(1)
97(2) | (1) | 97(1)
99(2) | (1) | 99(1)
100(1) | 104(2)(d) | 104(2)(d)
100(2) | 99 | 99
103(1) | (2) | 103(2)
103(2) | (1) | 103(1)
103(2)(a) | 48 | 48
104(3) | (2)(c) | 104(2)(c)
104(3) | (d) | 104(2)(d)
108(2) | (1)(b) | 108(1)(b)
108(2)(a) | (1) | 108(1)
108(2)(b) | (1) | 108(1)
108(3)(b) | (1) | 108(1)
108(4)(b) | 35(6) | 35(6)
108(5) | (4) | 108(4)
111(3) | (2) | 111(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
2(1)(b) | 3 | 3
50(12)(c) | 14 | 14
63(1)(l) | 14 | 14"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
4(4) | 11 | 11
54(2)(a) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
6(10) | 22A(1)(b) | 22A(1)(b)
44(1) | 22A | 22A
44(2) | 22A | 22A
99(2) | 22B | 22B"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
19(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
33(6)(c) | 28 | 28"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
35(6)(a) | 4 | 4
35(6)(c) | 45 | 45
82(8) | 66 | 66
108(4) | 4 | 4
108(4)(a) | 45 | 45"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
50(12)(b) | 304A | 304A
50(12)(b) | 336 | 336
50(12)(b) | 337 | 337
50(12)(b) | 338 | 338
63(1)(m) | 304A | 304A
63(1)(m) | 336 | 336
63(1)(m) | 337 | 337
63(1)(m) | 338 | 338"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
54(2)(b) | 59(3) | 59(3)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
54(4) | 33 | 33"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
58(12)(d) | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
89(3)(b) | 4 | Part4"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
106 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
109(2) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
39(7) | (1)(b) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨915, 345, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCentralProvidentFundAct.size + toRegistrationOfDeedsAct.size + toConstitutionOfTheRepublicOfSingapore.size + toPublicSectorGovernanceAct.size + toRoadTrafficAct.size + toTownCouncilsAct.size + toPenalCode.size + toLandTitlesAct.size + toLegalProfessionAct.size + toMonetaryAuthorityOfSingaporeAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toInterpretationAct.size + toFinancialProcedureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toPenalCode_checked
#print axioms toLandTitlesAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toInterpretationAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.HousingAndDevelopmentAct
