import Law
import Tables.ElectricVehiclesChargingAct2022
import Tables.ElectricityAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.CybersecurityAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CompaniesAct
import Tables.PlanningAct
import Tables.ParkingPlacesAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.PropertyTaxAct
import Tables.PenalCode
import Tables.InterpretationAct
/-! Electric Vehicles Charging Act 2022. Act 43 of 2022. 578 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ElectricVehiclesChargingAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 100 | 100
Sch:1 | 6 | 6
Sch:1(b) | 7 | 7
Sch:1(b)(i) | 7(3) | 7(3)
Sch:2 | 18 | 18
Sch:2(b) | 19 | 19
Sch:2(b)(i) | 19 | 19
Sch:3 | 41 | 41
Sch:3(b) | 42 | 42
Sch:3(b) | 6 | Part6
Sch:3(b)(i) | 43 | 43
2(d) | (a) | 2(a)
2(d) | (b) | 2(b)
2(d) | (c) | 2(c)
2(d) | 7(3) | 7(3)
2(d) | 89 | 89
2(d) | 4(4) | 4(4)
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
2(b) | 4(1) | 4(1)
2(b) | 4(2) | 4(2)
2(b) | 7(3) | 7(3)
2(b) | 6 | Part6
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
2(c) | (c) | 2(c)
2(c) | 22 | 22
2(c) | 19 | 19
2(c) | 20 | 20
2(c) | 27 | 27
2(b) | 94 | 94
2(b) | 7(3) | 7(3)
2(b) | 7(3) | 7(3)
2(b) | 4 | Part4
3(3) | (2) | 3(2)
4(3) | (2) | 4(2)
6(1) | (2) | 6(2)
6(2) | (1) | 6(1)
6(2)(c) | 9(3)(b) | 9(3)(b)
6(2)(c) | 7(3) | 7(3)
6(3) | (1) | 6(1)
7(1) | (3) | 7(3)
7(2) | (1) | 7(1)
7(3) | (4) | 7(4)
7(3) | (5) | 7(5)
7(4) | (3) | 7(3)
7(4)(b)(ii) | (2)(c) | 7(2)(c)
8(1) | 7(3) | 7(3)
8(2) | (1)(b) | 8(1)(b)
8(3) | (2) | 8(2)
9(1) | 7(3) | 7(3)
9(1)(b) | 7(3) | 7(3)
9(1)(c) | 7(3) | 7(3)
9(2) | 7(3) | 7(3)
9(2) | (1) | 9(1)
9(3) | (2)(c) | 9(2)(c)
9(3) | (5) | 9(5)
9(3) | 7(3) | 7(3)
9(4) | 7(3) | 7(3)
9(5) | 7(3) | 7(3)
9(5) | (4) | 9(4)
9(6) | (3)(b) | 9(3)(b)
10(1) | 9 | 9
10(1) | 7(3) | 7(3)
10(1)(b) | 9(3)(a) | 9(3)(a)
10(2) | (1) | 10(1)
10(2) | 7(3) | 7(3)
10(2)(a) | 8 | 8
10(2)(a) | 9(5) | 9(5)
10(2)(b) | 9(3)(a) | 9(3)(a)
10(3) | (2)(a) | 10(2)(a)
10(3) | (b) | 10(2)(b)
10(3)(b)(ii) | 7(3) | 7(3)
11(1)(b) | 9(3)(b) | 9(3)(b)
11(1)(b) | 12 | 12
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
11(4) | (3) | 11(3)
11(5) | (1) | 11(1)
11(5) | (3) | 11(3)
12(2) | (1) | 12(1)
12(2)(a)(i) | 9(3)(b) | 9(3)(b)
12(2)(c) | (1)(b) | 12(1)(b)
12(4) | 9(3)(b) | 9(3)(b)
13(1) | 12 | 12
13(2) | 12 | 12
13(2) | (1) | 13(1)
13(2)(b) | 12 | 12
13(3) | (2) | 13(2)
14(c) | 9(3)(b) | 9(3)(b)
14(c) | 7(3) | 7(3)
15(4) | (1) | 15(1)
15(4) | (3) | 15(3)
15(5)(d) | (c) | 15(5)(c)
15(5)(d) | (d) | 15(5)(d)
16 | 15(1) | 15(1)
16(a)(ii) | 15(1) | 15(1)
17(1) | 15(1) | 15(1)
17(1) | (4) | 17(4)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4) | (1) | 17(1)
17(5) | (4) | 17(4)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
19(4)(a) | 23 | 23
19(4)(b) | 24 | 24
20(2) | (1)(c) | 20(1)(c)
20(3) | (2) | 20(2)
20(4) | (3) | 20(3)
21(1)(c) | 25(1) | 25(1)
21(2) | (1) | 21(1)
21(2) | 20(1)(c) | 20(1)(c)
21(3) | (2) | 21(2)
21(4) | (3) | 21(3)
22(4)(b) | (5) | 22(5)
22(5)(c) | (a) | 22(5)(a)
22(5)(c) | (a) | 22(5)(a)
22(5)(c) | (b) | 22(5)(b)
23(1)(b) | 9(3)(b) | 9(3)(b)
23(1)(b) | 7(3) | 7(3)
23(2)(b) | 9(3)(b) | 9(3)(b)
23(2)(b) | 7(3) | 7(3)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(5) | (4) | 23(4)
23(7) | (6) | 23(6)
24(1)(b) | 9(3)(b) | 9(3)(b)
24(1)(b) | 7(3) | 7(3)
24(2) | (1) | 24(1)
24(4) | (3) | 24(3)
25(1)(b)(i) | (3)(b)(i) | 25(3)(b)(i)
25(1)(b)(ii) | (3)(b)(ii) | 25(3)(b)(ii)
25(2)(a) | 23 | 23
25(3)(b)(ii) | (a) | 25(3)(a)
25(3)(c) | (b) | 25(3)(b)
25(3)(c) | (1) | 25(1)
25(4) | (1) | 25(1)
25(5) | (3) | 25(3)
26(1) | 23 | 23
26(1) | 25(3)(b)(i) | 25(3)(b)(i)
26(2) | (1) | 26(1)
26(2)(a) | (1) | 26(1)
26(2)(b) | (1) | 26(1)
26(3) | (2) | 26(2)
27(2)(b) | (1) | 27(1)
27(3) | (2) | 27(2)
28(3)(a) | (1) | 28(1)
29(2) | (1) | 29(1)
29(3) | 18 | 18
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
30(4) | (1) | 30(1)
30(4) | (2) | 30(2)
30(5) | 18 | 18
31(3) | (1) | 31(1)
31(4) | (2) | 31(2)
32(1)(a) | 8(1)(b) | 8(1)(b)
32(1)(b) | 13(1) | 13(1)
32(1)(c) | 20(1)(c) | 20(1)(c)
32(2) | (1) | 32(1)
32(3)(a) | 8(1)(b) | 8(1)(b)
32(3)(b) | 13(1) | 13(1)
32(3)(c) | 20(1)(c) | 20(1)(c)
32(4) | (3) | 32(3)
33(1)(a) | 8(1)(b) | 8(1)(b)
33(1)(b) | 13(1) | 13(1)
33(1)(c) | 20(1)(c) | 20(1)(c)
33(2)(a) | (1) | 33(1)
33(2)(b) | (1) | 33(1)
33(2)(b) | (1) | 33(1)
35(1) | (2) | 35(2)
35(2) | (1) | 35(1)
35(2)(d)(iv) | (c) | 35(2)(c)
35(3) | (1) | 35(1)
35(3)(a) | 93 | 93
35(3)(b)(i) | 93 | 93
35(4) | (1) | 35(1)
35(5) | (1) | 35(1)
35(5) | (2)(c) | 35(2)(c)
35(6) | (5) | 35(5)
36(1) | 35(1)(b) | 35(1)(b)
36(1) | (c) | 35(1)(c)
36(1) | 35(1) | 35(1)
36(2) | (1) | 36(1)
37(1) | (2) | 37(2)
37(1) | (3) | 37(3)
37(1) | (4) | 37(4)
37(1) | (5) | 37(5)
37(4) | (5) | 37(5)
38(2) | 93 | 93
38(3)(a) | 93 | 93
38(5) | (4) | 38(4)
38(6)(a) | (2) | 38(2)
38(6)(b) | (3)(a) | 38(3)(a)
38(6)(c) | (3)(b) | 38(3)(b)
38(6)(c) | (3)(b) | 38(3)(b)
39(3) | (2) | 39(2)
40 | 53 | 53
41(1)(b) | 92 | 92
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
42(4)(b) | (5) | 42(5)
42(5)(c) | (b) | 42(5)(b)
43(1) | 42 | 42
43(2)(b)(ii) | (i) | 43(2)(b)(i)
43(3) | (2)(e) | 43(2)(e)
43(3)(a) | 53 | 53
43(3)(a) | 54 | 54
43(3)(c) | (b) | 43(3)(b)
43(4) | (2) | 43(2)
43(4) | (3) | 43(3)
43(5) | (1) | 43(1)
43(5) | 46(2) | 46(2)
43(5) | (3) | 46(3)
43(5) | (4) | 46(4)
44(1) | (2) | 44(2)
44(1) | 53 | 53
44(2) | 53 | 53
44(4) | (3) | 44(3)
45(2)(m)(ii) | (i) | 45(2)(m)(i)
46(3) | (2) | 46(2)
46(4)(a) | (3)(a) | 46(3)(a)
46(4)(b) | (3)(b) | 46(3)(b)
46(4)(c) | (2) | 46(2)
46(4)(c) | (2) | 46(2)
47(3) | (1) | 47(1)
47(4) | (1) | 47(1)
47(5) | (1) | 47(1)
47(6) | (1) | 47(1)
47(7) | 43(2) | 43(2)
47(7) | (3) | 43(3)
47(7) | (4) | 43(4)
47(7) | (5) | 43(5)
47(7) | (1) | 47(1)
47(8) | (1) | 47(1)
47(9) | (8) | 47(8)
49(2) | (1) | 49(1)
49(2)(a) | (1) | 49(1)
49(2)(b) | (1) | 49(1)
49(2)(c) | (1) | 49(1)
49(3) | (2) | 49(2)
49(4) | (1) | 49(1)
50(2) | (1) | 50(1)
51(1)(c) | (a) | 51(1)(a)
51(1)(c) | (b) | 51(1)(b)
51(1)(c) | (2) | 51(2)
51(1)(c) | (3) | 51(3)
51(2) | (1) | 51(1)
51(5) | (1) | 51(1)
51(5)(b) | (a) | 51(5)(a)
51(6) | (5) | 51(5)
51(8) | (9) | 51(9)
52(2) | (1) | 52(1)
52(4) | (1) | 52(1)
52(5) | (4) | 52(4)
52(6) | (4)(b) | 52(4)(b)
52(7) | (6) | 52(6)
52(8) | (4) | 52(4)
52(8) | (4)(b) | 52(4)(b)
52(8) | (4)(b) | 52(4)(b)
52(8) | (4)(a) | 52(4)(a)
53(1) | 55 | 55
53(1)(a)(iv) | (2)(c) | 53(2)(c)
53(1)(a)(iv) | (e) | 53(2)(e)
53(1)(a)(iv) | 52 | 52
53(1)(g) | 43(1) | 43(1)
53(1)(g) | 44(1) | 44(1)
53(2)(c)(i) | (1)(a) | 53(1)(a)
53(5) | (1)(c) | 53(1)(c)
54(1) | 55 | 55
54(1) | 53 | 53
54(1) | (2) | 54(2)
54(1) | 53(1) | 53(1)
54(2) | 53(1) | 53(1)
54(2)(b)(i) | 53(1)(a) | 53(1)(a)
54(4) | 53(4) | 53(4)
54(4) | (5) | 53(5)
55(1) | 53(1) | 53(1)
55(1) | (2) | 53(2)
55(1) | 54(2) | 54(2)
55(1)(b) | 53(1) | 53(1)
55(1)(b) | (2) | 53(2)
55(1)(b) | 54(2) | 54(2)
55(2) | (1)(c) | 55(1)(c)
55(2) | 53(1) | 53(1)
55(2) | (2) | 53(2)
55(2) | 54(2) | 54(2)
55(3) | (2) | 55(2)
55(4) | 68 | 68
55(4) | 53(1) | 53(1)
55(4) | 53(2) | 53(2)
55(4) | 54(2) | 54(2)
55(4) | (3) | 55(3)
55(5) | 53 | 53
55(6) | 53(2) | 53(2)
55(6) | 54(2) | 54(2)
57(3)(d)(ii) | (b) | 57(3)(b)
57(3)(d)(iii) | (1) | 57(1)
57(4) | (1) | 57(1)
57(7) | (6) | 57(6)
61(1) | 62 | 62
61(1) | 63 | 63
61(1)(b) | (2) | 61(2)
61(1)(c)(i) | (2) | 61(2)
61(1)(c)(ii) | (2) | 61(2)
61(1)(d) | (2) | 61(2)
61(2)(b) | (1)(b) | 61(1)(b)
61(2)(c) | (1)(c) | 61(1)(c)
62(2) | 64(1)(b) | 64(1)(b)
62(2) | 65(1)(b) | 65(1)(b)
62(3) | (2) | 62(2)
63(2) | (1) | 63(1)
64(1) | (10) | 64(10)
64(2) | (1)(a) | 64(1)(a)
64(3) | (1) | 64(1)
64(4) | (3) | 64(3)
64(4) | (1) | 64(1)
64(5) | (3) | 64(3)
64(6) | (5) | 64(5)
64(6) | (1) | 64(1)
64(6) | (1) | 64(1)
64(7) | (1) | 64(1)
64(7)(a) | (1) | 64(1)
64(9) | (8) | 64(8)
64(10) | (1)(a) | 64(1)(a)
64(10) | (b) | 64(1)(b)
65(1) | (12) | 65(12)
65(1) | (4) | 65(4)
65(2) | (1)(a) | 65(1)(a)
65(3) | (1) | 65(1)
65(3) | (4) | 65(4)
65(4) | (1) | 65(1)
65(4) | (3) | 65(3)
65(5) | (3) | 65(3)
65(5) | (4) | 65(4)
65(6)(a) | (3) | 65(3)
65(7) | (3) | 65(3)
65(7) | (4) | 65(4)
65(8) | (3) | 65(3)
65(8) | (1) | 65(1)
65(8) | (1) | 65(1)
65(9) | (1) | 65(1)
65(9)(a) | (1) | 65(1)
65(11) | (10) | 65(10)
65(12)(a) | 2 | Part8Div2
65(12)(b) | (1)(a) | 65(1)(a)
65(12)(b) | (b) | 65(1)(b)
65(13) | 64(11) | 64(11)
65(13)(c) | (b) | 65(13)(b)
65(13)(d) | (a) | 65(13)(a)
65(13)(d) | (b) | 65(13)(b)
65(13)(d) | (c) | 65(13)(c)
66(2) | (1) | 66(1)
66(4) | (1) | 66(1)
67(a) | 9(1) | 9(1)
67(a) | 7(3) | 7(3)
67(b) | 43(1)(b) | 43(1)(b)
67(c) | 45 | 45
67(d) | 46 | 46
67(e) | 47 | 47
67(f) | 48 | 48
67(g) | 52(1) | 52(1)
67(h) | 53(1) | 53(1)
67(i) | 53 | 53
67(i) | 54(2) | 54(2)
67(a) | 7(3) | 7(3)
67(a) | (a) | 67(a)
67(b) | (b) | 67(b)
67(c) | (h) | 67(h)
67(c) | (i) | 67(i)
68(3) | (2) | 68(2)
69(1) | 68 | 68
69(2) | 68 | 68
69(2) | 7 | 7
69(2) | 9 | 9
69(2) | 6 | Part6
69(3) | (1) | 69(1)
69(4) | 70 | 70
70(1) | 68 | 68
70(2) | 68 | 68
70(2) | (1) | 70(1)
71(1) | 6 | 6
71(1) | 11 | 11
71(1) | 18 | 18
71(1) | 23 | 23
71(1) | 24 | 24
71(1) | 29 | 29
71(1) | 30 | 30
71(1) | 32 | 32
71(1) | 33 | 33
71(1)(a) | 8(1)(b) | 8(1)(b)
71(1)(b) | 13(1) | 13(1)
71(2) | 6 | 6
71(2) | 11 | 11
71(2) | 18 | 18
71(2) | 23 | 23
71(2) | 24 | 24
71(2) | 29 | 29
71(2) | 30 | 30
71(2) | 32 | 32
71(2) | 33 | 33
71(2) | 20(1)(c) | 20(1)(c)
73(1)(b) | 4 | Part6Div4
73(1)(b) | 6 | Part6
74(1)(c)(i) | 18 | 18
74(1)(c)(i) | 23 | 23
74(1)(c)(i) | 24 | 24
74(1)(c)(i) | 29 | 29
74(1)(c)(i) | 30 | 30
74(1)(c)(ii) | 39(1) | 39(1)
74(1)(c)(ii) | 37 | 37
74(2) | (1) | 74(1)
74(3) | (2) | 74(2)
74(4) | (3)(b) | 74(3)(b)
74(5) | (2)(f) | 74(2)(f)
74(6)(b)(i) | 18 | 18
74(6)(b)(i) | 23 | 23
74(6)(b)(i) | 24 | 24
74(6)(b)(i) | 29 | 29
74(6)(b)(i) | 30 | 30
74(6)(b)(i) | 5 | Part5
74(7) | (1) | 74(1)
75(2) | 74(3) | 74(3)
75(2) | (4) | 74(4)
75(2) | (5) | 74(5)
75(3) | (1)(b) | 75(1)(b)
75(3) | (c) | 75(1)(c)
75(3) | (d) | 75(1)(d)
76(2) | (1) | 76(1)
76(2)(a) | 73(1) | 73(1)
76(3) | (1) | 76(1)
76(4) | 73(1) | 73(1)
76(4) | (2) | 76(2)
77(1) | 73(1) | 73(1)
77(2) | (1)(d) | 77(1)(d)
77(3) | 73(1) | 73(1)
78(2) | (1) | 78(1)
78(2)(d) | (3) | 78(3)
78(3) | (1) | 78(1)
78(4) | (1) | 78(1)
78(4)(a) | (1) | 78(1)
78(5) | (4) | 78(4)
78(5) | (1) | 78(1)
78(6) | (5) | 78(5)
78(7) | (4) | 78(4)
80(1)(a) | 74(2) | 74(2)
80(1)(a) | 75(1) | 75(1)
80(1)(b) | 76(2) | 76(2)
80(1)(b) | 77(1) | 77(1)
80(1)(c) | 77(3) | 77(3)
80(2)(a) | 76(2) | 76(2)
80(2)(a) | 77 | 77
80(2)(b) | 76(2) | 76(2)
80(3) | (1) | 80(1)
80(4) | (1) | 80(1)
80(5) | 2 | Part2
80(5) | 6 | Part6
80(6) | (5) | 80(5)
82(1) | 74(2) | 74(2)
82(1) | 75(1) | 75(1)
82(1) | 78(4) | 78(4)
82(2) | 74(2) | 74(2)
82(2) | 75(1) | 75(1)
82(2) | 74(2) | 74(2)
82(2) | 75(1) | 75(1)
82(2) | 78(4) | 78(4)
82(2) | 84 | 84
82(3) | (2) | 82(2)
83(2)(b) | 18 | 18
83(2)(b) | 23 | 23
83(2)(b) | 24 | 24
83(2)(b) | 29 | 29
83(2)(b) | 30 | 30
83(2)(b) | 39 | 39
83(2)(b) | 5 | Part5
84 | 83 | 83
85(3) | (2) | 85(2)
85(5) | (2) | 85(2)
86(3) | (2) | 86(2)
86(5) | (2) | 86(2)
86(6)(b) | 85 | 85
89(3) | (2) | 89(2)
90(1)(a) | 43 | 43
90(1)(b) | 44 | 44
90(1)(c) | 53(2) | 53(2)
90(1)(c) | 54(2) | 54(2)
90(2)(a) | 43 | 43
90(2)(b) | 44 | 44
90(2)(c) | 53(2) | 53(2)
90(2)(c) | 54(2) | 54(2)
90(2)(d) | (1) | 90(1)
94(2)(e) | 23 | 23
94(2)(e) | 24 | 24
95(2) | (1) | 95(1)
95(4) | (1) | 95(1)
95(4) | (1) | 95(1)
95(4) | (5) | 95(5)
95(4) | (6) | 95(6)
95(5) | (1) | 95(1)
95(6) | (1) | 95(1)
97(a) | 2 | 2
100(1) | The Schedule | Sch
100(2) | the Schedule | Sch
100(3) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Electricity Act 2001. -/
noncomputable def toElectricityAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
60(b) | 2(1) | 2(1)
60(b) | 2(1) | 2(1)
98 | 2(1) | 2(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toElectricityActMissing : Tree Ref := refs% "
2(b) | 2(1) | 2(1) | added later
60(b) | 2(1) | 2(1) | added later
60(b) | 2(1) | 2(1) | added later
98 | 2(1) | 2(1) | text being amended"

theorem toElectricityAct_checked : Checked provisions ElectricityAct.provisions toElectricityAct toElectricityActMissing :=
  checked ElectricityAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(a) | 11 | 11
22(4) | 41 | 41
73(2) | 39 | 39
99(a) | (fa) | 6(1)(fa)
99(a) | 6(1) | 6(1)
99(b) | 6(1)(r)(vii) | 6(1)(r)(vii)
99(c) | (viii) | 6(1)(r)(viii)
99(c) | 6(1)(r) | 6(1)(r)
99(d) | (c) | Sch2:16(c)
99(d) | 16 | Sch2:16
99(d) | Second | Sch2
99(e) | 21 | Sch2:21
99(e) | Second | Sch2
99(f) | 2 | Sch5:Part2
99(f) | Fifth | Sch5"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Cybersecurity Act 2018. -/
noncomputable def toCybersecurityAct : Tree Ref := refs% "
45(2)(l) | 2(1) | 2(1)"

theorem toCybersecurityAct_checked : Checked provisions CybersecurityAct.provisions toCybersecurityAct .nil :=
  checked CybersecurityAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
53(5) | 125(2) | 125(2)
58(1)(b) | 7 | Part7
58(1)(d) | 71 | 71
58(2)(b) | 71 | 71
59(1) | 7 | Part7"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
58(1)(d) | 210 | 210
58(2)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
60(b) | 3 | 3
60(a) | 3 | Part3
60(b) | 21(6) | 21(6)
61(1)(b) | 21(6) | 21(6)
61(3) | 5 | 5
61(3) | 3 | Part3
61(3) | 5(2) | 5(2)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Parking Places Act 1974. -/
noncomputable def toParkingPlacesAct : Tree Ref := refs% "
60(b) | 2 | 2"

theorem toParkingPlacesAct_checked : Checked provisions ParkingPlacesAct.provisions toParkingPlacesAct .nil :=
  checked ParkingPlacesAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
65(13) | 2(1) | 2(1)
97(a) | 2(1) | 2(1)
97(b) | 29(1) | 29(1)
97(c) | (1) | 29(1)
97(c) | 29 | 29
97(d) | (3) | 32(3)
97(d) | 32 | 32
97(e) | (2) | 34(2)
97(e) | 34 | 34
97(f) | 34 | 34"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
65(13)(d) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
85(4)(a) | 5 | Chap5
85(4)(a) | 5A | Chap5A
86(4)(a) | 5 | Chap5
86(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
100(3) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
62(1)(c) | 4 | subsidiary
62(1)(c) | the Schedule | subsidiary
62(1)(c) | Rules 2018 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
97(b) | (3) | quotedText
97(b) | (1A) | quotedText
97(b) | (1B) | quotedText
97(b) | (3) | quotedText
97(c) | (1)(d) | quotedText
97(c) | 34A(1) | quotedText
97(d) | (3)(d) | quotedText
97(e) | (1) | quotedText
97(e) | (2) | quotedText
97(e) | 34A(1) | quotedText
97(f) | (2) | quotedText
97(f) | (a) | quotedText
97(f) | (1) | quotedText
98(a) | (b) | quotedText
98(b) | (c) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1354, 560, 4, 3, 15⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toElectricityAct.size + toLandTransportAuthorityOfSingaporeAct.size + toCybersecurityAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCompaniesAct.size + toPlanningAct.size + toParkingPlacesAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toPropertyTaxAct.size + toPenalCode.size + toInterpretationAct.size, toElectricityActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toElectricityAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toCybersecurityAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPlanningAct_checked
#print axioms toParkingPlacesAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toPenalCode_checked
#print axioms toInterpretationAct_checked

end Law.ElectricVehiclesChargingAct2022
