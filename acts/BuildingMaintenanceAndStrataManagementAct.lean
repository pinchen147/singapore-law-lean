import Law
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.BuildingAndConstructionAuthorityAct
import Tables.BoundariesAndSurveyMapsAct
import Tables.PlanningAct
import Tables.PropertyTaxAct
import Tables.LandTitlesStrataAct
import Tables.EnvironmentalPublicHealthAct
import Tables.BuildingControlAct
import Tables.LandTitlesAct
import Tables.RegistrationOfDeedsAct
import Tables.LandAcquisitionAct
import Tables.FinancialProcedureAct
/-! Building Maintenance and Strata Management Act 2004. 2020 Revised Edition. 742 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BuildingMaintenanceAndStrataManagementAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 27(3) | 27(3)
Sch1 | 29(1)(h) | 29(1)(h)
Sch1 | 80(2) | 80(2)
Sch1 | 135(1) | 135(1)
Sch1:1(3) | (2) | Sch1:1(2)
Sch1:1(3)(a) | 38(10) | 38(10)
Sch1:1(3)(b)(i) | (a) | Sch1:1(3)(a)
Sch1:1(5) | 2(2) | 2(2)
Sch1:1(5) | (7) | 2(7)
Sch1:1(6) | (1) | Sch1:1(1)
Sch1:1(6) | (1) | Sch1:1(1)
Sch1:1A(1) | 1(2) | Sch1:1(2)
Sch1:1A(1) | (3) | Sch1:1(3)
Sch1:2(6) | 65(9) | 65(9)
Sch1:2(6) | (10) | 65(10)
Sch1:3(3) | (4) | Sch1:3(4)
Sch1:3(4) | (3) | Sch1:3(3)
Sch1:3A(2) | (1) | Sch1:3A(1)
Sch1:3A(3) | (2) | Sch1:3A(2)
Sch1:7(1) | (2) | Sch1:7(2)
Sch1:7(2) | (1) | Sch1:7(1)
Sch1:8(1)(a) | 53B | 53B
Sch1:8(3) | 53A | 53A
Sch1:8(3) | (2) | Sch1:8(2)
Sch1:9(2)(b) | (3) | Sch1:9(3)
Sch1:9(2)(b) | (4) | Sch1:9(4)
Sch1:9(3) | (4) | Sch1:9(4)
Sch1:9(3) | (2) | Sch1:9(2)
Sch1:9(4) | (2) | Sch1:9(2)
Sch1:9(4) | (3) | Sch1:9(3)
Sch1:11 | 3 | Sch1:3
Sch1:12(2) | (1) | Sch1:12(1)
Sch1:12(3) | (1) | Sch1:12(1)
Sch1:12(4) | (1) | Sch1:12(1)
Sch1:15(2) | 1(3) | Sch1:1(3)
Sch1:15(2) | (1) | Sch1:15(1)
Sch1:3(6) | (5) | Sch1:3(5)
Sch1:19(2) | (3) | Sch1:19(3)
Sch2 | 53(11) | 53(11)
Sch2 | 54(4) | 54(4)
Sch2 | 80(6) | 80(6)
Sch2 | 135(1) | 135(1)
Sch2:2(2) | 60 | 60
Sch2:2(2A) | 1A(2) | Sch2:1A(2)
Sch2:2(4) | 60(3) | 60(3)
Sch2:3(2A) | (2) | Sch2:3(2)
Sch2:3(3) | (2) | Sch2:3(2)
Sch2:3(4) | (2)(a) | Sch2:3(2)(a)
Sch2:3(4) | (b) | Sch2:3(2)(b)
Sch2:4(2) | (1) | Sch2:4(1)
Sch2:4(2)(c) | 1A(2) | Sch2:1A(2)
Sch2:4A(2) | (1) | Sch2:4A(1)
Sch2:4A(3) | (2) | Sch2:4A(2)
Sch2:5(4) | 1A(2) | Sch2:1A(2)
Sch2:5(4) | 4(2)(c) | Sch2:4(2)(c)
Sch2:7 | 1A | Sch2:1A
Sch2:7(d) | 59 | 59
Sch4 | 32(2) | 32(2)
Sch4 | 137(1) | 137(1)
Sch4 | 138(2) | 138(2)
Sch4 | 139 | 139
Sch4:1(b) | 3(1) | 3(1)
Sch4:1(b) | (3) | 3(3)
Sch4:2(2) | 18 | 18
Sch4:5(1) | 16(2) | 16(2)
Sch4:5(3) | 19 | 19
Sch4:13(1) | (4) | Sch4:13(4)
Sch4:13(2) | 10 | Sch4:10
Sch4:13(3) | 10 | Sch4:10
Sch4:13(3) | 38 | 38
Sch4:13(4) | 10 | Sch4:10
Sch4:13(4) | 2(9) | 2(9)
Sch4:14(1) | 32 | 32
Sch4:14(1) | 33 | 33
Sch4:14(2) | (3) | Sch4:14(3)
Sch4:14(3) | 10 | Sch4:10
Sch4:14(5) | 10 | Sch4:10
Sch4:14(5) | 2(9) | 2(9)
Sch4:15(1) | 10 | Sch4:10
Sch4:15(1) | 49 | 49
Sch4:15(2) | (1) | Sch4:15(1)
Sch4:17(1) | 11 | 11
2(1) | 6 | Part6
2(1)(a) | 136 | 136
2(1)(b) | 32 | 32
2(1)(b) | 33 | 33
2(1)(c) | 82 | 82
2(1)(c) | 3(1) | 3(1)
2(1)(c) | 3(3) | 3(3)
2(1)(c) | (9) | 2(9)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c)(ii) | (i) | 2(1)(c)(i)
2(1)(e) | 78(2)(b) | 78(2)(b)
2(1)(b) | 78(2) | 78(2)
2(1)(b) | 16(2) | 16(2)
2(1)(b) | (3) | 16(3)
2(1)(a) | (b) | 2(1)(b)
2(1)(a) | (c) | 2(1)(c)
2(1)(a) | (d) | 2(1)(d)
2(1)(b) | (c) | 2(1)(c)
2(1)(b)(ii) | (d) | 2(1)(d)
2(1)(b) | 46 | 46
2(6)(b) | (a) | 2(6)(a)
2(7)(b) | (a) | 2(7)(a)
2(8) | (2) | 2(2)
2(8) | (6) | 2(6)
3(4) | (3) | 3(3)
3(5) | (3) | 3(3)
4 | 3(3) | 3(3)
5(1) | 134 | 134
5(2) | 134 | 134
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(4) | (1) | 6(1)
6(5) | (4) | 6(4)
6(5) | (1) | 6(1)
6A(1) | 6(4)(a) | 6(4)(a)
6A(1) | (5) | 6A(5)
6A(4) | (3) | 6A(3)
6A(5) | (4) | 6A(4)
6A(6) | (3) | 6A(3)
6A(7) | (4) | 6A(4)
7(1) | 6(4) | 6(4)
7(1) | 6(1) | 6(1)
7(2) | (1) | 7(1)
7(3) | 6(1) | 6(1)
8(1) | 6(1) | 6(1)
8(2) | (1) | 8(1)
8(3) | 6(1) | 6(1)
9(3) | (1) | 9(1)
9(4) | (3) | 9(3)
9(4) | (1) | 9(1)
9(5) | (4) | 9(4)
10(2) | 5 | Part5
10(2)(a) | 13 | 13
10(2)(b) | 13 | 13
11(5) | 12 | 12
12(1) | 11 | 11
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(4) | (3) | 12(3)
12(4) | 11 | 11
12(4)(b)(i) | 34(1) | 34(1)
12(4)(b)(ii) | 34(3) | 34(3)
12(4)(b)(iii) | 34(5) | 34(5)
12(5) | (4) | 12(4)
13(1) | 11(1) | 11(1)
13(2) | (1)(b) | 13(1)(b)
14 | 11(1) | 11(1)
14 | 12(1) | 12(1)
15(1) | (2) | 15(2)
15(1) | 134 | 134
15(2) | (1) | 15(1)
16(4) | (1) | 16(1)
17(1) | (2) | 17(2)
17(1)(a)(ii) | 16 | 16
17(1)(b) | 16 | 16
17(1)(c) | 16 | 16
17(2) | (1) | 17(1)
17(2) | (1)(a)(i) | 17(1)(a)(i)
17(2)(b) | 16 | 16
17(3)(a) | 16(2) | 16(2)
17(3)(b) | 16(3) | 16(3)
17(4) | 16 | 16
17(5)(a) | 16 | 16
17(6) | (5) | 17(5)
17(7)(a) | 11 | 11
17(9) | (1) | 17(1)
17(9) | (2) | 17(2)
17(9) | (4) | 17(4)
17(9) | (5) | 17(5)
17(10) | (6) | 17(6)
17(10) | (7) | 17(7)
17(10) | (8) | 17(8)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
19(2)(a) | (1)(a) | 19(1)(a)
19(2)(a) | (1)(b) | 19(1)(b)
19(2)(a) | 16(2) | 16(2)
19(2)(b) | (1)(b) | 19(1)(b)
19(2)(b) | 16(3) | 16(3)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
19(5) | (4) | 19(4)
19(5) | (1) | 19(1)
19(6) | (1) | 19(1)
19(7) | (4) | 19(4)
19(8) | (1) | 19(1)
20(1) | 19(1) | 19(1)
20(2) | 19(1) | 19(1)
20(3) | 19(1) | 19(1)
20(4) | (3) | 20(3)
20(4) | 19(1) | 19(1)
20(6)(d) | 16(2) | 16(2)
20(8) | (5) | 20(5)
20(8) | (6) | 20(6)
21 | 19(1) | 19(1)
22(3) | 19(1) | 19(1)
23(1)(a) | 16(2) | 16(2)
23(1)(c) | (b) | 23(1)(b)
23(2)(a) | 16(3) | 16(3)
23(2)(c) | (b) | 23(2)(b)
23(5) | (4)(a) | 23(4)(a)
23(5)(b) | (a) | 23(5)(a)
26(2) | (8) | 26(8)
26(3)(a) | 53 | 53
26(4)(a)(vi) | (v) | 26(4)(a)(v)
26(5) | (4)(a) | 26(4)(a)
26(6) | (1) | 26(1)
26(7) | (6) | 26(6)
26(8) | (7) | 26(7)
26(9) | (1) | 26(1)
27(3) | 26 | 26
27(3) | First | Sch1
27(4)(a) | (1) | 27(1)
27(4)(b) | (1) | 27(1)
27(5) | (4) | 27(4)
28(3) | (2) | 28(2)
28(4) | (3)(a) | 28(3)(a)
28(4) | (c) | 28(3)(c)
29(1) | (3) | 29(3)
29(1)(h) | First | Sch1
29(2) | (3) | 29(3)
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
29(3) | (4) | 29(4)
29(3)(a) | (1) | 29(1)
29(3)(a) | (2) | 29(2)
30(2)(a) | 33 | 33
30(2)(a) | 37(4A) | 37(4A)
30(2)(b) | 63(a) | 63(a)
30(2)(d) | 37(1) | 37(1)
30(2)(d) | (3) | 37(3)
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
30(3)(a) | (1) | 30(1)
30(3)(a) | (2) | 30(2)
30(3)(b)(i) | (1) | 30(1)
30(3)(b)(i) | (2)(b) | 30(2)(b)
30(3)(b)(ii) | (2)(a) | 30(2)(a)
30(3)(b)(ii) | (2)(a) | 30(2)(a)
30(3)(b)(ii) | 37(4A) | 37(4A)
30(5)(b) | 63(a)(ii) | 63(a)(ii)
30(5)(b) | 63(a) | 63(a)
31(1)(a) | 30(1) | 30(1)
31(1)(a) | (2) | 30(2)
31(1)(a) | (4) | 30(4)
31(1)(a) | (5) | 30(5)
31(1)(c) | 29(1)(b) | 29(1)(b)
31(1)(c) | (d) | 29(1)(d)
31(1)(d) | 63(a)(ii) | 63(a)(ii)
32(2) | Fourth | Sch4
32(2) | 33 | 33
32(3) | 33 | 33
32(4) | 33 | 33
32(5) | 33 | 33
32(6) | 33 | 33
32(7) | 33 | 33
32(8)(a) | 33 | 33
32(8)(b) | 33 | 33
32(9) | 33 | 33
33(1) | 32 | 32
33(1)(d) | (a) | 33(1)(a)
33(1)(d) | (b) | 33(1)(b)
33(1)(d) | (c) | 33(1)(c)
33(2) | (1) | 33(1)
33(2)(a) | 29(1) | 29(1)
33(2)(b) | (a) | 33(2)(a)
33(3) | (1) | 33(1)
33(4) | (2)(a) | 33(2)(a)
33(5) | (2)(a) | 33(2)(a)
33(5) | (b) | 33(2)(b)
33(5) | (2)(a) | 33(2)(a)
33(6) | (1) | 33(1)
33(7) | (1) | 33(1)
34(1)(b) | (3) | 34(3)
34(2)(b) | (3) | 34(3)
35(1) | (2) | 35(2)
35(2) | (1) | 35(1)
35(2) | 34(3) | 34(3)
35(2) | (1) | 35(1)
36(1) | 34 | 34
36(1) | 35 | 35
36(2) | (1) | 36(1)
37(1) | (2) | 37(2)
37(2) | (1) | 37(1)
37(2A) | (1) | 37(1)
37(2A) | (2) | 37(2)
37(3) | (4) | 37(4)
37(3) | 37A | 37A
37(4) | (3) | 37(3)
37(4A) | (1) | 37(1)
37(4A) | (3) | 37(3)
38(2)(a) | 39(1) | 39(1)
38(2)(c) | 47 | 47
38(3)(a) | 39(1) | 39(1)
38(3A) | (3)(d) | 38(3)(d)
38(3A) | (e) | 38(3)(e)
38(3B) | (3)(d) | 38(3)(d)
38(3B) | (e) | 38(3)(e)
38(5) | (3)(c) | 38(3)(c)
38(5)(a) | 39(2) | 39(2)
38(6)(a) | 39(2) | 39(2)
38(8) | (7) | 38(7)
38(10)(b) | (a) | 38(10)(a)
39(1)(a) | 29 | 29
39(1)(b) | (2)(a) | 39(2)(a)
39(1)(b) | (d) | 39(2)(d)
39(1)(d) | (2) | 39(2)
39(2)(c) | 29 | 29
39(4) | (1) | 39(1)
39(4) | (2) | 39(2)
40(1) | 39(1) | 39(1)
40(1) | (2) | 39(2)
40(1) | 41 | 41
40(1) | 39(3) | 39(3)
40(2) | 41 | 41
40(2) | 108(3) | 108(3)
40(3) | 41 | 41
40(3) | 47(3) | 47(3)
40(4) | 41 | 41
40(5) | 41 | 41
40(6) | 41 | 41
40(7) | (6) | 40(6)
40(9) | (6) | 40(6)
40(10) | (9) | 40(9)
40(11) | (10) | 40(10)
41(1) | 40(2) | 40(2)
41(2) | (1) | 41(1)
41(3) | 40(2) | 40(2)
41(3) | (4) | 41(4)
41(3)(c) | 37 | 37
41(4) | (3) | 41(3)
41(5) | (3) | 41(3)
41(6) | 40(2) | 40(2)
41(6) | 40(2) | 40(2)
41(7) | (6) | 41(6)
41(8) | 40(2) | 40(2)
41(8) | (1) | 41(1)
41(8) | (3) | 41(3)
41(8) | (6) | 41(6)
42(1) | 18 | 18
42(2) | (1) | 42(1)
43(1)(a) | 30 | 30
43(1)(b) | 40 | 40
43(1)(b) | 41 | 41
43(2)(a) | (3) | 43(3)
43(3) | (2)(a) | 43(2)(a)
43(3)(c) | (b) | 43(3)(b)
43(4) | (2) | 43(2)
43(4) | (3) | 43(3)
43(4)(a)(ii) | (3)(b) | 43(3)(b)
43(4)(a)(iii) | (i) | 43(4)(a)(i)
43(6A) | (6) | 43(6)
43(8) | (2) | 43(2)
43(9) | 30 | 30
43(9) | 40 | 40
44(2) | 40 | 40
44(2) | 41(6) | 41(6)
45(1) | 134 | 134
46(3)(a) | 11 | 11
46(3)(ba) | 65(2) | 65(2)
46(3)(ba) | (3) | 65(3)
46(3)(c) | 65(4) | 65(4)
46(3)(d) | 65(10) | 65(10)
46(3)(e) | (c) | 46(3)(c)
46(3)(e) | 65(5) | 65(5)
46(3)(e) | (6) | 65(6)
46(3)(f) | 65(7) | 65(7)
46(3)(g) | 65(1) | 65(1)
47(1)(a) | 66 | 66
47(1)(b)(ii) | 29(1)(g) | 29(1)(g)
47(1)(b)(iii) | 26(4) | 26(4)
47(1)(b)(vi) | 38(10) | 38(10)
47(1)(b)(viii) | (2) | 47(2)
47(1)(c)(i) | 39(1) | 39(1)
47(1)(c)(i) | (2) | 39(2)
47(1)(c)(ii) | 39(1) | 39(1)
47(1)(c)(ii) | (2) | 39(2)
47(1)(c)(iii) | 40 | 40
47(1)(c)(iii) | 41 | 41
47(1)(c)(iv) | 30 | 30
47(1)(c)(v) | 40(6)(b) | 40(6)(b)
47(1A) | 46(3) | 46(3)
47(2) | (1)(b) | 47(1)(b)
47(3) | (1)(c) | 47(1)(c)
47(4) | (1)(b) | 47(1)(b)
47A(1)(a) | 3 | 3
47A(1)(a) | 8 | 8
47A(1)(a) | 16 | 16
47A(2) | (1)(a) | 47A(1)(a)
48(1A) | (1) | 48(1)
48(3) | (2) | 48(2)
49(1)(d) | 34 | 34
49(1)(g) | 50 | 50
49(1)(g) | 51 | 51
49(3) | (1) | 49(1)
50 | 49(1)(b) | 49(1)(b)
51(1) | 49(1)(a) | 49(1)(a)
51(1) | (c) | 49(1)(c)
51(1) | (d) | 49(1)(d)
51(1) | (e) | 49(1)(e)
51(1) | (f) | 49(1)(f)
51(1) | (g) | 49(1)(g)
51(2) | (1) | 51(1)
51(3) | (2) | 51(2)
51(3) | (1) | 51(1)
52(1) | 51 | 51
52(3) | 51 | 51
53(1) | 53A | 53A
53(1) | 80(4) | 80(4)
53(2) | (1) | 53(1)
53(7) | (6) | 53(6)
53(8) | (6) | 53(6)
53(8) | (7) | 53(7)
53(8)(b)(ii) | (12) | 53(12)
53(9) | (6) | 53(6)
53(9) | (7) | 53(7)
53(9) | (8) | 53(8)
53(9A) | (6) | 53(6)
53(9A) | (7) | 53(7)
53(9A) | (8) | 53(8)
53(9A) | (9) | 53(9)
53(9A) | (1) | 53(1)
53(9B) | (6) | 53(6)
53(9B) | (7) | 53(7)
53(9B) | (8) | 53(8)
53(9B) | (9) | 53(9)
53(9B) | (9A) | 53(9A)
53(9B) | (1) | 53(1)
53(11) | Second | Sch2
53(12) | (8)(b) | 53(8)(b)
53(12)(b) | (1) | 53(1)
53A(2) | (1) | 53A(1)
53A(3) | 53(6) | 53(6)
53A(3) | 53(7) | 53(7)
53A(3) | (8) | 53(8)
53A(3) | (9) | 53(9)
53A(3) | (9A) | 53(9A)
53A(3) | (9B) | 53(9B)
53A(3) | 53 | 53
53A(3)(b) | (a) | 53A(3)(a)
53B(1) | (2) | 53B(2)
53B(1) | (3) | 53B(3)
53B(1) | (4) | 53B(4)
54(1)(f) | 53(2) | 53(2)
54(1)(f) | (3) | 53(3)
54(3) | (1)(e) | 54(1)(e)
54(3) | (f) | 54(1)(f)
54(3A) | (3) | 54(3)
54(4) | Second | Sch2
54(4)(a) | (3) | 54(3)
56(d) | 47 | 47
57(1)(c) | 47(1)(c) | 47(1)(c)
57(4) | (3) | 57(3)
58(4) | (1) | 58(1)
58(4)(b) | 59 | 59
60(1) | (2) | 60(2)
60(1) | (3) | 60(3)
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
60(9) | (3) | 60(3)
62(1)(c) | 41 | 41
62(1)(c) | 108(3) | 108(3)
64(2) | (1) | 64(1)
64(3) | (1) | 64(1)
64(4) | (1) | 64(1)
65(3) | (8) | 65(8)
65(3) | (2) | 65(2)
65(9) | (8) | 65(8)
65(11) | (10) | 65(10)
66(1) | (3) | 66(3)
66(2) | (1) | 66(1)
66(3)(a) | (1)(a) | 66(1)(a)
66(3)(b) | (1)(b) | 66(1)(b)
67(1) | (2) | 67(2)
67(1) | 66(1) | 66(1)
67(2)(c) | 59 | 59
67(6) | (3) | 67(3)
67(7) | (1) | 67(1)
67(8) | (3) | 67(3)
68(3) | (1) | 68(1)
70(2) | 69 | 69
71(1) | 70 | 70
71(2) | (1)(b) | 71(1)(b)
71(4) | (1)(b) | 71(1)(b)
71(5) | (2) | 71(2)
71(5) | (1)(b) | 71(1)(b)
73(1)(c) | (2) | 73(2)
73(2) | (1)(c) | 73(1)(c)
73(2) | (1) | 73(1)
73(3) | (1) | 73(1)
76(1) | (2) | 76(2)
76(2) | (1) | 76(1)
76(3) | (2) | 76(2)
76(3) | (1) | 76(1)
76(4) | (2) | 76(2)
77(2) | (1)(c) | 77(1)(c)
78(1)(a) | 76(1) | 76(1)
78(1)(a)(ii) | (2)(b) | 78(2)(b)
78(1)(b) | 76(2) | 76(2)
78(1)(b) | (2)(b) | 78(2)(b)
78(2) | (3) | 78(3)
78(2)(a) | (1)(a) | 78(1)(a)
78(3) | (1)(a)(i) | 78(1)(a)(i)
78(3) | (2)(b) | 78(2)(b)
78(4)(b) | (2)(b) | 78(2)(b)
78(5) | (6) | 78(6)
78(5) | (7) | 78(7)
78(5) | 84 | 84
78(6)(a) | (2)(b) | 78(2)(b)
78(6)(b) | (2)(b) | 78(2)(b)
78(7) | (8) | 78(8)
78(7)(a) | (2)(b) | 78(2)(b)
78(7)(b) | (2)(b) | 78(2)(b)
78(8) | (7) | 78(7)
78(8) | 77 | 77
79(1)(a) | 78(2) | 78(2)
79(3) | 34(1)(a) | 34(1)(a)
79(3) | (3) | 34(3)
79(3) | (5) | 34(5)
79(3) | 35 | 35
79(3) | 37 | 37
79(3) | 46 | 46
79(3) | 86 | 86
79(3) | 6 | Part5Div6
79(4) | (3) | 79(3)
79(7) | (6) | 79(6)
80(2) | First | Sch1
80(3) | (4) | 80(4)
80(4A) | (4) | 80(4)
80(4A)(a) | 53A | 53A
80(4A)(b) | 53A | 53A
80(4A)(b)(ii) | (i) | 80(4A)(b)(i)
80(5) | 3 | Part5Div3
80(5) | 53A | 53A
80(6) | Second | Sch2
82(4) | 32 | 32
82(4) | 33 | 33
83(2) | (1) | 83(1)
83(2) | 81 | 81
85(1) | (1A) | 85(1A)
85(1) | (1B) | 85(1B)
85(1)(b)(ii) | (a) | 85(1)(a)
85(1)(b)(ii) | (b) | 85(1)(b)
85(1A)(a) | (1)(a) | 85(1)(a)
85(1A)(b) | (1)(a) | 85(1)(a)
85(1B)(a) | (1)(b) | 85(1)(b)
85(1B)(b) | (1)(b) | 85(1)(b)
85(3) | (2) | 85(2)
85(3)(b) | 81 | 81
85A(1) | 85 | 85
85A(3) | (4) | 85A(4)
86(b) | (b) | 86(b)
87(2) | (1) | 87(1)
87(3) | 40 | 40
87(3) | (2) | 40(2)
87(3) | (2) | 87(2)
89(3)(b) | 90(4) | 90(4)
89(4) | (3)(b) | 89(3)(b)
89(5)(a) | 99(1) | 99(1)
89(5)(a) | (4) | 89(4)
89(5)(b) | (4) | 89(4)
89(5)(c) | (4) | 89(4)
90(5) | (4) | 90(4)
90(5) | (6) | 90(6)
90(6) | (4) | 90(4)
92(3) | (2) | 92(2)
92(3)(a) | (1)(a) | 92(1)(a)
92(3)(b) | (1)(b) | 92(1)(b)
92(4) | (1)(b) | 92(1)(b)
93(1) | (3) | 93(3)
93(1) | 89 | 89
93(3) | (1) | 93(1)
96(2) | (1) | 96(1)
99(3) | (2) | 99(2)
99(4) | (1) | 99(1)
101(1) | (4) | 101(4)
101(1) | (6) | 101(6)
101(1) | (7) | 101(7)
101(2) | (1) | 101(1)
101(3) | (1) | 101(1)
101(5) | (4) | 101(4)
101(6) | (1) | 101(1)
102(2) | (1) | 102(1)
102(3) | (1) | 102(1)
102(3) | (2) | 102(2)
102(4) | (1)(b) | 102(1)(b)
103(2) | (1) | 103(1)
104(2) | (1) | 104(1)
104(3)(a) | (1) | 104(1)
104(3)(b) | 32 | 32
104(3)(b) | 33 | 33
104(3)(b) | 82 | 82
105(2) | (1) | 105(1)
105(2) | 33 | 33
105(2) | 82 | 82
105(3) | (2) | 105(2)
107 | 40(6) | 40(6)
107 | 79 | 79
108(1)(a) | 40 | 40
108(1)(a) | 41(3) | 41(3)
108(1)(a) | (4) | 41(4)
108(1)(b) | 41(3) | 41(3)
108(1)(b) | (4) | 41(4)
108(2) | (1) | 108(1)
108(3) | 40(2) | 40(2)
108(3) | (1) | 108(1)
109(1) | 75 | 75
109(2) | 79(6) | 79(6)
110 | 6 | Part5Div6
110 | 7 | Part5Div7
110 | 5 | Part5
111(b) | 37(4) | 37(4)
112(2) | (1) | 112(1)
114(1) | 30 | 30
114(2) | 31 | 31
115(2) | (1) | 115(1)
117(2) | (1) | 117(1)
118(1)(b) | 119 | 119
118(2) | (1) | 118(1)
118(3) | 119 | 119
118(6) | (5) | 118(5)
119(1) | (2) | 119(2)
119(3) | (1) | 119(1)
119(3) | (2) | 119(2)
125(2) | (1) | 125(1)
126(2)(a) | (1)(a) | 126(1)(a)
126(2)(b) | (1)(b) | 126(1)(b)
126(4) | (1) | 126(1)
126(4) | (3) | 126(3)
126(4)(a) | (1) | 126(1)
126(4)(a) | (2)(a) | 126(2)(a)
126(4)(b) | (3) | 126(3)
126(5) | (1) | 126(1)
126(5) | (2) | 126(2)
126(5A) | (5) | 126(5)
126(6)(b) | (1) | 126(1)
126(8)(c) | 127 | 127
126(9) | (1) | 126(1)
126(9) | (2) | 126(2)
126(9) | (3) | 126(3)
126(9) | (5) | 126(5)
126(9)(a)(iv) | (i) | 126(9)(a)(i)
126(9)(a)(iv) | (ii) | 126(9)(a)(ii)
126(9)(a)(iv) | (iii) | 126(9)(a)(iii)
126(9)(b) | 136 | 136
127(1)(b) | (a) | 127(1)(a)
129(1A) | (1) | 129(1)
129(1B) | (1) | 129(1)
129(1B) | (1)(c) | 129(1)(c)
129(1B)(b) | (5)(b) | 129(5)(b)
129(3) | (2) | 129(2)
129(3)(a) | (1) | 129(1)
129(3)(a) | 28 | 28
129(5)(a) | (1) | 129(1)
129(5)(d) | (1)(c) | 129(1)(c)
129(6) | (2) | 129(2)
131(4) | 3(3) | 3(3)
134(3) | (2) | 134(2)
134(4) | (1) | 134(1)
134(4) | (3)(a) | 134(3)(a)
135(1) | First | Sch1
135(1) | Second | Sch2
135(2) | (1) | 135(1)
136(2) | (1) | 136(1)
136(2)(ab) | 18(1) | 18(1)
136(4) | (1) | 136(1)
136(5) | (1) | 136(1)
136(6) | (1) | 136(1)
136(6) | (5) | 136(5)
136(6) | (5) | 136(5)
136(6) | (7) | 136(7)
136(6) | (8) | 136(8)
136(7) | (5) | 136(5)
136(7) | (1) | 136(1)
136(8) | (1) | 136(1)
136(8) | (5) | 136(5)
137(1) | 1 | Sch4:Part1
137(1) | Fourth | Sch4
138(2) | 2 | Sch4:Part2
138(2) | Fourth | Sch4
139(1) | Fourth | Sch4
139(2) | Fourth | Sch4"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
38(3A) | (3)(d) | 38(3)(d) | not started
38(3A) | (e) | 38(3)(e) | not started
38(3B) | (3)(d) | 38(3)(d) | not started
38(3B) | (e) | 38(3)(e) | not started"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Building and Construction Authority Act 1999. -/
noncomputable def toBuildingAndConstructionAuthorityAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toBuildingAndConstructionAuthorityAct_checked : Checked provisions BuildingAndConstructionAuthorityAct.provisions toBuildingAndConstructionAuthorityAct .nil :=
  checked BuildingAndConstructionAuthorityAct.sorted (by decide +kernel)

