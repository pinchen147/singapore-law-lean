import Law
import Tables.CreditBureauAct
import Tables.LegalProfessionAct
import Tables.BankingAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.RegistrationOfCriminalsAct
import Tables.FinancialAdvisersAct
import Tables.InsuranceAct
import Tables.SecuritiesAndFuturesAct
import Tables.PenalCode
import Tables.ElectronicTransactionsAct
/-! Credit Bureau Act 2016. 2020 Revised Edition. 498 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CreditBureauAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 29(1) | 29(1)
Sch1 | (9) | 29(9)
Sch1 | 80(1) | 80(1)
Sch1 | 81(3) | 81(3)
Sch2 | 5(2) | 5(2)
Sch2:1 | 74 | 74
2(a) | 29(1) | 29(1)
2(b) | 29(6)(a) | 29(6)(a)
2(b) | 7 | 7
2(b) | 8 | 8
4(1) | (2) | 4(2)
4(3) | 3 | Part3
4(3) | 6 | Part6
5(1) | (2) | 5(2)
5(2) | Second | Sch2
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
7(2) | (3) | 7(3)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
7(5) | 8 | 8
7(9) | 75(1) | 75(1)
7(10) | (9) | 7(9)
7(10) | (3) | 7(3)
7(10) | (8) | 7(8)
8(3) | 7(3) | 7(3)
8(3) | (4)(a) | 7(4)(a)
8(3) | (b) | 7(4)(b)
8(3) | 7 | 7
8(4) | 7(5) | 7(5)
8(4) | (7) | 7(7)
8(4) | (10) | 7(10)
8(4) | 7 | 7
11(2)(a)(ii) | 39(2) | 39(2)
11(2)(h) | 10(1) | 10(1)
11(3)(a) | (2) | 11(2)
11(4) | (5) | 11(5)
11(4) | (2) | 11(2)
11(4) | (3) | 11(3)
11(7)(c) | (b) | 11(7)(b)
11(8)(a) | (3)(a) | 11(3)(a)
11(8)(b) | (3)(b)(i) | 11(3)(b)(i)
11(10) | 21 | 21
11(10) | 23 | 23
11(10) | 48 | 48
11(10) | 49 | 49
11(10) | 50 | 50
11(11) | (6) | 11(6)
11(11) | (7) | 11(7)
11(11) | (8) | 11(8)
13(2) | 16 | 16
13(5) | (2) | 13(2)
13(6) | (2) | 13(2)
13(6) | 7(2)(b) | 7(2)(b)
13(6) | (c) | 7(2)(c)
13(8) | (1) | 13(1)
13(8) | (2) | 13(2)
13(8) | (4) | 13(4)
13(8) | (5) | 13(5)
13(8) | (6) | 13(6)
13(9)(a) | (2) | 13(2)
13(9)(a) | (2) | 13(2)
13(9)(b) | (2) | 13(2)
13(9)(b) | (5) | 13(5)
13(9)(b) | (6) | 13(6)
13(11) | 18(1) | 18(1)
13(11) | (2) | 18(2)
14(2) | (1)(a) | 14(1)(a)
14(2) | 18(3)(b)(i) | 18(3)(b)(i)
14(2) | 19(1) | 19(1)
14(2) | 35(3)(a) | 35(3)(a)
14(3) | (1) | 14(1)
16(1) | 13 | 13
16(1) | (2) | 16(2)
16(2) | (1) | 16(1)
16(3) | 18(1) | 18(1)
16(3) | (2) | 18(2)
17(2) | (3) | 17(3)
17(2) | (1) | 17(1)
17(3) | (2) | 17(2)
17(3)(b) | (b) | 17(3)(b)
17(4) | (1) | 17(1)
17(5) | (1) | 17(1)
17(5) | (3) | 17(3)
17(5) | (4) | 17(4)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(4) | (3) | 18(3)
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(2)(b) | (3) | 19(3)
19(3) | (2)(b) | 19(2)(b)
19(4) | (1) | 19(1)
19(4) | (2) | 19(2)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
21(1) | (4) | 21(4)
21(2) | (1) | 21(1)
21(2) | (1) | 21(1)
21(3) | (4) | 21(4)
21(5) | (1) | 21(1)
22(2) | (1) | 22(1)
23(3)(b) | (1) | 23(1)
23(4) | (1) | 23(1)
23(4) | (3) | 23(3)
23(5) | (4) | 23(4)
23(5)(d) | (b) | 23(5)(b)
23(5)(d) | (c) | 23(5)(c)
23(6)(a) | (3) | 23(3)
23(6)(b) | (5) | 23(5)
23(8) | (4)(b) | 23(4)(b)
23(8) | (5) | 23(5)
23(10)(a) | (9) | 23(9)
23(11) | (1) | 23(1)
23(12) | (5) | 23(5)
23(12) | (9) | 23(9)
24(1) | 23(3) | 23(3)
24(1)(c) | (b) | 24(1)(b)
24(2)(b) | 23(3) | 23(3)
24(2)(b) | (1)(e) | 24(1)(e)
25(1)(a) | 23(1) | 23(1)
25(1)(a) | (3) | 23(3)
26(1) | 23 | 23
26(1) | 24 | 24
26(2) | (1) | 26(1)
26(2)(a) | (1)(a) | 26(1)(a)
26(2)(b) | (1)(b) | 26(1)(b)
26(2)(b) | 23 | 23
28(2) | (1) | 28(1)
29(1) | First | Sch1
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(4) | (3) | 29(3)
29(6) | (3) | 29(3)
29(8) | (1) | 29(1)
29(9)(a) | First | Sch1
29(9)(b) | First | Sch1
29(9)(c) | (6)(a) | 29(6)(a)
29(10) | (2) | 29(2)
29(10) | (6)(a) | 29(6)(a)
29(10) | (7) | 29(7)
29(11) | (8) | 29(8)
30(2) | (1) | 30(1)
30(6) | (2) | 30(2)
30(6) | (4)(b) | 30(4)(b)
30(7) | 37 | 37
30(7) | 49 | 49
30(7) | 50 | 50
30(8) | (4) | 30(4)
30(9) | (6) | 30(6)
30(10) | 18(3)(b)(ii) | 18(3)(b)(ii)
31(1)(d) | 30(1) | 30(1)
31(2) | (3) | 31(3)
31(2) | (1) | 31(1)
31(7) | (1) | 31(1)
31(7) | (5)(b) | 31(5)(b)
31(8) | 37 | 37
31(8) | 49 | 49
31(8) | 50 | 50
31(9) | (5) | 31(5)
31(10) | (7) | 31(7)
31(11) | 18(3)(b)(ii) | 18(3)(b)(ii)
33(1) | (2) | 33(2)
33(2) | (1) | 33(1)
33(3)(b) | 13(2)(b) | 13(2)(b)
33(3)(c) | 16 | 16
33(5) | (3) | 33(3)
33(5) | (4)(c) | 33(4)(c)
33(7) | (3) | 33(3)
33(7) | (4)(c) | 33(4)(c)
33(8) | (3) | 33(3)
33(8) | (4) | 33(4)
33(8) | (5) | 33(5)
33(8) | (7) | 33(7)
33(9) | (1) | 33(1)
33(9) | (3) | 33(3)
33(9) | (4) | 33(4)
33(9) | (5) | 33(5)
33(9) | (7) | 33(7)
33(9) | (6) | 33(6)
33(10)(a) | (3) | 33(3)
33(10)(a) | (4) | 33(4)
33(10)(b) | (3) | 33(3)
33(10)(b) | (4) | 33(4)
33(10)(b) | (5) | 33(5)
33(10)(b) | (7) | 33(7)
33(12) | 18(3)(b)(ii) | 18(3)(b)(ii)
34(2) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3) | (2)(c)(ii) | 35(2)(c)(ii)
35(4) | (2) | 35(2)
35(4) | (3) | 35(3)
36(2) | (1) | 36(1)
37(1) | (4) | 37(4)
37(2) | (1) | 37(1)
37(3) | (4) | 37(4)
37(5) | (1) | 37(1)
38(2) | (1) | 38(1)
38(2) | (1) | 38(1)
38(2)(b) | 17(3) | 17(3)
38(3) | (1) | 38(1)
39(1) | 40 | 40
39(1) | 45 | 45
39(2) | 40 | 40
39(2) | 45 | 45
39(3) | 40 | 40
39(3) | 45 | 45
39(3)(c)(v) | (ii) | 39(3)(c)(ii)
39(3)(c)(v) | (iii) | 39(3)(c)(iii)
39(3)(c)(v) | (iv) | 39(3)(c)(iv)
40(2) | (8) | 40(8)
40(4) | (8) | 40(8)
40(4) | (3) | 40(3)
40(5) | (1) | 40(1)
40(5) | (2) | 40(2)
40(5) | (3) | 40(3)
40(5) | (4) | 40(4)
40(6) | (5) | 40(5)
40(7) | (6) | 40(6)
40(8) | (1) | 40(1)
40(8) | (2) | 40(2)
40(8) | (3) | 40(3)
40(8) | (4) | 40(4)
40(8)(a) | (1) | 40(1)
40(8)(a) | (2) | 40(2)
40(8)(b) | (3) | 40(3)
40(8)(b) | (4) | 40(4)
41(1) | 40(1) | 40(1)
41(1) | (2) | 40(2)
41(1) | (3) | 40(3)
41(1) | (4) | 40(4)
41(1)(a) | 40(6) | 40(6)
41(1)(b)(i) | 40(3) | 40(3)
41(1)(b)(i) | (4) | 40(4)
41(1)(c) | 40(1) | 40(1)
41(1)(c) | (2) | 40(2)
41(1)(c) | (3) | 40(3)
41(1)(c) | (4) | 40(4)
41(1)(f) | 40(5) | 40(5)
41(1)(f) | 40(1) | 40(1)
41(1)(f) | (2) | 40(2)
41(1)(f) | (3) | 40(3)
41(1)(f) | (4) | 40(4)
41(2) | (1) | 41(1)
41(3) | (2)(b) | 41(2)(b)
41(4)(a) | 40(3) | 40(3)
41(4)(a) | (4) | 40(4)
41(4)(c) | 42 | 42
42(1) | 40(1) | 40(1)
42(1) | (2) | 40(2)
42(1) | (3) | 40(3)
42(1) | (4) | 40(4)
42(1) | (8) | 40(8)
42(1) | 40(6) | 40(6)
42(1) | 41 | 41
42(2) | (1)(a) | 42(1)(a)
42(2) | (1)(b) | 42(1)(b)
42(3) | (2) | 42(2)
43(1)(b) | 40 | 40
43(1)(b) | 41 | 41
43(1)(b) | 42 | 42
43(1)(b) | 44 | 44
43(1)(b) | 45 | 45
43(2) | (1) | 43(1)
43(2) | (1) | 43(1)
43(3)(X) | (1) | 43(1)
43(3)(b) | 40 | 40
43(3)(b) | 41 | 41
43(3)(b) | 42 | 42
43(3)(b) | 44 | 44
43(3)(b) | 45 | 45
43(4) | (3) | 43(3)
43(4) | (3) | 43(3)
43(4)(c) | 39(3)(c)(vi) | 39(3)(c)(vi)
43(4)(c) | 40(3) | 40(3)
43(4)(c) | (4) | 40(4)
44(1)(b) | 40 | 40
44(2) | (1) | 44(1)
45(1) | 40(1)(a) | 40(1)(a)
45(1) | (b) | 40(1)(b)
45(1) | (2)(a) | 40(2)(a)
45(1) | (b) | 40(2)(b)
45(1) | (3) | 40(3)
45(1) | (4) | 40(4)
45(1) | (8)(a)(i) | 40(8)(a)(i)
45(1) | (ii) | 40(8)(a)(ii)
45(1) | (b) | 40(8)(b)
45(2)(a) | 40(1)(c) | 40(1)(c)
45(2)(a) | (d) | 40(1)(d)
45(2)(a) | (2)(c) | 40(2)(c)
45(2)(a) | (d) | 40(2)(d)
45(2)(a) | (8)(a)(iii) | 40(8)(a)(iii)
45(2)(a) | (iv) | 40(8)(a)(iv)
45(2)(a) | 42(2) | 42(2)
45(2)(b)(i) | 41(4) | 41(4)
45(2)(b)(i) | 42(1) | 42(1)
45(2)(b)(i) | 43 | 43
45(2)(b)(ii) | 40(6) | 40(6)
45(2)(c) | 43 | 43
45(3) | (2) | 45(2)
45(4) | 40(1) | 40(1)
45(4) | (2) | 40(2)
45(4) | (3) | 40(3)
45(4) | (4) | 40(4)
45(4) | (8) | 40(8)
45(4)(a) | 40(1) | 40(1)
45(4)(a) | (2) | 40(2)
45(4)(a) | (3) | 40(3)
45(4)(a) | (4) | 40(4)
45(4)(a) | (8) | 40(8)
45(5) | 40(1) | 40(1)
45(5)(a) | 39(3)(a) | 39(3)(a)
45(5)(a) | 39(3)(c)(i) | 39(3)(c)(i)
45(6) | (4) | 45(4)
45(6) | (5) | 45(5)
45(6) | 40(1) | 40(1)
45(6) | (2) | 40(2)
45(6) | (3) | 40(3)
45(6) | (4) | 40(4)
45(6) | (8) | 40(8)
46(1) | (3) | 46(3)
46(2)(a) | (b) | 46(2)(b)
46(3) | (2)(b) | 46(2)(b)
46(4) | (5) | 46(5)
46(4) | (1) | 46(1)
46(5) | (1) | 46(1)
46(6) | (2)(b) | 46(2)(b)
46(8) | (7) | 46(7)
46(9) | (7) | 46(7)
46(10) | 7 | 7
46(11)(a) | (1) | 46(1)
46(11)(b) | (7) | 46(7)
46(11)(c) | (10) | 46(10)
47(1) | 40 | 40
47(1) | 41 | 41
47(1) | 42 | 42
47(2) | 46(2)(b) | 46(2)(b)
47(3) | 46(7) | 46(7)
48(2)(c)(iii) | (4) | 48(4)
48(6) | (2)(a) | 48(2)(a)
48(6) | (b) | 48(2)(b)
48(6) | (5) | 48(5)
49(2) | (1) | 49(1)
49(2)(d) | (4) | 49(4)
49(10) | (2)(a) | 49(2)(a)
49(10) | (5) | 49(5)
50(1) | (2) | 50(2)
50(1)(a)(i) | 48 | 48
50(1)(a)(ii) | 49 | 49
50(2) | (1) | 50(1)
50(3) | (2)(c) | 50(2)(c)
50(4) | (1) | 50(1)
50(4) | (3) | 50(3)
50(5) | (1) | 50(1)
50(5) | (3) | 50(3)
50(6) | (1) | 50(1)
50(7) | (6) | 50(6)
51(2) | 64(1) | 64(1)
51(2) | (2) | 64(2)
52(2) | (1) | 52(1)
52(3) | (2) | 52(2)
53(a) | 54(2)(b) | 54(2)(b)
53(b) | 54(2)(c) | 54(2)(c)
53(c) | 54(2)(c) | 54(2)(c)
53(c) | 54(2)(b) | 54(2)(b)
53(c) | 54(2)(c) | 54(2)(c)
54(1) | (2) | 54(2)
54(2) | (1) | 54(1)
54(4) | (2) | 54(2)
54(4) | 11(2) | 11(2)
54(4) | (3) | 11(3)
54(4)(a) | (2) | 54(2)
54(4)(b) | (2) | 54(2)
55(1) | 54(2)(c) | 54(2)(c)
55(4) | (3) | 55(3)
55(6) | (5) | 55(5)
55(7) | (5) | 55(5)
55(7) | (6) | 55(6)
55(7) | 54(2)(c) | 54(2)(c)
55(8) | (5) | 55(5)
55(8) | 54(2)(c) | 54(2)(c)
55(9)(a)(i) | (ii) | 55(9)(a)(ii)
55(9)(a)(ii) | (i) | 55(9)(a)(i)
55(9)(a)(ii) | (ii) | 55(9)(a)(ii)
55(10) | (7) | 55(7)
55(10) | (8) | 55(8)
56(3) | 54(4)(a) | 54(4)(a)
56(4) | (3) | 56(3)
56(4) | 54(4)(a) | 54(4)(a)
57(2)(a) | (1)(b) | 57(1)(b)
57(2)(b) | (1)(b) | 57(1)(b)
58(b) | 54(2)(c) | 54(2)(c)
58(b) | 5 | 5
59(2)(b) | (a) | 59(2)(a)
59(2)(b) | (a) | 59(2)(a)
59(3) | (1) | 59(1)
59(3) | (2) | 59(2)
60(2)(b)(iii) | 62(1) | 62(1)
60(3) | (2) | 60(2)
60(5) | (2) | 60(2)
61(3) | (2) | 61(2)
61(5) | (2) | 61(2)
62(2) | 64(1) | 64(1)
62(2) | (2) | 64(2)
62(3) | (1) | 62(1)
62(3) | (2) | 62(2)
62(4) | (1) | 62(1)
62(4) | (2) | 62(2)
63(2) | (1) | 63(1)
64(3) | (1) | 64(1)
64(3) | (2) | 64(2)
66(3) | (1) | 66(1)
66(3) | (2) | 66(2)
66(4) | (1) | 66(1)
66(4) | (2) | 66(2)
67(3) | (2) | 67(2)
67(4) | (3) | 67(3)
67(4) | (1) | 67(1)
68(1) | 67 | 67
68(4) | (3) | 68(3)
68(5) | (4) | 68(4)
69 | 68(6)(a) | 68(6)(a)
70(2) | (1) | 70(1)
73(1)(b) | (2) | 73(2)
73(2) | (1) | 73(1)
73(2)(a)(i) | 6 | 6
73(2)(a)(ii) | 9 | 9
73(3) | (2) | 73(2)
73(4) | (2) | 73(2)
73(5) | (6) | 73(6)
73(5) | (4) | 73(4)
73(6) | (4) | 73(4)
73(6) | (2) | 73(2)
73(7) | (4) | 73(4)
73(7) | (2) | 73(2)
74(3) | (2) | 74(2)
74(5)(a) | (1) | 74(1)
74(5)(b) | (3)(a) | 74(3)(a)
74(5)(c) | (4) | 74(4)
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
75(4) | (1) | 75(1)
75(5) | (1) | 75(1)
76(3) | (2) | 76(2)
77(2) | (1) | 77(1)
77(2)(d)(i) | 79 | 79
78(5) | (2) | 78(2)
78(5) | (3) | 78(3)
78(5) | (4) | 78(4)
79(3) | 78 | 78
80(1) | First | Sch1
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
81(1) | 7(3) | 7(3)
81(1)(b) | (a) | 81(1)(a)
81(2) | (1) | 81(1)
81(3) | (4) | 81(4)
81(3) | First | Sch1
81(3) | 29(6) | 29(6)
81(3)(b) | (a) | 81(3)(a)
81(4) | 46(2)(b) | 46(2)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Banking Act 1970. -/
noncomputable def toBankingAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(b) | 57B | 57B
13(10) | 2(1) | 2(1)
33(11) | 2(1) | 2(1)
81(1) | Third | Sch3"

