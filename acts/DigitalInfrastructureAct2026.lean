import Law
import Tables.DigitalInfrastructureAct2026
import Tables.InfoCommunicationsMediaDevelopmentAuthorityAct
import Tables.BusinessTrustsAct
import Tables.CarbonPricingAct
import Tables.CompaniesAct
import Tables.CybersecurityAct
import Tables.BroadcastingAct
import Tables.EconomicDevelopmentBoardAct
import Tables.ImmigrationAct
import Tables.NationalResearchFundAct
import Tables.CriminalProcedureCode
import Tables.EnergyMarketAuthorityOfSingaporeAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.SecuritiesAndFuturesAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.PublicSectorGovernanceAct
/-! Digital Infrastructure Act 2026. Act 25 of 2026. 512 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DigitalInfrastructureAct2026

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 66(1) | 66(1)
2 | 5 | 5
2(a) | 3 | Part3
2(a) | 16(1) | 16(1)
2(b) | 4 | Part4
2(b) | 37(1) | 37(1)
2(b) | (a) | 2(a)
2(c) | (b) | 2(b)
2(c) | 24 | 24
2(b) | the Schedule | Sch
2(b) | 6 | 6
2(a) | 3 | Part3
2(b) | 4 | Part4
2(b) | 8 | 8
2(c) | the Schedule | Sch
2(a) | (b) | 2(b)
2(a) | (c) | 2(c)
2(b) | 25(3)(b)(iii) | 25(3)(b)(iii)
2(b) | (c)(ii) | 25(3)(c)(ii)
2(b) | 25(7) | 25(7)
2(b) | 68 | 68
2(b) | 69 | 69
2(c) | 60(10)(e) | 60(10)(e)
2(c) | 2 | Part2
3(1) | 3 | Part3
3(1) | 14 | 14
3(1)(a) | 7 | 7
3(1)(b) | 7 | 7
3(2) | 14 | 14
3(3) | (5) | 3(5)
3(3) | 4 | Part4
3(3) | 34 | 34
3(4) | 34 | 34
3(5) | 4 | Part4
3(6) | (5)(c) | 3(5)(c)
5(2) | (3) | 5(3)
5(3) | (2) | 5(2)
5(4) | (2) | 5(2)
7(1)(b) | 8 | 8
7(2) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(5) | (4) | 8(4)
8(7) | (2)(d) | 8(2)(d)
8(7) | (6) | 8(6)
9(1)(a) | 8 | 8
9(1)(b) | 8 | 8
9(1)(c) | 11(1) | 11(1)
9(1)(d) | 11(4) | 11(4)
9(2)(a) | (1)(a) | 9(1)(a)
9(2)(b) | (1) | 9(1)
9(4) | (2) | 9(2)
10(1) | 8 | 8
10(2) | 8 | 8
10(3) | 8 | 8
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
11(5) | (4) | 11(4)
11(6) | (5)(c) | 11(5)(c)
11(7)(a) | (6)(a) | 11(6)(a)
11(7)(b) | (6)(b) | 11(6)(b)
11(7)(c) | (5)(c) | 11(5)(c)
11(7)(c) | (5) | 11(5)
11(7)(c) | (6)(b) | 11(6)(b)
11(8) | (4) | 11(4)
11(9) | (4) | 11(4)
12(3)(b) | 9(2) | 9(2)
12(4)(a) | 9(3) | 9(3)
13(5) | (1) | 13(1)
14(3)(a) | (2) | 14(2)
14(4) | (2) | 14(2)
14(5) | (2) | 14(2)
16(1)(a)(iv) | 15(d) | 15(d)
16(1)(b) | (a) | 16(1)(a)
16(5) | (1) | 16(1)
16(6) | (5) | 16(5)
16(8) | (6) | 16(6)
16(8) | (9) | 16(9)
17(2) | (1) | 17(1)
17(4) | (1) | 17(1)
17(4) | (3) | 17(3)
17(5) | (1) | 17(1)
17(5) | (3) | 17(3)
18(2) | (1) | 18(1)
18(2)(c) | (b) | 18(2)(b)
18(2)(d) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3)(b) | (a) | 18(3)(a)
18(4) | (1) | 18(1)
18(5)(a) | (1) | 18(1)
18(6)(a) | (1) | 18(1)
18(7)(a) | (1) | 18(1)
18(7)(b) | (1) | 18(1)
18(8)(a) | (1) | 18(1)
18(8)(b) | (1) | 18(1)
18(9) | (8) | 18(8)
19(1) | (4) | 19(4)
19(1)(a)(i) | 15 | 15
19(1)(a)(ii) | 15 | 15
19(1)(a)(iv) | 17(1) | 17(1)
19(1)(a)(iv) | (3) | 17(3)
19(2) | (4) | 19(4)
19(3)(a) | (1) | 19(1)
19(3)(a) | (2) | 19(2)
19(4) | (1) | 19(1)
19(4) | (2) | 19(2)
19(5) | (1) | 19(1)
19(5) | (2) | 19(2)
19(6) | (1) | 19(1)
19(6) | (5) | 19(5)
20(1)(a) | 15 | 15
20(1)(b) | 15 | 15
20(1)(d) | 17(1) | 17(1)
20(1)(d) | (3) | 17(3)
20(2) | (1) | 20(1)
20(2) | (1)(d) | 20(1)(d)
20(2) | 19(1) | 19(1)
20(3) | (1)(d) | 20(1)(d)
20(3) | 19(1) | 19(1)
20(4) | (2) | 20(2)
20(4) | (3) | 20(3)
21(1) | (2) | 21(2)
21(1) | (6) | 21(6)
21(1) | 20(2) | 20(2)
21(1) | (3) | 20(3)
21(3) | (2)(b) | 21(2)(b)
21(3) | (2) | 21(2)
21(4) | (2)(b) | 21(2)(b)
21(5) | (2)(b) | 21(2)(b)
21(6) | (2)(b) | 21(2)(b)
22 | 19(1) | 19(1)
22 | (2) | 19(2)
22 | 20(2) | 20(2)
22 | (3) | 20(3)
22 | 19(2)(c) | 19(2)(c)
22 | 20(2) | 20(2)
23(1) | 24 | 24
23(2)(b) | (a) | 23(2)(a)
23(3) | (1) | 23(1)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
24(3)(d) | (1) | 24(1)
24(4) | (1) | 24(1)
24(4) | (2) | 24(2)
24(4) | 67 | 67
24(6) | (2) | 24(2)
24(7) | (6)(b)(ii) | 24(6)(b)(ii)
24(7) | (2) | 24(2)
24(7) | (1) | 24(1)
24(8) | (1) | 24(1)
24(8) | (7) | 24(7)
24(8) | (1) | 24(1)
24(9) | (1) | 24(1)
24(9) | (7) | 24(7)
24(9) | (1) | 24(1)
24(10) | (9) | 24(9)
24(12) | (3)(d) | 24(3)(d)
24(12) | (11) | 24(11)
25(1)(a) | 24 | 24
25(1)(b) | 24 | 24
25(1)(c) | 27(1) | 27(1)
25(1)(d) | 27(4) | 27(4)
25(2)(a) | (1)(a) | 25(1)(a)
25(2)(b) | (1) | 25(1)
25(2)(c) | (1) | 25(1)
25(3) | (1) | 25(1)
25(4) | (3)(e) | 25(3)(e)
25(5) | (2)(b) | 25(2)(b)
25(5) | (3)(a) | 25(3)(a)
25(5) | (b) | 25(3)(b)
25(5) | (c) | 25(3)(c)
25(5) | (d) | 25(3)(d)
26(1) | 24 | 24
26(2) | 24 | 24
26(3) | 24 | 24
26(4) | 24 | 24
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (1) | 27(1)
27(5) | (4) | 27(4)
27(5) | (10) | 27(10)
27(6) | (5)(c) | 27(5)(c)
27(7)(a) | (6)(a) | 27(6)(a)
27(7)(b) | (6)(b) | 27(6)(b)
27(7)(c) | (5)(c) | 27(5)(c)
27(7)(c) | (5) | 27(5)
27(7)(c) | (6)(b) | 27(6)(b)
27(8) | (4) | 27(4)
27(9) | (4) | 27(4)
27(10) | (5) | 27(5)
27(10) | (4) | 27(4)
28(3)(b) | 25(2) | 25(2)
28(4)(a) | 25(6) | 25(6)
29(5) | (1) | 29(1)
30(1)(d) | 32(2) | 32(2)
30(3) | (2) | 30(2)
31(1)(a) | (2) | 31(2)
31(1)(a) | (8) | 31(8)
31(1)(i) | 67 | 67
31(3) | (4) | 31(4)
31(4) | (3) | 31(3)
31(8) | (7)(c) | 31(7)(c)
32(1)(i) | (j) | 32(1)(j)
32(1)(i) | (r) | 32(1)(r)
32(1)(j) | (i) | 32(1)(i)
32(1)(j) | (r) | 32(1)(r)
32(1)(p) | (b) | 32(1)(b)
32(1)(p) | (o) | 32(1)(o)
32(1)(q) | (b) | 32(1)(b)
32(1)(q) | (o) | 32(1)(o)
32(1)(u) | 67 | 67
32(3) | (2) | 32(2)
32(3) | (5) | 32(5)
32(4) | (3)(a) | 32(3)(a)
32(5)(b) | (c) | 32(5)(c)
32(5)(b) | (d) | 32(5)(d)
32(5)(d) | (c) | 32(5)(c)
32(8) | 67 | 67
34(3)(a) | (2) | 34(2)
34(4) | (2) | 34(2)
34(5) | (2) | 34(2)
36(2) | (1) | 36(1)
37(1)(b) | (a) | 37(1)(a)
37(3) | (1) | 37(1)
37(4) | (3) | 37(3)
37(6) | (4) | 37(4)
37(6) | (7) | 37(7)
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(4) | (1) | 38(1)
39(1) | (5) | 39(5)
39(1)(a)(i) | 35 | 35
39(1)(a)(ii) | 36 | 36
39(1)(a)(iii) | 35 | 35
39(1)(a)(iii) | 36 | 36
39(1)(a)(v) | 38(1) | 38(1)
39(2) | (5) | 39(5)
39(3) | (5) | 39(5)
39(3) | 27(3)(g) | 27(3)(g)
39(3) | (1) | 39(1)
39(3) | (2) | 39(2)
39(3)(b)(iii) | (a) | 39(3)(a)
39(3)(b)(iv) | (10)(a) | 39(10)(a)
39(4)(a) | (1) | 39(1)
39(4)(a) | (2) | 39(2)
39(4)(a) | (3) | 39(3)
39(5) | (1) | 39(1)
39(5) | (2) | 39(2)
39(5) | (3) | 39(3)
39(6) | 27(3)(c) | 27(3)(c)
39(7) | (1) | 39(1)
39(7) | (2) | 39(2)
39(7) | (3) | 39(3)
39(8) | (1) | 39(1)
39(8) | (7) | 39(7)
39(10) | (3)(a) | 39(3)(a)
39(11) | (3)(b) | 39(3)(b)
40(1)(a) | 35 | 35
40(1)(b) | 36 | 36
40(1)(c) | 35 | 35
40(1)(c) | 36 | 36
40(1)(e) | 38(1) | 38(1)
40(2) | (1) | 40(1)
40(2) | (1)(e) | 40(1)(e)
40(2) | 39(1) | 39(1)
40(2) | (2) | 39(2)
40(3) | (1)(e) | 40(1)(e)
40(3) | 39(1) | 39(1)
40(4) | (2) | 40(2)
40(4) | (3) | 40(3)
41(1) | (2) | 41(2)
41(1) | (6) | 41(6)
41(1) | 40(2) | 40(2)
41(1) | (3) | 40(3)
41(3) | (2)(b) | 41(2)(b)
41(3) | (2) | 41(2)
41(4) | (2)(b) | 41(2)(b)
41(5) | (2)(b) | 41(2)(b)
41(6) | (2)(b) | 41(2)(b)
42 | 39(1) | 39(1)
42 | (2) | 39(2)
42 | (3) | 39(3)
42 | 40(2) | 40(2)
42 | (3) | 40(3)
42 | 39(2)(d) | 39(2)(d)
42 | (3) | 39(3)
42 | 40(2) | 40(2)
43(a)(i) | 8 | 8
43(a)(ii) | 11(1) | 11(1)
43(a)(iii) | 12(3) | 12(3)
43(a)(iv) | 19(1) | 19(1)
43(a)(v) | 20(2) | 20(2)
43(a)(vi) | 24 | 24
43(a)(vii) | 27(1) | 27(1)
43(a)(viii) | 28(3) | 28(3)
43(a)(ix) | 39(1) | 39(1)
43(a)(ix) | (2) | 39(2)
43(a)(x) | 40(2) | 40(2)
43(b) | 17(1) | 17(1)
43(b) | (3) | 17(3)
43(b) | 38(1) | 38(1)
43(c) | 16 | 16
43(c) | 37 | 37
44(2) | (1) | 44(1)
44(3) | (1) | 44(1)
44(4) | (3)(b) | 44(3)(b)
44(5) | (3)(a) | 44(3)(a)
44(5) | (3)(c) | 44(3)(c)
44(5) | (3)(b) | 44(3)(b)
44(6) | (3) | 44(3)
44(6) | 45(7)(b) | 45(7)(b)
44(7) | 3 | Part3
44(7) | 4 | Part4
44(8) | (2)(b) | 44(2)(b)
44(8) | (4) | 44(4)
44(8) | (5) | 44(5)
44(8) | 16 | 16
44(8) | 37 | 37
44(8) | 16(5) | 16(5)
44(8) | 37(3) | 37(3)
45(1)(a) | 44 | 44
45(1)(b) | 44 | 44
45(4) | (1) | 45(1)
45(5) | (3) | 45(3)
45(5) | (4) | 45(4)
45(6) | 3 | Part3
45(6) | 4 | Part4
46(1) | 45(1) | 45(1)
47(1)(a) | 3 | Part3
47(1)(a) | 4 | Part4
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
47(4) | (3) | 47(3)
47(4) | (1) | 47(1)
47(5) | 48 | 48
47(5)(a) | (b) | 47(5)(b)
47(5)(a) | (c) | 47(5)(c)
47(5)(b) | 22 | 22
47(5)(c) | 42 | 42
48(1)(a) | 3 | Part3
48(1)(a) | 4 | Part4
48(1)(d)(i) | 19(1) | 19(1)
48(1)(d)(ii) | 20(2) | 20(2)
48(1)(d)(iii) | 39(1) | 39(1)
48(1)(d)(iii) | (2) | 39(2)
48(1)(d)(iv) | 40(2) | 40(2)
48(2) | (3) | 48(3)
48(2)(f) | (1) | 48(1)
48(3) | (2) | 48(2)
48(4) | (3) | 48(3)
48(4) | (1) | 48(1)
48(5) | (2)(e) | 48(2)(e)
48(6) | (2)(f) | 48(2)(f)
48(7) | (2) | 48(2)
49(1) | 18 | 18
49(2) | (1)(d) | 49(1)(d)
49(3) | (1)(d) | 49(1)(d)
49(4) | (1)(c) | 49(1)(c)
49(5) | (1) | 49(1)
50(1)(a) | 49 | 49
50(1)(b) | 49 | 49
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
50(3)(b) | (1) | 50(1)
50(3)(e) | (1) | 50(1)
50(3)(e) | (2) | 50(2)
50(3)(e) | (1) | 50(1)
50(3)(e) | (2) | 50(2)
50(3)(f) | (e) | 50(3)(e)
50(3)(f)(i) | (1) | 50(1)
50(3)(f)(i) | (2) | 50(2)
50(3)(g)(i) | (e) | 50(3)(e)
50(10)(a) | (3)(b) | 50(3)(b)
50(10)(a) | (d) | 50(3)(d)
50(13) | (4)(c) | 50(4)(c)
50(14) | (1) | 50(1)
51(3) | (1) | 51(1)
51(3) | (2) | 51(2)
52(2) | (1) | 52(1)
54(3) | (2) | 54(2)
54(5) | (2) | 54(2)
55(3) | (2) | 55(2)
55(5) | (2) | 55(2)
57 | 7(2) | 7(2)
57 | 14(3) | 14(3)
57 | 23(3) | 23(3)
57 | 34(3) | 34(3)
58(3) | (2) | 58(2)
58(4) | (3) | 58(3)
59(5) | (2) | 59(2)
59(5) | (3) | 59(3)
59(5) | (4) | 59(4)
60(1)(c) | (5) | 60(5)
60(2) | (1) | 60(1)
60(3) | 18 | 18
60(4) | (1) | 60(1)
60(4) | (2) | 60(2)
60(6) | (5) | 60(5)
60(7) | (1) | 60(1)
60(7) | (2) | 60(2)
60(7) | (1) | 60(1)
60(7)(c) | (8) | 60(8)
60(7)(f) | (9) | 60(9)
60(8) | (7)(c) | 60(7)(c)
60(9) | (7)(f) | 60(7)(f)
60(10)(d) | 46 | 46
60(10)(g) | 25(5) | 25(5)
61(d) | 46 | 46
62(2) | (1) | 62(1)
63(2) | 39(3)(b) | 39(3)(b)
64(1) | 20(2) | 20(2)
64(1) | (3) | 20(3)
64(1) | 40(2) | 40(2)
64(1) | (3) | 40(3)
64(2) | 20(2) | 20(2)
64(2) | (3) | 20(3)
64(2) | 40(2) | 40(2)
64(2) | (3) | 40(3)
64(2) | (1) | 64(1)
65(2) | (1) | 65(1)
66(1) | the Schedule | Sch
66(2) | (1) | 66(1)
66(3) | (1) | 66(1)
66(4) | (3)(b) | 66(3)(b)
66(5) | (3)(b) | 66(3)(b)
67(1) | (4) | 67(4)
67(2) | (1) | 67(1)
67(2)(e) | 17(3) | 17(3)
67(2)(h) | 2 | Part4Div2
67(2)(h) | 4 | Part4
67(2)(i) | 2 | Part4Div2
67(2)(i) | 4 | Part4
67(4)(a) | 45 | 45
67(4)(b) | 68 | 68
67(4)(c) | 71 | 71
68(a) | 2 | 2
68(b) | 25(3)(b)(ii) | 25(3)(b)(ii)
68(b) | 27(3)(e)(ii) | 27(3)(e)(ii)
68(b) | 39(3)(a) | 39(3)(a)
68(c) | 4 | Part4
68(d) | 25(7) | 25(7)
68(e) | 25(3)(b)(iii) | 25(3)(b)(iii)
68(f) | 25(3)(c)(ii) | 25(3)(c)(ii)
69(2) | (1) | 69(1)
69(4) | (1) | 69(1)
69(4) | (1) | 69(1)
69(4) | (5) | 69(5)
69(4) | (6) | 69(6)
69(5) | (1) | 69(1)
69(6) | (1) | 69(1)
71(1) | 3 | Part3
71(1)(c) | 3 | Part3
71(1)(d) | (c) | 71(1)(c)
71(2) | 4 | Part4
71(2)(a) | 4 | Part4
71(2)(b) | (a) | 71(2)(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Info-Communications Media Development Authority Act 2016. -/
noncomputable def toInfoCommunicationsMediaDevelopmentAuthorityAct : Tree Ref := refs% "
2 | 3 | 3
4(2) | 38(1)(d) | 38(1)(d)"

theorem toInfoCommunicationsMediaDevelopmentAuthorityAct_checked : Checked provisions InfoCommunicationsMediaDevelopmentAuthorityAct.provisions toInfoCommunicationsMediaDevelopmentAuthorityAct .nil :=
  checked InfoCommunicationsMediaDevelopmentAuthorityAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
2(d) | 2 | 2
2(c) | 2 | 2
30(1)(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Carbon Pricing Act 2018. -/
noncomputable def toCarbonPricingAct : Tree Ref := refs% "
2(d) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
2(c) | 2 | Sch2:Part2
2(c) | Second | Sch2"

theorem toCarbonPricingAct_checked : Checked provisions CarbonPricingAct.provisions toCarbonPricingAct .nil :=
  checked CarbonPricingAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
30(1)(b) | 4(1) | 4(1)
30(1)(d) | 4(1) | 4(1)
30(1)(d) | 4(1) | 4(1)
31(1)(c) | 7(9) | 7(9)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Cybersecurity Act 2018. -/
noncomputable def toCybersecurityAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
16(10) | 35A(1) | 35A(1)
70(a) | 2(1) | 2(1)
70(b) | 2(1) | 2(1)
70(c) | 2(1) | 2(1)
70(d) | 18G(1)(b)(i) | 18G(1)(b)(i)
70(e) | Third | Sch3"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCybersecurityActMissing : Tree Ref := refs% "
16(10) | 35A(1) | 35A(1) | added later
70(d) | 18G(1)(b)(i) | 18G(1)(b)(i) | text being amended
70(e) | Third | Sch3 | text being amended"

theorem toCybersecurityAct_checked : Checked provisions CybersecurityAct.provisions toCybersecurityAct toCybersecurityActMissing :=
  checked CybersecurityAct.sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
2(c) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Economic Development Board Act 1961. -/
noncomputable def toEconomicDevelopmentBoardAct : Tree Ref := refs% "
2(c) | 3 | 3"

theorem toEconomicDevelopmentBoardAct_checked : Checked provisions EconomicDevelopmentBoardAct.provisions toEconomicDevelopmentBoardAct .nil :=
  checked EconomicDevelopmentBoardAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(c) | 2 | 2"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To National Research Fund Act 2006. -/
noncomputable def toNationalResearchFundAct : Tree Ref := refs% "
3(5)(c) | 3(1) | 3(1)"

theorem toNationalResearchFundAct_checked : Checked provisions NationalResearchFundAct.provisions toNationalResearchFundAct .nil :=
  checked NationalResearchFundAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
18(2)(a) | 39(1)(a) | 39(1)(a)
18(2)(a) | (b) | 39(1)(b)
18(2)(a) | (2)(a) | 39(2)(a)
18(2)(a) | (b) | 39(2)(b)
18(2)(a) | 40(2)(a) | 40(2)(a)
18(2)(a) | (b) | 40(2)(b)
18(2)(a) | (c) | 40(2)(c)
48(8) | 370 | 370
48(8) | 371 | 371
48(8) | 372 | 372
50(12) | 370 | 370
50(12) | 371 | 371
50(12) | 372 | 372"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Energy Market Authority of Singapore Act 2001. -/
noncomputable def toEnergyMarketAuthorityOfSingaporeAct : Tree Ref := refs% "
25(7) | 19A(6) | 19A(6)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toEnergyMarketAuthorityOfSingaporeActMissing : Tree Ref := refs% "
25(7) | 19A(6) | 19A(6) | added later"

theorem toEnergyMarketAuthorityOfSingaporeAct_checked : Checked provisions EnergyMarketAuthorityOfSingaporeAct.provisions toEnergyMarketAuthorityOfSingaporeAct toEnergyMarketAuthorityOfSingaporeActMissing :=
  checked EnergyMarketAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
30(1)(d) | 7 | Part7
30(1)(d) | 2(1) | 2(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
32(9) | 81SF | 81SF"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
54(4)(a) | 5 | Chap5
54(4)(a) | 5A | Chap5A
55(4)(a) | 5 | Chap5
55(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
54(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
60(10)(g) | 2 | 2"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
70(d) | 17 | amendingAct
70(e) | 30 | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
70(c) | Third | quotedText
70(e) | 2 | quotedText
70(e) | (b) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1112, 507, 4, 2, 3⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfoCommunicationsMediaDevelopmentAuthorityAct.size + toBusinessTrustsAct.size + toCarbonPricingAct.size + toCompaniesAct.size + toCybersecurityAct.size + toBroadcastingAct.size + toEconomicDevelopmentBoardAct.size + toImmigrationAct.size + toNationalResearchFundAct.size + toCriminalProcedureCode.size + toEnergyMarketAuthorityOfSingaporeAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toSecuritiesAndFuturesAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toPublicSectorGovernanceAct.size, toCybersecurityActMissing.size + toEnergyMarketAuthorityOfSingaporeActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfoCommunicationsMediaDevelopmentAuthorityAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCarbonPricingAct_checked
#print axioms toCompaniesAct_checked
#print axioms toCybersecurityAct_checked
#print axioms toBroadcastingAct_checked
#print axioms toEconomicDevelopmentBoardAct_checked
#print axioms toImmigrationAct_checked
#print axioms toNationalResearchFundAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toEnergyMarketAuthorityOfSingaporeAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toPublicSectorGovernanceAct_checked

end Law.DigitalInfrastructureAct2026
