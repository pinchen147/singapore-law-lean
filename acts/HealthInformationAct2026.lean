import Law
import Tables.HealthInformationAct2026
import Tables.HealthProductsAct
import Tables.MedicinesAct
import Tables.BiologicalAgentsAndToxinsAct
import Tables.ControlOfVectorsAndPesticidesAct
import Tables.CoronersAct
import Tables.EnvironmentalPublicHealthAct
import Tables.ImmigrationAct
import Tables.InfectiousDiseasesAct
import Tables.SaleOfFoodAct
import Tables.RoadTrafficAct
import Tables.CivilDefenceAct
import Tables.EnlistmentAct
import Tables.AlliedHealthProfessionsAct
import Tables.DentalRegistrationAct
import Tables.MedicalRegistrationAct
import Tables.NursesAndMidwivesAct
import Tables.PharmacistsRegistrationAct
import Tables.CriminalProcedureCode
import Tables.StateCourtsAct
import Tables.MentalHealthCareAndTreatmentAct
import Tables.PrisonsAct
import Tables.ProtectionFromHarassmentAct
import Tables.AdoptionOfChildrenAct2022
import Tables.ChildrenAndYoungPersonsAct
import Tables.VulnerableAdultsAct
import Tables.WomensCharter
import Tables.TownCouncilsAct
import Tables.SingaporeArmedForcesAct
import Tables.PlatformWorkersAct2024
import Tables.PersonalDataProtectionAct
import Tables.MentalCapacityAct
import Tables.CybersecurityAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.HumanOrganTransplantAct
/-! Health Information Act 2026. Act 1 of 2026. 891 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HealthInformationAct2026

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 12 | 12
Sch2 | 18(1)(a)(i) | 18(1)(a)(i)
Sch2 | 19(1)(c) | 19(1)(c)
Sch2:1 | 6 | 6
Sch3 | 19(3) | 19(3)
Sch4 | 47 | 47
Sch4 | 51(1)(a) | 51(1)(a)
Sch4 | (2)(c) | 51(2)(c)
Sch4:1(a) | (a) | Sch4:1(a)
Sch4:2(b) | (a) | Sch4:2(a)
Sch4:3(b) | (a) | Sch4:2(a)
Sch4:4(b) | (a) | Sch4:4(a)
2 | 29(1) | 29(1)
2 | 13(1) | 13(1)
2 | 20(1) | 20(1)
2 | 89(1)(a) | 89(1)(a)
2(b) | 2 | Part2
2(b) | 89(1)(b) | 89(1)(b)
2(b) | 7(1) | 7(1)
2(b) | 46(1) | 46(1)
2(b) | 12(1) | 12(1)
2(b) | 19(1) | 19(1)
2(b) | 8(1) | 8(1)
5(1) | (2) | 5(2)
5(1)(a) | 3 | Part3
5(1)(a) | 58 | 58
5(1)(b) | 12 | 12
5(1)(b) | 13 | 13
5(1)(b) | 14 | 14
5(1)(b) | 16 | 16
5(1)(b) | 18 | 18
5(1)(b) | 19 | 19
5(1)(b) | 20 | 20
5(1)(b) | 21 | 21
5(1)(b) | 22 | 22
5(1)(b) | 25 | 25
5(1)(b) | 26 | 26
5(1)(b) | 27 | 27
6(h) | 25(2) | 25(2)
6(h) | (3) | 25(3)
6(h) | 19(2) | 19(2)
7(2) | (1) | 7(1)
10(2) | (1)(a) | 10(1)(a)
12(1)(a) | 1 | Sch1:Part1
12(1)(a) | First | Sch1
12(1)(b) | 1 | Sch1:Part1
12(1)(b) | First | Sch1
12(1)(c) | 1 | Sch1:Part1
12(1)(c) | First | Sch1
12(2) | (1)(a) | 12(1)(a)
12(2) | 1 | Sch1:Part1
12(2) | First | Sch1
12(3) | (1)(b) | 12(1)(b)
12(3) | 1 | Sch1:Part1
12(3) | First | Sch1
12(4) | (1)(c) | 12(1)(c)
12(4) | 1 | Sch1:Part1
12(4) | First | Sch1
13(2)(b) | (3) | 13(3)
13(3) | (1) | 13(1)
13(3) | (2)(b) | 13(2)(b)
13(3) | 12 | 12
13(4) | (2)(c) | 13(2)(c)
14(1) | 13(2)(c) | 13(2)(c)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
15(1) | 12(2) | 12(2)
15(1) | (3) | 12(3)
15(1) | (4) | 12(4)
15(2)(a) | 14(1) | 14(1)
15(2)(b) | 14(4) | 14(4)
15(3)(a) | 13(2)(c) | 13(2)(c)
15(3)(b) | 14(1) | 14(1)
15(3)(c) | 14(4) | 14(4)
15(4) | (1) | 15(1)
15(4) | (2) | 15(2)
15(4) | (3) | 15(3)
17(2) | (1) | 17(1)
17(2)(b)(iii) | (i) | 17(2)(b)(i)
17(2)(b)(iii) | (ii) | 17(2)(b)(ii)
17(3) | (1) | 17(1)
18(1)(b) | 1 | Sch2:Part1
18(1)(b) | Second | Sch2
18(2)(b) | 20(2) | 20(2)
19(1)(a) | 1 | Sch2:Part1
19(1)(a) | Second | Sch2
19(1)(b) | 1 | Sch2:Part1
19(1)(b) | Second | Sch2
19(1)(c) | 1 | Sch2:Part1
19(1)(c) | Second | Sch2
19(1)(c) | (2) | 19(2)
19(2) | (1) | 19(1)
19(3) | (2) | 19(2)
19(3) | Third | Sch3
19(4)(b) | (a) | 19(4)(a)
20(2)(b) | (1) | 20(1)
20(3)(a) | (2)(e) | 20(2)(e)
20(3)(b) | (2)(d) | 20(2)(d)
20(3)(b) | (2)(e) | 20(2)(e)
21(1) | 19 | 19
21(1) | (3) | 21(3)
21(2) | 19 | 19
21(2) | (3) | 21(3)
21(3)(b) | (a) | 21(3)(a)
21(4) | 20 | 20
21(4) | (6) | 21(6)
21(5) | 20 | 20
21(5) | (6) | 21(6)
21(6)(b) | (a) | 21(6)(a)
21(6)(b) | 20(2) | 20(2)
22(1)(a) | 20(2)(e) | 20(2)(e)
22(1)(c)(i) | (a) | 22(1)(a)
22(1)(c)(ii) | (b) | 22(1)(b)
22(2) | (1)(a) | 22(1)(a)
22(3) | (1)(a) | 22(1)(a)
22(4) | (1)(b) | 22(1)(b)
22(7) | (1) | 22(1)
22(7) | (6) | 22(6)
23(1)(c)(ii) | (i) | 23(1)(c)(i)
23(2) | (1)(b) | 23(1)(b)
23(2) | (c)(ii) | 23(1)(c)(ii)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(4)(c)(i) | 19(1) | 19(1)
23(4)(c)(i) | 21(1) | 21(1)
23(4)(c)(i) | (3) | 21(3)
23(4)(c)(i) | 22(1)(b) | 22(1)(b)
23(4)(c)(i) | (c) | 22(1)(c)
23(4)(c)(ii) | 19(4) | 19(4)
23(4)(c)(ii) | 21(2) | 21(2)
23(4)(c)(ii) | (3) | 21(3)
23(4)(c)(iii) | 22(1)(a) | 22(1)(a)
23(4)(c)(iv) | 22(5) | 22(5)
23(4)(c)(v) | 22(5) | 22(5)
23(4)(c)(vi) | 38(1) | 38(1)
23(4)(c)(vi) | (3) | 38(3)
23(4)(c)(vi) | 40(1) | 40(1)
23(4)(c)(vi) | (1) | 23(1)
23(4)(c)(vii) | 38(1) | 38(1)
23(4)(c)(vii) | (3) | 38(3)
23(4)(c)(vii) | 40(1) | 40(1)
23(4)(d)(i) | 20(4) | 20(4)
23(4)(d)(ii) | 21(4) | 21(4)
23(4)(d)(ii) | (6) | 21(6)
23(4)(d)(ii) | 22(1)(b) | 22(1)(b)
23(4)(d)(ii) | (c) | 22(1)(c)
23(4)(d)(iii) | 21(5) | 21(5)
23(4)(d)(iii) | (6) | 21(6)
23(4)(d)(iv) | 22(1)(a) | 22(1)(a)
23(4)(d)(v) | 22(5) | 22(5)
23(4)(d)(vi) | 22(5) | 22(5)
23(4)(d)(vii) | 38(2) | 38(2)
23(4)(d)(vii) | (3) | 38(3)
23(4)(d)(vii) | 40(1) | 40(1)
23(4)(d)(vii) | (1) | 23(1)
23(4)(d)(viii) | 38(2) | 38(2)
23(4)(d)(viii) | (3) | 38(3)
23(4)(d)(viii) | 40(1) | 40(1)
23(5) | (4)(c)(vii) | 23(4)(c)(vii)
23(5) | (d)(viii) | 23(4)(d)(viii)
24 | 25 | 25
24 | 25(6)(a) | 25(6)(a)
25(4) | (2) | 25(2)
25(4) | (3) | 25(3)
25(5) | (4)(b)(ii) | 25(4)(b)(ii)
25(6) | (2) | 25(2)
25(6) | (3) | 25(3)
25(7)(a) | (2) | 25(2)
25(8) | (2) | 25(2)
25(9) | (8) | 25(8)
25(10) | (2) | 25(2)
25(10) | (3) | 25(3)
25(10)(d) | (c) | 25(10)(c)
25(11) | (6)(a) | 25(6)(a)
25(12) | (2) | 25(2)
25(12) | (3) | 25(3)
25(13) | (6)(a) | 25(6)(a)
25(13) | 25 | 25
26 | 25 | 25
26 | 25 | 25
27(1) | 25 | 25
27(2) | (1) | 27(1)
27(3) | 25 | 25
27(3)(a) | 25 | 25
27(3)(b) | 25 | 25
27(3)(c) | (6) | 27(6)
27(3)(c) | 25 | 25
27(3)(c) | 25 | 25
27(4) | (3)(a) | 27(3)(a)
27(4)(b) | (a)(i) | 27(4)(a)(i)
27(4)(b) | (ii) | 27(4)(a)(ii)
27(5) | 25 | 25
27(5)(b) | 25 | 25
27(5)(d) | (6) | 27(6)
27(5)(d) | 25 | 25
27(5)(d) | 25 | 25
27(6) | (3)(c) | 27(3)(c)
27(6) | (5)(d) | 27(5)(d)
27(7) | (1) | 27(1)
28(1)(a) | (2) | 28(2)
28(1)(a) | 25 | 25
28(1)(b)(i) | 25 | 25
28(1)(b)(ii) | (i) | 28(1)(b)(i)
28(2) | (1)(a) | 28(1)(a)
28(2) | (b)(ii) | 28(1)(b)(ii)
28(3) | (1) | 28(1)
28(3) | (2) | 28(2)
29(2) | (1)(b) | 29(1)(b)
29(3)(b) | 20(1)(a) | 20(1)(a)
29(3)(b) | (b) | 20(1)(b)
30(2) | (3) | 30(3)
30(2) | (4) | 30(4)
30(2) | (5) | 30(5)
30(3) | 19 | 19
30(3) | 20 | 20
30(3) | 21 | 21
30(4) | 19 | 19
30(4) | 20 | 20
30(4) | 21 | 21
30(5)(a) | 25(2) | 25(2)
30(5)(a) | (3) | 25(3)
31(2) | (1) | 31(1)
31(2) | (3) | 31(3)
31(3) | (2) | 31(2)
31(4) | (1) | 31(1)
31(4) | (2) | 31(2)
31(5) | (4)(b) | 31(4)(b)
31(5) | 29(1)(b) | 29(1)(b)
31(6) | (1) | 31(1)
31(6) | (2) | 31(2)
31(7) | (1) | 31(1)
31(7) | (2) | 31(2)
32 | 31 | 31
33(a) | 31 | 31
34(1) | 35 | 35
34(1) | (2) | 34(2)
34(1)(b)(ii) | (i) | 34(1)(b)(i)
34(2) | (1) | 34(1)
34(2)(d) | 18(1)(a)(iv) | 18(1)(a)(iv)
34(3) | (1)(c) | 34(1)(c)
35(1) | 34 | 34
35(1)(a) | 34 | 34
35(1)(b) | 34(2) | 34(2)
35(2) | 34 | 34
35(2)(a) | (1) | 35(1)
35(2)(b) | (1)(c) | 35(1)(c)
35(3) | (2) | 35(2)
35(4) | 34 | 34
35(6) | (4)(b) | 35(4)(b)
35(6) | (5) | 35(5)
36(1) | 34 | 34
36(3) | (2) | 36(2)
36(6) | (4) | 36(4)
37(1) | 36 | 36
37(2) | 36 | 36
37(2) | (1) | 37(1)
38(2)(a) | 20(2) | 20(2)
38(3)(b) | 30(3) | 30(3)
38(3)(b) | (4) | 30(4)
38(3)(b) | (5) | 30(5)
38(4) | (5) | 38(5)
38(4) | (1) | 38(1)
38(4) | (2) | 38(2)
38(4) | (3) | 38(3)
38(4)(a) | (b) | 38(4)(b)
38(5) | (1) | 38(1)
38(5) | (2) | 38(2)
38(5) | (3) | 38(3)
38(5)(a) | (b) | 38(5)(b)
38(6) | (4) | 38(4)
38(6) | (5) | 38(5)
38(6) | (4) | 38(4)
38(6) | (5) | 38(5)
38(7) | (4) | 38(4)
38(7) | (5) | 38(5)
38(8) | (4) | 38(4)
38(8) | (5) | 38(5)
38(8) | (1) | 38(1)
38(9) | (4) | 38(4)
38(9) | (5) | 38(5)
38(9) | (2) | 38(2)
38(9) | (2)(b) | 38(2)(b)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
40(3) | (1) | 40(1)
40(4) | (2) | 40(2)
40(5) | (1) | 40(1)
40(5) | (2) | 40(2)
40(6) | (3) | 40(3)
40(6) | (4) | 40(4)
40(7) | (3) | 40(3)
40(7) | (4) | 40(4)
41(1)(a) | 25 | 25
41(1)(a) | 27(3)(a) | 27(3)(a)
41(1)(b) | 27(3)(b) | 27(3)(b)
41(1)(c) | 27(3)(c) | 27(3)(c)
41(2)(a) | 25 | 25
41(2)(a) | 27(5)(a) | 27(5)(a)
41(2)(b) | 27(5)(b) | 27(5)(b)
41(2)(c) | 27(5)(c) | 27(5)(c)
41(2)(d) | 27(5)(d) | 27(5)(d)
41(3) | (1) | 41(1)
41(3) | (2) | 41(2)
41(3)(a) | (b) | 41(3)(b)
41(4) | 25(10)(b) | 25(10)(b)
41(4) | (1) | 41(1)
41(4) | (2) | 41(2)
41(4) | 24 | 24
42(2)(c) | (b) | 42(2)(b)
42(2)(c) | 24 | 24
42(3) | (1) | 42(1)
42(3) | (2) | 42(2)
43(1) | 18(1) | 18(1)
43(1) | (2) | 18(2)
43(2)(a) | 39(1) | 39(1)
43(2)(a) | (c) | 43(2)(c)
43(2)(a) | (d) | 43(2)(d)
43(2)(b) | 39(1) | 39(1)
43(4) | (2)(d) | 43(2)(d)
43(4) | (3) | 43(3)
43(5) | (2) | 43(2)
43(5) | (3) | 43(3)
43(5) | (4) | 43(4)
44(1)(b) | 13 | 13
44(1)(c) | 12(1) | 12(1)
44(1)(d) | 13(1) | 13(1)
44(1)(e) | (a) | 44(1)(a)
44(1)(e) | 13(2)(c) | 13(2)(c)
44(1)(f) | 13(2) | 13(2)
44(2)(b) | 20 | 20
44(2)(c) | 19(1) | 19(1)
44(2)(d) | 20(1) | 20(1)
44(2)(e) | (a) | 44(2)(a)
44(2)(e) | 20(2)(e) | 20(2)(e)
44(2)(f) | 20(2) | 20(2)
44(3)(b) | 19 | 19
44(3)(b) | 20 | 20
44(3)(b) | (a) | 44(3)(a)
45 | 52 | 52
46(2) | (1) | 46(1)
47 | 1 | Sch4:Part1
47 | Fourth | Sch4
48(3) | 6 | 6
50(2)(b) | (a) | 50(2)(a)
51(1)(a) | 1 | Sch4:Part1
51(1)(a) | Fourth | Sch4
51(2)(b) | (a) | 51(2)(a)
51(2)(c) | 1 | Sch4:Part1
51(2)(c) | Fourth | Sch4
52(3) | (2) | 52(2)
52(3)(b) | (1) | 52(1)
52(3)(c) | (4) | 52(4)
52(4) | (3)(c) | 52(3)(c)
52(4) | (1) | 52(1)
52(5) | (3) | 52(3)
52(5) | (4) | 52(4)
52(6) | (3)(d) | 52(3)(d)
52(6) | (e) | 52(3)(e)
53(2) | 52(3)(c) | 52(3)(c)
53(3)(a) | 52(3)(d) | 52(3)(d)
53(3)(b) | 52(3)(e) | 52(3)(e)
53(4) | (1) | 53(1)
53(4) | (2) | 53(2)
53(4) | (3) | 53(3)
53(5) | (4) | 53(4)
54(1)(c) | (b) | 54(1)(b)
54(3) | (2) | 54(2)
54(3) | (2)(a) | 54(2)(a)
54(3) | (b) | 54(2)(b)
54(5) | (1) | 54(1)
54(5) | (2) | 54(2)
54(6) | (5) | 54(5)
55(1)(a) | 52(3)(e) | 52(3)(e)
55(2) | (1)(c) | 55(1)(c)
56(3) | (2) | 56(2)
56(4) | (2) | 56(2)
56(6) | (5) | 56(5)
57(2) | (1)(a) | 57(1)(a)
57(3) | (1) | 57(1)
57(3) | 56(3) | 56(3)
58(2) | (1)(a)(ii) | 58(1)(a)(ii)
58(2) | (b)(ii) | 58(1)(b)(ii)
58(2)(c) | (b) | 58(2)(b)
58(3) | (1)(a) | 58(1)(a)
58(3) | (b) | 58(1)(b)
58(4) | (3) | 58(3)
59(1) | (2) | 59(2)
59(1) | (3) | 59(3)
59(2)(c)(i) | (a)(i) | 59(2)(a)(i)
59(2)(c)(i) | (b)(i) | 59(2)(b)(i)
59(2)(c)(ii) | (a)(ii) | 59(2)(a)(ii)
59(2)(c)(ii) | (b)(ii) | 59(2)(b)(ii)
59(2)(c)(iii) | (a)(ii) | 59(2)(a)(ii)
59(2)(c)(iii) | (b)(ii) | 59(2)(b)(ii)
59(2)(d) | (a) | 59(2)(a)
59(2)(d) | (b) | 59(2)(b)
59(3)(a)(i) | (2)(a)(i) | 59(2)(a)(i)
59(3)(a)(i) | (ii) | 59(2)(a)(ii)
59(3)(b)(i) | (2)(b)(i) | 59(2)(b)(i)
59(3)(b)(i) | (ii) | 59(2)(b)(ii)
59(4)(a)(i) | 52(2) | 52(2)
59(4)(a)(i) | 53(1) | 53(1)
59(4)(a)(i) | (2) | 53(2)
59(4)(a)(i) | (3) | 53(3)
59(4)(a)(i) | 53(4) | 53(4)
59(4)(a)(ii) | (c) | 59(4)(c)
59(4)(a)(ii) | (d) | 59(4)(d)
59(4)(b) | 60(1) | 60(1)
59(5)(a)(i) | 52(2) | 52(2)
59(5)(a)(i) | 54(1) | 54(1)
59(5)(a)(i) | (3) | 54(3)
59(5)(a)(i) | 55(1) | 55(1)
59(5)(a)(i) | 56(2) | 56(2)
59(5)(a)(i) | (4) | 56(4)
59(5)(a)(i) | 57(1) | 57(1)
59(5)(a)(i) | 54(5) | 54(5)
59(5)(a)(i) | 56(5) | 56(5)
59(5)(a)(ii) | (c) | 59(5)(c)
59(5)(a)(ii) | (d) | 59(5)(d)
59(5)(a)(ii) | (e) | 59(5)(e)
59(5)(b) | 60(2) | 60(2)
59(5)(e)(ii) | (i) | 59(5)(e)(i)
59(6) | (2) | 59(2)
59(6) | (3) | 59(3)
59(6) | (4) | 59(4)
59(6) | (5) | 59(5)
60(1)(a) | 52(2) | 52(2)
60(1)(a) | 53(1) | 53(1)
60(1)(a) | (2) | 53(2)
60(1)(a) | (3) | 53(3)
60(1)(b) | 53(4) | 53(4)
60(2)(a) | 52(2) | 52(2)
60(2)(a) | 54(1) | 54(1)
60(2)(a) | (3) | 54(3)
60(2)(a) | 55(1) | 55(1)
60(2)(a) | 56(2) | 56(2)
60(2)(a) | (4) | 56(4)
60(2)(a) | 57(1) | 57(1)
60(2)(b) | 54(5) | 54(5)
60(2)(b) | 56(5) | 56(5)
60(3) | (1) | 60(1)
60(3) | (2) | 60(2)
60(3)(a) | (b) | 60(3)(b)
60(4) | (3) | 60(3)
60(4) | (1) | 60(1)
60(4) | (2) | 60(2)
61(1)(c) | 45 | 45
61(1)(c) | 64(1) | 64(1)
61(1)(c) | 6 | 6
63(1)(a)(ii) | (i) | 63(1)(a)(i)
63(1)(a)(iii)(B) | (i) | 63(1)(a)(i)
63(1)(b)(ii) | (a) | 63(1)(a)
64(4)(b) | (a) | 64(4)(a)
65(1) | 5 | Part5
65(2) | (1) | 65(1)
65(3) | (1) | 65(1)
65(3) | 5 | Part5
66(2) | (1)(a) | 66(1)(a)
66(4)(b) | (a) | 66(4)(a)
66(5)(a) | (1)(a) | 66(1)(a)
66(5)(a) | (4)(a)(i) | 66(4)(a)(i)
66(6) | (1) | 66(1)
66(6) | (3) | 66(3)
66(6) | (4) | 66(4)
66(6) | (5) | 66(5)
67(3) | (1) | 67(1)
67(3) | (2) | 67(2)
68(2)(b) | (a) | 68(2)(a)
68(3) | (1) | 68(1)
68(4) | (2)(a) | 68(2)(a)
68(5) | (1) | 68(1)
68(5) | (2) | 68(2)
68(5) | (3) | 68(3)
68(5) | (4) | 68(4)
69(1) | 66(1) | 66(1)
69(1) | (3) | 66(3)
69(1) | (4)(b) | 66(4)(b)
69(1) | 67(1) | 67(1)
69(1) | 68(1) | 68(1)
69(1) | (2)(b) | 68(2)(b)
69(2) | (1) | 69(1)
69(3) | (2) | 69(2)
69(3) | (1) | 69(1)
69(4) | (1) | 69(1)
69(5) | (1) | 69(1)
69(6) | (1) | 69(1)
69(7) | (6) | 69(6)
69(8) | (1) | 69(1)
69(8) | (4) | 69(4)
69(8) | (5) | 69(5)
69(8) | (6) | 69(6)
70(2) | (1) | 70(1)
70(2) | (1)(a) | 70(1)(a)
70(2) | (1)(b) | 70(1)(b)
70(3) | (2) | 70(2)
70(3) | (1)(a) | 70(1)(a)
70(3) | (1)(b) | 70(1)(b)
70(4) | (1) | 70(1)
70(4) | (2) | 70(2)
71(1) | 65(1) | 65(1)
71(1) | 66(1) | 66(1)
71(1) | (3) | 66(3)
71(1) | (4)(b) | 66(4)(b)
71(1) | 67(1) | 67(1)
71(1) | 68(1) | 68(1)
71(1) | (2)(b) | 68(2)(b)
71(1) | 69(1) | 69(1)
71(1) | (4) | 69(4)
71(1) | (5) | 69(5)
71(1) | (6) | 69(6)
71(1) | 70(1) | 70(1)
71(1) | 66(5) | 66(5)
71(2) | 66(4)(a) | 66(4)(a)
71(2) | 67(2) | 67(2)
71(2) | 68(2)(a) | 68(2)(a)
71(2) | 66(5) | 66(5)
71(3) | (1) | 71(1)
71(3) | (2) | 71(2)
72 | 61(1) | 61(1)
72 | 62 | 62
72 | 77(1) | 77(1)
72 | 63(1) | 63(1)
72 | 64(1) | 64(1)
74(3) | (1) | 74(1)
74(3) | (2)(b) | 74(2)(b)
75(1) | 74 | 74
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
75(4) | (1) | 75(1)
75(5) | (1) | 75(1)
75(6) | (1) | 75(1)
77(1) | (4) | 77(4)
77(2) | (1)(a) | 77(1)(a)
77(3) | (1)(b) | 77(1)(b)
77(4) | (1) | 77(1)
77(4) | (2) | 77(2)
77(4) | (3) | 77(3)
78(2) | 81 | 81
78(3) | (1) | 78(1)
78(3) | (2)(b) | 78(2)(b)
79(1) | 78 | 78
79(2) | (1) | 79(1)
79(3) | (1) | 79(1)
79(4) | (1) | 79(1)
79(5) | (1) | 79(1)
80(1) | (3) | 80(3)
80(1) | (4) | 80(4)
80(1) | (5) | 80(5)
80(1) | 79(1) | 79(1)
80(1) | 77(1)(a) | 77(1)(a)
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(3) | 77(1)(a) | 77(1)(a)
80(4) | (1) | 80(1)
80(4)(a) | 77(1)(a) | 77(1)(a)
80(4)(b) | 77(1)(a) | 77(1)(a)
80(5) | (1) | 80(1)
80(6) | (1) | 80(1)
80(7) | (1) | 80(1)
82(1) | 74(1) | 74(1)
82(1) | (2)(a) | 74(2)(a)
82(1) | (b) | 74(2)(b)
82(1) | 75(1) | 75(1)
82(1) | (3) | 75(3)
82(1) | 78(1) | 78(1)
82(1) | (2)(a) | 78(2)(a)
82(1) | (b) | 78(2)(b)
82(1) | 79(1) | 79(1)
82(1) | (2) | 79(2)
82(1) | 80(1) | 80(1)
82(1) | (2) | 80(2)
82(1) | 81 | 81
82(2) | 75(4) | 75(4)
82(2) | 79(3) | 79(3)
83(1)(d) | 45 | 45
83(1)(e) | 45 | 45
84(1) | (2) | 84(2)
84(1)(a)(i) | 83(1) | 83(1)
84(1)(a)(ii) | 83(1) | 83(1)
84(2) | 83(1) | 83(1)
84(2)(b) | (a) | 84(2)(a)
84(3) | (2) | 84(2)
84(4) | (2) | 84(2)
84(4) | (3)(a) | 84(3)(a)
84(4)(b) | (a) | 84(4)(a)
84(5) | (2) | 84(2)
84(6)(a) | (2) | 84(2)
84(6)(b) | (3)(a) | 84(3)(a)
84(7)(a) | (2) | 84(2)
84(8)(a) | (2) | 84(2)
84(8)(b) | (2) | 84(2)
84(9)(a) | (2) | 84(2)
84(9)(b) | (2) | 84(2)
84(9)(d) | (2)(a) | 84(2)(a)
84(9)(d) | (b) | 84(2)(b)
84(9)(d) | (b) | 84(9)(b)
84(10) | (9) | 84(9)
84(13) | 46(1) | 46(1)
85(2) | (1) | 85(1)
87(1) | 86 | 86
87(2) | 86 | 86
87(2) | (1)(a) | 87(1)(a)
87(2) | (b) | 87(1)(b)
87(2) | (1) | 87(1)
87(3) | (1) | 87(1)
87(4) | (1) | 87(1)
87(5) | (1) | 87(1)
87(5) | (2) | 87(2)
87(5) | (3) | 87(3)
87(6) | (5) | 87(5)
87(7) | 88 | 88
88(1) | (2) | 88(2)
88(1)(a) | 87(1) | 87(1)
88(1)(a) | (2) | 87(2)
88(1)(a) | (3) | 87(3)
88(1)(b) | 87(5) | 87(5)
88(1)(c) | 90 | 90
88(2) | (1) | 88(1)
88(2)(a) | 87(1) | 87(1)
88(2)(b) | 87(1) | 87(1)
88(2)(d) | (a) | 88(2)(a)
88(2)(d) | (b) | 88(2)(b)
88(2)(d) | (c) | 88(2)(c)
88(3) | (1) | 88(1)
89(1)(a) | 6 | Part2Div6
89(1)(a) | 2 | Part2
89(2) | (3) | 89(3)
89(3) | (2) | 89(2)
89(3)(a) | (1) | 89(1)
89(3)(b) | (2) | 89(2)
89(3)(c) | 36 | 36
89(3)(d) | 84 | 84
89(4) | (2) | 89(2)
89(5) | (1) | 89(1)
90(1)(c) | (a) | 90(1)(a)
90(1)(c) | (b) | 90(1)(b)
90(1)(c) | (2) | 90(2)
90(2) | (1) | 90(1)
90(4) | (1) | 90(1)
90(5) | (4) | 90(4)
90(7) | (8) | 90(8)
91(2) | (1) | 91(1)
92(2) | (1) | 92(1)
92(3) | (1) | 92(1)
93(2) | (1) | 93(1)
93(3) | (2)(f) | 93(2)(f)
93(4) | (1) | 93(1)
94(2) | (1) | 94(1)
94(3) | (2)(f) | 94(2)(f)
94(4) | (1) | 94(1)
94(5) | (1)(c) | 94(1)(c)
95(1)(b) | 91(1) | 91(1)
95(1)(b) | 92(1) | 92(1)
95(1)(b) | 93(2)(c) | 93(2)(c)
95(1)(b) | (d) | 93(2)(d)
95(1)(b) | 94(2)(c) | 94(2)(c)
95(1)(b) | (d) | 94(2)(d)
95(1)(b) | (5)(a) | 94(5)(a)
95(1)(b) | 93(4) | 93(4)
95(1)(b) | 94(4) | 94(4)
95(1)(c) | 94(5)(b) | 94(5)(b)
95(1)(c) | 94(5)(c) | 94(5)(c)
95(2) | (1)(b) | 95(1)(b)
97(2) | (1)(b) | 97(1)(b)
98(3) | (4) | 98(4)
98(4) | (3) | 98(3)
99(1)(b) | 18(1) | 18(1)
100(1) | 6 | 6
100(5) | 25(10)(b) | 25(10)(b)
101(3)(a)(ii) | 25(2) | 25(2)
101(3)(a)(ii) | (3) | 25(3)
101(3)(b)(ii) | 25(2) | 25(2)
101(3)(b)(ii) | (3) | 25(3)
101(6)(a) | 2 | Part2
101(6)(a)(iv) | 25(2) | 25(2)
101(6)(a)(iv) | (3) | 25(3)
102(5) | 45 | 45
102(5) | 52(3)(d) | 52(3)(d)
103(5) | 45 | 45
103(5) | 52(3)(e) | 52(3)(e)
105(3) | (2) | 105(2)
105(5) | (2) | 105(2)
106(3) | (2) | 106(2)
106(5) | (2) | 106(2)
109(1) | (2) | 109(2)
109(2) | 4 | Part4
109(2) | 5 | Part5
109(2) | 70 | 70
109(2) | 71 | 71
109(2) | 82(2) | 82(2)
111(2) | (1) | 111(1)
112(2) | (1) | 112(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
34(2)(d) | 18(1)(a)(iv) | 18(1)(a)(iv) | fault"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Health Products Act 2007. -/
noncomputable def toHealthProductsAct : Tree Ref := refs% "
Sch1:1(b) | First | Sch1
Sch1:1(a) | First | Sch1
2(b) | 2(1) | 2(1)
23(4)(b) | 27 | 27"

theorem toHealthProductsAct_checked : Checked provisions HealthProductsAct.provisions toHealthProductsAct .nil :=
  checked HealthProductsAct.sorted (by decide +kernel)

/-- To Medicines Act 1975. -/
noncomputable def toMedicinesAct : Tree Ref := refs% "
Sch1:1(b) | 3 | 3"

theorem toMedicinesAct_checked : Checked provisions MedicinesAct.provisions toMedicinesAct .nil :=
  checked MedicinesAct.sorted (by decide +kernel)

/-- To Biological Agents and Toxins Act 2005. -/
noncomputable def toBiologicalAgentsAndToxinsAct : Tree Ref := refs% "
Sch3:1(a) | 6(6)(e)(i) | 6(6)(e)(i)
Sch3:1(a) | 7(3)(b)(v)(A) | 7(3)(b)(v)(A)
Sch3:1(a) | 15(5)(e)(i) | 15(5)(e)(i)
Sch3:1(a) | 16(2)(b)(v)(A) | 16(2)(b)(v)(A)
Sch3:1(a) | 23(2)(e)(i) | 23(2)(e)(i)
Sch3:1(a) | 27(3)(e)(i) | 27(3)(e)(i)
Sch3:1(a) | 31(4)(b)(v)(A) | 31(4)(b)(v)(A)
Sch3:1(a) | 45(1)(b)(v)(A) | 45(1)(b)(v)(A)
Sch3:1(a) | 50(7)(e)(v)(A) | 50(7)(e)(v)(A)
Sch3:1(a) | 51(6)(h)(i) | 51(6)(h)(i)
Sch3:1(a) | 52(1)(f) | 52(1)(f)
Sch3:1(a) | 53(1)(i)(i) | 53(1)(i)(i)"

theorem toBiologicalAgentsAndToxinsAct_checked : Checked provisions BiologicalAgentsAndToxinsAct.provisions toBiologicalAgentsAndToxinsAct .nil :=
  checked BiologicalAgentsAndToxinsAct.sorted (by decide +kernel)

/-- To Control of Vectors and Pesticides Act 1998. -/
noncomputable def toControlOfVectorsAndPesticidesAct : Tree Ref := refs% "
Sch3:2(a) | 20 | 20
Sch3:2(a) | 35(2)(a) | 35(2)(a)
Sch3:2(b) | 35(2)(c) | 35(2)(c)"

theorem toControlOfVectorsAndPesticidesAct_checked : Checked provisions ControlOfVectorsAndPesticidesAct.provisions toControlOfVectorsAndPesticidesAct .nil :=
  checked ControlOfVectorsAndPesticidesAct.sorted (by decide +kernel)

/-- To Coroners Act 2010. -/
noncomputable def toCoronersAct : Tree Ref := refs% "
Sch3:3(a) | 18(1) | 18(1)
Sch3:3(a) | (2) | 18(2)
Sch3:3(b) | 19(2)(b) | 19(2)(b)"

theorem toCoronersAct_checked : Checked provisions CoronersAct.provisions toCoronersAct .nil :=
  checked CoronersAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
Sch3:4(a) | 37(1) | 37(1)"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
Sch3:5(a) | 29(1) | 29(1)
10(2) | 2 | 2"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
Sch3:7(a) | 7(2)(b) | 7(2)(b)
Sch3:7(a) | 8(1) | 8(1)
Sch3:7(a) | 17(3)(d) | 17(3)(d)
Sch3:7(a) | 29(1)(b) | 29(1)(b)
Sch3:7(a) | 45A(1) | 45A(1)
Sch3:7(a) | 45B(1) | 45B(1)
Sch3:7(a) | 55(1)(f) | 55(1)(f)
Sch3:7(b) | 9 | 9"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
Sch3:10(a) | 22(1) | 22(1)"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
Sch3:19(a) | 35(10A)(a) | 35(10A)(a)
Sch3:19(b) | 37(5) | 37(5)
Sch3:19(b) | (8) | 37(8)"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Civil Defence Act 1986. -/
noncomputable def toCivilDefenceAct : Tree Ref := refs% "
Sch3:21(a) | 32A(a) | 32A(a)
Sch3:21(b) | 101A(1)(f) | 101A(1)(f)"

theorem toCivilDefenceAct_checked : Checked provisions CivilDefenceAct.provisions toCivilDefenceAct .nil :=
  checked CivilDefenceAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
Sch3:22(a) | 2 | 2
Sch3:22(b) | 8(6) | 8(6)
Sch3:22(b) | (7) | 8(7)"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Allied Health Professions Act 2011. -/
noncomputable def toAlliedHealthProfessionsAct : Tree Ref := refs% "
Sch3:28(a) | 21(2) | 21(2)"

theorem toAlliedHealthProfessionsAct_checked : Checked provisions AlliedHealthProfessionsAct.provisions toAlliedHealthProfessionsAct .nil :=
  checked AlliedHealthProfessionsAct.sorted (by decide +kernel)

/-- To Dental Registration Act 1999. -/
noncomputable def toDentalRegistrationAct : Tree Ref := refs% "
Sch3:30(a) | 15(2) | 15(2)
Sch3:30(a) | 22(2) | 22(2)"

theorem toDentalRegistrationAct_checked : Checked provisions DentalRegistrationAct.provisions toDentalRegistrationAct .nil :=
  checked DentalRegistrationAct.sorted (by decide +kernel)

/-- To Medical Registration Act 1997. -/
noncomputable def toMedicalRegistrationAct : Tree Ref := refs% "
Sch3:32(a) | 29(4)(b) | 29(4)(b)"

theorem toMedicalRegistrationAct_checked : Checked provisions MedicalRegistrationAct.provisions toMedicalRegistrationAct .nil :=
  checked MedicalRegistrationAct.sorted (by decide +kernel)

/-- To Nurses and Midwives Act 1999. -/
noncomputable def toNursesAndMidwivesAct : Tree Ref := refs% "
Sch3:34(a) | 15(1) | 15(1)"

theorem toNursesAndMidwivesAct_checked : Checked provisions NursesAndMidwivesAct.provisions toNursesAndMidwivesAct .nil :=
  checked NursesAndMidwivesAct.sorted (by decide +kernel)

/-- To Pharmacists Registration Act 2007. -/
noncomputable def toPharmacistsRegistrationAct : Tree Ref := refs% "
Sch3:36(a) | 21(2) | 21(2)"

theorem toPharmacistsRegistrationAct_checked : Checked provisions PharmacistsRegistrationAct.provisions toPharmacistsRegistrationAct .nil :=
  checked PharmacistsRegistrationAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch3:38(a) | 247(3) | 247(3)
Sch3:38(a) | 253(2) | 253(2)
Sch3:38(a) | 254(1) | 254(1)
Sch3:38(a) | 256(1) | 256(1)
Sch3:38(a) | (2) | 256(2)
Sch3:41(a) | 304(3) | 304(3)
Sch3:41(a) | 305(3) | 305(3)
Sch3:41(a) | 339(2) | 339(2)
Sch3:41(b) | 331(1) | 331(1)
97(1)(a) | 364(1) | 364(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
Sch3:39(a) | 31(2)(c) | 31(2)(c)
Sch3:39(a) | 50(1)(b) | 50(1)(b)
Sch3:39(a) | 51(1)(b) | 51(1)(b)
Sch3:39(a) | 52(1B)(b)(iii) | 52(1B)(b)(iii)"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
Sch3:47(a) | 7(1)(a) | 7(1)(a)
Sch3:47(b) | 10(1) | 10(1)"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
Sch3:51(a) | 67 | 67
Sch3:51(a) | 77(4) | 77(4)"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Protection from Harassment Act 2014. -/
noncomputable def toProtectionFromHarassmentAct : Tree Ref := refs% "
Sch3:57(a) | 13B(3)(b) | 13B(3)(b)
Sch3:57(b) | 13B(4)(a) | 13B(4)(a)"

theorem toProtectionFromHarassmentAct_checked : Checked provisions ProtectionFromHarassmentAct.provisions toProtectionFromHarassmentAct .nil :=
  checked ProtectionFromHarassmentAct.sorted (by decide +kernel)

/-- To Adoption of Children Act 2022. -/
noncomputable def toAdoptionOfChildrenAct2022 : Tree Ref := refs% "
Sch3:59(a) | 19(2)(a)(i) | 19(2)(a)(i)
Sch3:59(b) | 29(1)(a)(i) | 29(1)(a)(i)
Sch3:59(c) | 29(1)(c) | 29(1)(c)
Sch3:59(d) | 34(1)(b)(i) | 34(1)(b)(i)
Sch3:59(e) | 34(1)(b)(ii) | 34(1)(b)(ii)"

theorem toAdoptionOfChildrenAct2022_checked : Checked provisions AdoptionOfChildrenAct2022.provisions toAdoptionOfChildrenAct2022 .nil :=
  checked AdoptionOfChildrenAct2022.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch3:60(a) | 10(1)(b) | 10(1)(b)
Sch3:60(b) | 13(2) | 13(2)
Sch3:60(b) | 13 | 13
Sch3:60(c) | 47(11)(b) | 47(11)(b)
Sch3:60(d) | 54(14)(c) | 54(14)(c)
Sch3:60(e) | 54(14)(d) | 54(14)(d)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Vulnerable Adults Act 2018. -/
noncomputable def toVulnerableAdultsAct : Tree Ref := refs% "
Sch3:64(a) | 2(1) | 2(1)
Sch3:64(a) | 6(1)(a) | 6(1)(a)
Sch3:64(a) | (b) | 6(1)(b)
Sch3:64(b) | 2(1) | 2(1)
Sch3:64(b) | 14(4)(c) | 14(4)(c)"

theorem toVulnerableAdultsAct_checked : Checked provisions VulnerableAdultsAct.provisions toVulnerableAdultsAct .nil :=
  checked VulnerableAdultsAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch3:65(a) | 59(1) | 59(1)"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(g) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
6(a) | 3 | 3"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Platform Workers Act 2024. -/
noncomputable def toPlatformWorkersAct2024 : Tree Ref := refs% "
6(h) | 4(1) | 4(1)
6(h) | 2 | 2
6(h) | 5(1) | 5(1)"

theorem toPlatformWorkersAct2024_checked : Checked provisions PlatformWorkersAct2024.provisions toPlatformWorkersAct2024 .nil :=
  checked PlatformWorkersAct2024.sorted (by decide +kernel)

/-- To Personal Data Protection Act 2012. -/
noncomputable def toPersonalDataProtectionAct : Tree Ref := refs% "
16(2) | 4 | Part4
30(6) | 4 | Part4
38(7) | 4 | Part4
39(3) | 4 | Part4
40(7) | 4 | Part4
43(6) | 4 | Part4
57(2) | 4 | Part4"

theorem toPersonalDataProtectionAct_checked : Checked provisions PersonalDataProtectionAct.provisions toPersonalDataProtectionAct .nil :=
  checked PersonalDataProtectionAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
17(2)(b) | 4 | 4
17(2)(c) | 4 | 4
31(3)(b) | 20 | 20"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Cybersecurity Act 2018. -/
noncomputable def toCybersecurityAct : Tree Ref := refs% "
83(2) | 2(1) | 2(1)"

theorem toCybersecurityAct_checked : Checked provisions CybersecurityAct.provisions toCybersecurityAct .nil :=
  checked CybersecurityAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
89(5) | 21 | 21
105(4)(a) | 5 | Chap5
105(4)(a) | 5A | Chap5A
106(4)(a) | 5 | Chap5
106(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
105(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Human Organ Transplant Act 1987. -/
noncomputable def toHumanOrganTransplantAct : Tree Ref := refs% "
113 | 28(2) | 28(2)
113 | (b) | 28(2)(b)"

theorem toHumanOrganTransplantAct_checked : Checked provisions HumanOrganTransplantAct.provisions toHumanOrganTransplantAct .nil :=
  checked HumanOrganTransplantAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:1 | 2 | notHeld
Sch1:1 | First | notHeld
Sch3:6(a) | regulation 8(2A) | subsidiary
Sch3:8(a) | regulation 21(1) | subsidiary
Sch3:9(a) | 23(1)(a) | notHeld
Sch3:9(b) | 23(1)(b) | notHeld
Sch3:11(a) | rule 7(2) | subsidiary
Sch3:11(b) | rule 7(4) | subsidiary
Sch3:12(a) | rule 7(2) | subsidiary
Sch3:12(b) | rule 7(4) | subsidiary
Sch3:13 | Regulations 1989 | subsidiary
Sch3:13(a) | regulation 12(a) | subsidiary
Sch3:13(b) | regulation 12(b) | subsidiary
Sch3:14 | Regulations 2023 | subsidiary
Sch3:14(a) | regulation 16(2)(a) | subsidiary
Sch3:14(b) | regulation 30(6)(b) | subsidiary
Sch3:14(c) | regulation 72(2) | subsidiary
Sch3:15(a) | regulation 8 | subsidiary
Sch3:15(b) | regulation 20(c) | subsidiary
Sch3:16 | Regulations 2007 | subsidiary
Sch3:16(a) | regulation 102(6) | subsidiary
Sch3:17 | Regulations 2011 | subsidiary
Sch3:17(a) | regulation 4(1) | subsidiary
Sch3:18 | Regulations 2011 | subsidiary
Sch3:18(a) | regulation 7(2) | subsidiary
Sch3:20(a) | rule 4A(1)(a) | subsidiary
Sch3:23 | Regulations 2018 | subsidiary
Sch3:23(a) | regulation 15 | subsidiary
Sch3:24(a) | regulation 10 | subsidiary
Sch3:26(a) | regulation 6A(1) | subsidiary
Sch3:27(a) | regulation 6(1) | subsidiary
Sch3:29 | Regulations 2013 | subsidiary
Sch3:29(a) | regulation 26(1)(a) | subsidiary
Sch3:31(a) | regulation 29(1)(a) | subsidiary
Sch3:33 | Regulations 2010 | subsidiary
Sch3:33(a) | regulation 50(1) | subsidiary
Sch3:35 | Regulations 2012 | subsidiary
Sch3:35(a) | regulation 34(1)(a) | subsidiary
Sch3:37 | Regulations 2013 | subsidiary
Sch3:37(a) | regulation 7(3)(a)(ii) | subsidiary
Sch3:37(b) | regulation 8(3) | subsidiary
Sch3:42(a) | regulation 8(1) | subsidiary
Sch3:42(b) | regulation 17(5) | subsidiary
Sch3:42(c) | regulation 27(4) | subsidiary
Sch3:42(d) | regulation 28 | subsidiary
Sch3:43 | Regulations 2010 | subsidiary
Sch3:43(a) | regulation 13(3) | subsidiary
Sch3:44(a) | rule 17A(2)(a) | subsidiary
Sch3:44(b) | rule 53(a) | subsidiary
Sch3:45(a) | regulation 5(2) | subsidiary
Sch3:46(a) | regulation 4 | subsidiary
Sch3:48(a) | regulation 5(2) | subsidiary
Sch3:48(b) | regulation 12(c) | subsidiary
Sch3:49(a) | regulation 4 | subsidiary
Sch3:50 | Regulations 2016 | subsidiary
Sch3:50(a) | regulation 8(1) | subsidiary
Sch3:50(b) | regulation 17(5) | subsidiary
Sch3:50(c) | regulation 26(4)(a) | subsidiary
Sch3:50(d) | regulation 27 | subsidiary
Sch3:52 | Regulations 2011 | subsidiary
Sch3:52(a) | regulation 16(3)(a) | subsidiary
Sch3:53 | Regulations 2013 | subsidiary
Sch3:53(a) | regulation 17(3)(a) | subsidiary
Sch3:54(a) | regulation 38(2)(a) | subsidiary
Sch3:54(b) | regulation 94(2) | subsidiary
Sch3:55(a) | regulation 6(3)(b) | subsidiary
Sch3:56(a) | regulation 8(c) | subsidiary
Sch3:61 | Regulations 2011 | subsidiary
Sch3:61(a) | regulation 11 | subsidiary
Sch3:62 | Regulations 2011 | subsidiary
Sch3:62(a) | regulation 14 | subsidiary
Sch3:63(a) | rule 24(1) | subsidiary
Sch3:66(a) | rule 55(a) | subsidiary
Sch3:66(b) | rule 57(1) | subsidiary
2(b) | 3(1) | notHeld
2(b) | regulation 2 | subsidiary
2(b) | Regulations 2016 | subsidiary
23(4)(a)(ii) | 17(1)(a) | notHeld
33(b) | (a) | earlierVersion
44(1)(b) | (a) | earlierVersion
44(2)(b) | (a) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch3:38(a) | (6) | brokenTable
Sch3:38(a) | 252(3) | brokenTable
Sch3:40(a) | 19 | unclearAct
Sch3:40(a) | 20 | unclearAct
Sch3:40(a) | First | unclearAct
Sch3:58(a) | 60F(6)(a) | brokenTable
Sch3:58(b) | 60F(9)(a) | brokenTable
Sch3:65(a) | 59(6) | brokenTable"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1819, 802, 1, 81, 8⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthProductsAct.size + toMedicinesAct.size + toBiologicalAgentsAndToxinsAct.size + toControlOfVectorsAndPesticidesAct.size + toCoronersAct.size + toEnvironmentalPublicHealthAct.size + toImmigrationAct.size + toInfectiousDiseasesAct.size + toSaleOfFoodAct.size + toRoadTrafficAct.size + toCivilDefenceAct.size + toEnlistmentAct.size + toAlliedHealthProfessionsAct.size + toDentalRegistrationAct.size + toMedicalRegistrationAct.size + toNursesAndMidwivesAct.size + toPharmacistsRegistrationAct.size + toCriminalProcedureCode.size + toStateCourtsAct.size + toMentalHealthCareAndTreatmentAct.size + toPrisonsAct.size + toProtectionFromHarassmentAct.size + toAdoptionOfChildrenAct2022.size + toChildrenAndYoungPersonsAct.size + toVulnerableAdultsAct.size + toWomensCharter.size + toTownCouncilsAct.size + toSingaporeArmedForcesAct.size + toPlatformWorkersAct2024.size + toPersonalDataProtectionAct.size + toMentalCapacityAct.size + toCybersecurityAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toHumanOrganTransplantAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthProductsAct_checked
#print axioms toMedicinesAct_checked
#print axioms toBiologicalAgentsAndToxinsAct_checked
#print axioms toControlOfVectorsAndPesticidesAct_checked
#print axioms toCoronersAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toImmigrationAct_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toCivilDefenceAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toAlliedHealthProfessionsAct_checked
#print axioms toDentalRegistrationAct_checked
#print axioms toMedicalRegistrationAct_checked
#print axioms toNursesAndMidwivesAct_checked
#print axioms toPharmacistsRegistrationAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toStateCourtsAct_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toPrisonsAct_checked
#print axioms toProtectionFromHarassmentAct_checked
#print axioms toAdoptionOfChildrenAct2022_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toVulnerableAdultsAct_checked
#print axioms toWomensCharter_checked
#print axioms toTownCouncilsAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toPlatformWorkersAct2024_checked
#print axioms toPersonalDataProtectionAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toCybersecurityAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toHumanOrganTransplantAct_checked

end Law.HealthInformationAct2026