theorem toBankingAct_checked : Checked provisions BankingAct.provisions toBankingAct .nil :=
  checked BankingAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(c) | 4(1) | 4(1)
2(c) | 4(1) | 4(1)
2(c) | 4(1) | 4(1)
23(4)(b) | 207 | 207
23(13) | 209A | 209A
39(2)(d) | 81 | 81
39(2)(d) | 4(1) | 4(1)
39(3)(a)(i) | 7(1A) | 7(1A)
39(3)(a)(i) | (1B) | 7(1B)
39(3)(a)(i) | (2) | 7(2)
39(3)(a)(i) | (6) | 7(6)
39(3)(a)(i) | (7) | 7(7)
39(3)(a)(i) | (10) | 7(10)
39(3)(a)(ii) | 7(9) | 7(9)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
60(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2(c) | 28 | 28
46(8)(b) | the Schedule | Sch
46(12) | the Schedule | Sch"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
46(5)(a)(iii) | Third | Sch3"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Financial Advisers Act 2001. -/
noncomputable def toFinancialAdvisersAct : Tree Ref := refs% "
46(5)(e) | 68 | 68"

theorem toFinancialAdvisersAct_checked : Checked provisions FinancialAdvisersAct.provisions toFinancialAdvisersAct .nil :=
  checked FinancialAdvisersAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
46(5)(e) | 74 | 74"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
46(5)(e) | 101A | 101A"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
60(4)(a) | 5 | Chap5
60(4)(a) | 5A | Chap5A
61(4)(a) | 5 | Chap5
61(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
79(4) | 2(1) | 2(1)"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
55(5)(a) | 54(2)(c) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1080, 497, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLegalProfessionAct.size + toBankingAct.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toMonetaryAuthorityOfSingaporeAct.size + toRegistrationOfCriminalsAct.size + toFinancialAdvisersAct.size + toInsuranceAct.size + toSecuritiesAndFuturesAct.size + toPenalCode.size + toElectronicTransactionsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLegalProfessionAct_checked
#print axioms toBankingAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toFinancialAdvisersAct_checked
#print axioms toInsuranceAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toPenalCode_checked
#print axioms toElectronicTransactionsAct_checked

end Law.CreditBureauAct
