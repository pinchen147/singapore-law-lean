import Law
import Tables.TelecommunicationsAct
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.HousingAndDevelopmentAct
import Tables.PropertyTaxAct
import Tables.BuildingControlAct
import Tables.TownCouncilsAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.SecuritiesAndFuturesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.PublicOrderAndSafetySpecialPowersAct
import Tables.BroadcastingAct
/-! Telecommunications Act 1999. 2020 Revised Edition. 587 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TelecommunicationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 23 | 23
2 | 30 | 30
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
2(e) | 8 | 8
2(e) | 30 | 30
2(e) | 34 | 34
2(e) | 5 | 5
2(e) | 7 | 7
2(e) | 5 | 5
3(2) | (1) | 3(1)
4 | 3 | 3
5(1) | 3 | 3
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(5) | (3) | 5(3)
5(5) | (4) | 5(4)
5(6) | (3) | 5(3)
5(6) | (4) | 5(4)
5(6)(a) | 10 | 10
5(7) | (1) | 5(1)
5(10) | (1) | 5(1)
5(10) | 3 | 3
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(3) | 97 | 97
6(3)(a) | (1) | 6(1)
6(4) | (3) | 6(3)
6(5) | (1) | 6(1)
6(5) | (3)(c) | 6(3)(c)
6(6) | (1) | 6(1)
6(6) | (3)(c) | 6(3)(c)
6(7) | (5) | 6(5)
6(7) | (6) | 6(6)
6(8) | (1) | 6(1)
6(9) | (1) | 6(1)
6(11) | (1) | 6(1)
6(11) | 3 | 3
6(12) | (13) | 6(13)
6(12) | (1) | 6(1)
6(13) | 97 | 97
6(13)(b) | (1)(a) | 6(1)(a)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(5) | (3) | 7(3)
7(5) | (4) | 7(4)
7(6) | (3) | 7(3)
7(6) | (4) | 7(4)
7(6)(a) | 10 | 10
7(7) | (1) | 7(1)
8 | 5 | 5
9(1) | 5 | 5
9(1) | 7 | 7
9(3) | (2) | 9(2)
9(4)(a) | 89(1) | 89(1)
9(4)(a) | (7) | 89(7)
9(4)(b) | 89 | 89
9(4)(c) | 89 | 89
9(5) | (2) | 9(2)
10(1) | 5 | 5
10(1) | 7 | 7
10(1)(c) | 31 | 31
10(1)(c) | 40(2)(a) | 40(2)(a)
10(1)(c) | (b) | 40(2)(b)
10(1)(c) | (c) | 40(2)(c)
10(1)(c) | 41(2)(d)(ii) | 41(2)(d)(ii)
10(1)(c) | 43(3) | 43(3)
10(1)(d) | 38 | 38
10(1)(d) | 51(2) | 51(2)
10(2)(a) | (1) | 10(1)
10(2)(b) | (1) | 10(1)
10(2)(c) | (1) | 10(1)
10(2)(d) | (1)(e) | 10(1)(e)
10(2)(d) | (f) | 10(1)(f)
10(3) | (1)(e) | 10(1)(e)
10(4) | (1)(e) | 10(1)(e)
10(5) | (1)(e) | 10(1)(e)
10(6) | (5) | 10(5)
10(7) | (1) | 10(1)
10(7) | (1)(f) | 10(1)(f)
10(8) | (1)(f) | 10(1)(f)
11(5) | (4) | 11(4)
11(6) | (2) | 11(2)
11(6) | (4) | 11(4)
12(1) | 5 | 5
12(1)(a) | 5 | 5
12(1)(b) | 77 | 77
12(2) | (1) | 12(1)
12(2) | 2 | 2
12(2) | 11 | 11
12(2) | 15 | 15
12(2) | 28 | 28
12(2) | 29(1) | 29(1)
12(2) | 36 | 36
12(2) | 59 | 59
12(2) | 63 | 63
12(2) | 65 | 65
12(2) | 76 | 76
12(2) | 93 | 93
14(1) | 5 | 5
14(1) | 6 | 6
14(2) | (1) | 14(1)
14(2)(d) | (a) | 14(2)(a)
14(2)(d) | (b) | 14(2)(b)
14(2)(d) | (c) | 14(2)(c)
17(2) | (1) | 17(1)
17(4) | (1) | 17(1)
17(6) | (4) | 17(4)
17(7) | (6) | 17(6)
17(8) | (7) | 17(7)
17(10) | (9) | 17(9)
17(11)(a) | (10) | 17(10)
17(12) | (4) | 17(4)
17(13) | (4) | 17(4)
17(13)(a) | (6) | 17(6)
17(13)(b) | (6) | 17(6)
17(13)(b)(iii) | (12) | 17(12)
18(1) | 16 | 16
18(1) | 17 | 17
18(2) | (1) | 18(1)
19 | (1) | 17(1)
19 | (6) | 17(6)
19 | 17 | 17
20(2) | 5 | 5
20(2)(b) | 17 | 17
21(1) | 16 | 16
21(1) | 17 | 17
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
22(3) | (4) | 22(4)
22(3) | (5) | 22(5)
22(4) | (3) | 22(3)
22(5) | (3) | 22(3)
22(7) | (6) | 22(6)
22(8) | (7) | 22(7)
23(1)(b) | (a) | 23(1)(a)
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(4) | (1) | 23(1)
23(5) | (6) | 23(6)
23(5) | (1) | 23(1)
23(6) | (1) | 23(1)
23(7) | (1) | 23(1)
23(8) | (7) | 23(7)
23(9) | (7) | 23(7)
23(10) | (7) | 23(7)
23(11) | (10) | 23(10)
23(12) | (1) | 23(1)
23(13) | (12) | 23(12)
23(14) | (12) | 23(12)
23(15) | (12) | 23(12)
23(16)(a) | (1) | 23(1)
23(16)(b) | (1) | 23(1)
23(17) | (16) | 23(16)
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
24(5) | 23 | 23
25(3)(c) | (b) | 25(3)(b)
25(4) | (1) | 25(1)
25(4) | (2) | 25(2)
25(4) | (3) | 25(3)
25(5) | (1) | 25(1)
25(5) | (2) | 25(2)
25(5) | (3) | 25(3)
25(5) | (13) | 25(13)
25(6) | (5) | 25(5)
25(7) | (1) | 25(1)
25(7) | (2) | 25(2)
25(7) | (3) | 25(3)
25(7)(a) | (1) | 25(1)
25(7)(a) | (2) | 25(2)
25(7)(b) | (3) | 25(3)
25(7)(c) | (1) | 25(1)
25(7)(c) | (2) | 25(2)
25(7)(c) | (a) | 25(7)(a)
25(7)(c) | (b) | 25(7)(b)
25(7)(c) | (c) | 25(7)(c)
25(8) | (7) | 25(7)
25(9) | (8) | 25(8)
25(10) | (9) | 25(9)
25(12) | (11) | 25(11)
25(13) | (7) | 25(7)
25(14) | (7) | 25(7)
25(14)(a) | (8) | 25(8)
25(14)(b) | (8) | 25(8)
25(14)(b)(iii) | (13) | 25(13)
25(15) | (1) | 25(1)
25(15) | (2) | 25(2)
25(15) | (3) | 25(3)
25(15) | (13) | 25(13)
25(15)(a) | (1) | 25(1)
25(15)(a) | (2) | 25(2)
25(15)(a) | (3) | 25(3)
25(15)(a) | (13) | 25(13)
25(16) | (1) | 25(1)
25(16) | (2) | 25(2)
25(16) | (3) | 25(3)
25(16) | (13) | 25(13)
26(2) | (1) | 26(1)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
26(5) | (4) | 26(4)
26(6) | (2) | 26(2)
27 | 15(2) | 15(2)
27 | 16(2) | 16(2)
27 | 17(1) | 17(1)
27 | 20(2) | 20(2)
27 | 22(3) | 22(3)
27 | 24(4) | 24(4)
30(1)(c) | (a) | 30(1)(a)
30(1)(c) | (b) | 30(1)(b)
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
30(4) | (1) | 30(1)
30(5) | (6) | 30(6)
30(5) | (1) | 30(1)
30(6) | (1) | 30(1)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
31(4) | (2) | 31(2)
31(5) | (1) | 31(1)
31(5) | (2) | 31(2)
31(5) | (4) | 31(4)
32(2)(a) | 30 | 30
33(1) | (2) | 33(2)
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
33(4) | (1)(a) | 33(1)(a)
33(6) | (1) | 33(1)
33(6) | (3) | 33(3)
33(7) | (8) | 33(8)
33(7) | (6) | 33(6)
33(7)(a) | (1) | 33(1)
33(7)(a) | (3) | 33(3)
33(8) | (6) | 33(6)
33(9) | (5) | 33(5)
37(1)(b) | 97 | 97
37(1)(b) | (2) | 37(2)
37(1)(a) | (2) | 37(2)
37(1)(b) | (2) | 37(2)
37(1)(a) | 97 | 97
37(1)(c) | (2) | 37(2)
37(2)(d)(i) | 97 | 97
37(4)(g) | (b) | 37(4)(b)
37(4)(g) | (f) | 37(4)(f)
37(4)(h) | (b) | 37(4)(b)
37(4)(h) | (f) | 37(4)(f)
37(4)(j) | 97 | 97
37(5)(a) | (7) | 37(7)
37(5)(b) | (10) | 37(10)
37(5)(c) | (12) | 37(12)
37(6) | (7) | 37(7)
37(7) | (5)(a) | 37(5)(a)
37(7) | (6) | 37(6)
37(8) | (5)(a) | 37(5)(a)
37(8) | (6) | 37(6)
37(9) | (10) | 37(10)
37(10) | (5)(b) | 37(5)(b)
37(10) | (9) | 37(9)
37(11) | (12) | 37(12)
37(12) | (5)(c) | 37(5)(c)
37(12) | (11) | 37(11)
37(14) | (13) | 37(13)
38(1) | (9) | 38(9)
38(2) | (9) | 38(9)
38(3) | (9) | 38(9)
38(4) | (1) | 38(1)
38(4) | (2) | 38(2)
38(4) | (3) | 38(3)
38(5) | (10) | 38(10)
38(6) | (10) | 38(10)
38(6) | 5 | 5
38(7) | (10) | 38(10)
38(8) | (5) | 38(5)
38(8) | (6) | 38(6)
38(9) | (1) | 38(1)
38(9) | (2) | 38(2)
38(9) | (3) | 38(3)
38(10) | (5) | 38(5)
38(10) | (6) | 38(6)
38(10) | (7) | 38(7)
38(11)(b) | 5 | 5
38(12)(b) | 5 | 5
38(13)(b) | 5 | 5
38(14) | (15) | 38(15)
38(14) | (2) | 38(2)
38(14) | (3) | 38(3)
38(14) | (12) | 38(12)
38(14) | (13) | 38(13)
38(15) | (14) | 38(14)
39(1) | 30 | 30
39(2) | (1) | 39(1)
39(2)(a)(v) | 5 | 5
39(2)(b) | 38(5) | 38(5)
39(2)(b) | (6) | 38(6)
39(2)(b) | (7) | 38(7)
40(1) | 31 | 31
40(1) | (2) | 40(2)
40(1)(a)(ii) | 5 | 5
40(1)(b)(i) | 38(5) | 38(5)
40(1)(b)(i) | (6) | 38(6)
40(1)(b)(i) | (7) | 38(7)
40(1)(b)(ii) | 38(5) | 38(5)
40(1)(b)(ii) | (6) | 38(6)
40(1)(b)(ii) | (7) | 38(7)
40(1)(b)(iii) | 38(5) | 38(5)
40(1)(b)(iii) | (6) | 38(6)
40(1)(b)(iii) | (7) | 38(7)
40(1)(b)(iv) | 38(5) | 38(5)
40(1)(b)(iv) | (6) | 38(6)
40(1)(b)(iv) | (7) | 38(7)
40(1)(b)(v) | (a)(i) | 40(1)(a)(i)
40(1)(b)(v) | (ii) | 40(1)(a)(ii)
40(1)(b)(v) | (iii) | 40(1)(a)(iii)
40(2) | (1) | 40(1)
40(2)(e) | 5 | 5
40(3) | (2) | 40(2)
40(4) | (3) | 40(3)
40(5) | (2) | 40(2)
40(7) | (2) | 40(2)
40(8) | (7) | 40(7)
40(8)(a) | (2)(a) | 40(2)(a)
40(8)(b) | (2)(b) | 40(2)(b)
40(8)(c) | (2)(c) | 40(2)(c)
40(9) | (10) | 40(10)
40(9) | (5) | 40(5)
40(10) | (9) | 40(9)
40(10)(a) | (2)(a) | 40(2)(a)
40(10)(b) | (2)(b) | 40(2)(b)
40(10)(c) | (2)(c) | 40(2)(c)
41(1) | 31 | 31
41(1) | (2) | 41(2)
41(1)(a)(ii) | 5 | 5
41(1)(b) | 38(5) | 38(5)
41(1)(b) | (6) | 38(6)
41(1)(b) | (7) | 38(7)
41(2) | (1) | 41(1)
41(2)(b) | 5 | 5
41(3) | (2) | 41(2)
41(4) | (3) | 41(3)
41(5) | (2) | 41(2)
41(7) | (2) | 41(2)
41(8) | (9) | 41(9)
41(8) | (5) | 41(5)
41(9) | (8) | 41(8)
41(9)(a) | (2)(d)(ii) | 41(2)(d)(ii)
41(9)(b) | (2)(d)(ii) | 41(2)(d)(ii)
41(9)(c) | (2)(d)(ii) | 41(2)(d)(ii)
42(1) | 31 | 31
42(1) | 78 | 78
42(3)(a) | (1) | 42(1)
42(3)(a) | (2) | 42(2)
42(3)(b) | (1) | 42(1)
42(3)(b) | (2) | 42(2)
43(2)(b) | (a) | 43(2)(a)
43(3) | (1) | 43(1)
43(3) | (2) | 43(2)
43(4) | (3) | 43(3)
44(b) | 45 | 45
45(2) | (1)(a)(i) | 45(1)(a)(i)
45(3) | (1)(a)(ii) | 45(1)(a)(ii)
45(4) | (1) | 45(1)
46(1) | 47 | 47
46(1)(a) | (2) | 46(2)
46(2) | (1)(a) | 46(1)(a)
46(3)(a) | (2)(c) | 46(2)(c)
47(1) | (2) | 47(2)
47(2) | (1) | 47(1)
47(4) | (1) | 47(1)
47(5) | (1) | 47(1)
47(7) | (1)(c) | 47(1)(c)
47(8) | (1) | 47(1)
48(1) | 46 | 46
48(1) | 47 | 47
48(2) | (1) | 48(1)
48(3) | (2) | 48(2)
49(3) | (2) | 49(2)
50(b) | 51(1) | 51(1)
52 | 97 | 97
53(1) | 4 | 4
53(1) | 5 | 5
53(1) | 10 | 10
53(1) | 3 | 3
53(6) | (7) | 53(7)
53(7) | (6) | 53(6)
54(1)(b) | 5 | 5
54(2) | (1) | 54(1)
55(1) | 5 | 5
55(4) | (3) | 55(3)
56 | 53 | 53
56 | 54 | 54
56 | 55 | 55
57(1) | 11 | 11
57(2) | 53 | 53
57(2) | 54 | 54
57(2) | 55 | 55
57(2) | 59 | 59
57(2) | 64 | 64
58(1) | 57 | 57
58(2) | (1) | 58(1)
60(2) | (1) | 60(1)
62(2) | (1)(b) | 62(1)(b)
64(1) | (2) | 64(2)
64(1) | 63 | 63
64(2)(a) | (1) | 64(1)
64(3) | (4) | 64(4)
64(3) | 63 | 63
64(4) | (3) | 64(3)
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
66(4) | (1) | 66(1)
66(4) | (5) | 66(5)
66(5) | (4) | 66(4)
66(6) | (1) | 66(1)
68(2) | (1) | 68(1)
68(3) | (2) | 68(2)
68(4) | (2) | 68(2)
68(5) | (2) | 68(2)
69(2) | (1) | 69(1)
69(3) | (2) | 69(2)
71(a) | 11 | 11
71(b)(i) | 11 | 11
71(c) | (b) | 71(b)
73(1) | 72 | 72
76(2) | (1) | 76(1)
77(2) | (1) | 77(1)
77(3) | (1) | 77(1)
77(3) | (2) | 77(2)
77(4) | (3) | 77(3)
77(5) | (1) | 77(1)
77(6) | (5) | 77(5)
77(7) | (1) | 77(1)
77(7) | (2) | 77(2)
77(8)(a) | (3)(b) | 77(3)(b)
77(9) | (8) | 77(8)
78(2) | (1) | 78(1)
78(7)(a) | (1) | 78(1)
78(7)(b) | (1) | 78(1)
78(7)(c) | (1) | 78(1)
78(8) | (7) | 78(7)
78(8) | (1) | 78(1)
78(10) | 81 | 81
78(10) | 83 | 83
79(2) | (1)(c) | 79(1)(c)
79(3) | (1)(c) | 79(1)(c)
79(4)(a) | (1)(a) | 79(1)(a)
79(4)(b) | (1)(b) | 79(1)(b)
80(3) | 53 | 53
80(3) | 61 | 61
80(3) | 62 | 62
80(3) | 63 | 63
80(3) | 64 | 64
80(3) | 65 | 65
80(3) | 68 | 68
80(3) | 71 | 71
81(1) | 53 | 53
81(1) | 64 | 64
82 | 57 | 57
82 | 81 | 81
89(1)(b) | 25 | 25
89(1)(b) | 26(2) | 26(2)
89(1)(b) | 31 | 31
89(1)(b) | 40(2) | 40(2)
89(1)(b) | 41(2) | 41(2)
89(1)(b) | 42(1) | 42(1)
89(1)(b) | 43(3) | 43(3)
89(2)(a) | 5(1) | 5(1)
89(2)(a) | 6 | 6
89(2)(a) | 7(1) | 7(1)
89(2)(a) | 10(1) | 10(1)
89(2)(a) | 17 | 17
89(2)(a) | 23(6) | 23(6)
89(2)(a) | (7) | 23(7)
89(2)(a) | (12) | 23(12)
89(2)(a) | 27 | 27
89(2)(a) | 38 | 38
89(2)(b) | 23 | 23
89(2)(b) | 30 | 30
89(2)(b) | 39 | 39
89(2)(b) | 25 | 25
89(2)(b) | 26(2) | 26(2)
89(2)(b) | 40(2) | 40(2)
89(2)(b) | 41(2) | 41(2)
89(2)(b) | 42(1) | 42(1)
89(2)(b) | (2) | 42(2)
89(4) | (3) | 89(3)
89(7) | (2) | 89(2)
89(7) | (6) | 89(6)
89(8) | (1) | 89(1)
89(8) | (2) | 89(2)
89(8) | (7) | 89(7)
89(9) | (8) | 89(8)
89(9) | (10) | 89(10)
89(10) | (1) | 89(1)
89(10) | (2) | 89(2)
89(10) | (7) | 89(7)
89(10) | (11) | 89(11)
89(11) | (10) | 89(10)
89(12) | (10) | 89(10)
89(14) | (13) | 89(13)
89(16) | (1) | 89(1)
89(16) | (2) | 89(2)
89(16) | (7) | 89(7)
91(2) | (1) | 91(1)
91(3) | (2)(a) | 91(2)(a)
91(3) | (b) | 91(2)(b)
91(4) | (1) | 91(1)
91(7) | (1) | 91(1)
91(8) | (7) | 91(7)
91(9) | 37(1) | 37(1)
92(1)(b)(i) | (a)(i) | 92(1)(a)(i)
92(1)(b)(ii) | (a)(ii) | 92(1)(a)(ii)
92(3)(a)(i) | 5 | 5
92(3)(b) | (a) | 92(3)(a)
92(3)(b)(ii) | 5 | 5
92(3)(c)(iv) | (a) | 92(3)(a)
92(3)(c)(v) | (a) | 92(3)(a)
92(5) | 5 | 5
92(7) | (3)(a) | 92(3)(a)
92(8) | (11) | 92(11)
92(9) | (8) | 92(8)
92(10) | (9) | 92(9)
92(11) | (8) | 92(8)
92(11)(a) | (1)(a)(i) | 92(1)(a)(i)
92(11)(b) | (1)(a)(ii) | 92(1)(a)(ii)
92(12) | (8) | 92(8)
92(17) | (16) | 92(16)
92(17)(b) | 5 | 5
92(18) | (4) | 37(4)
92(18) | (5)(a) | 37(5)(a)
92(18) | (6) | 37(6)
92(18) | (7) | 37(7)
92(18) | (8) | 37(8)
92(18) | 37 | 37
92(18) | 5A | Part5A
94(1) | (6) | 94(6)
94(3) | (1) | 94(1)
94(4) | (1) | 94(1)
95 | 11 | 11
97(2) | (1) | 97(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2 | 3 | 3
2 | 40(2) | 40(2)"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
2 | 2(1) | 2(1)
2(a)(iii) | 2(1) | 2(1)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(c) | 3 | 3
2(b)(i) | 2(1) | 2(1)"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(e) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(e) | 2(1) | 2(1)"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(e) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
37(1)(b) | 2 | 2
37(1)(d) | 2 | 2
37(1)(d) | 2 | 2
37(1)(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
37(1)(b) | 4(1) | 4(1)
37(1)(c) | 4(1) | 4(1)
37(1)(d) | 4(1) | 4(1)
37(1)(d) | 4(1) | 4(1)
37(1)(d) | 4(1) | 4(1)
37(7)(d)(ii) | 7(9)(c) | 7(9)(c)
37(7)(e) | 76B | 76B
37(7)(e) | 76G | 76G
37(7)(f) | 7(9)(d) | 7(9)(d)
37(8) | 7(7) | 7(7)
37(8) | (8) | 7(8)
37(8) | (10) | 7(10)
37(14)(d)(ii) | 7(9)(c) | 7(9)(c)
43(6)(b) | 4(1) | 4(1)
47(3)(a) | 210 | 210
49(1)(b) | 210 | 210
49(2)(a) | 210 | 210
92(19)(b) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
40(7)(b) | 2(1) | 2(1)
41(7)(b) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
46(3)(b) | 7 | Part7
47(3)(a) | 71 | 71
47(3)(c) | 94(7) | 94(7)
47(6) | 125(2) | 125(2)
49(1)(b) | 71 | 71
49(1)(d) | 94(3) | 94(3)
49(2)(a) | 71 | 71
49(2)(c) | 94(7) | 94(7)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Public Order and Safety (Special Powers) Act 2018. -/
noncomputable def toPublicOrderAndSafetySpecialPowersAct : Tree Ref := refs% "
77(11) | 32 | 32"

theorem toPublicOrderAndSafetySpecialPowersAct_checked : Checked provisions PublicOrderAndSafetySpecialPowersAct.provisions toPublicOrderAndSafetySpecialPowersAct .nil :=
  checked PublicOrderAndSafetySpecialPowersAct.sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
92(19)(b) | 2(1) | 2(1)
92(19)(b) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
23(17) | 23 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1164, 586, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toBuildingMaintenanceAndStrataManagementAct.size + toHousingAndDevelopmentAct.size + toPropertyTaxAct.size + toBuildingControlAct.size + toTownCouncilsAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toSecuritiesAndFuturesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toPublicOrderAndSafetySpecialPowersAct.size + toBroadcastingAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toPublicOrderAndSafetySpecialPowersAct_checked
#print axioms toBroadcastingAct_checked

end Law.TelecommunicationsAct
