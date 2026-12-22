import Law
import Tables.GamblingControlAct2022
import Tables.SingaporeTotalisatorBoardAct
import Tables.GamblingRegulatoryAuthorityOfSingaporeAct2022
import Tables.CasinoControlAct
import Tables.CompaniesAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.CivilLawAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CriminalProcedureCode
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.MoneylendersAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.PenalCode
import Tables.PrivateLotteriesAct
import Tables.RoadVehiclesSpecialPowersAct
import Tables.InterpretationAct
/-! Gambling Control Act 2022. Act 15 of 2022. 1145 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GamblingControlAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 126 | 126
Sch2 | 3 | 3
Sch2 | 140 | 140
Sch2:1(1)(a) | 137(3) | 137(3)
Sch2:1(1)(b) | 54 | 54
Sch2:1(1)(b) | 88 | 88
Sch2:1(2)(a) | 137(3) | 137(3)
Sch2:1(2)(b) | 54 | 54
Sch2:1(2)(b) | 88 | 88
Sch2:1(3) | (1) | Sch2:1(1)
Sch2:1(3) | 54 | 54
Sch2:1(3) | (1) | Sch2:1(1)
Sch2:1(3) | (2) | Sch2:1(2)
Sch2:2(1) | 1(1) | Sch2:1(1)
Sch2:2(1) | 64 | 64
Sch2:2(1) | 93 | 93
Sch2:2(2) | 1(2) | Sch2:1(2)
Sch2:2(2)(a) | 64 | 64
Sch2:2(2)(a) | 93 | 93
Sch2:2(2)(b) | 74 | 74
Sch2:2(2)(b) | 96 | 96
Sch2:3 | 1(1) | Sch2:1(1)
Sch2:3 | (2) | Sch2:1(2)
Sch2:4 | 1(1) | Sch2:1(1)
Sch2:4(b) | 137(3) | 137(3)
Sch2:4(b) | 137(3) | 137(3)
Sch2:5 | 88 | 88
Sch2:5 | 89 | 89
Sch2:5 | 93 | 93
Sch2:5 | 94 | 94
Sch2:5 | 137(3) | 137(3)
Sch2:5(a) | 1 | Sch2:1
Sch2:5(a) | 2 | Sch2:2
Sch2:5(a) | 64 | 64
Sch2:5(b) | 137(3) | 137(3)
Sch2:5(b) | 8(5) | 8(5)
Sch2:5(b) | 88 | 88
Sch2:5(b) | 89 | 89
Sch2:5(b) | 93 | 93
Sch2:5(b) | 94 | 94
Sch2:6(a) | 137(3) | 137(3)
Sch2:6(b) | 137(3) | 137(3)
Sch2:1(a) | 139(c) | 139(c)
Sch2:1(b) | 54 | 54
Sch2:1(b) | 88 | 88
Sch2:2 | 1 | Sch2:1
Sch2:2 | 64 | 64
Sch2:2 | 93 | 93
Sch2:3 | 1 | Sch2:1
Sch2:3(b) | 139(c) | 139(c)
Sch2:3(b) | 139(c) | 139(c)
Sch2:4 | 88 | 88
Sch2:4 | 89 | 89
Sch2:4 | 93 | 93
Sch2:4 | 94 | 94
Sch2:4 | 139(c) | 139(c)
Sch2:4(a) | 1 | Sch2:1
Sch2:4(b) | 139(c) | 139(c)
Sch2:4(b) | 30 | 30
Sch2:4(b) | 88 | 88
Sch2:4(b) | 89 | 89
Sch2:4(b) | 92 | 92
Sch2:4(b) | 94 | 94
Sch2:5 | 1 | Sch2:1
Sch2:1(a) | 139(c) | 139(c)
Sch2:1(b) | 9 | Part9
Sch2:2(a) | 139(c) | 139(c)
Sch2:2(b) | 9 | Part9
Sch2:3(a) | 139(c) | 139(c)
Sch2:3(b) | 139(c) | 139(c)
Sch2:3(b) | 139(c) | 139(c)
Sch2:1(1) | 2 | Sch2:Part2
Sch2:1(1) | 139(a) | 139(a)
Sch2:1(1) | (b) | 139(b)
Sch2:1(1) | (2) | Sch2:1(2)
Sch2:1(1)(b) | 4 | Sch2:Part4
Sch2:1(2) | (1) | Sch2:1(1)
Sch2:2(1) | 2 | Sch2:Part2
Sch2:2(1) | 139(a) | 139(a)
Sch2:2(1) | (b) | 139(b)
Sch2:2(1) | (2) | Sch2:2(2)
Sch2:2(1)(b) | 4 | Sch2:Part4
Sch2:2(2) | (1) | Sch2:2(1)
Sch2:3 | 2 | Sch2:Part2
Sch2:3 | 139(a) | 139(a)
Sch2:3 | (b) | 139(b)
Sch2:3(b) | 4 | Sch2:Part4
Sch2:4 | 2 | Sch2:Part2
Sch2:4 | 139(a) | 139(a)
Sch2:4 | (b) | 139(b)
Sch2:4(a) | 60 | 60
Sch2:4(b) | 4 | Sch2:Part4
Sch2:5 | 2 | Sch2:Part2
Sch2:5 | 139(c) | 139(c)
Sch2:5(a) | 60 | 60
Sch2:5(b) | 4 | Sch2:Part4
Sch2:1 | 29 | 29
Sch2:1 | 137(3) | 137(3)
Sch2:1 | 1 | Sch2:1
Sch2:1 | 1 | Sch2:Part1
Sch2:1(b) | 73 | 73
Sch2:1(b) | 74 | 74
Sch2:1(b)(i) | 74 | 74
Sch2:1 | 69 | 69
Sch2:1(a) | 139(c) | 139(c)
Sch2:1(b) | 70 | 70
Sch2:1(b) | 2 | Part7Div2
Sch2:1(b) | 7 | Part7
3(1) | 64 | 64
3(1) | 122 | 122
3(1)(b) | 60(1) | 60(1)
3(1)(b) | 61 | 61
3(1)(e) | 123 | 123
3(1)(b)(iii) | 6 | 6
3(1)(b)(iii) | 10 | 10
3(1)(b)(iii) | 8 | 8
3(1)(b) | (a) | 3(1)(a)
3(1)(b) | (a) | 3(1)(a)
3(1)(e) | 79(1) | 79(1)
3(1)(e) | (3) | 79(3)
3(1)(d) | 4 | 4
3(1)(a) | 64 | 64
3(1)(b) | Second | Sch2
3(1)(b) | (a) | 3(1)(a)
3(1)(d) | 54 | 54
3(1)(b) | 9 | 9
3(1)(b) | 14 | 14
3(1)(b) | (3) | 3(3)
3(1)(b) | (4) | 3(4)
3(1)(c) | (a) | 3(1)(a)
3(1)(c) | (b) | 3(1)(b)
3(1)(c) | (c) | 3(1)(c)
3(1)(c) | 13(4) | 13(4)
3(1)(b) | 126 | 126
3(1)(b) | 7 | Part7
3(1)(c) | 91 | 91
3(1)(c) | 92 | 92
3(1)(d) | 11 | 11
3(1)(d) | (a) | 3(1)(a)
3(1)(d) | (c) | 3(1)(c)
3(1)(d) | (d) | 3(1)(d)
3(1)(d) | 12(1) | 12(1)
3(1)(d) | 125 | 125
3(1)(d) | 5(9) | 5(9)
3(1)(d) | 13 | 13
3(1)(b) | 20 | 20
3(1)(b) | 31 | 31
3(1)(b) | 18(1) | 18(1)
3(1)(b) | 19(1) | 19(1)
3(1)(b) | 22(1) | 22(1)
3(1)(b)(iv) | 31 | 31
3(1)(b) | (a) | 3(1)(a)
3(1)(b) | 18(1) | 18(1)
3(1)(b) | 19(1) | 19(1)
3(1)(b) | 18(1) | 18(1)
3(1)(b) | 19(1) | 19(1)
3(1)(b) | 22(2) | 22(2)
3(1)(b) | 27(1) | 27(1)
3(1)(b) | (2) | 27(2)
3(1)(a) | 20 | 20
3(1)(a) | 31 | 31
3(1)(b) | 27(5) | 27(5)
3(1)(b) | 18(1) | 18(1)
3(1)(b) | 19(1) | 19(1)
3(1)(b) | 22(3) | 22(3)
3(1)(b) | 20 | 20
3(1)(b) | 31 | 31
3(3) | (4) | 3(4)
4(a) | 5 | 5
4(b) | 7 | 7
4(c) | 9 | 9
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (1) | 5(1)
5(5) | (1) | 5(1)
5(6)(a) | (1)(a) | 5(1)(a)
5(6)(a) | (b) | 5(1)(b)
5(6)(a) | (c) | 5(1)(c)
5(7) | (6) | 5(6)
5(8) | (1) | 5(1)
5(8) | (2) | 5(2)
5(8) | (3) | 5(3)
6(1)(b) | (a) | 6(1)(a)
6(1)(c) | (a) | 6(1)(a)
6(1)(d) | (a) | 6(1)(a)
6(1)(d) | (b) | 6(1)(b)
6(1)(d) | (c) | 6(1)(c)
6(1)(e) | (a) | 6(1)(a)
6(1)(e) | (b) | 6(1)(b)
6(1)(e) | (c) | 6(1)(c)
6(1)(e) | (d) | 6(1)(d)
6(2) | (1) | 6(1)
6(2) | (1) | 6(1)
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
6(5) | (1) | 6(1)
6(5) | (2) | 6(2)
6(5)(a) | (1) | 6(1)
6(5)(b)(ii) | (i) | 6(5)(b)(i)
7(6)(b)(iii) | (5) | 7(5)
7(6)(b)(iii) | 74 | 74
8(1)(b) | (a) | 8(1)(a)
8(1)(c) | (a) | 8(1)(a)
8(1)(d) | (a) | 8(1)(a)
8(1)(d) | (b) | 8(1)(b)
8(1)(e) | (a) | 8(1)(a)
8(1)(e) | (b) | 8(1)(b)
8(1)(e) | (c) | 8(1)(c)
8(1)(e) | (d) | 8(1)(d)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4) | (1) | 8(1)
8(4) | (3) | 8(3)
8(4)(a) | (1) | 8(1)
8(4)(b)(ii) | (i) | 8(4)(b)(i)
9(2) | (1) | 9(1)
10(1)(d) | (a) | 10(1)(a)
10(1)(d) | (b) | 10(1)(b)
10(1)(d) | (c) | 10(1)(c)
10(1)(e) | (a) | 10(1)(a)
10(1)(e) | (b) | 10(1)(b)
10(1)(e) | (c) | 10(1)(c)
10(1)(e) | (d) | 10(1)(d)
10(1)(f) | (a) | 10(1)(a)
10(1)(f) | (b) | 10(1)(b)
10(1)(f) | (c) | 10(1)(c)
10(1)(f) | (d) | 10(1)(d)
10(1)(f) | (e) | 10(1)(e)
10(2) | (1) | 10(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
10(3)(a) | (1) | 10(1)
10(3)(b)(ii) | (i) | 10(3)(b)(i)
11(1)(d) | (c) | 3(1)(c)
11(1)(d) | 3(1) | 3(1)
11(4)(b) | (a) | 11(4)(a)
11(7) | (6)(c) | 11(6)(c)
12(1) | (2) | 12(2)
13(1) | (2) | 13(2)
13(1) | (2) | 13(2)
13(1) | (2) | 13(2)
13(1)(b) | (2) | 13(2)
13(1)(b) | (2) | 13(2)
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
14(1)(b) | (a) | 14(1)(a)
14(1)(b) | (b) | 14(1)(b)
14(2)(b) | (1)(a) | 14(1)(a)
14(2)(c) | (1)(a) | 14(1)(a)
15(2) | (1) | 15(1)
15(4) | (3) | 15(3)
15(5) | (3) | 15(3)
15(5) | (4) | 15(4)
16(3) | (2) | 16(2)
16(4)(f) | (1) | 16(1)
17(4) | (1) | 17(1)
17(4) | (2) | 17(2)
17(4) | (3) | 17(3)
17(6) | 4 | Part4
17(6) | 5 | Part5
17(6) | 6 | Part6
17(6) | 7 | Part7
17(6) | 8 | Part8
18(1)(c) | (a) | 18(1)(a)
18(1)(c) | (b) | 18(1)(b)
18(1)(d) | (a) | 18(1)(a)
18(1)(d) | (b) | 18(1)(b)
18(2) | (3) | 18(3)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | 6(2) | 6(2)
18(3) | 8(3) | 8(3)
18(3) | 10(2) | 10(2)
18(4) | (2) | 18(2)
18(4) | (3) | 18(3)
19(2) | (3) | 19(3)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(3) | 6(2) | 6(2)
19(3) | 8(3) | 8(3)
19(3) | 10(2) | 10(2)
19(4) | (2) | 19(2)
19(4) | (3) | 19(3)
20(1)(b) | 18(1) | 18(1)
20(1)(c) | 18(1) | 18(1)
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
21(1)(b) | 18(1) | 18(1)
21(1)(b) | 19(1) | 19(1)
21(2) | (1) | 21(1)
21(2)(a) | 18(1) | 18(1)
21(2)(a) | 19(1) | 19(1)
21(2)(b) | 18(1) | 18(1)
21(2)(b) | 19(1) | 19(1)
21(4) | (1) | 21(1)
21(5) | (4) | 21(4)
21(7) | (1) | 21(1)
22(1)(a) | 70 | 70
22(1)(b) | 70 | 70
22(2)(a) | 70 | 70
22(2)(b) | 70 | 70
22(3)(a) | 70 | 70
22(3)(b) | 70 | 70
22(4) | (5) | 22(5)
22(4) | (1) | 22(1)
22(4) | (2) | 22(2)
22(4) | (3) | 22(3)
22(5)(a) | (1) | 22(1)
22(5)(a) | 6(2) | 6(2)
22(5)(b) | (2) | 22(2)
22(5)(b) | 8(3) | 8(3)
22(5)(c) | (3) | 22(3)
22(5)(c) | 10(2) | 10(2)
22(6) | (1) | 22(1)
22(6) | (2) | 22(2)
22(6) | (3) | 22(3)
22(8) | (4) | 22(4)
22(8) | (5) | 22(5)
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(5) | (1) | 23(1)
24(2) | (3) | 24(3)
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(3) | 6(2) | 6(2)
24(3) | 8(3) | 8(3)
24(3) | 10(2) | 10(2)
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
24(6) | (2) | 24(2)
24(6) | (3) | 24(3)
25(2) | (1) | 25(1)
25(3) | (4) | 25(4)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(4) | 6(2) | 6(2)
25(4) | 8(3) | 8(3)
25(4) | 10(2) | 10(2)
25(5) | (3) | 25(3)
25(5) | (4) | 25(4)
25(7) | (1) | 25(1)
26(3) | (1) | 26(1)
26(5) | (1) | 26(1)
27(2)(a) | 74 | 74
27(2)(b) | 74 | 74
27(2)(b) | 74 | 74
27(3) | (4) | 27(4)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
27(4) | (2) | 27(2)
27(4) | 8(3) | 8(3)
27(5) | 74 | 74
28(2) | 7(5) | 7(5)
28(3) | (2) | 28(2)
28(3)(b) | (1) | 28(1)
28(5) | (2) | 28(2)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(3)(b) | 73 | 73
30(3) | (1) | 30(1)
30(4) | (1)(b) | 30(1)(b)
30(5) | (1) | 30(1)
31(2) | (1) | 31(1)
31(2) | (5) | 31(5)
31(4) | (3) | 31(3)
31(6) | (2) | 31(2)
31(6) | (4) | 31(4)
32(3) | (1) | 32(1)
32(4) | (2) | 32(2)
32(5) | (1)(a) | 32(1)(a)
32(6) | (2)(a) | 32(2)(a)
32(7) | 33 | 33
33(1)(c) | (2) | 33(2)
34(2) | (1) | 34(1)
34(3) | 86(1) | 86(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
34(5) | (1) | 34(1)
35(1) | (4) | 35(4)
35(2) | (1) | 35(1)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
37(2) | (1) | 37(1)
38(2) | (1) | 38(1)
38(2)(b) | 78 | 78
38(5) | (1) | 38(1)
38(5) | (3) | 38(3)
38(5) | (4) | 38(4)
39(2) | (1) | 39(1)
39(4) | (1) | 39(1)
39(4) | (3) | 39(3)
40(2) | (1) | 40(1)
40(2)(b) | (a) | 40(2)(a)
40(3) | (2) | 40(2)
40(3) | 41 | 41
41(1) | 28(2) | 28(2)
41(1) | 30(1)(b) | 30(1)(b)
41(2) | 30 | 30
41(2) | 31 | 31
42(2) | 43(3) | 43(3)
44(2)(b) | (a)(i) | 44(2)(a)(i)
44(2)(b) | (ii) | 44(2)(a)(ii)
44(2)(b) | (iii) | 44(2)(a)(iii)
44(3)(b)(ii) | (2)(a)(i) | 44(2)(a)(i)
44(3)(b)(ii) | (ii) | 44(2)(a)(ii)
44(3)(b)(ii) | (iii) | 44(2)(a)(iii)
46(1) | 16 | 16
46(2) | 16 | 16
47(1)(a) | (2) | 47(2)
48 | 18 | 18
48 | 19 | 19
48 | 20 | 20
48 | 18 | 18
48 | 19 | 19
48 | 20 | 20
50(1) | (3) | 50(3)
51 | 6(2) | 6(2)
51 | 8(3) | 8(3)
51 | 10(2) | 10(2)
52(2) | (1) | 52(1)
53(4)(b) | (5) | 53(5)
54(1) | 53 | 53
54(3)(a) | (2) | 54(2)
54(4) | (1) | 54(1)
54(4) | 58(2) | 58(2)
54(4) | (3) | 58(3)
54(4) | (4) | 58(4)
55(1)(b) | (a) | 55(1)(a)
55(1)(e) | (a) | 55(1)(a)
55(2) | (1) | 55(1)
55(5) | (1) | 55(1)
56(1)(a) | 7 | Part7
56(1)(b) | 7 | Part7
57(3) | (2)(l) | 57(2)(l)
58(3) | (2) | 58(2)
58(4)(a) | (3)(a) | 58(3)(a)
58(4)(b) | (3)(b) | 58(3)(b)
58(4)(c) | (2)(b) | 58(2)(b)
58(4)(c) | (2) | 58(2)
59(2) | (1) | 59(1)
59(2) | 58(2) | 58(2)
59(2) | (3) | 58(3)
59(2) | (4) | 58(4)
59(3)(c) | (1) | 59(1)
60(3) | (1) | 60(1)
61(2) | 60 | 60
61(2) | (3) | 61(3)
61(3) | (2) | 61(2)
61(4) | 60 | 60
61(4) | (2) | 61(2)
62(1) | 60(1) | 60(1)
62(1) | 61 | 61
63(4) | (3) | 63(3)
63(4)(c) | (5) | 63(5)
63(5) | (4) | 63(4)
63(6) | (5)(a) | 63(5)(a)
63(6) | (b) | 63(5)(b)
63(6) | (c) | 63(5)(c)
63(6) | (d) | 63(5)(d)
63(7) | (5) | 63(5)
63(8)(b) | (3) | 63(3)
64(1) | 63(3) | 63(3)
64(1) | (4) | 64(4)
64(3) | (2) | 64(2)
65(1) | 64 | 64
65(1)(a) | 7 | Part7
67(2) | (5) | 67(5)
67(3) | (2) | 67(2)
67(4)(a) | (3)(a) | 67(3)(a)
67(4)(b) | (3)(b) | 67(3)(b)
67(4)(c) | (2)(b) | 67(2)(b)
67(4)(c) | (2) | 67(2)
67(5) | (2) | 67(2)
68 | 3 | Part5Div3
69(1) | 70 | 70
69(2)(d) | 70 | 70
69(3) | 70 | 70
69(4) | 70 | 70
69(5) | (1) | 69(1)
69(5) | (2) | 69(2)
69(5) | (3) | 69(3)
69(5) | (4) | 69(4)
70(1) | 69 | 69
70(2) | (1)(a) | 70(1)(a)
70(3) | 69 | 69
71 | 70 | 70
71(c) | 2 | Part7Div2
71(c) | 7 | Part7
72(b) | (a) | 72(a)
72(c) | (a) | 72(a)
73(1)(a) | 72(a) | 72(a)
73(1)(b) | 72(b) | 72(b)
73(1)(c) | 72(c) | 72(c)
73(2) | (1) | 73(1)
74(1) | 73 | 73
74(1)(a)(i) | 72(a) | 72(a)
74(1)(a)(ii) | 72(b) | 72(b)
74(1)(a)(iii) | 72(c) | 72(c)
75 | 74 | 74
75(b) | 78 | 78
75(b) | 3 | Part5Div3
76(1) | 74 | 74
76(2) | 74 | 74
77(1) | 74 | 74
77(2) | (1) | 77(1)
77(2) | 74 | 74
77(3) | 74 | 74
77(3)(a) | 74 | 74
77(3)(c) | (1) | 77(1)
78(1) | (2) | 78(2)
78(2) | (1) | 78(1)
78(2)(c) | (a) | 78(2)(a)
78(2)(c) | (b) | 78(2)(b)
78(4)(a) | 74 | 74
78(5)(b) | (1) | 78(1)
78(5)(b) | (8) | 78(8)
78(6)(b)(ii) | (i) | 78(6)(b)(i)
78(7) | (1) | 78(1)
78(8) | (7)(b) | 78(7)(b)
78(9) | (7)(b) | 78(7)(b)
78(9) | (8) | 78(8)
79(1) | (2) | 79(2)
79(1)(c) | (a) | 79(1)(a)
79(1)(c) | (b) | 79(1)(b)
79(2) | (1) | 79(1)
79(2)(b) | (1)(a) | 79(1)(a)
79(2)(b) | (b) | 79(1)(b)
79(3) | (4) | 79(4)
79(3)(c) | (a) | 79(3)(a)
79(3)(c) | (b) | 79(3)(b)
79(4) | (3) | 79(3)
79(6) | 8 | Part8
79(7) | (6) | 79(6)
81(1) | 79(6) | 79(6)
81(2)(c) | 8 | Part8
81(3) | (2) | 81(2)
82(1)(b) | 31 | 31
82(1)(b) | 32 | 32
82(2)(a) | 31 | 31
82(2)(a) | 32 | 32
83(2) | 31 | 31
83(2) | 32 | 32
83(2) | 33 | 33
83(3)(c) | (4) | 83(4)
83(3)(c) | 28 | 28
83(3)(c) | 31 | 31
83(3)(c) | 32 | 32
83(3)(c) | 33 | 33
83(4) | (3) | 83(3)
84(1) | 31 | 31
84(1) | 32 | 32
84(1)(b) | (a) | 84(1)(a)
84(2) | (1) | 84(1)
84(2)(b) | (a)(iii) | 84(2)(a)(iii)
85(2) | (1) | 85(1)
85(4) | (3)(a) | 85(3)(a)
85(5) | (3)(c) | 85(3)(c)
85(5) | (d) | 85(3)(d)
85(7) | (1) | 85(1)
86(1) | 34 | 34
86(1) | 85 | 85
86(2) | 85 | 85
86(3) | 85 | 85
87(1) | 85 | 85
87(2) | (1) | 87(1)
87(3) | (1) | 87(1)
88(1) | 90 | 90
88(1)(a)(iii) | (2)(b) | 88(2)(b)
88(1)(a)(iii) | (e) | 88(2)(e)
88(1)(a)(iv) | 78(10) | 78(10)
88(1)(a)(iv) | 82(1) | 82(1)
88(1)(a)(iv) | (2) | 82(2)
88(1)(a)(v) | 91 | 91
88(1)(a)(vi) | 92 | 92
88(2) | (1) | 88(1)
88(2)(b) | (1)(a) | 88(1)(a)
88(2)(d) | 58(2) | 58(2)
88(2)(d) | (3) | 58(3)
88(2)(d) | (4) | 58(4)
88(4) | (1)(h) | 88(1)(h)
89(1) | 90 | 90
89(1) | 88 | 88
89(1) | (2) | 89(2)
89(2) | 88(1) | 88(1)
89(2)(b) | 88(1)(a) | 88(1)(a)
89(2)(c) | 88(2)(e) | 88(2)(e)
89(3) | 88(3) | 88(3)
89(3) | (4) | 88(4)
89(3) | (5) | 88(5)
90(1) | 88(1) | 88(1)
90(1) | (2) | 88(2)
90(1) | 89(2) | 89(2)
90(1)(b) | 88(1) | 88(1)
90(1)(b) | (2) | 88(2)
90(1)(b) | 89(2) | 89(2)
90(2) | (1)(c) | 90(1)(c)
90(2) | 88(1) | 88(1)
90(2) | (2) | 88(2)
90(2) | 89(2) | 89(2)
90(3) | (2) | 90(2)
90(4) | 8 | Part8
90(4) | 88(1) | 88(1)
90(4) | 88(2) | 88(2)
90(4) | 89(2) | 89(2)
90(4) | (3) | 90(3)
90(5) | 88 | 88
91(1) | 88 | 88
91(1)(c) | 90 | 90
91(1)(c) | (a) | 91(1)(a)
91(1)(c) | (b) | 91(1)(b)
91(2) | (1) | 91(1)
91(2)(a) | (1)(a) | 91(1)(a)
91(3) | (1) | 91(1)
91(3) | (5) | 91(5)
91(4) | (1) | 91(1)
91(5) | (4)(b) | 91(4)(b)
91(6) | (5) | 91(5)
92(3) | (2) | 92(2)
92(4) | (3)(a) | 92(3)(a)
93(1) | 95 | 95
93(1) | 64 | 64
93(2) | (1) | 93(1)
93(2) | 64 | 64
93(2)(b) | (1)(a) | 93(1)(a)
93(2)(c) | 64 | 64
93(2)(d) | 67 | 67
94 | 95 | 95
94 | 70 | 70
95(1) | 93(1) | 93(1)
95(1) | (2) | 93(2)
95(1) | 94 | 94
95(1)(a) | 93(1) | 93(1)
95(1)(a) | (2) | 93(2)
95(1)(b) | 93(1) | 93(1)
95(1)(b) | (2) | 93(2)
95(1)(b) | 94 | 94
95(2) | (1)(c) | 95(1)(c)
95(2) | 93(1) | 93(1)
95(2) | (2) | 93(2)
95(2) | 94 | 94
95(3) | (2) | 95(2)
95(4) | 8 | Part8
95(4) | 93(1) | 93(1)
95(4) | 94 | 94
95(4) | 93(2) | 93(2)
95(4) | (3) | 95(3)
96(1) | 97 | 97
96(1) | 5 | Part5
96(1)(a) | 72(a) | 72(a)
96(1)(b) | 72(b) | 72(b)
96(1)(c) | 72(c) | 72(c)
96(1)(d)(iii) | 78 | 78
96(2) | (1) | 96(1)
96(2) | 74 | 74
96(2)(b) | (1)(d) | 96(1)(d)
96(2)(c) | 74 | 74
96(2)(d) | 74 | 74
97(1) | 96(1) | 96(1)
97(1) | (2) | 96(2)
97(1)(a) | 96(1) | 96(1)
97(1)(a) | (2) | 96(2)
97(1)(b) | 96(1) | 96(1)
97(1)(b) | (2) | 96(2)
97(2) | (1)(c) | 97(1)(c)
97(2) | 96(1) | 96(1)
97(2) | (2) | 96(2)
97(3) | (2) | 97(2)
97(4) | 8 | Part8
97(4) | 96(1) | 96(1)
97(4) | 96(2) | 96(2)
97(4) | (3) | 97(3)
98(a) | 54 | 54
98(b) | 57 | 57
98(c) | 58 | 58
98(d) | 59 | 59
98(e) | 64 | 64
98(f) | 66 | 66
98(g) | 67 | 67
98(h) | 79(1) | 79(1)
98(h) | (3) | 79(3)
98(i) | 88(1) | 88(1)
98(j) | 89(2) | 89(2)
98(k) | 91 | 91
98(l) | 92(2) | 92(2)
98(m) | 93(1) | 93(1)
98(n) | 93(2) | 93(2)
98(o) | 119 | 119
98(a) | 5 | Part5
98(a) | (a) | 98(a)
98(a) | (e) | 98(e)
98(b) | (h) | 98(h)
98(c) | (i) | 98(i)
98(c) | (j) | 98(j)
98(d) | 92 | 92
98(d) | (l) | 98(l)
98(e) | 117 | 117
98(e) | 118 | 118
98(e) | (o) | 98(o)
98(a) | 79(1) | 79(1)
98(a) | (h) | 98(h)
99(2) | (1) | 99(1)
99(3) | (1) | 99(1)
99(4) | (3)(b) | 99(3)(b)
99(5) | (3)(a) | 99(3)(a)
99(5) | (3)(c) | 99(3)(c)
99(5) | (3)(b) | 99(3)(b)
99(6) | (3) | 99(3)
99(8) | 119 | 119
100(1)(a) | 99 | 99
100(1)(a) | 99 | 99
100(1)(b) | 119 | 119
100(3) | (2) | 100(2)
101(1) | 100 | 100
101(2) | 100 | 100
101(2) | 4 | Part4
101(2) | 5 | Part5
101(2) | 7 | Part7
101(3) | (2) | 101(2)
101(4) | 102 | 102
102(1) | 100 | 100
102(2) | 100 | 100
102(2) | (1) | 102(1)
103(1)(b) | 7 | Part7
103(2) | 123(2) | 123(2)
103(2) | (7) | 123(7)
105(1) | 30 | 30
105(1) | 31 | 31
105(2) | (1)(a) | 105(1)(a)
105(2) | (1)(b) | 105(1)(b)
105(3) | (2) | 105(2)
105(4) | (2) | 105(2)
106(1) | 32 | 32
106(1) | 33 | 33
106(2) | 32 | 32
106(2) | 33 | 33
106(3) | (1)(a) | 106(1)(a)
106(3) | (2)(a) | 106(2)(a)
106(3) | (1)(b) | 106(1)(b)
106(3) | (2)(b) | 106(2)(b)
106(4) | (3) | 106(3)
106(5) | (3) | 106(3)
106(6)(c) | (1) | 106(1)
106(6)(c) | (2) | 106(2)
106(8) | 82 | 82
107(1) | 105 | 105
107(1) | 106 | 106
107(1)(a) | 30 | 30
107(1)(a) | 31 | 31
107(1)(a) | 32 | 32
107(1)(a) | 33 | 33
107(2) | (1)(a) | 107(1)(a)
107(2) | (1)(b) | 107(1)(b)
107(3) | (1) | 107(1)
107(3) | (2) | 107(2)
107(4) | (3) | 107(3)
107(5)(a) | (1) | 107(1)
107(5)(b) | (2) | 107(2)
107(8) | 41(3) | 41(3)
108(2) | (1) | 108(1)
108(3) | (2) | 108(2)
108(4) | (3)(b) | 108(3)(b)
108(5) | (2)(f) | 108(2)(f)
108(6)(b)(i) | 2 | Part2
109(2) | 108(3) | 108(3)
109(2) | (4) | 108(4)
109(2) | (5) | 108(5)
110(1)(d) | (a) | 110(1)(a)
110(1)(d) | (b) | 110(1)(b)
110(1)(e) | (a) | 110(1)(a)
110(1)(e) | (b) | 110(1)(b)
110(1)(f) | 108 | 108
110(1)(g) | 109 | 109
110(2) | (1) | 110(1)
110(2)(a) | 103(1) | 103(1)
110(3) | (1) | 110(1)
110(3) | (2) | 110(2)
110(4) | 103(1) | 103(1)
110(4) | (2) | 110(2)
111(1) | 103(1) | 103(1)
111(2) | (1)(d) | 111(1)(d)
112(1)(a)(iii) | (i) | 112(1)(a)(i)
112(1)(a)(iii) | (ii) | 112(1)(a)(ii)
112(1)(b) | (a)(i) | 112(1)(a)(i)
112(1)(b) | (ii) | 112(1)(a)(ii)
112(1)(b) | (iii) | 112(1)(a)(iii)
112(2) | (1) | 112(1)
112(3) | (1) | 112(1)
114(1) | 108 | 108
114(1) | 109 | 109
114(1) | 110(2) | 110(2)
114(1) | 111 | 111
114(2)(a) | 110(2) | 110(2)
114(2)(a) | 111 | 111
114(2)(b) | 110(2) | 110(2)
114(3) | (1) | 114(1)
114(4) | (1) | 114(1)
114(5) | 5 | Part5
114(6) | (5) | 114(5)
115(1)(b) | (1) | 115(1)
116 | 117(1) | 117(1)
116 | 118(1)(b) | 118(1)(b)
116 | (3) | 118(3)
116(a) | 18 | 18
116(b) | 20(1) | 20(1)
117(1)(a) | 18 | 18
117(1)(b) | 20(1) | 20(1)
117(1)(c) | 34 | 34
117(1)(d) | 85 | 85
117(1)(d) | (2) | 117(2)
117(2)(a)(i) | 18 | 18
117(2)(a)(i) | 20(1) | 20(1)
117(2)(a)(i) | 34 | 34
117(2)(a)(ii) | 85 | 85
117(2)(b) | 18 | 18
117(2)(b) | 20(1) | 20(1)
117(2)(b) | 34 | 34
117(3) | (2) | 117(2)
117(4) | (1)(c) | 117(1)(c)
117(4) | (d) | 117(1)(d)
117(4)(a)(i) | 34 | 34
117(4)(a)(ii) | 85 | 85
117(4)(b) | (a) | 117(4)(a)
117(4)(b) | (a)(i) | 117(4)(a)(i)
117(4)(b) | (ii) | 117(4)(a)(ii)
117(5) | (4) | 117(4)
117(5) | (1)(c) | 117(1)(c)
117(5) | (d) | 117(1)(d)
117(5) | (4) | 117(4)
117(5) | 87(1) | 87(1)
118(1) | (4) | 118(4)
118(3) | (1)(a) | 118(1)(a)
118(4) | (1) | 118(1)
118(4)(a) | 18 | 18
118(4)(a) | 20(1) | 20(1)
118(4)(a) | 34 | 34
118(4)(a) | 85 | 85
118(5) | (4) | 118(4)
119(1) | 117(1) | 117(1)
119(1) | 118(1)(a) | 118(1)(a)
119(1) | 118(1)(b) | 118(1)(b)
119(1)(b) | 118(2)(a) | 118(2)(a)
119(1)(b) | (b) | 118(2)(b)
119(1)(b) | (c) | 118(2)(c)
119(2) | (1)(a) | 119(1)(a)
119(2) | (b) | 119(1)(b)
119(4) | (5) | 119(5)
119(4) | (2) | 119(2)
119(5) | (4) | 119(4)
119(5) | 117(2) | 117(2)
119(5) | 118(4) | 118(4)
119(6)(c)(i) | 18 | 18
119(6)(c)(ii) | 20(1) | 20(1)
119(6)(c)(iii) | 34 | 34
119(6)(c)(iv) | 85 | 85
119(7) | (4) | 119(4)
119(7) | (6) | 119(6)
119(7) | (1) | 119(1)
119(8) | (4) | 119(4)
119(8) | (6) | 119(6)
119(8) | (1) | 119(1)
119(9) | (4) | 119(4)
119(9) | (6) | 119(6)
119(9) | (1) | 119(1)
122(3) | (2) | 122(2)
123(2) | 110 | 110
123(2)(b)(iv) | (i) | 123(2)(b)(i)
123(2)(b)(iv) | (ii) | 123(2)(b)(ii)
123(2)(b)(v) | (i) | 123(2)(b)(i)
123(2)(b)(v) | (ii) | 123(2)(b)(ii)
123(4) | (3) | 123(3)
123(5)(a) | 110 | 110
123(6) | (5) | 123(5)
123(8)(a) | (3) | 123(3)
123(8)(b) | (5) | 123(5)
123(9) | (5) | 123(5)
123(11) | (1) | 123(1)
125(1)(c) | (a) | 125(1)(a)
125(1)(c) | (b) | 125(1)(b)
125(1)(c) | (2) | 125(2)
125(1)(c) | (3) | 125(3)
125(2) | (1) | 125(1)
125(5) | (1) | 125(1)
125(5)(a)(ii) | 61(3) | 61(3)
125(5)(b) | (a) | 125(5)(a)
125(6) | (5) | 125(5)
125(8) | (9) | 125(9)
125(10) | (2)(b) | 125(2)(b)
126(2) | First | Sch1
127(2) | (1) | 127(1)
127(4) | (1) | 127(1)
127(4) | (1) | 127(1)
127(4) | (5) | 127(5)
127(4) | (6) | 127(6)
127(5) | (1) | 127(1)
127(6) | (1) | 127(1)
130(3) | (2) | 130(2)
130(5) | (2) | 130(2)
131(3) | (2) | 131(2)
131(5) | (2) | 131(2)
131(6) | 130 | 130
134(11)(b) | 7(6) | 7(6)
134(11)(b) | 11(1) | 11(1)
134(17)(c) | 79 | 79
134(17)(f) | 79 | 79
136(f) | 18(1)(d) | 18(1)(d)
136(f) | (f) | 18(1)(f)
136(f) | 128 | 128
136(f) | 18 | 18
138(c) | 18(2) | 18(2)
138(c) | 19(2) | 19(2)
138(c) | 21(4) | 21(4)
138(c) | 22(4) | 22(4)
138(c) | 23(3) | 23(3)
138(c) | 24(2) | 24(2)
138(c) | 25(3) | 25(3)
138(c) | 27(3) | 27(3)
138(c) | 29(2) | 29(2)
138(c) | 36(1) | 36(1)
140(1) | Second | Sch2
140(2) | Second | Sch2
140(3) | Second | Sch2
140(4) | Second | Sch2
140(5) | 137(3) | 137(3)
140(5) | 139 | 139"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch2:5(b) | 8(5) | 8(5) | old law on purpose"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Singapore Totalisator Board Act 1987. -/
noncomputable def toSingaporeTotalisatorBoardAct : Tree Ref := refs% "
Sch2:1(a) | 4(1)(f) | 4(1)(f)"

theorem toSingaporeTotalisatorBoardAct_checked : Checked provisions SingaporeTotalisatorBoardAct.provisions toSingaporeTotalisatorBoardAct .nil :=
  checked SingaporeTotalisatorBoardAct.sorted (by decide +kernel)

/-- To Gambling Regulatory Authority of Singapore Act 2022. -/
noncomputable def toGamblingRegulatoryAuthorityOfSingaporeAct2022 : Tree Ref := refs% "
3(1) | 3 | 3"

theorem toGamblingRegulatoryAuthorityOfSingaporeAct2022_checked : Checked provisions GamblingRegulatoryAuthorityOfSingaporeAct2022.provisions toGamblingRegulatoryAuthorityOfSingaporeAct2022 .nil :=
  checked GamblingRegulatoryAuthorityOfSingaporeAct2022.sorted (by decide +kernel)

/-- To Casino Control Act 2006. -/
noncomputable def toCasinoControlAct : Tree Ref := refs% "
3(1)(b) | 49 | 49
3(1)(a) | 162 | 162
3(1)(a) | 165 | 165
3(1)(a) | 165C | 165C
3(1)(b) | 164 | 164
3(1)(c) | 165A | 165A
3(1)(a) | 162 | 162
3(1)(a) | 165 | 165
3(1)(a) | 165C | 165C
3(1)(b) | 164 | 164
3(1)(c) | 165A(3) | 165A(3)
3(1)(c) | 168 | 168
3(1)(b) | 154 | 154
32(6)(c) | 165A(1)(a) | 165A(1)(a)
32(6)(c) | (b) | 165A(1)(b)
82(1)(b) | 165A(1)(c) | 165A(1)(c)
82(2)(b) | 165A(1)(c) | 165A(1)(c)
134(1) | 2(1) | 2(1)
134(2) | 105(2) | 105(2)
134(2) | (b) | 105(2)(b)
134(3) | 120 | 120
134(3) | 124 | 124
134(4) | 121 | 121
134(4)(a) | (1) | 121(1)
134(4)(b) | (2) | 121(2)
134(4)(c) | (3) | 121(3)
134(5) | 122 | 122
134(5)(a) | (1) | 122(1)
134(5)(b) | (2) | 122(2)
134(5)(c) | (3) | 122(3)
134(5)(c) | 123 | 123
134(5)(c) | 168(3)(b) | 168(3)(b)
134(5)(c) | 186(6) | 186(6)
134(5)(c) | 123 | 123
134(5)(c) | 168(3)(b) | 168(3)(b)
134(6) | 123 | 123
134(6)(a) | (2) | 123(2)
134(6)(b) | (3) | 123(3)
134(7) | 125(2) | 125(2)
134(7) | (a) | 125(2)(a)
134(7) | 162 | 162
134(7) | 164 | 164
134(8) | 126(2) | 126(2)
134(8) | (a) | 126(2)(a)
134(9) | 128(1) | 128(1)
134(9) | (a) | 128(1)(a)
134(10) | 132(2) | 132(2)
134(11) | 153(1) | 153(1)
134(11)(c) | 165A(1)(c) | 165A(1)(c)
134(11)(c) | 165A(1)(c) | 165A(1)(c)
134(12) | 159(3) | 159(3)
134(12)(a) | (a) | 159(3)(a)
134(12)(b) | (a) | 159(3)(a)
134(13) | 163(2) | 163(2)
134(13)(a) | (b) | 163(2)(b)
134(13)(b) | (d) | 163(2)(d)
134(14) | 164(2) | 164(2)
134(14) | 163(2) | 163(2)
134(15) | 165 | 165
134(15)(a) | (2)(c) | 165(2)(c)
134(15)(b) | (3)(a) | 165(3)(a)
134(15)(c) | (3)(a) | 165(3)(a)
134(15)(d) | (6) | 165(6)
134(16) | 165A | 165A
134(16)(a) | (1) | 165A(1)
134(16)(b) | (c) | 165A(1)(c)
134(16)(b) | (1) | 165A(1)
134(16)(c) | (3) | 165A(3)
134(16)(c) | 168(1) | 168(1)
134(17) | 168 | 168
134(17)(a) | (1)(a) | 168(1)(a)
134(17)(b) | (1)(a) | 168(1)(a)
134(17)(c) | (b) | 168(1)(b)
134(17)(c) | (1) | 168(1)
134(17)(c) | 121(1) | 121(1)
134(17)(c) | 122(1) | 122(1)
134(17)(d) | (3) | 168(3)
134(17)(e) | (4)(b) | 168(4)(b)
134(17)(f) | (c) | 168(4)(c)
134(17)(f) | (4) | 168(4)
134(17)(f) | 121(1) | 121(1)
134(17)(f) | 122(1) | 122(1)
134(17)(g) | (4)(e) | 168(4)(e)
134(17)(g) | (5) | 168(5)
135(1) | 171 | 171
135(1) | 11 | Part11
135(2) | 172 | 172
135(2) | (4) | 172(4)"

theorem toCasinoControlAct_checked : Checked provisions CasinoControlAct.provisions toCasinoControlAct .nil :=
  checked CasinoControlAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
3(1)(c) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
3(1)(b) | 3 | 3"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
5(2)(a) | 5(5) | 5(5)
136 | 5 | 5
136(a) | (3A)(a) | 5(3A)(a)
136(a) | (3B) | 5(3B)
136(a) | (3C) | 5(3C)
136(a) | (3E) | 5(3E)
136(b) | (3A)(b) | 5(3A)(b)
136(b) | (3D) | 5(3D)
136(c) | (3A)(ba)(i) | 5(3A)(ba)(i)
136(c) | (3DA) | 5(3DA)
136(d) | (3A)(c) | 5(3A)(c)
136(e) | (3A)(d) | 5(3A)(d)
136(e) | (3E) | 5(3E)
136(f) | (d) | 5(3A)(d)
136(f) | (3A) | 5(3A)"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
31(5) | 42(2) | 42(2)
31(5) | (3) | 42(3)
32(8) | 42(2) | 42(2)
32(8) | (3) | 42(3)
33(2) | 42(2) | 42(2)
33(2) | (3) | 42(3)
41(4) | 46 | 46
105(5) | 42(2) | 42(2)
105(5) | (3) | 42(3)
106(7) | 42(2) | 42(2)
106(7) | (3) | 42(3)
107(6) | 42(2) | 42(2)
107(6) | (3) | 42(3)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
40(3) | 364 | 364
40(3) | 365 | 365
40(3) | 366 | 366
107(7) | 370 | 370
107(7) | 371 | 371
107(7) | 372 | 372
108(7) | 370 | 370
108(7) | 371 | 371
108(7) | 372 | 372
109(3) | 370 | 370
109(3) | 371 | 371
109(3) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
55(1)(a)(viii) | 50 | 50
55(1)(a)(viii) | 51 | 51
55(1)(a)(viii) | 53 | 53
55(1)(a)(viii) | 54 | 54
55(1)(a)(viii) | 55 | 55
55(1)(a)(viii) | 57 | 57"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Moneylenders Act 2008. -/
noncomputable def toMoneylendersAct : Tree Ref := refs% "
55(1)(a)(ix) | 19 | 19"

theorem toMoneylendersAct_checked : Checked provisions MoneylendersAct.provisions toMoneylendersAct .nil :=
  checked MoneylendersAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
88(4) | 125(2) | 125(2)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
130(4)(a) | 5 | Chap5
130(4)(a) | 5A | Chap5A
131(4)(a) | 5 | Chap5
131(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Private Lotteries Act 2011. -/
noncomputable def toPrivateLotteriesAct : Tree Ref := refs% "
137(1) | 8 | 8
137(1)(a) | (3) | 8(3)
137(1)(b) | (4) | 8(4)
137(1)(c) | (6) | 8(6)
137(2) | 9 | 9
137(2)(a) | (1) | 9(1)
137(2)(b) | (2) | 9(2)"

theorem toPrivateLotteriesAct_checked : Checked provisions PrivateLotteriesAct.provisions toPrivateLotteriesAct .nil :=
  checked PrivateLotteriesAct.sorted (by decide +kernel)

/-- To Road Vehicles (Special Powers) Act 1960. -/
noncomputable def toRoadVehiclesSpecialPowersAct : Tree Ref := refs% "
138 | 1 | Sch:1
138 | the Schedule | Sch"

theorem toRoadVehiclesSpecialPowersAct_checked : Checked provisions RoadVehiclesSpecialPowersAct.provisions toRoadVehiclesSpecialPowersAct .nil :=
  checked RoadVehiclesSpecialPowersAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
140(4) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch2:1(1)(a) | 8 | earlierVersion
Sch2:1(2)(a) | 8 | earlierVersion
Sch2:4(a) | 8(5) | earlierVersion
Sch2:5(b) | 8(5) | earlierVersion
Sch2:6(a) | 8(6) | earlierVersion
Sch2:1(a) | 26(1) | earlierVersion
Sch2:3(a) | 30 | earlierVersion
Sch2:4(b) | 30 | earlierVersion
Sch2:1(a) | 20(1) | earlierVersion
Sch2:2(a) | 21(1) | earlierVersion
Sch2:3(a) | 22(2) | earlierVersion
Sch2:5 | Order 2015 | subsidiary
18(4)(a) | 3 | earlierVersion
18(4)(b) | 4 | earlierVersion
18(4)(b) | 5 | earlierVersion
18(4)(c) | 9 | earlierVersion
18(4)(c) | 10 | earlierVersion
18(4)(c) | 11 | earlierVersion
19(4)(a) | 3 | earlierVersion
19(4)(b) | 4 | earlierVersion
19(4)(b) | 5 | earlierVersion
19(4)(c) | 9 | earlierVersion
19(4)(c) | 10 | earlierVersion
19(4)(c) | 11 | earlierVersion
21(5)(a) | 3 | earlierVersion
21(5)(b) | 6 | earlierVersion
24(4)(a) | 3 | earlierVersion
24(4)(b) | 4 | earlierVersion
25(5)(a) | 3 | earlierVersion
25(5)(a) | 4 | earlierVersion
25(5)(b) | 4 | earlierVersion
25(5)(b) | 6 | earlierVersion
36(3)(a) | 3 | earlierVersion
36(3)(b) | 4 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
134(1)(b) | (a) | quotedText
134(4)(b) | (1) | quotedText
134(5)(a) | (1) | quotedText
134(5)(c) | (3) | quotedText
134(5)(c) | (4) | quotedText
134(5)(c) | (3) | quotedText
134(13)(b) | (a) | quotedText
134(13)(b) | (b) | quotedText
134(13)(b) | (c) | quotedText
134(13)(b) | (d) | quotedText
134(13)(b) | (e) | quotedText
134(13)(b) | (f) | quotedText
134(15)(d) | (1) | quotedText
134(15)(d) | (a) | quotedText
134(15)(d) | (b) | quotedText
134(15)(d) | (c) | quotedText
134(15)(d) | (1) | quotedText
134(16)(b) | (i) | quotedText
134(16)(b) | (ii) | quotedText
134(16)(b) | (iii) | quotedText
134(16)(c) | (1)(a) | quotedText
134(16)(c) | (b) | quotedText
134(16)(c) | (1)(a) | quotedText
135(1) | (1) | quotedText
135(1) | (1) | quotedText
138(a) | (b) | quotedText
138(b) | (c) | quotedText
138(c) | (j) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨2188, 1083, 1, 34, 28⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeTotalisatorBoardAct.size + toGamblingRegulatoryAuthorityOfSingaporeAct2022.size + toCasinoControlAct.size + toCompaniesAct.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toCivilLawAct.size + toChildrenAndYoungPersonsAct.size + toCriminalProcedureCode.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toMoneylendersAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toPenalCode.size + toPrivateLotteriesAct.size + toRoadVehiclesSpecialPowersAct.size + toInterpretationAct.size, ownMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeTotalisatorBoardAct_checked
#print axioms toGamblingRegulatoryAuthorityOfSingaporeAct2022_checked
#print axioms toCasinoControlAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toCivilLawAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toMoneylendersAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toPenalCode_checked
#print axioms toPrivateLotteriesAct_checked
#print axioms toRoadVehiclesSpecialPowersAct_checked
#print axioms toInterpretationAct_checked

end Law.GamblingControlAct2022
