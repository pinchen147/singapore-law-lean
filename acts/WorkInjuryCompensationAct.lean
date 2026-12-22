import Law
import Tables.WorkInjuryCompensationAct
import Tables.EmploymentAct
import Tables.PenalCode
import Tables.MedicinesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.PublicSectorGovernanceAct
import Tables.CriminalProcedureCode
import Tables.MerchantShippingAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InterpretationAct
/-! Work Injury Compensation Act 2019. 2020 Revised Edition. 543 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WorkInjuryCompensationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 14 | 14
Sch1 | 16(1) | 16(1)
Sch1 | 17(1) | 17(1)
Sch1 | 44(3) | 44(3)
Sch1 | 48(1) | 48(1)
Sch1 | 81 | 81
Sch1:2(a) | (b) | Sch1:2(b)
Sch1:2(a) | (c) | Sch1:2(c)
Sch1:2(b) | (a) | Sch1:2(a)
Sch1:2(c) | (a) | Sch1:2(a)
Sch1:3(1)(a) | Fourth | Sch4
Sch1:3(1)(a) | 2 | Sch1:2
Sch1:3(1)(b) | Fourth | Sch4
Sch1:3(1)(b) | 2 | Sch1:2
Sch1:4(1) | (2) | Sch1:4(2)
Sch1:4(2) | (1) | Sch1:4(1)
Sch1:4(2) | 2 | Sch1:2
Sch1:4(2) | 3 | Sch1:3
Sch1:4(3) | (1) | Sch1:4(1)
Sch1:4(5)(b) | (1) | Sch1:4(1)
Sch1:4(5)(c) | (1) | Sch1:4(1)
Sch1:6(1)(c) | (b) | Sch1:6(1)(b)
Sch1:6(4) | (2)(c)(ii) | Sch1:6(2)(c)(ii)
Sch1:6(4) | (iii) | Sch1:6(2)(c)(iii)
Sch2 | 2 | 2
Sch2 | 10(1) | 10(1)
Sch2 | (2) | 10(2)
Sch2 | (3) | 10(3)
Sch2 | (5) | 10(5)
Sch2 | 81 | 81
Sch3 | 3(1) | 3(1)
Sch3 | 81 | 81
Sch4 | 4(2) | 4(2)
Sch4 | 81 | 81
Sch4 | 3(1) | Sch1:3(1)
Sch4 | First | Sch1
2(a) | (b) | 2(b)
2(b) | 26(1) | 26(1)
2(b) | 6(1)(a) | 6(1)(a)
2(b) | 6 | Sch1:6
2(b) | First | Sch1
2(b) | 35 | 35
2(b) | 31(1) | 31(1)
2(b) | 16(1)(b) | 16(1)(b)
2(b) | 10(1)(c) | 10(1)(c)
2(b) | 6(1)(a) | 6(1)(a)
2(b) | 57(1) | 57(1)
2(b) | Second | Sch2
2(a) | 44(5) | 44(5)
2(b) | 48(3) | 48(3)
2(c) | 51(2)(a) | 51(2)(a)
2(d) | 52(d) | 52(d)
2(e) | 54(1)(c) | 54(1)(c)
3(1)(b) | Third | Sch3
3(1)(a) | (a) | 3(1)(a)
4(2)(b) | Fourth | Sch4
4(4) | (3) | 4(3)
4(4) | 10(1) | 10(1)
4(5)(a) | (ii) | 4(5)(a)(ii)
6(3) | (1)(b) | 6(1)(b)
8(1)(b) | (a) | 8(1)(a)
8(3)(c) | (a) | 8(3)(a)
8(3)(c) | (b) | 8(3)(b)
10(1) | (2) | 10(2)
10(1) | (3) | 10(3)
10(1) | (4) | 10(4)
10(1) | (5) | 10(5)
10(1) | 11 | 11
10(1) | (a) | 10(1)(a)
10(1) | (b) | 10(1)(b)
10(1) | (c) | 10(1)(c)
10(1)(a) | Second | Sch2
10(1)(b) | Second | Sch2
10(1)(c)(i) | Second | Sch2
10(2)(a) | Second | Sch2
10(3)(a) | Second | Sch2
10(3)(b) | (1)(c) | 10(1)(c)
10(3)(b) | (1)(c) | 10(1)(c)
10(4) | (3) | 10(3)
10(4) | (1) | 10(1)
10(5) | Second | Sch2
11(1) | 10(1)(a) | 10(1)(a)
11(1) | (b) | 10(1)(b)
11(1) | (c) | 10(1)(c)
11(1)(a) | 10(1)(a) | 10(1)(a)
11(1)(a) | (b) | 10(1)(b)
11(1)(a) | (c) | 10(1)(c)
11(2) | 10(1)(a) | 10(1)(a)
11(2) | (b) | 10(1)(b)
11(2) | (c) | 10(1)(c)
11(2)(a)(ii) | 10(1) | 10(1)
11(3) | 10(1) | 10(1)
12 | 7 | 7
12 | 8 | 8
12 | 9 | 9
12 | 10 | 10
12 | 11 | 11
13(2) | (1) | 13(1)
14 | First | Sch1
15(2) | (1)(b) | 15(1)(b)
15(2) | 10(1) | 10(1)
16(1) | 5 | Sch1:5
16(1) | First | Sch1
16(1)(b) | 9 | 9
16(2) | (1)(a) | 16(1)(a)
16(3) | (2) | 16(2)
16(4) | (1) | 16(1)
16(5) | 70 | 70
16(5)(a) | 41 | 41
16(6) | (5) | 16(5)
16(7) | (5) | 16(5)
16(8) | (5) | 16(5)
17(1)(a) | First | Sch1
17(3) | (2) | 17(2)
17(5) | 70 | 70
17(5)(a) | 41 | 41
17(6) | (5) | 17(5)
17(7) | (5) | 17(5)
18(1) | 16 | 16
18(1) | 17 | 17
18(2) | (3) | 18(3)
18(2) | (1) | 18(1)
18(2) | 28 | 28
18(2) | 47 | 47
18(2)(a) | (b) | 18(2)(b)
18(2)(a) | (c) | 18(2)(c)
18(2)(a) | (d) | 18(2)(d)
18(2)(a) | (e) | 18(2)(e)
18(2)(b) | (c) | 18(2)(c)
18(2)(b) | (d) | 18(2)(d)
18(2)(b) | (e) | 18(2)(e)
18(2)(e) | 20 | 20
18(3) | (2) | 18(2)
18(3) | 21 | 21
19(1) | 16 | 16
19(1) | 17 | 17
19(1) | 18 | 18
19(1) | (2) | 19(2)
19(1)(b) | 20 | 20
19(2) | 20 | 20
19(2)(c) | 21 | 21
20(1) | 18(2)(a) | 18(2)(a)
20(1) | (b) | 18(2)(b)
20(1) | (c) | 18(2)(c)
20(1) | (d) | 18(2)(d)
20(1) | 19(1)(a) | 19(1)(a)
21(2)(b)(i) | 82 | 82
21(2)(d)(i) | 18(2)(a) | 18(2)(a)
21(2)(d)(i) | (b) | 18(2)(b)
21(2)(d)(i) | (c) | 18(2)(c)
21(2)(d)(i) | (d) | 18(2)(d)
21(2)(d)(i) | 19(1)(a) | 19(1)(a)
21(2)(e)(i) | 70 | 70
21(2)(e)(ii) | (a) | 21(2)(a)
21(2)(e)(ii) | (b) | 21(2)(b)
21(2)(e)(ii) | (c) | 21(2)(c)
21(2)(e)(ii) | (d) | 21(2)(d)
21(3) | (2)(d) | 21(2)(d)
21(3) | 20 | 20
21(4) | 69 | 69
22(1) | 18(2) | 18(2)
22(1) | 19(1) | 19(1)
22(1) | 21(2)(a) | 21(2)(a)
22(1) | (b) | 21(2)(b)
22(1) | (c) | 21(2)(c)
22(1) | (d) | 21(2)(d)
22(2) | 18(3) | 18(3)
22(2) | 19(2) | 19(2)
22(2) | 59 | 59
22(3) | 18(2) | 18(2)
22(3) | 19(1) | 19(1)
22(3) | 21(2)(a) | 21(2)(a)
22(3) | (b) | 21(2)(b)
22(3) | (c) | 21(2)(c)
22(3) | (d) | 21(2)(d)
22(4) | 18(2) | 18(2)
22(4) | 19(1) | 19(1)
22(4) | 21(2) | 21(2)
23(1) | 51 | 51
23(1) | 52(c) | 52(c)
24(2) | (1) | 24(1)
25(1) | 24(1) | 24(1)
25(2) | (1) | 25(1)
25(2)(a) | (1) | 25(1)
25(3) | (1) | 25(1)
25(4) | 24 | 24
25(5) | (4) | 25(4)
25(5)(a) | (4) | 25(4)
26(4) | (3) | 26(3)
26(4) | 24(2)(b) | 24(2)(b)
26(5) | (3) | 26(3)
26(5) | 3(3) | 3(3)
26(5) | 16 | 16
26(5) | 17 | 17
26(5) | 18 | 18
26(5) | 19 | 19
26(5) | 21 | 21
26(5) | 27 | 27
26(5) | 35 | 35
26(5) | 40 | 40
26(5) | 43 | 43
26(5) | 48 | 48
26(5) | 49 | 49
26(5) | 50(1)(b) | 50(1)(b)
26(5) | 51 | 51
26(5) | 52 | 52
26(5) | 54 | 54
26(5) | 58 | 58
26(5) | 63 | 63
26(5) | 82 | 82
27(1) | 4 | Part4
27(2) | (1) | 27(1)
28(2) | (1) | 28(1)
28(3) | (2)(b) | 28(2)(b)
28(4)(a) | 17(4) | 17(4)
28(5) | 29 | 29
29(1) | (2) | 29(2)
29(1) | (3) | 29(3)
29(1) | (4) | 29(4)
29(1) | (5) | 29(5)
29(1) | 28(1) | 28(1)
29(2) | 28(1) | 28(1)
29(2) | (a) | 29(2)(a)
29(2)(c) | 28(1)(a) | 28(1)(a)
29(2)(c) | (b) | 28(1)(b)
29(3) | 28(1) | 28(1)
29(4) | (3) | 29(3)
29(5) | (3) | 29(3)
29(5) | (a) | 29(5)(a)
29(5) | (b) | 29(5)(b)
29(5) | (c) | 29(5)(c)
30(1) | (2) | 30(2)
30(2) | (1) | 30(1)
30(2)(a) | 31(8)(b) | 31(8)(b)
30(2)(a) | 34(1)(a) | 34(1)(a)
30(2)(b) | (a) | 30(2)(a)
30(4) | (1) | 30(1)
30(4) | (3) | 30(3)
31(5) | (4)(b) | 31(4)(b)
31(6) | (8)(a) | 31(8)(a)
31(6) | 34 | 34
31(8) | (7) | 31(7)
31(9) | (8) | 31(8)
31(9) | 32(1) | 32(1)
31(10)(c) | (8) | 31(8)
31(11) | (5) | 31(5)
31(11) | (8) | 31(8)
32(1)(a) | 31 | 31
32(2) | (1) | 32(1)
32(3) | (2)(a) | 32(2)(a)
33(1)(a) | 4 | Part4
33(1)(a)(iii) | (i) | 33(1)(a)(i)
33(1)(a)(iii) | (ii) | 33(1)(a)(ii)
33(1)(a)(iii)(B) | 26(3) | 26(3)
33(1)(c)(i) | (a) | 33(1)(a)
33(2) | (1)(c)(ii) | 33(1)(c)(ii)
33(3) | 6(1) | 6(1)
33(3) | (1)(c) | 33(1)(c)
34(1) | 32(1) | 32(1)
34(2) | (1) | 34(1)
34(3) | (2)(b) | 34(2)(b)
34(4) | (1)(b) | 34(1)(b)
34(5) | (4) | 34(4)
34(9) | (a) | 34(9)(a)
34(9) | (b) | 34(9)(b)
34(10) | (1) | 34(1)
35(4) | (2)(a) | 35(2)(a)
35(5) | (a) | 35(5)(a)
35(5) | (b) | 35(5)(b)
35(5) | (c) | 35(5)(c)
35(5)(b) | (a) | 35(5)(a)
35(5)(c) | (6) | 35(6)
35(6) | (7) | 35(7)
35(6) | (5)(c) | 35(5)(c)
35(7) | (5)(c) | 35(5)(c)
35(8) | (3)(a) | 35(3)(a)
35(9) | (8) | 35(8)
35(9)(a) | (8) | 35(8)
36(1) | 2 | Part4Div2
36(2) | 3 | Part4Div3
36(2)(b) | 45(b) | 45(b)
36(2)(b) | 50(2)(b) | 50(2)(b)
37(3) | (1) | 37(1)
37(3) | (2) | 37(2)
37(3)(b) | 82 | 82
37(4)(a) | (2) | 37(2)
37(5) | (4) | 37(4)
37(6) | (4) | 37(4)
37(7) | (2) | 37(2)
38(a) | 17 | 17
39(1) | 35 | 35
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(4) | (2) | 39(2)
39(4) | (1) | 39(1)
39(4) | (3) | 39(3)
40(2) | (1) | 40(1)
40(2) | 18 | 18
41(2) | (1) | 41(1)
41(2) | 35(5) | 35(5)
41(3) | (4) | 41(4)
41(3) | (2)(b) | 41(2)(b)
41(4) | (2)(b) | 41(2)(b)
42(a) | 35(5) | 35(5)
42(b) | 41(1) | 41(1)
43(3) | (1) | 43(1)
43(3) | (2) | 43(2)
44(1)(a) | 35(3)(b) | 35(3)(b)
44(1)(b) | 41(2)(a) | 41(2)(a)
44(3) | (2) | 44(2)
44(3)(a) | First | Sch1
44(4) | 82 | 82
44(4) | (3) | 44(3)
44(5) | 46(5) | 46(5)
44(5) | (3) | 44(3)
44(5)(a) | 46 | 46
44(6) | (5) | 44(5)
44(6) | 46(2) | 46(2)
45 | 44(2) | 44(2)
45(b) | 3 | Part4Div3
45(c) | 44(3) | 44(3)
46(1) | 44(3) | 44(3)
46(2) | (1) | 46(1)
46(2)(a)(ii) | (i) | 46(2)(a)(i)
46(3) | (2)(a)(ii) | 46(2)(a)(ii)
46(5) | (2)(a)(ii) | 46(2)(a)(ii)
46(5) | 44(5) | 44(5)
46(5)(a) | 60 | 60
46(5)(b) | (a) | 46(5)(a)
46(5)(b) | 44(5) | 44(5)
47 | 44(5) | 44(5)
47 | 18 | 18
48(1)(a) | First | Sch1
48(2) | 82 | 82
48(2) | (1) | 48(1)
48(3) | 49(5) | 49(5)
48(3) | (1) | 48(1)
48(3)(a) | 49 | 49
48(4) | 10 | 10
48(5) | (4) | 48(4)
48(5) | (1) | 48(1)
48(6) | 49 | 49
48(6) | (5) | 48(5)
48(6) | (1) | 48(1)
49(1) | 48(1) | 48(1)
49(1) | 48(5) | 48(5)
49(2) | (1) | 49(1)
49(2)(a)(ii) | (i) | 49(2)(a)(i)
49(3) | (2)(a)(ii) | 49(2)(a)(ii)
49(5) | (2)(a)(ii) | 49(2)(a)(ii)
49(5) | 48(3) | 48(3)
49(5)(a) | 60 | 60
49(5)(b) | (a) | 49(5)(a)
49(5)(b) | 48(3) | 48(3)
50(1)(a) | 52 | 52
50(1)(a) | 55 | 55
50(2) | (1) | 50(1)
50(2) | 52(a) | 52(a)
50(2) | (b) | 52(b)
50(2)(b) | 36(2)(b) | 36(2)(b)
50(3) | (1) | 50(1)
50(3) | 52(a) | 52(a)
50(3) | (b) | 52(b)
50(4) | (1)(b) | 50(1)(b)
50(4) | 52(a) | 52(a)
51(1)(b) | (2)(a) | 51(2)(a)
51(2)(b) | 50(1) | 50(1)
51(3) | (2)(a) | 51(2)(a)
51(3)(a)(ii) | 58 | 58
51(3)(b) | 50(1) | 50(1)
52(c) | 51(2)(a) | 51(2)(a)
53(1) | 50(1)(a) | 50(1)(a)
53(1) | 54 | 54
53(2) | 58 | 58
53(3) | (1) | 53(1)
54(1)(b) | 46 | 46
54(1)(b) | 49 | 49
54(2) | (1)(b) | 54(1)(b)
54(2) | 46(2) | 46(2)
54(2) | 49(2) | 49(2)
54(3) | (1)(c) | 54(1)(c)
54(3) | 82 | 82
54(4) | (1)(c) | 54(1)(c)
54(4)(b) | 70 | 70
57(2) | 54(1)(a) | 54(1)(a)
57(2) | (3) | 57(3)
57(3) | (2) | 57(2)
57(4) | 82 | 82
57(5) | 54(1)(c) | 54(1)(c)
57(5) | (2) | 57(2)
57(5) | (2)(b) | 57(2)(b)
58(1) | (5) | 58(5)
58(2) | (1) | 58(1)
58(3) | (1) | 58(1)
58(4) | (1) | 58(1)
58(4)(a) | 21(1) | 21(1)
58(5)(a) | 44(5) | 44(5)
58(5)(b) | 48(3) | 48(3)
58(5)(c) | 51(2)(a) | 51(2)(a)
58(5)(c) | 51(3) | 51(3)
59(1) | 18 | 18
59(1) | 19 | 19
59(1) | 58(4)(a) | 58(4)(a)
59(2) | (1) | 59(1)
61(1) | 18(2) | 18(2)
61(1) | 19(1) | 19(1)
61(2) | (1) | 61(1)
61(2)(a) | (1) | 61(1)
61(3) | 59 | 59
61(4) | (3) | 61(3)
61(4)(a) | (3) | 61(3)
61(5) | 21 | 21
61(6) | (1) | 61(1)
61(6) | (3) | 61(3)
61(6) | (5) | 61(5)
61(7) | (6) | 61(6)
62(2) | (1)(a) | 62(1)(a)
62(2) | (b) | 62(1)(b)
62(2) | (1)(a) | 62(1)(a)
62(2) | (b) | 62(1)(b)
62(2)(a) | (1)(a) | 62(1)(a)
62(2)(a) | (b) | 62(1)(b)
62(4) | (3)(a) | 62(3)(a)
62(4) | (b) | 62(3)(b)
62(4)(a) | (3)(a) | 62(3)(a)
62(4)(a)(i) | (3)(a) | 62(3)(a)
62(4)(a)(i) | (b) | 62(3)(b)
62(4)(b) | (3)(b) | 62(3)(b)
62(4)(b) | (3)(a) | 62(3)(a)
62(4)(b) | (b) | 62(3)(b)
63(2) | (3) | 63(3)
63(2) | (5) | 63(5)
63(2)(b) | 51(2)(a) | 51(2)(a)
63(2)(c) | 44(5) | 44(5)
63(2)(c) | 48(3) | 48(3)
63(2)(e) | 54(1)(c) | 54(1)(c)
63(3)(b) | 54(1)(c) | 54(1)(c)
63(3)(c) | (b) | 63(3)(b)
63(3)(d) | 58 | 58
63(3)(d) | (b) | 63(3)(b)
63(4) | (3)(b) | 63(3)(b)
63(4) | (3) | 63(3)
63(5)(b) | 58 | 58
63(6)(d) | (1) | 63(1)
63(7) | (6)(d) | 63(6)(d)
63(8) | (7) | 63(7)
64(1)(b)(ii) | 13(3) | 13(3)
64(2) | (3) | 64(3)
64(3) | (1)(b) | 64(1)(b)
66(2) | (1) | 66(1)
67(2) | 16(1) | 16(1)
67(3) | 17(1) | 17(1)
67(4) | 24 | 24
68(1)(c) | (a) | 68(1)(a)
68(1)(c) | (b) | 68(1)(b)
68(3) | (2)(a) | 68(2)(a)
68(4) | (2)(a) | 68(2)(a)
68(5) | (2)(b) | 68(2)(b)
68(6)(b) | (2)(c) | 68(2)(c)
68(6)(c) | (2)(a) | 68(2)(a)
68(7) | (6) | 68(6)
68(7) | (6)(a) | 68(6)(a)
68(7) | (b) | 68(6)(b)
68(7) | (c) | 68(6)(c)
68(7) | (d) | 68(6)(d)
68(7)(a) | (6)(a) | 68(6)(a)
68(7)(a) | (b) | 68(6)(b)
68(7)(a) | (c) | 68(6)(c)
68(7)(a) | (d) | 68(6)(d)
69(1) | (a) | 69(1)(a)
69(1) | (b) | 69(1)(b)
69(2) | (1) | 69(1)
70 | 21 | 21
71(e) | 57 | 57
72(3) | (2) | 72(2)
72(5) | (2) | 72(2)
73(3) | (2) | 73(2)
73(5) | (2) | 73(2)
79(3) | (2) | 79(2)
80(2) | (1) | 80(1)
80(3) | (2) | 80(2)
81(2) | (1) | 81(1)
82(2) | (1) | 82(1)
82(2)(i) | 16 | 16
82(2)(l) | 13(1) | 13(1)
83(2)(a) | (c)(ii) | 83(2)(c)(ii)
83(2)(a) | 3 | Part3
83(2)(c)(i) | 36(2) | 36(2)
83(2)(c)(ii) | 3(3) | 3(3)
83(2)(c)(ii) | 16 | 16
83(2)(c)(ii) | 17 | 17
83(2)(c)(ii) | 18 | 18
83(2)(c)(ii) | 19 | 19
83(2)(c)(ii) | 21 | 21
83(2)(c)(ii) | 27 | 27
83(2)(c)(ii) | 35 | 35
83(2)(c)(ii) | 40 | 40
83(2)(c)(ii) | 43 | 43
83(2)(c)(ii) | 48 | 48
83(2)(c)(ii) | 49 | 49
83(2)(c)(ii) | 50(1)(b) | 50(1)(b)
83(2)(c)(ii) | 51 | 51
83(2)(c)(ii) | 52 | 52
83(2)(c)(ii) | 54 | 54
83(2)(c)(ii) | 58 | 58
83(2)(c)(ii) | 63 | 63
83(2)(c)(ii) | 82 | 82"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
Sch1:6(6)(b) | 2(1) | 2(1)
2(b) | 3 | 3"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
7(2)(c)(i) | 97 | 97
7(2)(c)(i) | 106A | 106A
72(4)(a) | 5 | Chap5
72(4)(a) | 5A | Chap5A
73(4)(a) | 5 | Chap5
73(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Medicines Act 1975. -/
noncomputable def toMedicinesAct : Tree Ref := refs% "
7(3)(b)(i) | 29 | 29"

theorem toMedicinesAct_checked : Checked provisions MedicinesAct.provisions toMedicinesAct .nil :=
  checked MedicinesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
29(5)(a) | 352 | 352
29(5)(b) | 203 | 203
29(5)(c) | 86 | 86"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
33(2) | 2(3) | 2(3)"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
61(7) | 360 | 360
61(7) | 359 | 359
74 | 151 | 151
74 | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
66(2) | 184 | 184
66(2) | 186 | 186"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
72(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
83(4) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
25(2)(b) | 35(1)(b) | earlierLaw
25(5)(b) | 35(1)(a) | earlierLaw
33(1)(a)(iii)(A) | 23 | earlierLaw
35(9)(b) | regulation 3(5) | subsidiary
61(2)(b) | 35(2)(a) | earlierLaw
61(4)(b) | 35(2)(b) | earlierLaw
62(2)(b) | 35(2)(c) | earlierLaw
62(4)(a)(ii) | 35(2)(f) | earlierLaw
67(2) | 35 | treaty
67(3) | 36 | treaty
67(4) | 34 | treaty
68(7)(b) | 35(2)(e) | earlierLaw
83(2) | 23 | earlierLaw
83(2)(b) | 23 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1008, 529, 0, 14, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentAct.size + toPenalCode.size + toMedicinesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toPublicSectorGovernanceAct.size + toCriminalProcedureCode.size + toMerchantShippingAct.size + toLimitedLiabilityPartnershipsAct.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentAct_checked
#print axioms toPenalCode_checked
#print axioms toMedicinesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMerchantShippingAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInterpretationAct_checked

end Law.WorkInjuryCompensationAct
