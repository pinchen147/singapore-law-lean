import Law
import Tables.InsuranceAct
import Tables.LegalProfessionAct
import Tables.CompaniesAct
import Tables.FinancialAdvisersAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.MarineInsuranceAct
import Tables.DepositInsuranceAndPolicyOwnersProtectionSchemesAct
import Tables.RegistrationOfCriminalsAct
import Tables.SecuritiesAndFuturesAct
import Tables.FinanceCompaniesAct
import Tables.EvidenceAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CoOperativeSocietiesAct
import Tables.CentralProvidentFundAct
import Tables.ConveyancingAndLawOfPropertyAct
import Tables.ProbateAndAdministrationAct
import Tables.MentalCapacityAct
import Tables.ElectronicTransactionsAct
import Tables.CivilLawAct
import Tables.EstateDutyAct
/-! Insurance Act 1966. 2020 Revised Edition. 1008 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InsuranceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(10) | 3(10)
Sch1 | 83(4) | 83(4)
Sch1 | 153(1) | 153(1)
Sch1:2(1) | 15(3) | 15(3)
Sch1:2(1) | (4) | 15(4)
Sch1:2(1)(d) | (a) | Sch1:2(1)(a)
Sch1:2(2) | (1)(b) | Sch1:2(1)(b)
Sch1:2(5) | (1)(a) | Sch1:2(1)(a)
Sch1:2(6) | (1)(b) | Sch1:2(1)(b)
Sch1:9(2) | (1)(b) | Sch1:9(1)(b)
Sch1:13(1) | (2) | Sch1:13(2)
Sch1:15(2)(a) | 16(7) | 16(7)
Sch1:15(2)(b) | 94(3) | 94(3)
Sch2 | 137(2) | 137(2)
Sch2 | 153(1) | 153(1)
Sch2:1 | 79(3) | 79(3)
Sch2:2 | 138(3) | 138(3)
2 | 42 | 42
2(b) | 76 | 76
2(b) | 11 | 11
2(b) | 42 | 42
2(b) | 53 | 53
2(b) | 76 | 76
2(b) | 54(3) | 54(3)
2(b) | (a) | 2(a)
2(b) | (a) | 2(a)
2(b) | (a) | 2(a)
2(b) | (a) | 2(a)
2(c) | 11 | 11
2(c) | 76 | 76
2(c) | 76 | 76
2(c) | 94 | 94
2(c) | 95(1) | 95(1)
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
3(5) | (6) | 3(6)
3(10) | First | Sch1
4(2)(a) | 42 | 42
4(2)(b)(iii) | 92(1)(a) | 92(1)(a)
4(2)(b)(iii) | (b) | 92(1)(b)
4(2)(b)(iii) | (c) | 92(1)(c)
4(2)(b)(iii) | (d) | 92(1)(d)
4(2)(b)(iii) | (e) | 92(1)(e)
4(2)(b)(iii) | (f) | 92(1)(f)
4(2)(b)(iii) | 154(1) | 154(1)
4(5) | (1) | 4(1)
4(5) | (2) | 4(2)
5(2) | (1) | 5(1)
6(1) | (3) | 6(3)
6(2) | (4) | 6(4)
6(2) | (5) | 6(5)
6(3) | (1) | 6(1)
6(3) | 9(9) | 9(9)
6(4) | (2) | 6(2)
6(4)(b) | 92(1)(a) | 92(1)(a)
6(4)(b) | (b) | 92(1)(b)
6(4)(b) | (c) | 92(1)(c)
6(4)(b) | (d) | 92(1)(d)
6(4)(b) | (e) | 92(1)(e)
6(4)(b) | (f) | 92(1)(f)
6(4)(b) | 154(1) | 154(1)
6(4)(d) | 64 | 64
6(4)(e) | 64 | 64
6(5) | (2) | 6(2)
6(7) | (1) | 6(1)
6(7) | (2) | 6(2)
6(7) | (5) | 6(5)
7(2) | (1) | 7(1)
8(1) | (5) | 8(5)
8(2) | (5) | 8(5)
8(2) | (1)(d) | 8(1)(d)
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | (3) | 8(3)
8(5) | (1) | 8(1)
8(5) | (2) | 8(2)
8(6)(b) | (a) | 8(6)(a)
9(8) | (1) | 9(1)
9(8) | (6) | 9(6)
9(8) | (4) | 9(4)
9(8) | (5) | 9(5)
9(8) | (7) | 9(7)
11(2) | (1) | 11(1)
11(7) | 3B | Part3B
11(9) | (3)(b) | 11(3)(b)
11(10) | (2) | 11(2)
11(10) | (8) | 11(8)
11(11) | (9) | 11(9)
12(3) | (1) | 12(1)
13(1) | (3) | 13(3)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(3)(d) | 11(3) | 11(3)
13(4) | (1) | 13(1)
13(4)(b) | (a) | 13(4)(a)
13(5) | (4) | 13(4)
13(5)(a) | (4)(b) | 13(4)(b)
13(6) | (1) | 13(1)
13(6) | (5) | 13(5)
13(7) | (1) | 13(1)
13(7) | (5) | 13(5)
13(7) | 3B | Part3B
13(8) | (7) | 13(7)
13(9) | (1) | 13(1)
13(10)(c)(v) | (ii) | 13(10)(c)(ii)
13(10)(c)(v) | (iii) | 13(10)(c)(iii)
13(10)(c)(v) | (iv) | 13(10)(c)(iv)
14(1) | 13 | 13
14(2) | (1)(b) | 14(1)(b)
14(2)(b) | 4 | 4
14(2)(b) | (b) | 14(2)(b)
14(3) | 94 | 94
14(3) | 95 | 95
15(4) | (5) | 15(5)
15(5) | (3) | 15(3)
15(5) | (4) | 15(4)
15(8) | (7) | 15(7)
15(9) | (8) | 15(8)
15(9) | (3) | 15(3)
15(10) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16(4) | (1) | 16(1)
16(4) | (2) | 16(2)
16(4) | (3) | 16(3)
16(6) | (5) | 16(5)
16(7)(b)(i) | 35 | 35
16(7)(c)(i) | 35 | 35
16(7)(c)(ii) | 17 | 17
16(7)(c)(iv) | (b) | 16(7)(b)
16(8) | (7)(c) | 16(7)(c)
16(9) | (7)(c) | 16(7)(c)
16(9) | (7)(b) | 16(7)(b)
16(10) | 17 | 17
16(10)(b) | 94 | 94
16(11) | (10) | 16(10)
16(12) | (10) | 16(10)
17(2)(a) | (1) | 17(1)
17(2)(b) | (1) | 17(1)
17(3) | 154 | 154
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
17(5) | 102 | 102
17(5) | (1) | 17(1)
17(5) | (4) | 17(4)
17(5) | 102(1) | 102(1)
17(6) | (1) | 17(1)
17(6) | (4) | 17(4)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
21(1) | 20 | 20
22(1) | 35 | 35
22(2)(a) | 35 | 35
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
23(2) | (1) | 23(1)
23(6) | (4) | 23(4)
23(6) | (5) | 23(5)
24(1)(b) | 154 | 154
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (1) | 24(1)
24(5) | (1) | 24(1)
24(5)(a) | (4)(a) | 24(4)(a)
24(5)(b) | (4)(b) | 24(4)(b)
24(5)(b) | (1) | 24(1)
24(6) | (1) | 24(1)
24(7)(c) | 154 | 154
25(1) | 26 | 26
25(1) | 32 | 32
25(2) | 26 | 26
25(2) | 32 | 32
26(2) | (1) | 26(1)
26(4) | (3) | 26(3)
26(5) | (3) | 26(3)
26(5) | (4) | 26(4)
26(6) | (1) | 26(1)
26(6) | (3) | 26(3)
26(6) | (4) | 26(4)
26(7)(a) | (b) | 26(7)(b)
26(7)(c)(v) | (ii) | 26(7)(c)(ii)
26(7)(c)(v) | (iii) | 26(7)(c)(iii)
26(7)(c)(v) | (iv) | 26(7)(c)(iv)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(5) | (4) | 27(4)
27(6) | (4) | 27(4)
27(6) | (5) | 27(5)
27(7) | (1) | 27(1)
27(7) | (2) | 27(2)
27(8) | (4) | 27(4)
27(8) | (5) | 27(5)
28(1) | 26 | 26
28(1) | 27 | 27
28(1)(a) | 26(3) | 26(3)
28(1)(a) | (4) | 26(4)
28(1)(a) | 27(4) | 27(4)
28(1)(a) | (5) | 27(5)
28(1)(b) | 26 | 26
28(1)(b) | 27 | 27
28(1)(c) | 26 | 26
28(1)(c) | 27 | 27
28(4)(a) | 26 | 26
28(4)(a) | 27(2) | 27(2)
28(4)(b) | 29 | 29
28(6) | (5) | 28(5)
29(1) | 28 | 28
29(1) | 26 | 26
29(1) | 27 | 27
29(1) | 28(5) | 28(5)
29(1) | 26(3) | 26(3)
29(1) | (4) | 26(4)
29(1) | 27(4) | 27(4)
29(1) | (5) | 27(5)
29(1) | 28 | 28
29(2) | (1) | 29(1)
29(3) | (1)(a) | 29(1)(a)
29(3) | (b) | 29(1)(b)
29(4) | (2) | 29(2)
30(1) | 26 | 26
30(1) | 27 | 27
30(1)(a) | 26 | 26
30(1)(a) | 27 | 27
30(1)(b) | 26 | 26
30(1)(b) | 27 | 27
30(2) | 26 | 26
30(2)(a) | 26(7)(d) | 26(7)(d)
30(2)(a) | 26(7)(c)(i) | 26(7)(c)(i)
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
30(3) | 26 | 26
30(3) | 27 | 27
30(3) | 26 | 26
30(3) | 27 | 27
31 | 26 | 26
31 | 27 | 27
31 | 28 | 28
31 | 29 | 29
31 | 3B | Part3B
32(2) | (1) | 32(1)
32(2) | 26 | 26
32(2) | 30 | 30
32(2)(b) | 26(7)(c)(vi) | 26(7)(c)(vi)
32(2)(b) | 27(2) | 27(2)
32(4) | (3) | 32(3)
32(5) | (2) | 32(2)
32(5) | 26 | 26
32(5) | 27 | 27
32(5) | 28 | 28
32(5) | 29 | 29
33 | 25 | 25
33 | 32 | 32
34(3) | (1) | 34(1)
34(3) | (2) | 34(2)
34(3)(a)(i) | (1) | 34(1)
34(3)(a)(ii) | (2) | 34(2)
34(3)(b) | (a) | 34(3)(a)
34(5) | (4) | 34(4)
34(7)(c) | (9) | 34(9)
34(8) | (1) | 34(1)
34(8) | (2) | 34(2)
35(6)(a)(i) | (4) | 35(4)
35(6)(a)(ii) | (5) | 35(5)
35(6)(b) | (a) | 35(6)(a)
35(7) | 154 | 154
35(8) | (4) | 35(4)
35(9) | (5) | 35(5)
35(11) | (4) | 35(4)
35(11) | (5) | 35(5)
35(11) | (10)(a) | 35(10)(a)
35(12) | (10) | 35(10)
35(12)(b) | (a) | 35(12)(a)
35(13) | (12) | 35(12)
35(13)(a) | (12)(b) | 35(12)(b)
35(14) | (10) | 35(10)
35(14) | 3B | Part3B
35(15) | (14) | 35(14)
35(15) | (10) | 35(10)
35(16) | (1) | 35(1)
35(16) | (2) | 35(2)
35(16) | (4) | 35(4)
35(16) | (5) | 35(5)
35(16) | (9) | 35(9)
35(16) | (6) | 35(6)
35(17) | (10) | 35(10)
35(18) | (10) | 35(10)
35(20) | (1)(a) | 35(1)(a)
35(20) | (d) | 35(1)(d)
35(20) | (3) | 35(3)
36(1) | 35 | 35
36(1)(g) | 74 | 74
36(2) | (1) | 36(1)
36(3) | 109 | 109
38(3) | (2) | 38(2)
38(3) | 13 | 13
39(1) | 38 | 38
39(1) | 154 | 154
39(2) | (1) | 39(1)
39(4) | (1) | 39(1)
39(5) | (1) | 39(1)
39(6) | (5) | 39(5)
39(8) | 40 | 40
40(2) | (3) | 40(3)
40(2) | (1)(a) | 40(1)(a)
40(2) | (d) | 40(1)(d)
40(4) | (1) | 40(1)
41(2) | (1) | 41(1)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
42(6) | 3B | Part3B
42(8) | (3) | 42(3)
42(8) | (7) | 42(7)
43(3) | (1) | 43(1)
44(1) | (2) | 44(2)
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(3)(b) | (a) | 44(3)(a)
44(4) | (3) | 44(3)
44(4)(a) | (3)(b) | 44(3)(b)
44(5) | (1) | 44(1)
44(5) | (4) | 44(4)
44(6) | (1) | 44(1)
44(6) | (4) | 44(4)
44(6) | 3B | Part3B
44(7) | (6) | 44(6)
44(8) | (1) | 44(1)
44(9)(c)(v) | (ii) | 44(9)(c)(ii)
44(9)(c)(v) | (iii) | 44(9)(c)(iii)
44(9)(c)(v) | (iv) | 44(9)(c)(iv)
45(1) | 44 | 44
45(2) | (1)(b) | 45(1)(b)
45(2)(b) | 4 | 4
45(2)(b) | (b) | 45(2)(b)
46(2) | (1) | 46(1)
46(3) | (1) | 46(1)
46(4) | (1) | 46(1)
47(1)(a) | 46(1) | 46(1)
47(2) | (1) | 47(1)
47(2) | 46 | 46
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
48(4) | (1) | 48(1)
49(1) | 48 | 48
51 | 2A | Part2A
52 | 54 | 54
54(3) | (2) | 54(2)
54(4) | (1) | 54(1)
54(5) | (1) | 54(1)
54(6) | (1) | 54(1)
54(7) | (6) | 54(6)
54(7) | (1) | 54(1)
54(8) | (6) | 54(6)
54(8)(b) | (a) | 54(8)(a)
54(9) | (8) | 54(8)
54(9)(a) | (8)(b) | 54(8)(b)
54(10) | (6) | 54(6)
54(11) | (6) | 54(6)
55(2)(a) | 54 | 54
55(2)(b) | 63 | 63
55(3) | 57 | 57
58(1) | 63 | 63
58(4) | (3) | 58(3)
58(5) | (3) | 58(3)
58(5)(b) | (a) | 58(5)(a)
58(6) | (5) | 58(5)
58(6)(a) | (5)(b) | 58(5)(b)
58(7) | (3) | 58(3)
58(8) | (3) | 58(3)
59(1) | 54(5) | 54(5)
59(1) | 57 | 57
59(1)(b) | (a) | 59(1)(a)
59(2) | (1) | 59(1)
59(3) | 54(5) | 54(5)
59(3) | 57 | 57
59(3) | (2) | 59(2)
59(4) | 54(5) | 54(5)
59(4) | 57 | 57
59(4) | (2) | 59(2)
59(4) | 3B | Part3B
59(5) | (4) | 59(4)
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
61(2) | (1) | 61(1)
61(3) | (1) | 61(1)
62(2) | (1) | 62(1)
63(1)(g) | (b) | 63(1)(b)
63(1)(g) | (e) | 63(1)(e)
63(1)(g) | (f) | 63(1)(f)
63(2) | (1) | 63(1)
64(3) | (1) | 64(1)
64(3) | (2) | 64(2)
64(4) | (1) | 64(1)
64(4)(c) | (a) | 64(4)(a)
64(4)(c) | (b) | 64(4)(b)
64(5) | (1) | 64(1)
64(6) | (2) | 64(2)
64(6) | (4) | 64(4)
64(6) | (5) | 64(5)
64(7) | (1) | 64(1)
64(7) | (2) | 64(2)
65(1) | 66 | 66
65(1) | 68 | 68
65(2) | 67 | 67
65(3) | 69 | 69
65(3) | 71 | 71
65(3) | 73 | 73
65(3) | 74 | 74
65(4) | 72 | 72
66(4) | (1) | 66(1)
66(4) | (2) | 66(2)
66(4) | (3) | 66(3)
66(5) | (4) | 66(4)
67(3) | (1) | 67(1)
67(3) | (2) | 67(2)
68(3) | (2) | 68(2)
69(2) | (1) | 69(1)
69(5) | (1) | 69(1)
69(5) | (3) | 69(3)
69(5) | (4) | 69(4)
70(2) | (1) | 70(1)
70(3) | (1) | 70(1)
71(2) | (1) | 71(1)
71(3) | (1) | 71(1)
71(5) | (1) | 71(1)
71(5) | (4) | 71(4)
72 | 154(1) | 154(1)
72 | (4) | 154(4)
74(2)(b) | (a) | 74(2)(a)
74(3) | (2) | 74(2)
74(4) | (1) | 74(1)
74(4) | 3B | Part3B
74(5) | (1) | 74(1)
74(6)(a) | (1) | 74(1)
74(6)(b) | (5) | 74(5)
74(7) | (1) | 74(1)
74(7) | 2 | Part2BDiv2
75(1)(b) | 92 | 92
75(2) | (1) | 75(1)
76(2) | (1) | 76(1)
76(2) | 77 | 77
76(4) | (5) | 76(5)
76(4) | (2) | 76(2)
76(5) | (2) | 76(2)
76(6) | 3B | Part3B
77(1) | 76 | 76
77(2) | (1)(b) | 77(1)(b)
77(2) | (c) | 77(1)(c)
77(3) | (1)(c) | 77(1)(c)
78(2) | (1) | 78(1)
78(2) | 76(2) | 76(2)
80(1) | (2) | 80(2)
80(2) | (1) | 80(1)
80(2)(d) | 77 | 77
80(3)(b) | (a) | 80(3)(a)
80(4) | (3) | 80(3)
80(5) | (1) | 80(1)
80(5) | 3B | Part3B
80(7) | 81 | 81
80(7) | 94 | 94
82(1) | (2) | 82(2)
82(2) | 76 | 76
82(3) | (1) | 82(1)
82(4) | (1) | 82(1)
82(4) | (2) | 82(2)
82(5) | (1) | 82(1)
82(5) | (2) | 82(2)
82(6) | (1) | 82(1)
82(6) | (2) | 82(2)
83(1) | 84 | 84
83(1) | 85 | 85
83(2) | (1) | 83(1)
83(3) | (1) | 83(1)
83(4) | (2) | 83(2)
83(4) | First | Sch1
84(1) | 83 | 83
84(2) | (1) | 84(1)
85(1) | 84 | 84
85(1) | 83 | 83
85(2) | (1) | 85(1)
85(3) | (1) | 85(1)
85(4) | (1) | 85(1)
85(5) | 80 | 80
85(5) | (1) | 85(1)
85(6) | (1) | 85(1)
85(6) | 83 | 83
86(2) | (1) | 86(1)
86(3) | (1) | 86(1)
87(4) | (2) | 87(2)
88(2) | (1) | 88(1)
88(4) | (1) | 88(1)
88(4) | (3) | 88(3)
88(5) | (3) | 88(3)
88(5)(b) | (a) | 88(5)(a)
88(6) | (5) | 88(5)
88(7) | (1) | 88(1)
88(7) | (3) | 88(3)
88(7) | 3B | Part3B
88(8) | (3) | 88(3)
88(9) | (1) | 88(1)
88(10) | (3) | 88(3)
89(2)(a) | (1)(a) | 89(1)(a)
89(2)(b) | (1)(b) | 89(1)(b)
89(3) | (1) | 89(1)
89(3) | (2) | 89(2)
90(2) | (1) | 90(1)
91(1) | 92(1)(a) | 92(1)(a)
91(1) | (b) | 92(1)(b)
91(1) | (c) | 92(1)(c)
91(1) | (d) | 92(1)(d)
91(1) | (e) | 92(1)(e)
91(1) | (f) | 92(1)(f)
91(4) | (1) | 91(1)
91(5) | (1) | 91(1)
92(2) | 82 | 82
92(2) | 83 | 83
92(2) | 84 | 84
92(2) | 86 | 86
92(2) | (1) | 92(1)
92(2) | (1)(g) | 92(1)(g)
92(3) | (2) | 92(2)
92(4) | (1)(g) | 92(1)(g)
92(7) | (6) | 92(6)
92(7)(b) | (a) | 92(7)(a)
92(8) | (6) | 92(6)
92(8) | 3B | Part3B
92(9) | (5) | 92(5)
93(1)(b) | 88 | 88
93(1)(c) | 74 | 74
93(3) | (1) | 93(1)
94(2)(a) | 95 | 95
94(4) | (3) | 94(3)
94(4)(a) | (7) | 94(7)
94(5) | (1) | 94(1)
94(6) | (1) | 94(1)
94(10)(d) | (b) | 94(10)(b)
94(10)(d) | (c) | 94(10)(c)
94(11) | (10) | 94(10)
94(11) | (3) | 94(3)
94(13) | (4) | 94(4)
94(14) | 95 | 95
95(1)(a) | 35 | 35
95(1)(b) | (a) | 95(1)(a)
95(2) | (1) | 95(1)
95(3) | (2) | 95(2)
95(4) | (3) | 95(3)
95(5)(b) | (1) | 95(1)
95(5)(b) | (1) | 95(1)
96(1) | 94 | 94
96(1) | 95 | 95
96(2) | (1) | 96(1)
96(3) | (2) | 96(2)
96(3) | 94 | 94
96(3) | 95 | 95
96(4) | (2) | 96(2)
96(4) | 94(3) | 94(3)
97(1) | 94 | 94
97(1) | 95 | 95
97(2) | (1) | 97(1)
97(2) | 94(3) | 94(3)
97(3) | 94 | 94
97(3) | 95 | 95
97(4) | (3) | 97(3)
97(4) | 94(3) | 94(3)
97(5) | 137 | 137
97(5) | 94 | 94
97(5) | 95 | 95
97(6) | 94 | 94
97(6) | 95 | 95
98(2) | (1) | 98(1)
98(2)(b) | (a) | 98(2)(a)
98(4) | (2) | 98(2)
99(2) | (1) | 99(1)
99(4) | (3) | 99(3)
99(5) | (2) | 99(2)
99(5) | (4) | 99(4)
100(1)(c) | (2) | 100(2)
100(3) | (2) | 100(2)
100(4) | (1) | 100(1)
100(6) | 101 | 101
100(7) | 101 | 101
101(1)(a) | 98 | 98
101(1)(a) | 99 | 99
101(1)(b) | 100 | 100
101(1)(b) | (2) | 101(2)
101(2) | (1) | 101(1)
101(3) | (2)(d) | 101(2)(d)
101(4) | (1) | 101(1)
101(5) | (1) | 101(1)
101(5) | (3) | 101(3)
101(6) | (1) | 101(1)
102(1) | (2) | 102(2)
102(2) | (1) | 102(1)
102(2)(a)(vii) | 15 | 15
102(2)(a)(vii) | 16 | 16
102(2)(a)(vii) | 17 | 17
102(2)(a)(vii) | 18 | 18
102(2)(a)(vii) | 19 | 19
102(2)(a)(vii) | 81 | 81
102(2)(a)(vii) | 82 | 82
102(2)(b) | (3) | 102(3)
102(3) | (2) | 102(2)
102(5) | (2) | 102(2)
102(5) | 13(3)(p) | 13(3)(p)
102(5)(b) | (2) | 102(2)
103(6) | (4) | 103(4)
103(6) | (5) | 103(5)
103(7) | (4) | 103(4)
103(7) | (6) | 103(6)
103(8) | (5) | 103(5)
103(9)(a)(i) | (ii) | 103(9)(a)(ii)
103(9)(a)(ii) | (i) | 103(9)(a)(i)
103(9)(a)(ii) | (ii) | 103(9)(a)(ii)
103(10) | (7) | 103(7)
103(10) | (8) | 103(8)
105(2)(a) | (1)(b) | 105(1)(b)
105(2)(b) | (1)(b) | 105(1)(b)
106(b) | 137 | 137
107(2) | (1)(e) | 107(1)(e)
107(3) | (1) | 107(1)
108 | 102 | 102
108 | 107 | 107
108(a) | 102 | 102
108(b) | 102 | 102
108(b) | 102 | 102
111(1) | 113 | 113
111(1)(e) | (f) | 111(1)(f)
111(2) | (1)(e) | 111(1)(e)
111(2) | (f) | 111(1)(f)
112 | 113 | 113
113(2) | (1)(c) | 113(1)(c)
113(3) | (1)(b) | 113(1)(b)
113(3) | (c) | 113(1)(c)
113(3) | (d) | 113(1)(d)
113(6) | (1)(d) | 113(1)(d)
113(6) | 114 | 114
114(1)(a) | 113(1)(b) | 113(1)(b)
114(1)(a) | (c) | 113(1)(c)
114(1)(a) | (d) | 113(1)(d)
114(1)(b) | 113(1)(b) | 113(1)(b)
114(1)(b) | (c) | 113(1)(c)
114(1)(c) | 113(1)(d) | 113(1)(d)
114(2) | (1)(a) | 114(1)(a)
114(3) | (1)(b) | 114(1)(b)
114(3) | (c) | 114(1)(c)
115(1) | 114 | 114
115(1)(a) | 113(1)(b) | 113(1)(b)
115(1)(a) | (c) | 113(1)(c)
115(1)(b) | 113(1)(d) | 113(1)(d)
115(2) | (1)(a) | 115(1)(a)
115(2) | (b) | 115(1)(b)
117(3) | (2) | 117(2)
117(4) | (1) | 117(1)
117(5) | (7) | 117(7)
117(5) | (1)(a) | 117(1)(a)
117(6) | (5)(a) | 117(5)(a)
117(6) | (1) | 117(1)
117(7) | (5)(a) | 117(5)(a)
117(7) | (b) | 117(5)(b)
117(7) | 1 | Part3AADiv1
117(9) | (8) | 117(8)
118(1) | 117 | 117
118(1)(a) | 117(1) | 117(1)
118(3) | (1)(a) | 118(1)(a)
118(3) | (2) | 118(2)
118(7) | (6) | 118(6)
119(1) | 117 | 117
119(1)(c) | 118(1) | 118(1)
119(1)(d) | 94(7)(a) | 94(7)(a)
119(2) | (1)(d) | 119(1)(d)
119(2) | (1)(d) | 119(1)(d)
119(3) | 118 | 118
119(4) | (2) | 119(2)
120(2)(c) | (a) | 120(2)(a)
120(2)(c) | (b) | 120(2)(b)
120(3) | (2) | 120(2)
120(4) | (3) | 120(3)
120(5) | (3) | 120(3)
120(9) | (8) | 120(8)
120(10) | (7) | 120(7)
121(1) | 102(2)(a)(v) | 102(2)(a)(v)
121(2) | 102(2)(a)(v) | 102(2)(a)(v)
121(3) | (2) | 121(2)
121(6)(b) | 129 | 129
122(3)(b) | 123 | 123
122(3)(c) | (b) | 122(3)(b)
122(4) | (2) | 122(2)
123(1) | 16(12) | 16(12)
123(1) | (3) | 123(3)
123(2) | (3) | 123(3)
123(4) | (3) | 123(3)
124(2)(a) | (1) | 124(1)
124(2)(b) | (1) | 124(1)
125(a) | 102 | 102
126(2) | (1) | 126(1)
127(2) | 11(7) | 11(7)
127(2) | 42(6) | 42(6)
127(2) | 76(6) | 76(6)
127(3) | (2) | 127(2)
127(4) | (3) | 127(3)
127(4) | (1) | 127(1)
128(1) | 127 | 127
128(4) | (3) | 128(3)
128(5) | (4) | 128(4)
130(2) | (1) | 130(1)
132(3) | (2) | 132(2)
132(4) | (5) | 132(5)
132(4) | (2) | 132(2)
132(7) | (2) | 132(2)
132(8) | (2) | 132(2)
132(8) | (7) | 132(7)
132(8)(b) | (2) | 132(2)
132(8)(b) | 133(2) | 133(2)
132(9) | (2) | 132(2)
132(10) | (2) | 132(2)
132(10) | (7) | 132(7)
132(10) | (9) | 132(9)
132(11) | (2) | 132(2)
132(11) | (9) | 132(9)
132(12) | (14) | 132(14)
132(12)(c) | (a) | 132(12)(a)
132(12)(c) | (b) | 132(12)(b)
132(12)(d)(ii) | (a) | 132(12)(a)
132(12)(d)(ii) | (b) | 132(12)(b)
132(12)(d)(ii) | (i) | 132(12)(d)(i)
132(13) | (14) | 132(14)
132(14) | (12)(a) | 132(12)(a)
132(14) | (b) | 132(12)(b)
132(14) | (13) | 132(13)
132(14) | (12)(d)(i) | 132(12)(d)(i)
132(15) | (2) | 132(2)
132(15)(a) | (12)(a) | 132(12)(a)
132(15)(a) | (b) | 132(12)(b)
132(15)(a) | (13) | 132(13)
132(15)(b) | (12)(d)(i) | 132(12)(d)(i)
133(1) | 132(2) | 132(2)
133(1) | 132(7) | 132(7)
133(2) | (3) | 133(3)
133(3) | (2) | 133(2)
133(4) | (2) | 133(2)
133(5) | (2) | 133(2)
133(6) | (5) | 133(5)
133(7) | (2) | 133(2)
133(7)(c) | (2) | 133(2)
133(7)(c) | 132(2) | 132(2)
133(8) | (2) | 133(2)
133(9) | (2) | 133(2)
134(1)(a) | 132(2) | 132(2)
134(1)(a) | 133(2) | 133(2)
134(2)(a) | 132(2) | 132(2)
134(2)(a) | (1) | 134(1)
134(2)(b) | 132(7) | 132(7)
134(2)(c) | 132(7) | 132(7)
134(2)(c) | (1) | 134(1)
134(3)(a) | 133(2) | 133(2)
134(3)(a) | (1) | 134(1)
134(3)(c) | (1) | 134(1)
135(2)(b) | 132(2) | 132(2)
135(2)(b) | 133(2) | 133(2)
135(2)(b) | 132(2) | 132(2)
135(2)(b) | 133(2) | 133(2)
136(2) | (1) | 136(1)
136(2)(b)(i) | 132(2) | 132(2)
136(2)(b)(i) | 133(2) | 133(2)
136(2)(b)(ii) | 132(2) | 132(2)
136(2)(b)(ii) | 133(2) | 133(2)
136(2)(b)(ii) | 132(7) | 132(7)
136(2)(b)(ii) | 133(4) | 133(4)
137(1) | (2) | 137(2)
137(2) | Second | Sch2
137(3) | (1) | 137(1)
138(2) | (1) | 138(1)
138(2) | 4 | 4
138(2) | 75 | 75
138(4) | (3) | 138(3)
138(5)(b) | (1) | 138(1)
138(5)(b) | (4) | 138(4)
139(1) | 154(1) | 154(1)
139(2) | 154(1) | 154(1)
139(2) | (4) | 154(4)
140(2) | (1) | 140(1)
141(3) | 140 | 140
141(5)(d) | (7) | 141(7)
141(8) | (5) | 141(5)
142(1)(a) | 94 | 94
142(1)(a) | 95 | 95
142(1)(a) | 119(1)(a) | 119(1)(a)
142(2) | (1) | 142(1)
142(3) | 154(4) | 154(4)
142(5) | (4) | 142(4)
142(6) | (1)(a) | 142(1)(a)
142(9) | (7) | 142(7)
142(9) | (8) | 142(8)
142(10) | (7) | 142(7)
142(10) | (8) | 142(8)
143(1) | (2) | 143(2)
143(2) | (1) | 143(1)
143(2)(b) | 142(5) | 142(5)
143(3) | 142(4) | 142(4)
143(3) | (1) | 143(1)
145(2)(b) | 4 | 4
145(2)(b) | 8 | 8
145(2)(b) | 70 | 70
145(2)(b) | 75 | 75
145(3) | (2) | 145(2)
146(1)(c) | (3) | 146(3)
146(1)(c) | (4) | 146(4)
146(2) | (1)(a) | 146(1)(a)
146(3) | 151 | 151
146(4) | 151 | 151
146(5) | (1) | 146(1)
146(5) | (2) | 146(2)
146(5) | (3) | 146(3)
146(5) | (4) | 146(4)
146(8) | (1)(a) | 146(1)(a)
146(8) | (b) | 146(1)(b)
146(8) | (2) | 146(2)
146(8) | (6) | 146(6)
146(8) | (7) | 146(7)
146(9) | (1)(c) | 146(1)(c)
146(9) | (3) | 146(3)
146(9) | (4) | 146(4)
146(9) | (5) | 146(5)
148(1) | 150 | 150
148(2) | (1) | 148(1)
149(4) | (2)(a) | 149(2)(a)
149(4) | (b) | 149(2)(b)
149(5) | (1) | 149(1)
149(5) | (3) | 149(3)
149(6) | (1) | 149(1)
149(6) | (2) | 149(2)
149(6) | (3) | 149(3)
149(8) | (5) | 149(5)
150(1)(a) | 132(2) | 132(2)
150(1)(b) | 132(7) | 132(7)
150(1)(c) | 134(1)(b) | 134(1)(b)
150(2)(a) | (7) | 150(7)
150(2)(a) | (8) | 150(8)
150(2)(a) | (9) | 150(9)
150(2)(b) | (10) | 150(10)
150(2)(b) | (10) | 150(10)
150(2)(b) | (11) | 150(11)
150(2)(b) | (10) | 150(10)
150(3) | (2) | 150(2)
150(3) | (10) | 150(10)
150(3) | (11) | 150(11)
150(4) | (3) | 150(3)
150(5) | (3) | 150(3)
150(5) | (2) | 150(2)
150(6) | (3) | 150(3)
150(7)(a) | (2) | 150(2)
150(7)(a) | 132(2) | 132(2)
150(7)(b) | 132(7) | 132(7)
150(7)(c) | 134(1)(b) | 134(1)(b)
150(7)(c) | (2)(a) | 150(2)(a)
150(8)(a) | (2) | 150(2)
150(8)(a) | 133(2) | 133(2)
150(8)(c) | 134(1)(b) | 134(1)(b)
150(8)(c) | (2)(a) | 150(2)(a)
150(9) | (7) | 150(7)
150(9)(a) | (2) | 150(2)
150(9)(b)(ii) | 133(7)(b)(ii) | 133(7)(b)(ii)
150(9)(c) | (2)(a) | 150(2)(a)
150(10) | (11) | 150(11)
150(10)(a) | (2) | 150(2)
150(10)(a) | (3) | 150(3)
150(10)(a)(i) | 132(2) | 132(2)
150(10)(a)(i) | 133(2) | 133(2)
150(10)(a)(ii)(B) | 133(7)(b)(ii) | 133(7)(b)(ii)
150(10)(b) | (2) | 150(2)
150(10)(b) | (3) | 150(3)
150(10)(b)(i) | 134(1)(b) | 134(1)(b)
150(10)(b)(i) | 132(2) | 132(2)
150(10)(b)(i) | 133(2) | 133(2)
150(10)(b)(ii) | (9)(c) | 150(9)(c)
150(10)(c) | (2) | 150(2)
150(10)(c) | (3) | 150(3)
150(10)(c) | (2)(b) | 150(2)(b)
150(10)(c) | (3) | 150(3)
150(11) | (10) | 150(10)
150(11)(b) | (2)(b) | 150(2)(b)
150(11)(b) | (2)(b) | 150(2)(b)
150(11)(b) | (3) | 150(3)
150(12)(a) | (2)(b) | 150(2)(b)
150(12)(a) | (3) | 150(3)
150(12)(b) | (2)(b) | 150(2)(b)
150(13) | (12) | 150(12)
152 | 3 | Part4Div3
153(1) | First | Sch1
153(1) | Second | Sch2
153(2) | (1) | 153(1)
153(3) | (1) | 153(1)
154(2) | (1) | 154(1)
154(5) | (4) | 154(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(a) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(c) | 4(1) | 4(1)
2(c) | 5 | 5
2(c) | 81 | 81
2(c) | 4(1) | 4(1)
13(10)(d)(i) | 7(6) | 7(6)
13(10)(d)(ii) | 7(7) | 7(7)
13(10)(d)(ii) | (8) | 7(8)
13(10)(d)(ii) | (9) | 7(9)
26(7)(d)(i) | 7(6) | 7(6)
26(7)(d)(ii) | 7(7) | 7(7)
26(7)(d)(ii) | (8) | 7(8)
26(7)(d)(ii) | (9) | 7(9)
27(9)(a) | 7 | 7
27(9)(b) | 7 | 7
35(18) | 152 | 152
88(10) | 152 | 152
89(1) | 162 | 162
94(7)(b) | 10 | 10
122(4) | 344 | 344"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Financial Advisers Act 2001. -/
noncomputable def toFinancialAdvisersAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
24(7)(c) | 2(1) | 2(1)
36(1)(g) | 68 | 68
64(4)(b) | 20(1)(a) | 20(1)(a)
64(4)(b) | (b) | 20(1)(b)
64(4)(b) | (c) | 20(1)(c)
64(4)(b) | (d) | 20(1)(d)
64(4)(b) | (e) | 20(1)(e)"

theorem toFinancialAdvisersAct_checked : Checked provisions FinancialAdvisersAct.provisions toFinancialAdvisersAct .nil :=
  checked FinancialAdvisersAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(c) | 2(1) | 2(1)
2(c) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Marine Insurance Act 1906. -/
noncomputable def toMarineInsuranceAct : Tree Ref := refs% "
2(c) | 85 | 85"

theorem toMarineInsuranceAct_checked : Checked provisions MarineInsuranceAct.provisions toMarineInsuranceAct .nil :=
  checked MarineInsuranceAct.sorted (by decide +kernel)

/-- To Deposit Insurance and Policy Owners’ Protection Schemes Act 2011. -/
noncomputable def toDepositInsuranceAndPolicyOwnersProtectionSchemesAct : Tree Ref := refs% "
2(c) | 56 | 56
2(c) | 34 | 34"

theorem toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked : Checked provisions DepositInsuranceAndPolicyOwnersProtectionSchemesAct.provisions toDepositInsuranceAndPolicyOwnersProtectionSchemesAct .nil :=
  checked DepositInsuranceAndPolicyOwnersProtectionSchemesAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
36(1)(c)(iii) | Third | Sch3"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
36(1)(g) | 101A | 101A
36(1)(g) | 123ZZC | 123ZZC"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Finance Companies Act 1967. -/
noncomputable def toFinanceCompaniesAct : Tree Ref := refs% "
92(1)(e) | 25(2) | 25(2)"

theorem toFinanceCompaniesAct_checked : Checked provisions FinanceCompaniesAct.provisions toFinanceCompaniesAct .nil :=
  checked FinanceCompaniesAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
99(3)(a) | 128A | 128A
99(4) | 128A | 128A"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
100(6)(a) | 152 | 152
110 | 154(1) | 154(1)
120(1) | 54 | 54
123(3)(e) | 98 | 98
123(3)(e) | 103 | 103
123(3)(e) | 104 | 104
123(3)(e) | 105 | 105
123(3)(e) | 106 | 106"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
120(8) | 448 | 448
120(9) | 8 | Part8
120(10) | 218(2) | 218(2)
120(10) | (8) | 218(8)
121(1) | 10 | Part10
121(6)(a) | 121 | 121
121(6)(a) | 247 | 247
121(6)(b) | 133(1) | 133(1)
121(6)(c) | 130 | 130
121(6)(c) | 194 | 194
121(6)(c) | 205 | 205
121(6)(c) | 206 | 206
121(6)(c) | 207 | 207
121(6)(c) | 224 | 224
121(6)(c) | 233 | 233
122(2) | 10 | Part10
123(2) | 203(1) | 203(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Co-Operative Societies Act 1979. -/
noncomputable def toCoOperativeSocietiesAct : Tree Ref := refs% "
122(1) | 74 | 74
122(1) | 75 | 75
122(1) | 83 | 83
122(1) | 89 | 89
122(2) | 101 | 101
122(3)(c) | 89(5) | 89(5)
122(3)(c) | (6) | 89(6)
122(4) | 101 | 101
122(4)(a) | 10A(1)(a) | 10A(1)(a)
135(1)(a) | 45(1) | 45(1)
135(1)(b) | 45(1) | 45(1)
135(2)(a) | 45(1) | 45(1)
135(2)(b) | 45(1) | 45(1)
135(2)(b) | 45(1) | 45(1)"

theorem toCoOperativeSocietiesAct_checked : Checked provisions CoOperativeSocietiesAct.provisions toCoOperativeSocietiesAct .nil :=
  checked CoOperativeSocietiesAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
131 | 6 | 6
131 | 3 | 3
131(f) | 15(6C) | 15(6C)
131(f) | 2(1) | 2(1)
132(1)(a) | 41 | 41
132(1)(b) | 77(1)(n) | 77(1)(n)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Conveyancing and Law of Property Act 1886. -/
noncomputable def toConveyancingAndLawOfPropertyAct : Tree Ref := refs% "
131(e) | 73 | 73"

theorem toConveyancingAndLawOfPropertyAct_checked : Checked provisions ConveyancingAndLawOfPropertyAct.provisions toConveyancingAndLawOfPropertyAct .nil :=
  checked ConveyancingAndLawOfPropertyAct.sorted (by decide +kernel)

/-- To Probate and Administration Act 1934. -/
noncomputable def toProbateAndAdministrationAct : Tree Ref := refs% "
133(8) | 57 | 57
133(9) | 57 | 57"

theorem toProbateAndAdministrationAct_checked : Checked provisions ProbateAndAdministrationAct.provisions toProbateAndAdministrationAct .nil :=
  checked ProbateAndAdministrationAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
136(2)(b) | 20 | 20"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
141(10) | 2 | 2"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
146(3) | 5 | 5
146(4) | 5 | 5"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Estate Duty Act 1929. -/
noncomputable def toEstateDutyAct : Tree Ref := refs% "
150(3) | 43(2) | 43(2)
150(3) | 43(2) | 43(2)"

theorem toEstateDutyAct_checked : Checked provisions EstateDutyAct.provisions toEstateDutyAct .nil :=
  checked EstateDutyAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
34(3)(a) | 68 | amendingAct
70(3) | 7 | notHeld
74(7) | 31 | notHeld
76(4) | 16 | notHeld
84(2) | 23(5) | notHeld
85(6) | 8 | notHeld
88(9) | 26 | notHeld
122(3)(b) | Rules 2009 | subsidiary
155(1) | 34 | earlierVersion
155(2) | 34 | earlierVersion
155(2) | 34(4) | earlierVersion
155(2) | Second | earlierVersion
155(3) | 34 | earlierVersion
155(3) | 34 | earlierVersion
155(3) | 34 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1939, 993, 0, 15, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLegalProfessionAct.size + toCompaniesAct.size + toFinancialAdvisersAct.size + toLimitedLiabilityPartnershipsAct.size + toMarineInsuranceAct.size + toDepositInsuranceAndPolicyOwnersProtectionSchemesAct.size + toRegistrationOfCriminalsAct.size + toSecuritiesAndFuturesAct.size + toFinanceCompaniesAct.size + toEvidenceAct.size + toMonetaryAuthorityOfSingaporeAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCoOperativeSocietiesAct.size + toCentralProvidentFundAct.size + toConveyancingAndLawOfPropertyAct.size + toProbateAndAdministrationAct.size + toMentalCapacityAct.size + toElectronicTransactionsAct.size + toCivilLawAct.size + toEstateDutyAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLegalProfessionAct_checked
#print axioms toCompaniesAct_checked
#print axioms toFinancialAdvisersAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toMarineInsuranceAct_checked
#print axioms toDepositInsuranceAndPolicyOwnersProtectionSchemesAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toFinanceCompaniesAct_checked
#print axioms toEvidenceAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCoOperativeSocietiesAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toConveyancingAndLawOfPropertyAct_checked
#print axioms toProbateAndAdministrationAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toCivilLawAct_checked
#print axioms toEstateDutyAct_checked

end Law.InsuranceAct
