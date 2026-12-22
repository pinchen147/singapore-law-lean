import Law
import Tables.MoneylendersAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.SecuritiesAndFuturesAct
import Tables.CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CriminalProcedureCode
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.IncomeTaxAct
import Tables.PenalCode
import Tables.BankingAct
import Tables.PersonalDataProtectionAct
/-! Moneylenders Act 2008. 2020 Revised Edition. 583 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MoneylendersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(f) | 91 | 91
2(f) | 92 | 92
2(f) | 35(1) | 35(1)
2(f) | 4 | 4
2(a) | 3 | 3
5(2) | (1) | 5(1)
5(6) | 7 | 7
5(6) | 8 | 8
6(2) | (1) | 6(1)
6(4) | 7 | 7
6(4) | 8 | 8
7(3) | (2) | 7(2)
8(1) | 5 | 5
8(1) | 6 | 6
8(2) | 5 | 5
8(2) | 6 | 6
8(2) | (1) | 8(1)
8(2)(a) | (1) | 8(1)
9(5) | (6) | 9(6)
10(1)(a)(vi) | 11 | 11
10(1)(b) | 8 | 8
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (3) | 10(3)
10(5) | (4) | 10(4)
11(5)(b) | (3) | 11(3)
11(6) | (5) | 11(5)
11(7) | (6) | 11(6)
11(8) | (7) | 11(7)
11(9) | (8) | 11(8)
12(1) | 5(6)(c) | 5(6)(c)
12(1) | 6(4)(c) | 6(4)(c)
12(1) | 11(3)(c) | 11(3)(c)
12(1) | 10(1) | 10(1)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
12(4) | (3) | 12(3)
12(5) | (4) | 12(4)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (3)(b) | 13(3)(b)
13(5) | (4) | 13(4)
13(6) | (3)(a) | 13(3)(a)
13(7) | (3)(b) | 13(3)(b)
13(7) | (6) | 13(6)
13(8) | (3)(a) | 13(3)(a)
13(8) | (6) | 13(6)
13(9) | (8) | 13(8)
13(12) | (1) | 13(1)
13(12) | (9) | 13(9)
13(12) | (10) | 13(10)
13(12) | (11) | 13(11)
13(13)(a) | 5(5) | 5(5)
13(13)(b) | (3)(a) | 13(3)(a)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(4) | (3)(b) | 14(3)(b)
14(5) | (4) | 14(4)
14(5) | (3)(b) | 14(3)(b)
14(6) | (3)(a) | 14(3)(a)
14(7) | (3)(b) | 14(3)(b)
14(7) | (6) | 14(6)
14(8) | (3)(a) | 14(3)(a)
14(8) | (6) | 14(6)
14(9) | (8) | 14(8)
14(12) | (1) | 14(1)
14(12) | (9) | 14(9)
14(12) | (10) | 14(10)
14(12) | (11) | 14(11)
14(13)(b) | (3)(a) | 14(3)(a)
14(14)(b) | (3)(a) | 14(3)(a)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (3)(b) | 15(3)(b)
15(5) | (1) | 15(1)
16(1) | (3) | 16(3)
16(2) | (3) | 16(3)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16(4) | (1) | 16(1)
16(5) | (1) | 16(1)
16(5) | (2) | 16(2)
16(5) | (4) | 16(4)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
17(4) | (1) | 17(1)
17(4) | (2) | 17(2)
17(5) | (1) | 17(1)
17(5) | (2) | 17(2)
17(6) | (5)(b) | 17(5)(b)
17(7) | (6) | 17(6)
17(7) | (5)(b) | 17(5)(b)
17(8) | (5)(a) | 17(5)(a)
17(9) | (5)(b) | 17(5)(b)
17(9) | (8) | 17(8)
17(10) | (5)(a) | 17(5)(a)
17(10) | (8) | 17(8)
17(11) | (10) | 17(10)
17(12) | (11)(b) | 17(11)(b)
17(15) | (1) | 17(1)
17(15) | (2) | 17(2)
17(15) | (11) | 17(11)
17(15) | (13) | 17(13)
17(15) | (14) | 17(14)
17(16)(b) | (5)(a) | 17(5)(a)
17(17)(b) | (5)(a) | 17(5)(a)
18(b) | 91 | 91
19(1) | (2) | 19(2)
19(1) | 5(1) | 5(1)
19(2)(a) | (1) | 19(1)
19(2)(b) | (1) | 19(1)
19(4) | (1) | 19(1)
19(4) | (3) | 19(3)
19(5) | (1) | 19(1)
19(5) | 5(1) | 5(1)
19(5)(a) | 5(1) | 5(1)
19(5)(b)(i) | 5(1) | 5(1)
19(5)(c) | 5(1) | 5(1)
19(5)(d) | 5(1) | 5(1)
19(5)(e) | 5(1) | 5(1)
19(5)(f) | 5(1) | 5(1)
19(5)(g) | 5(1) | 5(1)
19(6) | (5) | 19(5)
19(6) | 21 | 21
19(7) | (1) | 19(1)
19(7) | 5(1) | 5(1)
22(1) | 5(1) | 5(1)
23(1)(a) | 5(1) | 5(1)
23(1)(b) | (a) | 23(1)(a)
23(3) | (1)(a) | 23(1)(a)
24(1) | 23 | 23
24(2) | (1) | 24(1)
24(2) | 25(1) | 25(1)
24(4) | (3) | 24(3)
24(6) | (3) | 24(3)
24(7) | (3) | 24(3)
24(8) | (3) | 24(3)
25(1) | 28 | 28
25(2) | (1) | 25(1)
25(3) | 24(2) | 24(2)
26(1) | 25 | 25
26(2) | 25 | 25
26(2) | (1) | 26(1)
27(b) | 25(1) | 25(1)
28(1) | 25 | 25
29(2) | (1) | 29(1)
29(3) | 45(1) | 45(1)
29(4) | (1) | 29(1)
30(2) | (1) | 30(1)
31(2) | (1) | 31(1)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(3) | (2) | 32(2)
32(4) | (3) | 32(3)
32(5) | (1) | 32(1)
32(5) | (2) | 32(2)
33(3) | (2) | 33(2)
33(4) | (3) | 33(3)
33(4)(a) | (3) | 33(3)
33(4)(a) | (2) | 33(2)
34(2) | (1) | 34(1)
34(3)(a) | (1) | 34(1)
34(5) | (4) | 34(4)
34(7) | (1) | 34(1)
34(7) | (2) | 34(2)
34(7) | (3) | 34(3)
34(7) | (4) | 34(4)
34(7) | (5) | 34(5)
34(8) | (1) | 34(1)
34(8) | (2) | 34(2)
34(8) | (3) | 34(3)
34(8) | (4) | 34(4)
34(8) | (5) | 34(5)
34(8) | (6) | 34(6)
34(9) | (8) | 34(8)
35(2) | (1) | 35(1)
35(5) | (4) | 35(4)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
37(2) | (1) | 37(1)
37(3) | (2) | 37(2)
37(4) | (1) | 37(1)
37(4) | (2) | 37(2)
37(4) | (3) | 37(3)
38(1) | (4) | 38(4)
38(2) | (3) | 38(3)
38(2) | (1) | 38(1)
38(2) | (1) | 38(1)
38(3) | (2) | 38(2)
38(3) | (1) | 38(1)
38(4) | (1) | 38(1)
38(6) | (5) | 38(5)
38(7) | (1) | 38(1)
38(7) | (2) | 38(2)
38(7) | (4) | 38(4)
38(7) | (3) | 38(3)
38(8)(a) | (5) | 38(5)
38(8)(b) | (6) | 38(6)
38(9)(a) | (5) | 38(5)
38(9)(b) | (6) | 38(6)
38(10) | (5) | 38(5)
39(2) | (1) | 39(1)
39(3)(a) | (1) | 39(1)
39(3)(b) | (1) | 39(1)
39(4) | (1) | 39(1)
39(4) | (3) | 39(3)
39(5) | (1) | 39(1)
39(5) | (3) | 39(3)
39(5) | (4) | 39(4)
39(5)(d) | (b) | 39(5)(b)
39(5)(d) | (c) | 39(5)(c)
39(6)(a) | (3) | 39(3)
39(6)(b) | (5) | 39(5)
39(8)(a) | (4)(b) | 39(4)(b)
39(8)(b) | (5)(d) | 39(5)(d)
39(10)(a) | (9) | 39(9)
39(11) | (1) | 39(1)
39(11) | (8) | 39(8)
39(12) | (5) | 39(5)
39(12) | (9) | 39(9)
39(13) | 54 | 54
40(1) | 39(3) | 39(3)
40(1)(a) | 39 | 39
40(1)(b) | 39 | 39
40(1)(c) | (b) | 40(1)(b)
40(2)(b) | 39(3) | 39(3)
40(2)(b) | (1)(e) | 40(1)(e)
41(1)(a) | 39 | 39
41(2) | (1) | 41(1)
42(1) | 39 | 39
42(1) | 40 | 40
42(2) | (1) | 42(1)
42(2)(a) | (1)(a) | 42(1)(a)
42(2)(b) | (1)(b) | 42(1)(b)
42(2)(b) | 39 | 39
43(2) | (1)(a) | 43(1)(a)
43(2) | (b) | 43(1)(b)
43(2) | (c) | 43(1)(c)
43(2) | (d) | 43(1)(d)
43(3)(a) | (1)(a) | 43(1)(a)
43(3)(b) | (1)(b) | 43(1)(b)
43(3)(c) | (1)(c) | 43(1)(c)
43(3)(d) | (1)(d) | 43(1)(d)
43(3)(e) | (1)(e) | 43(1)(e)
43(4) | (1) | 43(1)
43(4) | (3) | 43(3)
43(5)(a) | (1) | 43(1)
43(5)(b) | (1) | 43(1)
44(1) | 19 | 19
44(1) | 47 | 47
44(2) | (1) | 44(1)
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
45(4) | (1) | 45(1)
47(1) | (3) | 47(3)
47(2) | (3) | 47(3)
47(2) | (1) | 47(1)
47(3)(a) | (b) | 47(3)(b)
47(3)(a) | (1) | 47(1)
47(3)(a) | (2) | 47(2)
47(3)(b) | (1) | 47(1)
47(3)(b) | (2) | 47(2)
47(3)(c) | (d) | 47(3)(d)
47(3)(c) | (1) | 47(1)
47(3)(c) | (2) | 47(2)
47(3)(d) | (1) | 47(1)
47(3)(d) | (2) | 47(2)
47(4) | (a) | 47(1)(a)
47(4) | (1) | 47(1)
47(5) | (b) | 47(1)(b)
47(5) | (1) | 47(1)
47(6) | (2) | 47(2)
47(6) | (1) | 47(1)
47(7) | (3) | 47(3)
48(1) | 47 | 47
48(1)(a) | 47(1) | 47(1)
48(2)(a) | 47(1) | 47(1)
48(2)(b) | (b) | 48(2)(b)
48(2)(b) | 47(1) | 47(1)
48(2)(b) | (1)(a) | 48(1)(a)
49(1) | (2) | 49(2)
49(1) | 19 | 19
49(1) | 47 | 47
49(1)(a) | 19 | 19
49(1)(b) | 47 | 47
49(2)(a) | (1) | 49(1)
49(2)(a) | 19 | 19
49(2)(a) | 19 | 19
49(2)(b) | (1) | 49(1)
49(2)(b) | 47 | 47
49(2)(b) | 47 | 47
50(1)(a) | 47(1) | 47(1)
50(1)(a) | (2) | 47(2)
50(1)(b) | 47(1) | 47(1)
50(1)(b) | (2) | 47(2)
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
51(2) | (1) | 51(1)
51(3) | 37 | 37
51(3)(b) | 37 | 37
53(1) | 19 | 19
53(1) | 47 | 47
54(b) | 66 | 66
54(c) | 68(1)(a) | 68(1)(a)
54(d) | 68(1)(b) | 68(1)(b)
54(b) | 74 | 74
54(d) | 56(1) | 56(1)
54(b) | 77 | 77
54(c) | 61(2)(d) | 61(2)(d)
54(c) | 61(2)(d) | 61(2)(d)
54(c) | 56(1) | 56(1)
54(c) | 58 | 58
54(c) | 59 | 59
55 | 4 | Part3ADiv4
55 | 5 | Part3ADiv5
55 | 6 | Part3ADiv6
56(2) | (1) | 56(1)
56(3) | (1) | 56(1)
56(3) | 57 | 57
56(6) | (5) | 56(5)
58(2) | (3) | 58(3)
58(4) | (1) | 58(1)
58(5) | (4) | 58(4)
58(7) | (1) | 58(1)
58(7) | (3) | 58(3)
58(7) | (1) | 58(1)
58(7) | (5) | 58(5)
58(8) | (7) | 58(7)
58(8)(a) | (1) | 58(1)
58(8)(b) | (5) | 58(5)
58(8)(b) | (a) | 58(8)(a)
58(8)(b) | (b) | 58(8)(b)
58(9) | (7) | 58(7)
59(2) | (1) | 59(1)
60(3) | (1) | 60(1)
61(1) | 62 | 62
61(1) | 65 | 65
61(1)(a) | 58(1) | 58(1)
61(1)(b) | 59(1) | 59(1)
61(2)(b) | (a) | 61(2)(a)
61(2)(b) | 56(3) | 56(3)
61(2)(c) | 57 | 57
61(4) | (2) | 61(2)
61(4)(a) | (2) | 61(2)
61(6) | (2)(a) | 61(2)(a)
61(6) | (b) | 61(2)(b)
61(6) | (c) | 61(2)(c)
62(1) | 61(2)(d) | 61(2)(d)
62(4) | (3) | 62(3)
62(6) | (5) | 62(5)
62(7) | (5) | 62(5)
62(7) | 61(2)(d) | 61(2)(d)
62(8) | (5) | 62(5)
62(8) | 61(2)(d) | 61(2)(d)
62(9)(a)(i) | (ii) | 62(9)(a)(ii)
62(9)(a)(ii) | (i) | 62(9)(a)(i)
62(9)(a)(ii) | (ii) | 62(9)(a)(ii)
62(10) | (7) | 62(7)
62(10) | (8) | 62(8)
63(2) | 61(4)(a) | 61(4)(a)
63(3) | (2) | 63(2)
63(3) | 61(4)(a) | 61(4)(a)
64(2)(a) | (1)(b) | 64(1)(b)
64(2)(b) | (1)(b) | 64(1)(b)
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
66(4) | (3) | 66(3)
66(6) | (5)(a) | 66(5)(a)
66(6)(a)(ii) | 5 | 5
66(7)(a)(i) | (3) | 66(3)
66(8) | (1) | 66(1)
66(8) | (2) | 66(2)
66(8) | (3) | 66(3)
66(8) | (4) | 66(4)
66(8) | (5) | 66(5)
66(8) | (6) | 66(6)
66(8) | (7) | 66(7)
66(9) | (6)(a) | 66(6)(a)
67(1) | 66(5)(b) | 66(5)(b)
67(1) | 66(7)(b) | 66(7)(b)
67(2)(a) | 66(5)(b) | 66(5)(b)
67(2)(b) | (a) | 67(2)(a)
67(3) | (1) | 67(1)
67(3) | (2) | 67(2)
68(2) | (1) | 68(1)
69(1) | 66(5)(b) | 66(5)(b)
69(3)(a) | 66 | 66
69(3)(a) | 68 | 68
69(3)(c) | 43 | 43
69(3)(d) | 72 | 72
69(4) | (1) | 69(1)
69(4) | (2) | 69(2)
69(4) | (3) | 69(3)
69(5)(a) | (3) | 69(3)
69(5)(b) | (3) | 69(3)
70(2) | (1) | 70(1)
71(2) | (1) | 71(1)
71(3) | 78(3)(b) | 78(3)(b)
71(4) | (2) | 71(2)
71(4) | (3) | 71(3)
72(2) | (1) | 72(1)
73(1)(a) | (2) | 73(2)
73(1)(a) | 67(2) | 67(2)
73(1)(b) | 68(1) | 68(1)
73(1)(c) | 69(2) | 69(2)
73(1)(d) | 70(1) | 70(1)
73(1)(e) | 71(2) | 71(2)
73(1)(e) | (3) | 71(3)
73(1)(f) | 72(1) | 72(1)
73(2) | (1) | 73(1)
73(3) | 69 | 69
73(4) | (2) | 73(2)
74(1) | (3) | 74(3)
74(1) | (4) | 74(4)
74(1) | 66(5)(a) | 66(5)(a)
74(2) | (1) | 74(1)
74(3) | (1)(a) | 74(1)(a)
74(3) | (2) | 74(2)
74(3) | 66(5)(a) | 66(5)(a)
74(3)(a) | (1)(a) | 74(1)(a)
74(3)(b) | (2) | 74(2)
74(4) | (1) | 74(1)
74(4) | (3) | 74(3)
74(4)(a) | 66(6)(a) | 66(6)(a)
74(4)(a) | 66(6)(b) | 66(6)(b)
74(4)(b) | 5 | 5
74(5) | (1) | 74(1)
74(5) | (4) | 74(4)
75(1)(a) | 74 | 74
75(1)(a) | 77 | 77
75(1)(b) | 78(6) | 78(6)
75(1)(c) | 81 | 81
75(2)(a) | 74 | 74
75(2)(b) | 77 | 77
75(2)(c) | 80 | 80
75(2)(d) | 81(2)(c) | 81(2)(c)
75(2)(d) | 81(3) | 81(3)
75(4) | (1) | 75(1)
75(4) | (2) | 75(2)
75(5) | 78(1) | 78(1)
76(2) | (1)(a) | 76(1)(a)
76(3) | (1)(a) | 76(1)(a)
76(3) | 78(2)(a) | 78(2)(a)
76(3) | (3)(a) | 78(3)(a)
76(3) | (5) | 78(5)
76(3) | (6) | 78(6)
76(4) | (1) | 76(1)
76(4) | (2) | 76(2)
77(2) | (1) | 77(1)
77(3) | (1) | 77(1)
77(4) | (1) | 77(1)
77(4) | (3) | 77(3)
78(2) | (1) | 78(1)
78(3) | (2)(b) | 78(2)(b)
78(4) | (3)(b) | 78(3)(b)
78(5) | (4) | 78(4)
78(5) | (1) | 78(1)
78(6) | 71(2)(c) | 71(2)(c)
78(6) | (3)(c) | 71(3)(c)
78(7) | (1) | 78(1)
78(7) | 71(2)(c) | 71(2)(c)
78(7) | (3)(c) | 71(3)(c)
78(8) | (2) | 78(2)
78(8) | (3) | 78(3)
78(8) | (4) | 78(4)
78(8) | (6) | 78(6)
78(8) | (7) | 78(7)
78(8) | (5) | 78(5)
79(2) | (1) | 79(1)
79(3) | (1) | 79(1)
79(3) | (2) | 79(2)
80(1) | (2) | 80(2)
80(1) | (5) | 80(5)
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(3) | (2) | 80(2)
80(3)(a) | 57 | 57
80(4) | (5) | 80(5)
80(6) | (1) | 80(1)
81(2) | (1) | 81(1)
81(2)(a) | 72 | 72
81(2)(b) | 80 | 80
81(3) | (2)(c) | 81(2)(c)
81(4) | (2)(a) | 81(2)(a)
81(4) | (b) | 81(2)(b)
81(4) | (2)(c) | 81(2)(c)
81(5) | (4) | 81(4)
81(5) | (2)(a) | 81(2)(a)
81(5) | (b) | 81(2)(b)
81(5) | (2)(c) | 81(2)(c)
82(2) | (1) | 82(1)
82(3)(b) | (1) | 82(1)
82(4) | (1) | 82(1)
82(4) | (3) | 82(3)
82(5) | (1) | 82(1)
82(5) | (3) | 82(3)
82(5) | (4) | 82(4)
82(5)(d) | (b) | 82(5)(b)
82(5)(d) | (c) | 82(5)(c)
82(6)(a) | (3) | 82(3)
82(6)(b) | (5) | 82(5)
82(8)(a) | (4)(b) | 82(4)(b)
82(8)(b) | (5)(d) | 82(5)(d)
82(10)(a) | (9) | 82(9)
82(11) | (1) | 82(1)
82(11) | (8) | 82(8)
82(12) | (5) | 82(5)
82(12) | (9) | 82(9)
83(1) | 82(3) | 82(3)
83(1)(a) | 82 | 82
83(1)(b) | 82 | 82
83(1)(c) | (b) | 83(1)(b)
83(2)(b) | 82(3) | 82(3)
83(2)(b) | (1)(e) | 83(1)(e)
84(1)(a) | 82 | 82
84(2) | (1) | 84(1)
85(1) | 82 | 82
85(1) | 83 | 83
85(2) | (1) | 85(1)
85(2)(a) | (1)(a) | 85(1)(a)
85(2)(b) | (1)(b) | 85(1)(b)
85(2)(b) | 82 | 82
86 | 19 | 19
86 | 47 | 47
87(2) | 19 | 19
87(2) | 47 | 47
88(1) | 19 | 19
88(1) | 47 | 47
89(2) | (1) | 89(1)
91(2) | (1) | 91(1)
91(7) | (6) | 91(6)
91(8) | (1) | 91(1)
91(9) | (8) | 91(8)
93(2) | (1) | 93(1)
93(4)(a) | (2)(l) | 93(2)(l)
93(4)(a) | (m) | 93(2)(m)
93(5) | (6) | 93(6)
93(6) | 74(1) | 74(1)
93(6) | (3) | 74(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(b) | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
2(b) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(f) | 4 | Part4Div4
2(f) | 4 | Part4
39(4)(b) | 207 | 207
39(13) | 209A | 209A
56(1) | 4(1) | 4(1)
82(4)(b) | 207 | 207"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
2(e)(ii) | 4A | 4A
2(f) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits) Act 1992. -/
noncomputable def toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct : Tree Ref := refs% "
8(1)(d)(ii) | 50 | 50
8(1)(d)(ii) | 57 | 57
8(1)(h)(ii) | 50 | 50
8(1)(h)(ii) | 57 | 57
13(5)(b) | 50 | 50
13(5)(b) | 57 | 57
14(5)(b) | 50 | 50
14(5)(b) | 57 | 57
17(7)(b) | 50 | 50
17(7)(b) | 57 | 57"

