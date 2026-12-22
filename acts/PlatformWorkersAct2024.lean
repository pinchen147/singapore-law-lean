import Law
import Tables.PlatformWorkersAct2024
import Tables.PointToPointPassengerTransportIndustryAct
import Tables.CentralProvidentFundAct
import Tables.IncomeTaxAct
import Tables.IndustrialRelationsAct
import Tables.EmploymentAct
import Tables.PenalCode
import Tables.TradeDisputesAct
import Tables.TradeUnionsAct
import Tables.WorkInjuryCompensationAct
import Tables.ActiveMobilityAct
import Tables.WorkplaceSafetyAndHealthAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.SingaporeLabourFoundationAct
import Tables.CompaniesAct
import Tables.CriminalProcedureCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.BusinessNamesRegistrationAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.CoOperativeSocietiesAct
import Tables.EnlistmentAct
import Tables.SingaporeArmedForcesAct
import Tables.ExtraditionAct
import Tables.LimitedPartnershipsAct
import Tables.MaintenanceOfReligiousHarmonyAct
import Tables.MotorVehiclesThirdPartyRisksAndCompensationAct
import Tables.MutualBenefitOrganisationsAct
import Tables.PublicEntertainmentsAct
import Tables.RequisitionOfResourcesAct
import Tables.RoadTrafficAct
import Tables.SocietiesAct
/-! Platform Workers Act 2024. Act 30 of 2024. 1578 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PlatformWorkersAct2024

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3 | 3
Sch1:2(b)(ii) | 2 | Sch1:2
Sch1:2(b)(ii) | 3 | Sch1:3
Sch2 | 6(1)(c) | 6(1)(c)
Sch2:1 | 6(1)(c) | 6(1)(c)
Sch2:2 | 1(e) | Sch2:1(e)
Sch3 | 48(1) | 48(1)
Sch3 | 49(5) | 49(5)
Sch4 | 97 | 97
Sch4:1(a) | 4 | 4
Sch4:5 | 5 | Sch4:5
Sch4:5 | Fourth | Sch4
Sch4:5 | 5 | Sch4:5
Sch4:5 | Fourth | Sch4
Sch4:19 | 2 | 2
Sch4:19 | 19 | Sch4:19
Sch4:19 | Fourth | Sch4
Sch4:19 | 19 | Sch4:19
Sch4:19 | Fourth | Sch4
Sch5 | 98 | 98
Sch5:1(b) | 4 | 4
Sch5:1(b) | 5(1) | 5(1)
Sch5:4(1)(b) | 3 | Part3
Sch5:8 | 3 | Part3
Sch6 | 99 | 99
Sch6:2(b) | 4 | 4
Sch6:2(b) | 3 | 3
Sch6:2(b) | 5(1) | 5(1)
Sch6:10 | 2 | 2
Sch6:13(f) | 13 | Sch6:13
Sch6:13(f) | Sixth | Sch6
Sch7 | 100 | 100
Sch7:2(c) | 19 | 19
Sch7:2(d) | 4 | 4
Sch7:2(d) | 3 | 3
Sch7:2(d) | 19 | 19
Sch7:2(d) | 5(1) | 5(1)
Sch7:6 | 2 | 2
Sch8 | 101 | 101
Sch8:1(d) | 3 | 3
Sch8:1(d) | 19 | 19
Sch8:1(d) | 5(1) | 5(1)
Sch8:1(f) | (b) | 5(1)(b)
Sch8:15(b) | 3 | 3
Sch9 | 102 | 102
Sch9:2(b) | 15 | Sch9:15
Sch9:2(b) | Ninth | Sch9
Sch9:2(i) | 4 | 4
Sch9:2(i) | 3 | 3
Sch9:2(i) | 2 | 2
Sch9:2(i) | 5(1) | 5(1)
Sch9:12(d) | 12 | Sch9:12
Sch9:12(d) | Ninth | Sch9
Sch9:12(e) | 12 | Sch9:12
Sch9:12(e) | Ninth | Sch9
Sch9:13(b) | 13 | Sch9:13
Sch9:13(b) | Ninth | Sch9
Sch9:17 | 2 | Part2
Sch9:17 | 3 | Part3
Sch9:17 | 17 | Sch9:17
Sch9:17 | Ninth | Sch9
Sch9:17 | 17 | Sch9:17
Sch9:17 | Ninth | Sch9
Sch9:19 | 4 | Part4
Sch10 | 103 | 103
Sch10:1(d) | 4 | 4
Sch10:1(d) | 3 | 3
Sch10:1(d) | 2 | 2
Sch10:1(d) | 5(1) | 5(1)
1(2) | Fourth | Sch4
1(2) | Tenth | Sch10
2 | 80(1)(a) | 80(1)(a)
2 | 76 | 76
3(1) | First | Sch1
5(1)(c) | (a) | 5(1)(a)
5(2) | (1) | 5(1)
6(1)(b) | (a) | 6(1)(a)
6(1)(c) | (3) | 6(3)
6(1)(c) | Second | Sch2
6(2) | (1) | 6(1)
6(3) | (1)(c) | 6(1)(c)
6(4) | (1) | 6(1)
7(1)(c) | 3 | Part3
7(2) | (1) | 7(1)
7(3) | 19 | 19
8(1) | 4 | 4
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9 | 4 | 4
10(2) | 4 | 4
10(2) | 8(1) | 8(1)
11 | 4 | 4
11 | 8 | 8
11 | 9 | 9
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
14(2) | (1) | 14(1)
14(4) | (1) | 14(1)
14(4) | (3) | 14(3)
14(5)(b) | (3) | 14(3)
14(6) | (1) | 14(1)
15(3) | (2) | 15(2)
16(3) | (2)(a) | 16(2)(a)
16(4) | (2) | 16(2)
16(6)(b) | (2)(a) | 16(2)(a)
16(6)(b) | (c) | 16(2)(c)
16(6)(c) | (5) | 16(5)
16(7) | (2) | 16(2)
16(7) | (b) | 16(2)(b)
17(3) | (2)(a) | 17(2)(a)
17(4) | (2) | 17(2)
18(3) | (2)(a) | 18(2)(a)
18(4) | (2) | 18(2)
19(c) | 21 | 21
19(c) | 20(1)(a) | 20(1)(a)
19(c) | 20(1)(b) | 20(1)(b)
22(2) | (1) | 22(1)
22(3) | 19 | 19
22(4)(a) | (3) | 22(3)
22(4)(a)(ii) | 19 | 19
22(4)(b) | (a)(i) | 22(4)(a)(i)
22(4)(b) | (ii) | 22(4)(a)(ii)
23(2)(c)(i) | (1)(b) | 23(1)(b)
24(1)(a) | 25 | 25
24(1)(a) | (2) | 24(2)
24(2) | (1)(a) | 24(1)(a)
24(3) | (1)(a) | 24(1)(a)
24(4) | (1)(a) | 24(1)(a)
26(1)(b)(v) | 48 | 48
26(2) | (1)(a) | 26(1)(a)
26(3) | (2) | 26(2)
26(4)(a) | (2) | 26(2)
26(4)(b) | (3) | 26(3)
27(1) | 26(2) | 26(2)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
27(5) | 88 | 88
27(5) | 89 | 89
27(5) | (4) | 27(4)
27(6) | (5) | 27(5)
27(6) | (4) | 27(4)
28(1)(a) | 22 | 22
28(1)(b) | 24(1)(b) | 24(1)(b)
28(1)(c) | 26 | 26
28(3) | (4) | 28(4)
28(4) | (3) | 28(3)
29(1) | 28(2) | 28(2)
29(2)(a) | (1)(b)(i) | 29(1)(b)(i)
33(2) | (1) | 33(1)
36(2) | (1) | 36(1)
36(5) | (2) | 36(2)
36(6) | (3) | 36(3)
36(6) | (4) | 36(4)
38(1) | (2) | 38(2)
38(2) | (1) | 38(1)
39(2) | (1)(b) | 39(1)(b)
40(2) | (1) | 40(1)
41(1) | (2) | 41(2)
41(1) | (4) | 41(4)
41(2) | (1) | 41(1)
41(3) | (2) | 41(2)
41(4) | (1) | 41(1)
42 | 94 | 94
42(a) | 39 | 39
42(a) | 41 | 41
42(b) | 39 | 39
42(b) | 41 | 41
45(2) | (3) | 45(3)
45(4)(b) | 24 | 24
47(4) | (3) | 47(3)
47(4) | (3)(a) | 47(3)(a)
47(4) | (b) | 47(3)(b)
48(1) | Third | Sch3
48(3)(b) | (4) | 48(4)
49(3) | (2) | 49(2)
49(5) | 8 | Sch3:8
49(5) | Third | Sch3
56(1) | (2) | 56(2)
57(3) | (2) | 57(2)
61(4) | (3) | 61(3)
61(5) | (1) | 61(1)
61(9) | (6) | 61(6)
61(10) | (7) | 61(7)
62(2)(a) | (1) | 62(1)
63(2) | (1) | 63(1)
63(3) | (1) | 63(1)
63(4)(a) | (1) | 63(1)
63(4)(a) | (3) | 63(3)
63(4)(b) | (1) | 63(1)
63(5) | (4) | 63(4)
63(5) | (1) | 63(1)
63(5) | (3) | 63(3)
63(5) | (1) | 63(1)
63(6) | (1) | 63(1)
63(8)(a) | (1) | 63(1)
63(8)(b) | (2) | 63(2)
63(8)(c) | (3)(a) | 63(3)(a)
63(8)(c) | (b) | 63(3)(b)
65(2) | (1) | 65(1)
65(3) | (1) | 65(1)
65(4) | (1) | 65(1)
68(2) | (1) | 68(1)
68(3) | (2) | 68(2)
74(1)(a) | 24(1)(b) | 24(1)(b)
74(1)(b) | 26 | 26
74(1)(c) | 45(3) | 45(3)
74(1)(d) | 45(4) | 45(4)
74(1)(e) | 48(4) | 48(4)
75(3) | (2)(g) | 75(2)(g)
76(a) | 4 | 4
76(a) | 8(1) | 8(1)
76(b) | 4 | 4
76(b) | 9 | 9
76(c) | 13(1) | 13(1)
76(c) | 14(1) | 14(1)
77(1)(a) | 76(a) | 76(a)
77(1)(a) | 8(1) | 8(1)
77(1)(b) | 76(b) | 76(b)
77(1)(b) | 9 | 9
77(1)(c)(i) | 13(1) | 13(1)
77(1)(c)(i) | 13(1)(b) | 13(1)(b)
77(1)(c)(ii) | 14(1) | 14(1)
77(4) | (1) | 77(1)
78(1) | 77(1) | 77(1)
78(4) | (3)(a) | 78(3)(a)
78(6) | 77 | 77
78(6)(a) | (1)(a) | 78(1)(a)
78(6)(b) | (1)(b) | 78(1)(b)
78(6)(b) | (4) | 78(4)
78(7) | 77(1) | 77(1)
78(7)(a) | (1)(b) | 78(1)(b)
78(7)(a) | (4) | 78(4)
78(7)(b) | (1)(a) | 78(1)(a)
78(7)(b) | (1)(b) | 78(1)(b)
78(7)(c) | (4) | 78(4)
78(8) | 77 | 77
79(1) | 77(1)(c) | 77(1)(c)
79(2) | (1) | 79(1)
80(3) | (1)(b) | 80(1)(b)
81(3) | (1)(f) | 81(1)(f)
81(4) | (2)(c) | 81(2)(c)
82 | 81(1)(a) | 81(1)(a)
83(2) | (1)(b) | 83(1)(b)
84(2) | (1) | 84(1)
85(2) | (1) | 85(1)
88(3) | (2) | 88(2)
88(5) | (2) | 88(2)
89(3) | (2) | 89(2)
89(5) | (2) | 89(2)
90(1) | 3 | Part3
90(2) | 3 | Part3
91(a) | 3 | Part3
91(b) | 3 | Part3
95(1) | First | Sch1
95(1) | Second | Sch2
95(1) | Third | Sch3
95(2) | (1) | 95(1)
95(3) | (1) | 95(1)
96(2)(d) | 4 | Part4
105(a) | 4 | 4
105(b) | 5(1) | 5(1)
108(c) | 14 | 14
108(e) | 4 | 4
108(e) | 3 | 3
108(e) | 5(1) | 5(1)
111(d) | 2 | 2
111(d) | 4 | 4
111(d) | 2 | 2
111(d) | 5(1) | 5(1)
114(b) | 4 | 4
114(b) | 3 | 3
114(b) | 5(1) | 5(1)
116 | 4 | 4
116 | 5(1) | 5(1)
118(e) | 4 | 4
118(e) | 3 | 3
118(e) | 5(1) | 5(1)
119 | 4 | 4
119 | 5(1) | 5(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch1:2(b)(ii) | 3 | Sch1:3 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Point-To-Point Passenger Transport Industry Act 2019. -/
noncomputable def toPointToPointPassengerTransportIndustryAct : Tree Ref := refs% "
Sch1:2(b) | 4(1) | 4(1)
116 | 4(1) | 4(1)"

theorem toPointToPointPassengerTransportIndustryAct_checked : Checked provisions PointToPointPassengerTransportIndustryAct.provisions toPointToPointPassengerTransportIndustryAct .nil :=
  checked PointToPointPassengerTransportIndustryAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
Sch4 | 2 | 2
Sch4:1 | 2 | 2
Sch4:1(a) | (1) | 2(1)
Sch4:1(b) | (9) | 2(9)
Sch4:1(c) | (9)(a) | 2(9)(a)
Sch4:1(c) | (b)(i) | 2(9)(b)(i)
Sch4:1(c) | (ii) | 2(9)(b)(ii)
Sch4:1(c) | 5 | 5
Sch4:2 | 5 | 5
Sch4:2(a) | (3) | 5(3)
Sch4:2(b) | (3) | 5(3)
Sch4:2(b) | (a) | 5(3)(a)
Sch4:2(c) | (3)(f)(i) | 5(3)(f)(i)
Sch4:2(d) | (3A) | 5(3A)
Sch4:2(e) | (3B) | 5(3B)
Sch4:2(f) | (4) | 5(4)
Sch4:2(f) | 9A | 9A
Sch4:2(f) | 9A | 9A
Sch4:2(g) | (5)(b) | 5(5)(b)
Sch4:2(h) | (5) | 5(5)
Sch4:2(h) | (c) | 5(5)(c)
Sch4:2(i) | (7) | 5(7)
Sch4:2(i) | 7(3) | 7(3)
Sch4:2(i) | (5) | 7(5)
Sch4:2(i) | 58(1)(b) | 58(1)(b)
Sch4:2(i) | 58(1)(b) | 58(1)(b)
Sch4:2(i) | 60 | 60
Sch4:2(i) | 58(1)(d) | 58(1)(d)
Sch4:2(i) | 58(1)(a) | 58(1)(a)
Sch4:2(i) | 77(1) | 77(1)
Sch4:2(i) | 7 | 7
Sch4:3 | 7 | 7
Sch4:3(b) | (1) | 7(1)
Sch4:3(b) | 69 | 69
Sch4:3(b) | 8A | 8A
Sch4:4 | 8 | 8
Sch4:4 | 77(1) | 77(1)
Sch4:4 | 13B(2) | 13B(2)
Sch4:4 | 9A | 9A
Sch4:4 | 9B | 9B
Sch4:4 | 77(1) | 77(1)
Sch4:4 | 8B | 8B
Sch4:5 | 9 | 9
Sch4:5 | 9 | 9
Sch4:6 | 9 | 9
Sch4:6(a) | (1) | 9(1)
Sch4:6(a) | 7 | 7
Sch4:6(a) | 77(1) | 77(1)
Sch4:6(b) | (2) | 9(2)
Sch4:6(b) | 77(1) | 77(1)
Sch4:6(b) | 13 | 13
Sch4:7 | 13(4) | 13(4)
Sch4:7 | (a) | 13(4)(a)
Sch4:7 | 13B | 13B
Sch4:8 | 13B(1) | 13B(1)
Sch4:8 | (2) | 13B(2)
Sch4:8 | 7(4) | 7(4)
Sch4:8 | 24 | 24
Sch4:9 | 24 | 24
Sch4:9 | (6) | 24(6)
Sch4:9 | 58 | 58
Sch4:10 | 58(1)(b) | 58(1)(b)
Sch4:10 | 58D | 58D
Sch4:11 | 58D | 58D
Sch4:11 | 16B | 16B
Sch4:11 | 16C | 16C
Sch4:11 | 61 | 61
Sch4:12 | 61(2) | 61(2)
Sch4:12(a) | (a) | 61(2)(a)
Sch4:12(a) | 7(5) | 7(5)
Sch4:12(b) | 7(3) | 7(3)
Sch4:12(b) | (5) | 7(5)
Sch4:12(b) | 61B | 61B
Sch4:13 | 61B(1) | 61B(1)
Sch4:13 | 7(3) | 7(3)
Sch4:13 | 66A | 66A
Sch4:14 | 66A | 66A
Sch4:14 | (1) | 66A(1)
Sch4:14 | 68 | 68
Sch4:15 | 68 | 68
Sch4:15(b) | (1)(a) | 68(1)(a)
Sch4:15(b) | (2)(a) | 68(2)(a)
Sch4:15(b) | (3)(a) | 68(3)(a)
Sch4:15(c) | (1)(a) | 68(1)(a)
Sch4:15(c) | (2)(a) | 68(2)(a)
Sch4:15(c) | (3)(b) | 68(3)(b)
Sch4:15(d) | (3)(b) | 68(3)(b)
Sch4:15(e) | (4)(a) | 68(4)(a)
Sch4:15(f) | (5) | 68(5)
Sch4:15(f) | 7 | 7
Sch4:15(f) | 76 | 76
Sch4:16 | 76(1)(b) | 76(1)(b)
Sch4:16 | 77 | 77
Sch4:17 | 77 | 77
Sch4:17(a) | (1)(f) | 77(1)(f)
Sch4:17(b) | (2)(b) | 77(2)(b)
Sch4:17(b) | First | Sch1
Sch4:18 | First | Sch1
Sch4:18(a) | the Schedule | Sch1
Sch4:18(b) | Fourth | Sch4
Sch4:19 | Third | Sch3
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 3 | Part3
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 4 | Part4
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 3 | Part3
Sch4:19 | 4 | Part4
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch4:19 | 1 | Part1
Sch4:19 | 2 | Part2
Sch5:6(1)(a) | 18 | 18
Sch5:7(1)(j) | 7(2) | 7(2)
Sch5:7(1)(j) | 7(2) | 7(2)
97 | Fourth | Sch4
109 | 7(2) | 7(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCentralProvidentFundActMissing : Tree Ref := refs% "
Sch4:3(b) | 8A | 8A | text being amended
Sch4:4 | 8B | 8B | text being amended
Sch4:18(b) | Fourth | Sch4 | text being amended
97 | Fourth | Sch4 | text being amended"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct toCentralProvidentFundActMissing :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
Sch5 | 2 | 2
Sch5:1 | 2 | 2
Sch5:1(a) | (1) | 2(1)
Sch5:1(b) | (1) | 2(1)
Sch5:1(c) | (4) | 2(4)
Sch5:1(c) | 10B | 10B
Sch5:2(1) | 10B | 10B
Sch5:2(2) | 10BA | 10BA
Sch5:3(1) | 10B | 10B
Sch5:3(1) | 13(1)(j) | 13(1)(j)
Sch5:3(1) | 13(1)(jd) | 13(1)(jd)
Sch5:3(2) | 13 | 13
Sch5:4(1) | 13(1) | 13(1)
Sch5:4(1)(a) | (jb) | 13(1)(jb)
Sch5:4(1)(b) | (m) | 13(1)(m)
Sch5:4(2) | 14 | 14
Sch5:5(1) | 14(1) | 14(1)
Sch5:5(1) | (e) | 14(1)(e)
Sch5:5(2) | 15 | 15
Sch5:6(1) | 15(1)(i) | 15(1)(i)
Sch5:6(1)(a) | (ii) | 15(1)(i)(ii)
Sch5:6(2) | 39 | 39
Sch5:7(1) | 39 | 39
Sch5:7(1)(a) | (2)(g) | 39(2)(g)
Sch5:7(1)(b) | (2)(g) | 39(2)(g)
Sch5:7(1)(c) | (2) | 39(2)
Sch5:7(1)(c) | (g) | 39(2)(g)
Sch5:7(1)(d) | (2)(h) | 39(2)(h)
Sch5:7(1)(e) | (2)(h) | 39(2)(h)
Sch5:7(1)(f) | (2)(h) | 39(2)(h)
Sch5:7(1)(f) | (i) | 39(2)(h)(i)
Sch5:7(1)(g) | (2) | 39(2)
Sch5:7(1)(g) | (h) | 39(2)(h)
Sch5:7(1)(h) | (3A) | 39(3A)
Sch5:7(1)(i) | (10) | 39(10)
Sch5:7(1)(j) | (10) | 39(10)
Sch5:7(3) | 45G | 45G
Sch5:8 | 45G(1)(b)(iv) | 45G(1)(b)(iv)
98 | Fifth | Sch5"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toIncomeTaxActMissing : Tree Ref := refs% "
Sch5:2(2) | 10BA | 10BA | text being amended"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct toIncomeTaxActMissing :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
Sch6:1 | 2 | 2
Sch6:2 | 2 | 2
Sch6:2(b) | 6 | 6
Sch6:3 | 6 | 6
Sch6:3(a) | (1) | 6(1)
Sch6:3(a) | (2) | 6(2)
Sch6:3(a) | (3)(a) | 6(3)(a)
Sch6:3(a) | (4)(a) | 6(4)(a)
Sch6:3(b) | (1) | 6(1)
Sch6:3(b) | (2) | 6(2)
Sch6:3(b) | (3)(b) | 6(3)(b)
Sch6:3(b) | (4)(b) | 6(4)(b)
Sch6:3(c) | (3)(a) | 6(3)(a)
Sch6:3(d) | (3)(b) | 6(3)(b)
Sch6:3(e) | (4)(a) | 6(4)(a)
Sch6:3(f) | (4)(b) | 6(4)(b)
Sch6:3(g) | (5) | 6(5)
Sch6:3(g) | 7 | 7
Sch6:4 | 7 | 7
Sch6:4(a) | (1) | 7(1)
Sch6:4(a) | (2) | 7(2)
Sch6:4(b) | (1) | 7(1)
Sch6:4(c) | (3) | 7(3)
Sch6:4(d) | (4)(d) | 7(4)(d)
Sch6:4(d) | 11 | 11
Sch6:5 | 11 | 11
Sch6:5(a) | (1)(a) | 11(1)(a)
Sch6:5(a) | (2) | 11(2)
Sch6:5(b) | (1)(a) | 11(1)(a)
Sch6:5(b) | (2) | 11(2)
Sch6:5(c) | (1)(b) | 11(1)(b)
Sch6:5(c) | (2) | 11(2)
Sch6:5(c) | (3)(a) | 11(3)(a)
Sch6:5(d) | (1)(b) | 11(1)(b)
Sch6:5(d) | (2) | 11(2)
Sch6:5(e) | (3)(a) | 11(3)(a)
Sch6:5(e) | 25 | 25
Sch6:6 | 25(9) | 25(9)
Sch6:6 | 29 | 29
Sch6:7 | 29 | 29
Sch6:7 | 48 | 48
Sch6:8 | 48(2) | 48(2)
Sch6:8 | 50 | 50
Sch6:9 | 50(1) | 50(1)
Sch6:9 | 53 | 53
Sch6:10 | 53 | 53
Sch6:10 | 55 | 55
Sch6:11 | 55 | 55
Sch6:11(a) | (1) | 55(1)
Sch6:11(a) | (a) | 55(1)(a)
Sch6:11(b) | (2)(b) | 55(2)(b)
Sch6:11(c) | (3)(a) | 55(3)(a)
Sch6:11(c) | (b) | 55(3)(b)
Sch6:11(d) | (3)(a) | 55(3)(a)
Sch6:11(e) | (3)(b) | 55(3)(b)
Sch6:11(e) | 56 | 56
Sch6:12 | 56(b) | 56(b)
Sch6:12 | 57 | 57
Sch6:13 | 57 | 57
Sch6:13(a) | (2)(a) | 57(2)(a)
Sch6:13(a) | (b) | 57(2)(b)
Sch6:13(b) | (2)(b) | 57(2)(b)
Sch6:13(c) | (5) | 57(5)
Sch6:13(d) | (6) | 57(6)
Sch6:13(e) | (6)(b) | 57(6)(b)
Sch6:13(f) | (6) | 57(6)
Sch6:13(f) | 58 | 58
Sch6:14 | 58 | 58
Sch6:14(a) | (1) | 58(1)
Sch6:14(b) | (2) | 58(2)
Sch6:14(b) | (3) | 58(3)
Sch6:14(b) | 59 | 59
Sch6:15 | 59(2) | 59(2)
Sch6:15 | 61 | 61
Sch6:16 | 61(g) | 61(g)
Sch6:16 | 62 | 62
Sch6:17 | 62(2) | 62(2)
Sch6:17 | 63 | 63
Sch6:18 | 63(2) | 63(2)
Sch6:18 | 64 | 64
Sch6:19 | 64 | 64
Sch6:19(a) | (1)(a) | 64(1)(a)
Sch6:19(b) | (1) | 64(1)
Sch6:19(b) | (a) | 64(1)(a)
Sch6:19(c) | (1)(b) | 64(1)(b)
Sch6:19(d) | (1)(b)(ii) | 64(1)(b)(ii)
Sch6:19(e) | (3) | 64(3)
Sch6:19(f) | (4) | 64(4)
Sch6:19(f) | 67 | 67
Sch6:20 | 67(1)(b) | 67(1)(b)
Sch6:20 | 77 | 77
Sch6:21 | 77(5) | 77(5)
Sch6:22 | 8 | Part8
Sch6:22 | 3 | Part3
Sch6:22 | 5 | Part5
Sch6:22 | 9 | Part9
Sch6:22 | 3 | Part3
Sch6:22 | 5 | Part5
Sch6:22 | 9 | Part9
Sch6:22 | 17(1) | 17(1)
Sch6:22 | (2) | 17(2)
Sch6:22 | (4) | 17(4)
Sch6:22 | (5) | 17(5)
Sch6:22 | 18(1) | 18(1)
Sch6:22 | 19 | 19
Sch6:22 | 20 | 20
Sch6:22 | 21 | 21
Sch6:22 | 26 | 26
Sch6:22 | 27 | 27
Sch6:22 | 31(a) | 31(a)
Sch6:22 | 38 | 38
Sch6:22 | 39 | 39
Sch6:22 | 40(1) | 40(1)
Sch6:22 | 41 | 41
Sch6:22 | 43 | 43
Sch6:22 | 44 | 44
Sch6:22 | 45 | 45
Sch6:22 | 48 | 48
Sch6:22 | 16(a) | 16(a)
Sch6:22 | 17(3) | 17(3)
Sch6:22 | (7) | 17(7)
Sch6:22 | 18(2) | 18(2)
Sch6:22 | 25(6) | 25(6)
Sch6:22 | 31(b) | 31(b)
Sch6:22 | (c) | 31(c)
Sch6:22 | (d) | 31(d)
Sch6:22 | 33 | 33
Sch6:22 | 34(1)(b) | 34(1)(b)
Sch6:22 | (c) | 34(1)(c)
Sch6:22 | (2) | 34(2)
Sch6:22 | 36 | 36
Sch6:22 | 79(2) | 79(2)
Sch6:22 | 81 | 81
Sch6:22 | 4 | Part4
Sch6:22 | 4A | Part4A
Sch6:22 | 18(1) | 18(1)
Sch6:22 | 3 | Part3
Sch6:22 | 78 | 78
Sch6:23 | 78 | 78
Sch6:23(a) | (1)(a) | 78(1)(a)
Sch6:23(b) | (1)(b) | 78(1)(b)
Sch6:23(c) | (2) | 78(2)
Sch6:23(d) | (2) | 78(2)
Sch6:23(e) | (2) | 78(2)
Sch6:23(e) | 79 | 79
Sch6:24 | 79 | 79
Sch6:24(b) | (1) | 79(1)
Sch6:24(b) | (a) | 79(1)(a)
Sch6:24(b) | (b) | 79(1)(b)
Sch6:24(b) | 84 | 84
Sch6:25 | 84 | 84
Sch6:25(a) | (1) | 84(1)
Sch6:25(b) | (2) | 84(2)
Sch6:25(b) | 87 | 87
Sch6:26 | 87(2) | 87(2)
99 | Sixth | Sch6"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toIndustrialRelationsActMissing : Tree Ref := refs% "
99 | Sixth | Sch6 | text being amended"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct toIndustrialRelationsActMissing :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
Sch6:22 | 15 | Part15
Sch6:22 | 15 | Part15
2 | 3(1) | 3(1)
2(b) | 2(1) | 2(1)
5(2) | 2(1) | 2(1)
111(c) | 35(b) | 35(b)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch6:22 | 10 | Chap10
Sch9:17 | 97 | 97
Sch9:17 | 106A | 106A
88(4)(a) | 5 | Chap5
88(4)(a) | 5A | Chap5A
89(4)(a) | 5 | Chap5
89(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Trade Disputes Act 1941. -/
noncomputable def toTradeDisputesAct : Tree Ref := refs% "
Sch7:1 | 2 | 2
Sch7:2 | 2 | 2
Sch7:2(f) | 3 | 3
Sch7:3 | 3 | 3
Sch7:3(a) | (1) | 3(1)
Sch7:3(a) | (a) | 3(1)(a)
Sch7:3(b) | (1)(b) | 3(1)(b)
Sch7:3(b) | (2)(b) | 3(2)(b)
Sch7:3(c) | (2) | 3(2)
Sch7:3(c) | (a) | 3(2)(a)
Sch7:3(c) | 8 | 8
Sch7:4 | 8 | 8
Sch7:4(a) | (1) | 8(1)
Sch7:4(b) | (1) | 8(1)
Sch7:4(c) | (2) | 8(2)
Sch7:4(d) | (2) | 8(2)
Sch7:4(d) | 10 | 10
Sch7:5 | 10 | 10
Sch7:5 | 11 | 11
Sch7:6 | 11 | 11
Sch7:6 | 15 | 15
Sch7:7 | 15 | 15
Sch7:7(b) | (1) | 15(1)
Sch7:7(c) | (2) | 15(2)
100 | Seventh | Sch7"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toTradeDisputesActMissing : Tree Ref := refs% "
100 | Seventh | Sch7 | text being amended"

theorem toTradeDisputesAct_checked : Checked provisions TradeDisputesAct.provisions toTradeDisputesAct toTradeDisputesActMissing :=
  checked TradeDisputesAct.sorted (by decide +kernel)

/-- To Trade Unions Act 1940. -/
noncomputable def toTradeUnionsAct : Tree Ref := refs% "
Sch8 | 2 | 2
Sch8:1 | 2 | 2
Sch8:1(b) | (b) | 2(b)
Sch8:1(f) | 10 | 10
Sch8:2 | 10 | 10
Sch8:2(a) | (1) | 10(1)
Sch8:2(b) | (2) | 10(2)
Sch8:2(b) | 14 | 14
Sch8:3 | 14 | 14
Sch8:3(a) | (1) | 14(1)
Sch8:3(b) | (1) | 14(1)
Sch8:3(b) | 15 | 15
Sch8:4 | 15 | 15
Sch8:4 | (1) | 15(1)
Sch8:4 | 22 | 22
Sch8:5 | 22 | 22
Sch8:5(a) | (1) | 22(1)
Sch8:5(b) | (1) | 22(1)
Sch8:5(b) | 27 | 27
Sch8:6 | 27 | 27
Sch8:6(a) | (1) | 27(1)
Sch8:6(a) | (2) | 27(2)
Sch8:6(b) | (2) | 27(2)
Sch8:6(c) | (3) | 27(3)
Sch8:6(c) | 28 | 28
Sch8:7 | 28 | 28
Sch8:7 | (1) | 28(1)
Sch8:7 | 30 | 30
Sch8:8 | 30 | 30
Sch8:8(a) | (4) | 30(4)
Sch8:8(b) | (4) | 30(4)
Sch8:8(b) | 33 | 33
Sch8:9 | 33(b) | 33(b)
Sch8:9 | 34 | 34
Sch8:10 | 34(1) | 34(1)
Sch8:10 | (a) | 34(1)(a)
Sch8:10 | (b) | 34(1)(b)
Sch8:10 | 35 | 35
Sch8:11 | 35(2) | 35(2)
Sch8:11 | 46 | 46
Sch8:12 | 46(2)(b) | 46(2)(b)
Sch8:12 | 47 | 47
Sch8:13 | 47 | 47
Sch8:13(a) | (1) | 47(1)
Sch8:13(b) | (1) | 47(1)
Sch8:13(c) | (3) | 47(3)
Sch8:13(d) | (4) | 47(4)
Sch8:13(d) | 49 | 49
Sch8:14 | 49(1)(b)(iii) | 49(1)(b)(iii)
Sch8:14 | 62 | 62
Sch8:15 | 62 | 62
Sch8:15(a) | (b) | 62(b)
Sch8:15(b) | (b) | 62(b)
101 | Eighth | Sch8"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toTradeUnionsActMissing : Tree Ref := refs% "
Sch8:3(a) | (1) | 14(1) | text being amended
Sch8:3(b) | (1) | 14(1) | text being amended
Sch8:5(a) | (1) | 22(1) | text being amended
Sch8:5(b) | (1) | 22(1) | text being amended
101 | Eighth | Sch8 | text being amended"

theorem toTradeUnionsAct_checked : Checked provisions TradeUnionsAct.provisions toTradeUnionsAct toTradeUnionsActMissing :=
  checked TradeUnionsAct.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
Sch9:1 | 2 | 2
Sch9:2 | 2 | 2
Sch9:2(a) | 26(1) | 26(1)
Sch9:2(b) | 26(1) | 26(1)
Sch9:2(c) | 6 | Sch1:6
Sch9:2(c) | First | Sch1
Sch9:2(g) | 10(1)(c) | 10(1)(c)
Sch9:2(k) | 4 | 4
Sch9:3 | 4(1)(b) | 4(1)(b)
Sch9:3 | (5)(a)(i) | 4(5)(a)(i)
Sch9:3 | (b)(i) | 4(5)(b)(i)
Sch9:3 | 5 | 5
Sch9:4 | 5 | 5
Sch9:4 | 11 | 11
Sch9:5 | 11 | 11
Sch9:5(b) | (3) | 11(3)
Sch9:5(b) | 11A | 11A
Sch9:6 | 11 | 11
Sch9:6 | 10(1) | 10(1)
Sch9:6 | 12 | 12
Sch9:7 | 12 | 12
Sch9:7 | 24 | 24
Sch9:8 | 24(1) | 24(1)
Sch9:8(b) | 25 | 25
Sch9:9 | 25 | 25
Sch9:9(a) | (2) | 25(2)
Sch9:9(a) | (a) | 25(2)(a)
Sch9:9(a) | (b) | 25(2)(b)
Sch9:9(b) | (3)(a) | 25(3)(a)
Sch9:9(c) | (3) | 25(3)
Sch9:9(c) | (b) | 25(3)(b)
Sch9:9(d) | (5) | 25(5)
Sch9:9(d) | (a) | 25(5)(a)
Sch9:9(d) | (b) | 25(5)(b)
Sch9:9(d) | 26 | 26
Sch9:10 | 26 | 26
Sch9:10(a) | (2) | 26(2)
Sch9:10(b) | (3) | 26(3)
Sch9:10(c) | (3) | 26(3)
Sch9:10(d) | (4) | 26(4)
Sch9:10(e) | (4) | 26(4)
Sch9:10(f) | (5) | 26(5)
Sch9:10(g) | (5) | 26(5)
Sch9:10(g) | 18 | 18
Sch9:10(g) | 19 | 19
Sch9:10(g) | 21 | 21
Sch9:10(g) | 40 | 40
Sch9:10(g) | 43 | 43
Sch9:10(g) | 48 | 48
Sch9:10(g) | 49 | 49
Sch9:10(g) | 51 | 51
Sch9:10(g) | 52 | 52
Sch9:10(g) | 54 | 54
Sch9:10(g) | 58 | 58
Sch9:10(g) | 63 | 63
Sch9:10(g) | 16 | 16
Sch9:10(g) | 17 | 17
Sch9:10(g) | 27 | 27
Sch9:10(g) | 50(1)(b) | 50(1)(b)
Sch9:10(g) | 82 | 82
Sch9:10(g) | 27 | 27
Sch9:11 | 27(1) | 27(1)
Sch9:11(b) | 30 | 30
Sch9:12 | 30 | 30
Sch9:12(a) | (1)(a) | 30(1)(a)
Sch9:12(b) | (1)(b) | 30(1)(b)
Sch9:12(c) | (2)(a) | 30(2)(a)
Sch9:12(c) | (b) | 30(2)(b)
Sch9:12(d) | (2) | 30(2)
Sch9:12(d) | 31(8)(b) | 31(8)(b)
Sch9:12(d) | 34(1)(a) | 34(1)(a)
Sch9:12(e) | (3) | 30(3)
Sch9:12(f) | (4) | 30(4)
Sch9:12(g) | (4)(a) | 30(4)(a)
Sch9:12(h) | (5)(a) | 30(5)(a)
Sch9:12(i) | (5)(b) | 30(5)(b)
Sch9:12(i) | 31 | 31
Sch9:13 | 31 | 31
Sch9:13(a) | (1) | 31(1)
Sch9:13(b) | (11) | 31(11)
Sch9:13(b) | 34 | 34
Sch9:13(b) | 32 | 32
Sch9:14 | 32(2)(a) | 32(2)(a)
Sch9:14 | 33 | 33
Sch9:15 | 33 | 33
Sch9:15(a) | (1)(a) | 33(1)(a)
Sch9:15(a) | 4 | Part4
Sch9:15(a) | 4 | Part4
Sch9:15(b) | (1)(a)(i) | 33(1)(a)(i)
Sch9:15(c) | (1)(a)(ii) | 33(1)(a)(ii)
Sch9:15(d) | (1) | 33(1)
Sch9:15(d) | (c) | 33(1)(c)
Sch9:15(e) | (1) | 33(1)
Sch9:15(f) | (2) | 33(2)
Sch9:15(f) | 34 | 34
Sch9:16 | 34(1) | 34(1)
Sch9:16(a) | (a) | 34(1)(a)
Sch9:16(b) | (c) | 34(1)(c)
Sch9:17 | 3 | Part3
Sch9:17 | 2 | Part2
Sch9:17 | 18 | 18
Sch9:17 | 19 | 19
Sch9:17 | 20 | 20
Sch9:17 | 21 | 21
Sch9:17 | 23 | 23
Sch9:17 | 3 | 3
Sch9:17 | 13 | 13
Sch9:17 | 3 | Part3
Sch9:17 | 28 | 28
Sch9:17 | 29 | 29
Sch9:17 | First | Sch1
Sch9:17 | 7(3)(a) | 7(3)(a)
Sch9:17 | (b)(i) | 7(3)(b)(i)
Sch9:17 | Second | Sch2
Sch9:17 | Second | Sch2
Sch9:17 | Second | Sch2
Sch9:17 | Second | Sch2
Sch9:17 | 70 | 70
Sch9:17 | 41 | 41
Sch9:17 | 70 | 70
Sch9:17 | 41 | 41
Sch9:17 | 25(1) | 25(1)
Sch9:17 | 25(4) | 25(4)
Sch9:17 | 35 | 35
Sch9:18 | 35 | 35
Sch9:18(b) | (1) | 35(1)
Sch9:18(c) | (2) | 35(2)
Sch9:18(d) | (3) | 35(3)
Sch9:18(e) | (5) | 35(5)
Sch9:18(f) | (7) | 35(7)
Sch9:18(g) | (8) | 35(8)
Sch9:18(g) | 35A | 35A
Sch9:18(g) | 35B | 35B
Sch9:19 | 35 | 35
Sch9:19 | 35 | 35
Sch9:19 | 36 | 36
Sch9:19 | 3 | Part4Div3
Sch9:19 | 3 | Part4Div3
Sch9:19 | 4 | Part4
Sch9:19 | 37 | 37
Sch9:19 | 38 | 38
Sch9:19 | 40 | 40
Sch9:19 | 41 | 41
Sch9:19 | 42 | 42
Sch9:19 | 43 | 43
Sch9:19 | 48 | 48
Sch9:19 | 49 | 49
Sch9:19 | 51 | 51
Sch9:19 | 63 | 63
Sch9:19 | 64 | 64
Sch9:19 | 64(1)(b)(ii) | 64(1)(b)(ii)
Sch9:19 | First | Sch1
Sch9:19 | 39 | 39
Sch9:20 | 39 | 39
Sch9:20(a) | (1) | 39(1)
Sch9:20(b) | (2) | 39(2)
Sch9:20(c) | (3)(b) | 39(3)(b)
Sch9:20(d) | (4) | 39(4)
Sch9:20(d) | 44 | 44
Sch9:21 | 44 | 44
Sch9:21 | 45 | 45
Sch9:22 | 45 | 45
Sch9:22(b) | (a) | 45(a)
Sch9:22(b) | 4 | Part4
Sch9:23 | 4 | Part4
Sch9:23 | 35(3)(b) | 35(3)(b)
Sch9:23 | 41(2)(a) | 41(2)(a)
Sch9:23 | 82 | 82
Sch9:23 | 46 | 46
Sch9:23 | 46(2) | 46(2)
Sch9:23 | 18 | 18
Sch9:23 | 60 | 60
Sch9:23 | 60 | 60
Sch9:23 | 82 | 82
Sch9:23 | 18 | 18
Sch9:23 | 3 | Part4Div3
Sch9:23 | 50 | 50
Sch9:24 | 50 | 50
Sch9:24(a) | (1) | 50(1)
Sch9:24(b) | (1)(b) | 50(1)(b)
Sch9:24(c) | (2) | 50(2)
Sch9:24(c) | (b) | 50(2)(b)
Sch9:24(c) | 36(2)(b) | 36(2)(b)
Sch9:24(c) | 68 | 68
Sch9:25 | 68(1) | 68(1)
Sch9:25(a) | (a) | 68(1)(a)
Sch9:25(a) | (h) | 68(1)(h)
Sch9:25(b) | (b) | 68(1)(b)
Sch9:25(c) | (b) | 68(1)(b)
Sch9:25(c) | 70 | 70
Sch9:26 | 70 | 70
Sch9:26 | 21 | 21
Sch9:26 | 21 | 21
Sch9:26 | 82 | 82
Sch9:27 | 82(2) | 82(2)
Sch9:27 | (j) | 82(2)(j)
Sch9:27 | First | Sch1
Sch9:28 | First | Sch1
Sch9:28 | the Schedule | Sch1
Sch9:28 | Second | Sch2
Sch9:29 | Second | Sch2
Sch9:29 | the Schedule | Sch1
Sch9:29 | Fourth | Sch4
Sch9:30 | Fourth | Sch4
Sch9:30 | the Schedule | Sch1
Sch9:30 | 3(1) | Sch1:3(1)
Sch9:30 | First | Sch1
Sch9:30 | 3(1) | Sch1:3(1)
Sch9:30 | First | Sch1
Sch9:30 | Fifth | Sch5
Sch9:30 | Sixth | Sch6
Sch9:31 | Fourth | Sch4
Sch9:31 | 2 | 2
Sch9:31 | 2 | Part2
Sch9:31 | Fourth | Sch4
Sch9:31 | Fourth | Sch4
29(4) | 2 | 2
102 | Ninth | Sch9"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toWorkInjuryCompensationActMissing : Tree Ref := refs% "
Sch9:5(b) | 11A | 11A | text being amended
Sch9:18(g) | 35A | 35A | text being amended
Sch9:18(g) | 35B | 35B | text being amended
Sch9:30 | Fifth | Sch5 | text being amended
Sch9:30 | Sixth | Sch6 | text being amended
102 | Ninth | Sch9 | text being amended"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct toWorkInjuryCompensationActMissing :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- To Active Mobility Act 2017. -/
noncomputable def toActiveMobilityAct : Tree Ref := refs% "
Sch9:31 | 2(1) | 2(1)"

theorem toActiveMobilityAct_checked : Checked provisions ActiveMobilityAct.provisions toActiveMobilityAct .nil :=
  checked ActiveMobilityAct.sorted (by decide +kernel)

/-- To Workplace Safety and Health Act 2006. -/
noncomputable def toWorkplaceSafetyAndHealthAct : Tree Ref := refs% "
Sch10 | 4 | 4
Sch10:1 | 4(1) | 4(1)
Sch10:1(a) | (a) | 4(1)(a)
Sch10:1(g) | 10 | 10
Sch10:2 | 10(a) | 10(a)
Sch10:2 | (iv) | 10(a)(iv)
Sch10:2 | 12A | 12A
Sch10:3 | 12 | 12
Sch10:3 | 15 | 15
Sch10:4 | 15(1)(b) | 15(1)(b)
Sch10:4(b) | 18 | 18
Sch10:5 | 18 | 18
Sch10:5(b) | (2) | 18(2)
Sch10:5(b) | 21 | 21
Sch10:5(c) | (5) | 18(5)
Sch10:5(c) | 27 | 27
Sch10:6 | 27(1) | 27(1)
Sch10:6 | 65 | 65
Sch10:7 | 65 | 65
Sch10:7(a) | (2)(v) | 65(2)(v)
Sch10:7(a) | (w) | 65(2)(w)
Sch10:7(b) | (4) | 65(4)
103 | Tenth | Sch10"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toWorkplaceSafetyAndHealthActMissing : Tree Ref := refs% "
Sch10:2 | 12A | 12A | text being amended
103 | Tenth | Sch10 | text being amended"

theorem toWorkplaceSafetyAndHealthAct_checked : Checked provisions WorkplaceSafetyAndHealthAct.provisions toWorkplaceSafetyAndHealthAct toWorkplaceSafetyAndHealthActMissing :=
  checked WorkplaceSafetyAndHealthAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
15(2)(b) | 105 | 105
15(2)(b) | 107 | 107
15(2)(b) | 108 | 108
15(3)(a) | 107(1) | 107(1)
15(3)(a) | 115 | 115
16(2) | 203(1)(a) | 203(1)(a)
16(2) | (h) | 203(1)(h)
16(2) | 203(1)(h) | 203(1)(h)
16(2) | 203(1)(i) | 203(1)(i)
16(6)(a) | 203(1)(a) | 203(1)(a)
16(6)(a) | (b) | 203(1)(b)
16(6)(a) | (c) | 203(1)(c)
16(6)(a) | (d) | 203(1)(d)
16(6)(a) | (e) | 203(1)(e)
16(6)(a) | (g) | 203(1)(g)
16(6)(a) | (h) | 203(1)(h)
16(6)(c) | 203(5) | 203(5)
17(1) | 288(1) | 288(1)
17(2) | 296(1)(a) | 296(1)(a)
17(2) | (g) | 296(1)(g)
17(2) | 296(1)(g) | 296(1)(g)
17(2) | 296(1)(h) | 296(1)(h)
17(4) | 28 | 28
18(2) | 352(1)(a) | 352(1)(a)
18(2) | (g) | 352(1)(g)
18(2) | 352(1)(g) | 352(1)(g)
18(2) | 352(1)(h) | 352(1)(h)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Singapore Labour Foundation Act 1977. -/
noncomputable def toSingaporeLabourFoundationAct : Tree Ref := refs% "
59(3) | 3 | 3
120 | 4 | 4
120(a) | (a) | 4(a)
120(a) | (b) | 4(b)
120(a) | (d) | 4(d)
120(b) | (c)(i) | 4(c)(i)
120(b) | (ii) | 4(c)(ii)
120(c) | (f) | 4(f)
120(d) | (g) | 4(g)"

theorem toSingaporeLabourFoundationAct_checked : Checked provisions SingaporeLabourFoundationAct.provisions toSingaporeLabourFoundationAct .nil :=
  checked SingaporeLabourFoundationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
59(4) | 6 | 6
106 | 4(1) | 4(1)
106(a) | (d) | 4(1)(d)
106(b) | (d) | 4(1)(d)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
83(1)(a) | 364 | 364"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
88(6) | 2(1) | 2(1)
111(a) | 2(1) | 2(1)
111(a) | (d) | 2(1)(d)
111(a) | (e) | 2(1)(e)
111(b) | 11(2) | 11(2)
111(c) | Fifth | Sch5
111(d) | Fifth | Sch5"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
104 | 4(1) | 4(1)
104 | (j) | 4(1)(j)"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
105(a) | 2(1) | 2(1)
105(b) | 2 | 2
105(b) | (1) | 2(1)
105(c) | 9A(6) | 9A(6)
105(c) | 12B(20) | 12B(20)
105(c) | 12F(4) | 12F(4)
105(c) | 12I(5) | 12I(5)
105(d) | 12A(9) | 12A(9)
105(e) | 12AB(4) | 12AB(4)
105(f) | 12HA(8) | 12HA(8)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Co-Operative Societies Act 1979. -/
noncomputable def toCoOperativeSocietiesAct : Tree Ref := refs% "
107(a) | 2(1) | 2(1)
107(b) | 2(1) | 2(1)
107(c) | 2(1) | 2(1)
107(d) | 38 | 38
107(e) | 39(1)(b) | 39(1)(b)
107(f) | 39(2) | 39(2)
107(g) | 44(2)(b) | 44(2)(b)
107(h) | 5(2) | 5(2)
107(h) | 7(1)(b)(ii) | 7(1)(b)(ii)
107(h) | 43(3) | 43(3)
107(h) | 83(2)(b)(ii) | 83(2)(b)(ii)"

theorem toCoOperativeSocietiesAct_checked : Checked provisions CoOperativeSocietiesAct.provisions toCoOperativeSocietiesAct .nil :=
  checked CoOperativeSocietiesAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
108 | 24 | 24
108(a) | (1) | 24(1)
108(a) | (f) | 24(1)(f)
108(a) | (g) | 24(1)(g)
108(b) | (4) | 24(4)
108(b) | (b) | 24(4)(b)
108(c) | (6) | 24(6)
108(d) | (7) | 24(7)
108(d) | (a) | 24(7)(a)
108(e) | (7) | 24(7)"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
108(c) | 118(17) | 118(17)"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Extradition Act 1968. -/
noncomputable def toExtraditionAct : Tree Ref := refs% "
109 | First | Sch1
109 | 2 | Part2"

theorem toExtraditionAct_checked : Checked provisions ExtraditionAct.provisions toExtraditionAct .nil :=
  checked ExtraditionAct.sorted (by decide +kernel)

/-- To Limited Partnerships Act 2008. -/
noncomputable def toLimitedPartnershipsAct : Tree Ref := refs% "
112 | 2(1) | 2(1)
112 | (d) | 2(1)(d)
112 | (e) | 2(1)(e)"

theorem toLimitedPartnershipsAct_checked : Checked provisions LimitedPartnershipsAct.provisions toLimitedPartnershipsAct .nil :=
  checked LimitedPartnershipsAct.sorted (by decide +kernel)

/-- To Maintenance of Religious Harmony Act 1990. -/
noncomputable def toMaintenanceOfReligiousHarmonyAct : Tree Ref := refs% "
113 | 2 | 2"

theorem toMaintenanceOfReligiousHarmonyAct_checked : Checked provisions MaintenanceOfReligiousHarmonyAct.provisions toMaintenanceOfReligiousHarmonyAct .nil :=
  checked MaintenanceOfReligiousHarmonyAct.sorted (by decide +kernel)

/-- To Motor Vehicles (Third-Party Risks and Compensation) Act 1960. -/
noncomputable def toMotorVehiclesThirdPartyRisksAndCompensationAct : Tree Ref := refs% "
114 | 4 | 4
114(a) | (4) | 4(4)
114(a) | (a) | 4(4)(a)
114(b) | (4) | 4(4)"

theorem toMotorVehiclesThirdPartyRisksAndCompensationAct_checked : Checked provisions MotorVehiclesThirdPartyRisksAndCompensationAct.provisions toMotorVehiclesThirdPartyRisksAndCompensationAct .nil :=
  checked MotorVehiclesThirdPartyRisksAndCompensationAct.sorted (by decide +kernel)

/-- To Mutual Benefit Organisations Act 1960. -/
noncomputable def toMutualBenefitOrganisationsAct : Tree Ref := refs% "
115 | 48(1) | 48(1)"

theorem toMutualBenefitOrganisationsAct_checked : Checked provisions MutualBenefitOrganisationsAct.provisions toMutualBenefitOrganisationsAct .nil :=
  checked MutualBenefitOrganisationsAct.sorted (by decide +kernel)

/-- To Public Entertainments Act 1958. -/
noncomputable def toPublicEntertainmentsAct : Tree Ref := refs% "
117 | First | Sch1"

theorem toPublicEntertainmentsAct_checked : Checked provisions PublicEntertainmentsAct.provisions toPublicEntertainmentsAct .nil :=
  checked PublicEntertainmentsAct.sorted (by decide +kernel)

/-- To Requisition of Resources Act 1985. -/
noncomputable def toRequisitionOfResourcesAct : Tree Ref := refs% "
118 | 27 | 27
118(a) | (2)(b) | 27(2)(b)
118(b) | (2) | 27(2)
118(b) | (b) | 27(2)(b)
118(c) | (4) | 27(4)
118(d) | (4) | 27(4)
118(e) | (6) | 27(6)"

theorem toRequisitionOfResourcesAct_checked : Checked provisions RequisitionOfResourcesAct.provisions toRequisitionOfResourcesAct .nil :=
  checked RequisitionOfResourcesAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
119 | 110B | 110B"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Societies Act 1966. -/
noncomputable def toSocietiesAct : Tree Ref := refs% "
121 | 2 | 2
121 | (d) | 2(d)"

theorem toSocietiesAct_checked : Checked provisions SocietiesAct.provisions toSocietiesAct .nil :=
  checked SocietiesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:2(b)(ii) | Order 2021 | subsidiary
Sch9:9(a) | 35(1)(b) | earlierLaw
Sch9:9(d) | 35(1)(a) | earlierLaw
Sch9:17 | 35(1)(b) | earlierLaw
Sch9:17 | 35(1)(a) | earlierLaw
110(a) | 3(1) | notHeld
110(b) | 29 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch4:2(d) | (3) | quotedText
Sch4:2(d) | (3) | quotedText
Sch4:2(d) | (3A) | quotedText
Sch4:2(e) | (3) | quotedText
Sch4:2(e) | (3A) | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(f) | (3A) | quotedText
Sch4:2(f) | (3B) | quotedText
Sch4:2(f) | 8A | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(f) | 8A | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(f) | (3) | quotedText
Sch4:2(h) | (3AA) | quotedText
Sch4:2(i) | (3)(d) | quotedText
Sch4:2(i) | (e) | quotedText
Sch4:2(i) | (f) | quotedText
Sch4:2(i) | 8A(3) | quotedText
Sch4:2(i) | (5) | quotedText
Sch4:2(i) | (a) | quotedText
Sch4:2(i) | (b) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (5) | quotedText
Sch4:4 | (6) | quotedText
Sch4:4 | (1) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (2) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (7)(a) | quotedText
Sch4:4 | (1) | quotedText
Sch4:4 | (2) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (1) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (2) | quotedText
Sch4:4 | (2) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (7)(a) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (8)(d) | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | Fourth | quotedText
Sch4:4 | (3)(b) | quotedText
Sch4:4 | (6) | quotedText
Sch4:5 | (1) | quotedText
Sch4:6(a) | 8A | quotedText
Sch4:7 | 8A | quotedText
Sch4:12(b) | (b) | quotedText
Sch4:14 | 8A | quotedText
Sch4:18(b) | 5(ebb)(i) | quotedText
Sch4:19 | 8A | quotedText
Sch4:19 | 2 | quotedText
Sch4:19 | 2 | quotedText
Sch4:19 | 5 | quotedText
Sch4:19 | 8 | quotedText
Sch4:19 | 2 | quotedText
Sch4:19 | (a) | quotedText
Sch4:19 | (b) | quotedText
Sch4:19 | (1) | quotedText
Sch4:19 | (1) | quotedText
Sch4:19 | 4(1) | quotedText
Sch4:19 | 6 | quotedText
Sch4:19 | 7 | quotedText
Sch4:19 | 4(1) | quotedText
Sch4:19 | 8A(7)(b) | quotedText
Sch4:19 | 4(1) | quotedText
Sch4:19 | 8A(7)(b) | quotedText
Sch4:19 | 5 | quotedText
Sch4:19 | 6 | quotedText
Sch4:19 | 7 | quotedText
Sch4:19 | 8A(7)(a) | quotedText
Sch4:19 | 8A(3)(b) | quotedText
Sch4:19 | 8A(2) | quotedText
Sch4:19 | 8A(6) | quotedText
Sch4:19 | (a) | quotedText
Sch4:19 | 15 | quotedText
Sch4:19 | 18 | quotedText
Sch4:19 | 16 | quotedText
Sch4:19 | 17 | quotedText
Sch4:19 | 18 | quotedText
Sch4:19 | 17 | quotedText
Sch4:19 | 18 | quotedText
Sch4:19 | 18 | quotedText
Sch5:1(a) | Fourth | quotedText
Sch5:3(1) | 8A | quotedText
Sch5:4(2) | (1)(b) | quotedText
Sch5:5(1) | 8A(1) | quotedText
Sch5:6(1)(a) | 8A(1) | quotedText
Sch5:6(1)(b) | (iv) | quotedText
Sch5:7(1)(c) | (6) | quotedText
Sch5:7(1)(c) | (10B) | quotedText
Sch5:7(1)(f) | (g) | quotedText
Sch5:7(1)(f) | (g) | quotedText
Sch5:7(1)(f) | (A) | quotedText
Sch5:7(1)(f) | (g) | quotedText
Sch5:7(1)(g) | (10B) | quotedText
Sch5:7(1)(g) | (ga) | quotedText
Sch5:7(1)(g) | (ha) | quotedText
Sch5:7(1)(g) | (ha) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga)(i) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (i) | quotedText
Sch5:7(1)(j) | (ii) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga)(ii) | quotedText
Sch5:7(1)(j) | (6) | quotedText
Sch5:7(1)(j) | (10) | quotedText
Sch5:7(1)(j) | (2)(ga)(iii) | quotedText
Sch5:7(1)(j) | (6) | quotedText
Sch5:7(1)(j) | (9) | quotedText
Sch5:7(1)(j) | (2)(ga)(ii) | quotedText
Sch5:7(1)(j) | (2)(ga)(iii) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (i) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (ha) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (ha) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (2)(ha) | quotedText
Sch5:7(1)(j) | (2)(ha) | quotedText
Sch5:7(1)(j) | (2)(ga) | quotedText
Sch5:7(1)(j) | (b) | quotedText
Sch5:7(1)(j) | (c) | quotedText
Sch5:7(1)(j) | (2)(ha) | quotedText
Sch5:7(2) | (1) | quotedText
Sch5:7(2) | (f) | quotedText
Sch5:7(3) | (1)(f) | quotedText
Sch6:3(e) | (3) | quotedText
Sch6:3(e) | (3)(a) | quotedText
Sch6:3(f) | (3) | quotedText
Sch6:3(f) | (3)(b) | quotedText
Sch6:13(c) | (a)(i) | quotedText
Sch6:13(c) | (ii) | quotedText
Sch6:13(d) | (5)(a)(i) | quotedText
Sch6:13(d) | (ii) | quotedText
Sch6:13(f) | (6)(b) | quotedText
Sch6:13(f) | (6) | quotedText
Sch6:13(f) | (6) | quotedText
Sch6:13(f) | (6) | quotedText
Sch6:21(b) | 8A | quotedText
Sch6:22 | (i) | unreadable
Sch6:22 | 77I | quotedText
Sch6:22 | (1) | quotedText
Sch6:22 | 77I | quotedText
Sch6:22 | (3) | quotedText
Sch6:22 | (5) | quotedText
Sch6:22 | (5) | quotedText
Sch6:22 | (5) | quotedText
Sch6:22 | (5) | quotedText
Sch6:22 | (9) | quotedText
Sch6:22 | (1) | quotedText
Sch6:22 | (2) | quotedText
Sch6:22 | (11) | quotedText
Sch6:22 | (1) | quotedText
Sch6:22 | (7) | quotedText
Sch6:22 | (7) | quotedText
Sch6:22 | (11) | quotedText
Sch6:22 | (2) | quotedText
Sch6:22 | (10) | quotedText
Sch6:22 | (i) | quotedText
Sch6:22 | (ii) | quotedText
Sch6:22 | 77A | quotedText
Sch6:22 | 77A | quotedText
Sch6:22 | (1) | quotedText
Sch6:22 | (2) | quotedText
Sch6:22 | (1)(a) | quotedText
Sch6:22 | (b) | quotedText
Sch6:22 | (3) | quotedText
Sch6:22 | (3) | quotedText
Sch8:2(a) | (1) | quotedText
Sch8:2(b) | (1) | quotedText
Sch8:3(b) | (1) | quotedText
Sch8:3(b) | (i) | quotedText
Sch8:4 | (1) | quotedText
Sch8:4 | (i) | quotedText
Sch8:4 | (1B) | quotedText
Sch8:4 | (1B)(a)(i) | quotedText
Sch8:4 | (ii) | quotedText
Sch8:4 | (1A)(b) | quotedText
Sch8:4 | (a)(i) | quotedText
Sch8:4 | (a)(ii) | quotedText
Sch8:5(b) | (1) | quotedText
Sch8:6(c) | (2A) | quotedText
Sch8:7 | (1) | quotedText
Sch8:8(a) | (5) | quotedText
Sch8:13(a) | (1A) | quotedText
Sch8:13(b) | (1) | quotedText
Sch8:13(b) | (1)(c) | quotedText
Sch8:13(b) | (1)(f) | quotedText
Sch9:2(c) | 6(1)(b) | quotedText
Sch9:2(c) | 3 | quotedText
Sch9:2(c) | Fifth | quotedText
Sch9:2(c) | 6(1)(a) | quotedText
Sch9:2(c) | 3 | quotedText
Sch9:2(c) | Fifth | quotedText
Sch9:2(d) | 31(1)(a) | quotedText
Sch9:2(d) | 31(1)(b) | quotedText
Sch9:2(h) | 6(2) | quotedText
Sch9:2(h) | 3 | quotedText
Sch9:2(h) | Fifth | quotedText
Sch9:6 | 34G(1) | quotedText
Sch9:9(a) | (1) | quotedText
Sch9:9(a) | 34P(1) | quotedText
Sch9:9(d) | (4) | quotedText
Sch9:9(d) | 34P(4) | quotedText
Sch9:10(d) | (3) | quotedText
Sch9:10(d) | (3) | quotedText
Sch9:10(e) | 47C(4) | quotedText
Sch9:10(e) | (3) | quotedText
Sch9:10(e) | 34O(2) | quotedText
Sch9:10(f) | (3) | quotedText
Sch9:10(g) | (3) | quotedText
Sch9:10(g) | 34B | quotedText
Sch9:10(g) | 35B | quotedText
Sch9:10(g) | 34J | quotedText
Sch9:12(d) | (2B) | quotedText
Sch9:12(d) | (2A) | quotedText
Sch9:12(d) | (a) | quotedText
Sch9:12(d) | (1)(b) | quotedText
Sch9:12(d) | (2A)(b) | quotedText
Sch9:12(d) | (1) | quotedText
Sch9:12(d) | (2A) | quotedText
Sch9:12(d) | (1) | quotedText
Sch9:12(d) | (2A) | quotedText
Sch9:12(d) | (1) | quotedText
Sch9:12(d) | (2A) | quotedText
Sch9:12(e) | (3)(d) | quotedText
Sch9:12(e) | (3) | quotedText
Sch9:12(e) | (3) | quotedText
Sch9:12(e) | (3) | quotedText
Sch9:12(f) | (1) | quotedText
Sch9:13(a) | (1) | quotedText
Sch9:13(b) | (8)(a) | quotedText
Sch9:13(b) | (6) | quotedText
Sch9:15(a) | 3A | quotedText
Sch9:15(d) | (1A) | quotedText
Sch9:15(e) | (1)(c) | quotedText
Sch9:15(e) | (1)(a) | quotedText
Sch9:15(e) | (1)(a) | quotedText
Sch9:15(f) | (1)(c)(ii) | quotedText
Sch9:15(f) | (1A)(a)(ii) | quotedText
Sch9:15(f) | (b)(ii) | quotedText
Sch9:16(b) | 3A | quotedText
Sch9:17 | 1(3) | quotedText
Sch9:17 | 1 | quotedText
Sch9:17 | Fifth | quotedText
Sch9:17 | (i) | unreadable
Sch9:17 | (i) | unreadable
Sch9:17 | Fifth | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | 34E | quotedText
Sch9:17 | 1 | quotedText
Sch9:17 | Sixth | quotedText
Sch9:17 | 2 | quotedText
Sch9:17 | Sixth | quotedText
Sch9:17 | (A) | quotedText
Sch9:17 | (B) | quotedText
Sch9:17 | (2)(a)(i) | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | (3) | quotedText
Sch9:17 | (4) | quotedText
Sch9:17 | (5) | quotedText
Sch9:17 | 34H | quotedText
Sch9:17 | (1)(c) | quotedText
Sch9:17 | (3) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | 34G(1)(a) | quotedText
Sch9:17 | (b) | quotedText
Sch9:17 | (c) | quotedText
Sch9:17 | 34G(1)(a) | quotedText
Sch9:17 | (b) | quotedText
Sch9:17 | (c) | quotedText
Sch9:17 | 34G(1)(a) | quotedText
Sch9:17 | (b) | quotedText
Sch9:17 | (c) | quotedText
Sch9:17 | 34G(1) | quotedText
Sch9:17 | 11A | quotedText
Sch9:17 | 34D | quotedText
Sch9:17 | 34F | quotedText
Sch9:17 | 34G | quotedText
Sch9:17 | 34H | quotedText
Sch9:17 | Fifth | quotedText
Sch9:17 | (1)(b) | quotedText
Sch9:17 | 34G(1) | quotedText
Sch9:17 | 5 | quotedText
Sch9:17 | Fifth | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | 35B | quotedText
Sch9:17 | (5) | quotedText
Sch9:17 | (5) | quotedText
Sch9:17 | Fifth | quotedText
Sch9:17 | (2) | quotedText
Sch9:17 | (1)(b) | quotedText
Sch9:17 | (3) | quotedText
Sch9:17 | 35B | quotedText
Sch9:17 | (6) | quotedText
Sch9:17 | (6) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | 34O(1) | quotedText
Sch9:17 | (1)(b) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | (1) | quotedText
Sch9:17 | 34O | quotedText
Sch9:17 | (4)(b) | quotedText
Sch9:17 | (4) | quotedText
Sch9:17 | (4) | quotedText
Sch9:17 | (4) | quotedText
Sch9:18(e) | (2A)(a) | quotedText
Sch9:18(e) | (a) | quotedText
Sch9:18(e) | (b) | quotedText
Sch9:18(e) | (c) | quotedText
Sch9:18(e) | (a) | quotedText
Sch9:18(e) | (6) | quotedText
Sch9:19 | 2A | quotedText
Sch9:19 | 35B | quotedText
Sch9:19 | (2) | quotedText
Sch9:19 | (3) | quotedText
Sch9:19 | 35B | quotedText
Sch9:19 | 47H(b) | quotedText
Sch9:19 | 50(2)(ba) | quotedText
Sch9:19 | (1)(a) | quotedText
Sch9:19 | (1)(a) | quotedText
Sch9:19 | Fifth | quotedText
Sch9:20(b) | (1) | quotedText
Sch9:22(b) | 2A | quotedText
Sch9:23 | 2 | severalDivisions
Sch9:23 | 2A | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (a) | quotedText
Sch9:23 | (b) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | 35B | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | Fifth | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | 47D(5) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | 47C | quotedText
Sch9:23 | 34E | quotedText
Sch9:23 | 47B | quotedText
Sch9:23 | 34E | quotedText
Sch9:23 | 47B(3) | quotedText
Sch9:23 | (1) (Z) | quotedText
Sch9:23 | (1)(a) | quotedText
Sch9:23 | (1)(a) | quotedText
Sch9:23 | (1)(a) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | 34B | quotedText
Sch9:23 | (4) | quotedText
Sch9:23 | 47F | quotedText
Sch9:23 | (7) | quotedText
Sch9:23 | 47E | quotedText
Sch9:23 | (4) | quotedText
Sch9:23 | 47E | quotedText
Sch9:23 | (6) | quotedText
Sch9:23 | 47B(3) | quotedText
Sch9:23 | 47B(3) | quotedText
Sch9:23 | (1) | quotedText
Sch9:23 | (i) | quotedText
Sch9:23 | (2)(a)(ii) | quotedText
Sch9:23 | (2)(a)(ii) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | 35B | quotedText
Sch9:23 | (a) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | 47C(1)(a) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | 47C(1)(a) | quotedText
Sch9:23 | 47C(3) | quotedText
Sch9:23 | 47C(1) | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | 47C(7) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | 35B | quotedText
Sch9:23 | (a) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | 47C(7) | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | 47C(7) | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | 47C(7) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | (9)(b)(ii) | quotedText
Sch9:23 | (9)(b) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (5) | quotedText
Sch9:23 | (9)(b) | quotedText
Sch9:23 | 47B(5) | quotedText
Sch9:23 | 34B | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | (7) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | 47C(2) (Y) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | 47C(6) | quotedText
Sch9:23 | (a) | quotedText
Sch9:23 | 47C(7) | quotedText
Sch9:23 | (3) | quotedText
Sch9:23 | (a) | quotedText
Sch9:23 | (1) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | 47C(4) | quotedText
Sch9:23 | 47E(3) | quotedText
Sch9:23 | 47E(9)(b) | quotedText
Sch9:23 | 47B(2) | quotedText
Sch9:23 | 35B | quotedText
Sch9:23 | 47B(3) | quotedText
Sch9:23 | (1) | quotedText
Sch9:23 | (i) | quotedText
Sch9:23 | (2) | quotedText
Sch9:23 | (2)(a)(i) | quotedText
Sch9:23 | (ii) | quotedText
Sch9:23 | (b)(i) | quotedText
Sch9:24(c) | 35B | quotedText
Sch9:25(b) | (i) | quotedText
Sch9:25(b) | (ii) | quotedText
Sch9:25(c) | (a) | quotedText
Sch9:25(c) | (b) | quotedText
Sch9:26 | 34B | quotedText
Sch9:30 | 3(1) | quotedText
Sch9:30 | 3 | quotedText
Sch9:30 | Fifth | quotedText
Sch9:31 | 34A | quotedText
Sch9:31 | 34K | quotedText
Sch9:31 | 34M(1) | quotedText
Sch9:31 | 34N(1) | quotedText
Sch9:31 | 47B(3)(a) | quotedText
Sch9:31 | (3) | quotedText
Sch9:31 | (b) | quotedText
Sch9:31 | (b) | quotedText
Sch9:31 | (c) | quotedText
Sch9:31 | (a) | quotedText
Sch9:31 | (a) | quotedText
Sch9:31 | 2 | quotedText
Sch9:31 | 2 | quotedText
Sch9:31 | (2) | quotedText
Sch9:31 | (3) | quotedText
Sch9:31 | (1) | quotedText
Sch9:31 | (2) | quotedText
Sch9:31 | 2 | quotedText
Sch9:31 | 3 | quotedText
Sch9:31 | (1) | quotedText
Sch9:31 | (1) | quotedText
Sch9:31 | (2) | quotedText
Sch9:31 | (3) | quotedText
Sch9:31 | (i) | quotedText
Sch9:31 | (1)(c)(i) | quotedText
Sch9:31 | (4) | quotedText
Sch9:31 | (3) | quotedText
Sch9:31 | (a) | quotedText
Sch10:3 | (1) | quotedText
109 | 8A(2) | quotedText
110(a) | (c) | quotedText
110(a) | (ii) | quotedText
110(a) | (iii) | quotedText
111(c) | 76 | quotedText
111(c) | (2) | quotedText
111(c) | (2A) | quotedText
111(c) | (1)(b) | quotedText
111(c) | (c) | quotedText
111(c) | (2)(a) | quotedText
111(c) | (b) | quotedText
111(c) | (1)(b) | quotedText
111(c) | (c) | quotedText
111(d) | 76 | quotedText
111(d) | 76(1)(a) | quotedText
111(d) | (f) | quotedText
111(d) | 76(1)(f) | quotedText
111(d) | 76(1)(g) | quotedText
111(d) | (2)(a) | quotedText
111(d) | (2) | quotedText
111(d) | 76(1)(a) | quotedText
111(d) | (b) | quotedText
111(d) | (c) | quotedText
111(d) | (e) | quotedText
111(d) | (f) | quotedText
111(d) | (2)(a) | quotedText
111(d) | (c) | quotedText
111(d) | (5) | quotedText
111(d) | 76(6) | quotedText
113 | (h) | quotedText
114(b) | (4) | quotedText
117 | 3(d) | quotedText
118(c) | (2)(a) | quotedText
118(c) | (b) | quotedText
118(c) | (2)(a) | quotedText
118(c) | (b) | quotedText
118(c) | (ba) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1220, 1054, 21, 7, 517⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPointToPointPassengerTransportIndustryAct.size + toCentralProvidentFundAct.size + toIncomeTaxAct.size + toIndustrialRelationsAct.size + toEmploymentAct.size + toPenalCode.size + toTradeDisputesAct.size + toTradeUnionsAct.size + toWorkInjuryCompensationAct.size + toActiveMobilityAct.size + toWorkplaceSafetyAndHealthAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toSingaporeLabourFoundationAct.size + toCompaniesAct.size + toCriminalProcedureCode.size + toLimitedLiabilityPartnershipsAct.size + toBusinessNamesRegistrationAct.size + toChildDevelopmentCoSavingsAct.size + toCoOperativeSocietiesAct.size + toEnlistmentAct.size + toSingaporeArmedForcesAct.size + toExtraditionAct.size + toLimitedPartnershipsAct.size + toMaintenanceOfReligiousHarmonyAct.size + toMotorVehiclesThirdPartyRisksAndCompensationAct.size + toMutualBenefitOrganisationsAct.size + toPublicEntertainmentsAct.size + toRequisitionOfResourcesAct.size + toRoadTrafficAct.size + toSocietiesAct.size, ownMissing.size + toCentralProvidentFundActMissing.size + toIncomeTaxActMissing.size + toIndustrialRelationsActMissing.size + toTradeDisputesActMissing.size + toTradeUnionsActMissing.size + toWorkInjuryCompensationActMissing.size + toWorkplaceSafetyAndHealthActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPointToPointPassengerTransportIndustryAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toPenalCode_checked
#print axioms toTradeDisputesAct_checked
#print axioms toTradeUnionsAct_checked
#print axioms toWorkInjuryCompensationAct_checked
#print axioms toActiveMobilityAct_checked
#print axioms toWorkplaceSafetyAndHealthAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toSingaporeLabourFoundationAct_checked
#print axioms toCompaniesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toCoOperativeSocietiesAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toExtraditionAct_checked
#print axioms toLimitedPartnershipsAct_checked
#print axioms toMaintenanceOfReligiousHarmonyAct_checked
#print axioms toMotorVehiclesThirdPartyRisksAndCompensationAct_checked
#print axioms toMutualBenefitOrganisationsAct_checked
#print axioms toPublicEntertainmentsAct_checked
#print axioms toRequisitionOfResourcesAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toSocietiesAct_checked

end Law.PlatformWorkersAct2024