/-- To Boundaries and Survey Maps Act 1998. -/
noncomputable def toBoundariesAndSurveyMapsAct : Tree Ref := refs% "
2(1)(c) | 3 | 3"

theorem toBoundariesAndSurveyMapsAct_checked : Checked provisions BoundariesAndSurveyMapsAct.provisions toBoundariesAndSurveyMapsAct .nil :=
  checked BoundariesAndSurveyMapsAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(1)(e) | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(b) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
12(4)(b)(i) | 23 | 23
12(4)(c) | 12 | 12
13(2)(a) | 84A | 84A
13(2)(a) | 84D | 84D
13(2)(a) | 84E | 84E
13(2)(a) | 84F | 84F
13(2)(a) | 84FA | 84FA
13(2)(a) | 84FB | 84FB
24(5) | 78 | 78
24(5) | 81 | 81
34(1)(a) | 23 | 23
38(9A) | 5A | Part5A
38(9A) | Second | Sch2
38(9B) | 5A | Part5A
47(1)(c)(vi) | 84A | 84A
47(1)(c)(vi) | 84FA | 84FA
47(1A) | 84A | 84A
47(1A) | 84FA | 84FA
74 | 77 | 77
74 | 78 | 78
78(4)(b) | 10A | 10A
84(3) | 5 | Part5"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
16(2)(fa) | 31M | 31M
16(2)(fa) | 31N | 31N
39(1)(e) | 31M | 31M
39(1)(e) | 31N | 31N"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
26(11) | 2(1) | 2(1)"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
43(7) | 80 | 80"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
43(7) | 15 | 15"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
47(1)(b)(vii) | 3 | 3
47(1)(b)(vii) | 8 | 8
47(1)(b)(vii) | 16 | 16
47(1)(b)(vii) | 10 | 10
47(1)(c)(vii) | 3 | 3
47(1)(c)(vii) | 8 | 8
47(1)(c)(vii) | 16 | 16
47(1)(c)(vii) | 10 | 10
47A(1)(a) | 10 | 10
85A(4) | 16 | 16
85A(5) | 49(1) | 49(1)"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
131(4) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch4:1(b) | 3(1) | earlierLaw
Sch4:5(3) | 12 | earlierLaw
Sch4:13(1) | 10 | earlierVersion
Sch4:14(1) | 10 | earlierVersion
Sch4:14(2) | 10 | earlierVersion
Sch4:14(2)(a) | First | earlierVersion
Sch4:14(2)(b) | 41 | earlierVersion
Sch4:14(3) | First | earlierVersion
Sch4:14(4) | 41 | earlierVersion
Sch4:15(2) | 51 | earlierVersion
Sch4:16 | Third | earlierVersion
Sch4:17(1) | 7 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1828, 730, 4, 12, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingAndConstructionAuthorityAct.size + toBoundariesAndSurveyMapsAct.size + toPlanningAct.size + toPropertyTaxAct.size + toLandTitlesStrataAct.size + toEnvironmentalPublicHealthAct.size + toBuildingControlAct.size + toLandTitlesAct.size + toRegistrationOfDeedsAct.size + toLandAcquisitionAct.size + toFinancialProcedureAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingAndConstructionAuthorityAct_checked
#print axioms toBoundariesAndSurveyMapsAct_checked
#print axioms toPlanningAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toLandTitlesAct_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.BuildingMaintenanceAndStrataManagementAct