theorem toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked : Checked provisions CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.provisions toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct .nil :=
  checked CorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
16(3)(e) | 94(5)(a) | 94(5)(a)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
19(2) | 325(1) | 325(1)
19(2) | 330(1) | 330(1)
47(3) | 325(1) | 325(1)
47(3) | 330(1) | 330(1)
49(2) | 325(1) | 325(1)
49(2) | 330(1) | 330(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
23(1)(a) | 30(1)(a) | 30(1)(a)
23(3) | 32 | 32
24(6) | 30(1) | 30(1)
24(6) | 32 | 32"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
44(3) | 3(1) | 3(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
48(1) | 5 | Chap5
48(2) | 5 | Chap5"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
53(4) | 40A | 40A"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Personal Data Protection Act 2012. -/
noncomputable def toPersonalDataProtectionAct : Tree Ref := refs% "
78(9) | 22 | 22"

theorem toPersonalDataProtectionAct_checked : Checked provisions PersonalDataProtectionAct.provisions toPersonalDataProtectionAct .nil :=
  checked PersonalDataProtectionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
14(13)(a) | 12(1)(b) | earlierVersion
14(14)(a) | 12(1)(c) | earlierVersion
17(16)(a) | 12(1)(d)(i) | earlierVersion
17(17)(a) | 12(1)(d)(ii) | earlierVersion
33(4)(b) | 20(2) | earlierVersion
62(5)(a) | 61(2)(d) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1198, 577, 0, 6, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMonetaryAuthorityOfSingaporeAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toSecuritiesAndFuturesAct.size + toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCriminalProcedureCode.size + toCriminalLawTemporaryProvisionsAct.size + toIncomeTaxAct.size + toPenalCode.size + toBankingAct.size + toPersonalDataProtectionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toCorruptionDrugTraffickingAndOtherSeriousCrimesConfiscationOfBenefitsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toPenalCode_checked
#print axioms toBankingAct_checked
#print axioms toPersonalDataProtectionAct_checked

end Law.MoneylendersAct
