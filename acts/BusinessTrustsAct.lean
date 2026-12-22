import Law
import Tables.BusinessTrustsAct
import Tables.SecuritiesAndFuturesAct
import Tables.LegalProfessionAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.MultiLevelMarketingAndPyramidSellingProhibitionAct
/-! Business Trusts Act 2004. 2020 Revised Edition. 527 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BusinessTrustsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 113 | 113
2 | 15 | 15
2(b) | the Schedule | Sch
2(b) | 48(1) | 48(1)
2(b) | 4(1) | 4(1)
2(b) | 21 | 21
2(f) | (a) | 2(a)
2(f) | (b) | 2(b)
2(f) | (c) | 2(c)
2(f) | (d) | 2(d)
2(f) | (e) | 2(e)
2(g) | (a) | 2(a)
2(g) | (b) | 2(b)
2(g) | (c) | 2(c)
2(g) | (d) | 2(d)
2(g) | (e) | 2(e)
3(2) | (1) | 3(1)
4(1) | 3 | 3
4(2)(a) | 3 | 3
4(2)(d)(i) | 14(1) | 14(1)
4(2)(d)(i) | 15(1) | 15(1)
4(2)(d)(i) | 28(1) | 28(1)
4(2)(d)(i) | 30(1) | 30(1)
4(2)(d)(i) | (6) | 4(6)
4(2)(d)(i) | (7) | 4(7)
4(3) | (4) | 4(4)
4(3) | (1) | 4(1)
4(5) | (2) | 4(2)
4(6) | (2) | 4(2)
4(6)(a) | 1 | Part3Div1
4(6)(a) | 3 | Part3
4(6)(a) | 4 | Part4
4(6)(a) | (1) | 4(1)
4(6)(b) | 1 | Part3Div1
4(6)(b) | 3 | Part3
4(6)(b) | 4 | Part4
4(7) | 1 | Part3Div1
4(7) | 3 | Part3
4(7) | 4 | Part4
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(4) | (3) | 5(3)
6(4) | (1) | 6(1)
6(4) | (2) | 6(2)
6(4) | (3) | 6(3)
7(2) | (1) | 7(1)
8(3) | (2) | 8(2)
8(4) | (2) | 8(2)
8(5) | (1) | 8(1)
9(1) | (2) | 9(2)
9(2) | (1) | 9(1)
10(5) | (1) | 10(1)
10(5) | (2) | 10(2)
10(5) | (3) | 10(3)
11(1)(a) | 10(1) | 10(1)
11(1)(a) | (2) | 10(2)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
11(5) | (1) | 11(1)
11(6) | (1) | 11(1)
11(6) | (2) | 11(2)
11(6) | 41 | 41
11(6) | 42 | 42
12(1) | (2) | 12(2)
12(1) | (3) | 12(3)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(6) | (5) | 12(5)
12(9) | (3) | 12(3)
12(10) | (1) | 12(1)
12(10) | (5) | 12(5)
13(2) | (8) | 13(8)
13(2) | (1) | 13(1)
13(2)(c) | (a) | 13(2)(a)
13(2)(c) | (b) | 13(2)(b)
13(7) | (1) | 13(1)
13(7) | (2) | 13(2)
13(7) | (8) | 13(8)
13(8) | (9) | 13(9)
13(8)(b) | (a) | 13(8)(a)
13(8)(b) | (1) | 13(1)
13(8)(b) | (2) | 13(2)
13(9) | (8) | 13(8)
13(9)(a) | (a) | 13(8)(a)
13(9)(b) | (b) | 13(8)(b)
13(10) | (8) | 13(8)
13(11) | (8)(a) | 13(8)(a)
13(11) | (b) | 13(8)(b)
13(11) | (9) | 13(9)
13(12) | (11) | 13(11)
13(13) | (8) | 13(8)
13(16) | (8) | 13(8)
13(16) | (13) | 13(13)
13(17) | (1) | 13(1)
13(17) | (2) | 13(2)
13(17) | (3) | 13(3)
13(17) | (4) | 13(4)
13(17) | (5) | 13(5)
13(17) | (6) | 13(6)
13(17) | (10) | 13(10)
13(18) | (8) | 13(8)
13(18) | (15) | 13(15)
15(3) | (2) | 15(2)
15(4) | (1) | 15(1)
15(5)(a) | (2) | 15(2)
15(5)(b) | (2) | 15(2)
16(2) | (1) | 16(1)
18(1) | 5 | 5
18(1)(b) | 21(1) | 21(1)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
21(3) | 6 | 6
21(3) | 14 | 14
21(3) | 15 | 15
21(4) | (1) | 21(1)
21(6) | (5) | 21(5)
22(2) | (1) | 22(1)
24(2) | (1) | 24(1)
25(1)(b) | 18 | 18
25(2) | (1) | 25(1)
25(2) | 24(2) | 24(2)
26(2) | (1) | 26(1)
27(2)(a) | (1) | 27(1)
28(1)(f) | 7 | Part7
28(1)(f) | 7 | Part7
28(6) | (1) | 28(1)
29(1) | (2) | 29(2)
29(1) | 28 | 28
29(2) | (1) | 29(1)
29(2)(b)(i) | 1 | Part9Div1
29(2)(b)(i) | 9 | Part9
30(4) | (1) | 30(1)
30(5) | (3) | 30(3)
31(2) | (1) | 31(1)
31(2) | 28(1) | 28(1)
31(3) | (4) | 31(4)
31(3) | (1)(a) | 31(1)(a)
31(3) | (1)(a) | 31(1)(a)
31(4) | (3) | 31(3)
31(5) | 63 | 63
31(6) | (1)(b) | 31(1)(b)
31(7)(a) | (1) | 31(1)
31(7)(b) | (3) | 31(3)
31(7)(b)(ii) | (4)(b) | 31(4)(b)
31(11) | (1) | 31(1)
31(12) | (5) | 31(5)
31(12) | (6) | 31(6)
31(13) | (7) | 31(7)
31(13) | (8) | 31(8)
31(13) | (9) | 31(9)
31(13) | (10) | 31(10)
32(2) | (1) | 32(1)
33(2) | (1) | 33(1)
33(2)(a)(i) | (1) | 33(1)
33(2)(c) | (a) | 33(2)(a)
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
33(4) | (1) | 33(1)
36(1) | 1 | Part9Div1
36(1) | 9 | Part9
36(3)(b) | 53 | 53
36(5) | 65 | 65
36(9) | (7) | 36(7)
40(2) | (1) | 40(1)
40A(2) | (1) | 40A(1)
40A(2) | (3) | 40A(3)
40A(5) | (4)(b) | 40A(4)(b)
40A(6) | (1) | 40A(1)
40A(6)(b) | (3) | 40A(3)
40A(9) | 49 | 49
40A(10) | (1) | 40A(1)
40A(10) | (4) | 40A(4)
40A(12) | (1) | 40A(1)
40A(13)(b) | (a) | 40A(13)(a)
41(2) | (1) | 41(1)
41(5) | (4) | 41(4)
42(1) | (2) | 42(2)
42(2) | (1) | 42(1)
42(2)(a) | (1) | 42(1)
42(3) | (2)(a) | 42(2)(a)
42(5) | (1) | 42(1)
42(6) | 43 | 43
43(1) | 42 | 42
43(2) | 42 | 42
43(3) | 42 | 42
44(1) | (2) | 44(2)
44(2) | 47 | 47
45(1) | 1 | Part9Div1
45(1) | 9 | Part9
45(2) | (1) | 45(1)
46(1)(d) | (2)(b) | 46(2)(b)
46(2) | (1) | 46(1)
46(3)(c) | 103 | 103
46(4) | (2) | 46(2)
46(5) | (4) | 46(4)
47(1) | 48(1) | 48(1)
47(1) | 48(2) | 48(2)
47(1)(a)(ii) | 1 | Part9Div1
47(1)(a)(ii) | 9 | Part9
47(2)(a) | (1)(a) | 47(1)(a)
47(2)(a) | (b) | 47(1)(b)
47(2)(b) | (1)(a) | 47(1)(a)
47(2)(b) | (b) | 47(1)(b)
47(3) | (1) | 47(1)
47(4) | (1) | 47(1)
47(5) | (2) | 47(2)
47(5) | (3) | 47(3)
48(1) | (2) | 48(2)
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
48(4) | (2) | 48(2)
48(6) | (5) | 48(5)
49(7) | (6) | 49(6)
50(2) | (1) | 50(1)
50(4) | (2) | 50(2)
50(4) | (3) | 50(3)
50(5) | (4) | 50(4)
50(6) | (3) | 50(3)
50(7) | (6) | 50(6)
50(9) | (2) | 50(2)
50(9) | (3) | 50(3)
51(2) | (1) | 51(1)
52(2) | (1) | 52(1)
52(3) | (2) | 52(2)
52(3) | 48(5) | 48(5)
53(2) | (1) | 53(1)
54(5) | (4) | 54(4)
55(3) | (2) | 55(2)
55(5) | (2) | 55(2)
55(5) | (4) | 55(4)
56(2) | (1) | 56(1)
57(1) | 58 | 58
58 | 59 | 59
60(2) | (1) | 60(1)
60(5) | (4) | 60(4)
60(7) | (3) | 60(3)
62(1) | (2) | 62(2)
62(2) | (1) | 62(1)
62(3) | (1)(b) | 62(1)(b)
62(4) | (3) | 62(3)
62(6) | (5) | 62(5)
62(9) | (1) | 62(1)
62(9) | (3) | 62(3)
62(9) | (4) | 62(4)
63(2) | (1) | 63(1)
63(2) | (1) | 63(1)
64(1) | (2) | 64(2)
64(2) | (1) | 64(1)
65(3) | (1) | 65(1)
65(3) | (2) | 65(2)
67(2) | (1) | 67(1)
67(4) | (1) | 67(1)
68(1)(a) | 67(1) | 67(1)
68(2) | 67(1) | 67(1)
68(3) | (1) | 68(1)
68(3) | (2) | 68(2)
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
70(1) | 69 | 69
70(3) | (1) | 70(1)
70(3) | (2) | 70(2)
71 | 70(1)(b) | 70(1)(b)
71 | 70(1) | 70(1)
71 | (2) | 70(2)
71 | 109 | 109
71 | 102 | 102
72(1)(a) | 69(1) | 69(1)
72(2) | (1) | 72(1)
72(2)(a) | 69(1) | 69(1)
73(1) | 69(1) | 69(1)
73(2) | 69(1) | 69(1)
73(3) | 69(1) | 69(1)
73(4) | 69(1) | 69(1)
73(4) | (1) | 73(1)
73(4) | (2) | 73(2)
73(4) | (3) | 73(3)
74(2) | (1) | 74(1)
75(2) | (1) | 75(1)
75(4) | (1) | 75(1)
75(7) | (1) | 75(1)
75(7) | (2) | 75(2)
75(7) | (3) | 75(3)
75(7) | (4) | 75(4)
75(7) | (5) | 75(5)
76(2) | (1) | 76(1)
76(3) | (1)(a) | 76(1)(a)
76(3) | (b) | 76(1)(b)
76(4) | (1) | 76(1)
76(4) | (1)(a) | 76(1)(a)
76(4) | (b) | 76(1)(b)
76(5) | (1) | 76(1)
76(5)(b) | (1) | 76(1)
76(6) | (1) | 76(1)
76(6) | (5) | 76(5)
76(6)(b) | (a) | 76(6)(a)
76(7)(a) | (9) | 76(9)
76(7)(b) | 84 | 84
76(8)(a) | (9) | 76(9)
76(8)(b) | 84(2) | 84(2)
76(9) | (7) | 76(7)
76(9) | (8) | 76(8)
76(9) | (1) | 76(1)
76(9) | (5) | 76(5)
76(10) | (5) | 76(5)
76(10)(a) | (11) | 76(11)
76(10)(a) | (12) | 76(12)
76(10)(a) | (15) | 76(15)
76(10)(a) | (17) | 76(17)
76(11) | (10) | 76(10)
76(12) | (10) | 76(10)
76(13) | (12) | 76(12)
76(13) | (10) | 76(10)
76(14) | 78 | 78
76(14) | 108 | 108
76(15) | (10) | 76(10)
76(16) | (15) | 76(15)
76(17) | (10) | 76(10)
76(19) | (1) | 76(1)
76(19) | (2) | 76(2)
76(19) | (5) | 76(5)
76(19) | (6) | 76(6)
76(19) | (7) | 76(7)
76(19) | (8) | 76(8)
76(19) | (10) | 76(10)
76(19) | (18) | 76(18)
77(1) | 76(11) | 76(11)
77(2) | 76(11) | 76(11)
77(3) | (1) | 77(1)
77(4) | (1) | 77(1)
78(3) | (1) | 78(1)
78(3) | (2) | 78(2)
79(1) | 78 | 78
79(1) | (4) | 79(4)
79(1) | (5) | 79(5)
79(1) | 78(1) | 78(1)
79(2) | (1) | 79(1)
79(2) | 78(2) | 78(2)
79(4) | 78(1) | 78(1)
79(5) | (1) | 79(1)
79(6) | (1) | 79(1)
79(6)(b) | (8) | 79(8)
79(7) | (8) | 79(8)
79(8) | 78(1) | 78(1)
80(2) | 76 | 76
81(2) | (1) | 81(1)
81(3) | (1) | 81(1)
81(5) | (1)(b) | 81(1)(b)
81(5) | (c) | 81(1)(c)
81(5) | (d) | 81(1)(d)
81(6) | (5) | 81(5)
81(7)(b) | (1)(b) | 81(1)(b)
81(7)(b) | (c) | 81(1)(c)
81(7)(b) | (d) | 81(1)(d)
81(8) | (7) | 81(7)
81(13) | (12) | 81(12)
82(1) | 4 | 4
82(3) | (7) | 82(7)
82(3) | (8) | 82(8)
82(6) | (5)(b) | 82(5)(b)
82(7) | (4) | 82(4)
82(8) | (4) | 82(4)
82(8) | (7) | 82(7)
82(9) | (7) | 82(7)
82(9) | (8) | 82(8)
82(11) | (7)(b) | 82(7)(b)
82(14)(b) | (a) | 82(14)(a)
82(15) | (1) | 82(1)
82(15) | (5) | 82(5)
82(15) | (6) | 82(6)
82(15) | (8) | 82(8)
82(15) | (11) | 82(11)
82(15) | (12) | 82(12)
82(15) | (13) | 82(13)
83(2) | (1) | 83(1)
83(3) | (1) | 83(1)
83(3) | (2) | 83(2)
84(2) | (1) | 84(1)
84(2) | 78(1) | 78(1)
84(3)(a)(i) | 76 | 76
84(3)(d) | (a) | 84(3)(a)
84(3)(d) | (b) | 84(3)(b)
84(4)(b) | 75 | 75
84(9) | (8) | 84(8)
84(10) | (9) | 84(9)
84(11) | (9) | 84(9)
86(1) | (4) | 86(4)
86(1) | (5) | 86(5)
86(1)(a) | (2) | 86(2)
86(1)(a) | (3) | 86(3)
86(1)(b) | (a) | 86(1)(a)
86(1)(b) | 76(1) | 76(1)
86(2) | (4) | 86(4)
86(3) | (5) | 86(5)
86(4) | (2) | 86(2)
86(4)(a) | (2) | 86(2)
86(4)(b) | (2) | 86(2)
86(4)(b) | (2) | 86(2)
86(4)(b) | 76(1) | 76(1)
86(4)(b) | 76(1) | 76(1)
86(5) | (3) | 86(3)
86(5) | (3) | 86(3)
86(5) | (3) | 86(3)
86(5) | 76(1) | 76(1)
86(5) | 76(1) | 76(1)
86(6) | (1) | 86(1)
86(6) | (2) | 86(2)
86(6) | (3) | 86(3)
86(6) | (4) | 86(4)
86(6) | (5) | 86(5)
86(7) | (2) | 86(2)
86(8) | (3) | 86(3)
86(10)(b) | (a) | 86(10)(a)
87(1) | 76(1) | 76(1)
87(2) | (1) | 87(1)
88(3) | (2) | 88(2)
88(4) | (3) | 88(3)
89(1) | 88 | 88
89(4) | (3) | 89(3)
89(5) | (4) | 89(4)
91(2) | (1) | 91(1)
92(3) | (2) | 92(2)
92(3) | (2)(d) | 92(2)(d)
92(4) | (2)(d) | 92(2)(d)
92(5) | (2) | 92(2)
92(5)(a) | (e) | 92(2)(e)
92(6) | (1) | 92(1)
92(6) | (2) | 92(2)
92(6) | (3) | 92(3)
92(6) | (4) | 92(4)
92(6) | (5) | 92(5)
92(7) | 93 | 93
93(3) | (2) | 93(2)
93(3)(b) | (2)(d) | 93(2)(d)
93(4) | (3) | 93(3)
93(4)(a) | (a) | 93(3)(a)
93(5) | (1) | 93(1)
93(5) | (2) | 93(2)
93(5) | (3) | 93(3)
93(5) | (4) | 93(4)
97(2) | (1) | 97(1)
98(4) | (3) | 98(3)
99(4) | (1) | 99(1)
99(4) | (2) | 99(2)
99(4) | (3) | 99(3)
99(5) | (1) | 99(1)
99(5) | (2) | 99(2)
99(5) | (3) | 99(3)
99(6) | (5) | 99(5)
99(7) | (1) | 99(1)
99(7) | (2) | 99(2)
99(7) | (3) | 99(3)
101(2) | (1) | 101(1)
101(3) | (1) | 101(1)
101(4) | (3) | 101(3)
103(2) | (1) | 103(1)
103(3) | (1) | 103(1)
104(3) | (1) | 104(1)
104(3) | (2) | 104(2)
104(3) | (1) | 104(1)
104(5) | (1) | 104(1)
104(5) | (2) | 104(2)
104(8) | (1) | 104(1)
104(9) | (2) | 104(2)
104(10) | (1) | 104(1)
104(10) | (2) | 104(2)
104(11) | (7) | 104(7)
105(2) | (1) | 105(1)
107(2) | (1) | 107(1)
107(4) | (1) | 107(1)
107(4) | (3) | 107(3)
109(1) | 1 | Part10Div1
109(1) | 10 | Part10
109(2) | (1) | 109(1)
111(3) | (1) | 111(1)
111(3) | (2) | 111(2)
111(5) | (1) | 111(1)
111(5) | (2) | 111(2)
112(3) | (2) | 112(2)
112(4) | (1) | 112(1)
112(4) | (3)(a) | 112(3)(a)
113(1) | the Schedule | Sch
113(2) | (1) | 113(1)
114(2) | (1) | 114(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
Sch:6 | 2(1) | 2(1)
2 | 2(1) | 2(1)
2 | 2(1) | 2(1)
2(a)(v)(B) | 284 | 284
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
13(2) | 137N(1) | 137N(1)
13(7) | 137N(1) | 137N(1)
13(14) | 4 | 4
13(18)(b) | (2) | Part7Div2Sub2
13(18)(b) | 2 | Part7Div2
13(18)(b) | 7 | Part7
40A(14) | 2(1) | 2(1)
51(2)(a)(i) | 274 | 274
51(2)(a)(ii) | 275(1A) | 275(1A)
51(2)(a)(iii) | 275(2) | 275(2)
69(4) | (1) | Part7Div2Sub1
69(4) | 2 | Part7Div2
69(4) | 7 | Part7
86(9) | 4 | 4"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 81 | 81
11(3) | 157 | 157
11(4) | 157 | 157
78(1)(b) | 201 | 201
103(2) | 9 | Part9"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Multi-Level Marketing and Pyramid Selling (Prohibition) Act 1973. -/
noncomputable def toMultiLevelMarketingAndPyramidSellingProhibitionAct : Tree Ref := refs% "
46(3)(a) | 2(1) | 2(1)"

theorem toMultiLevelMarketingAndPyramidSellingProhibitionAct_checked : Checked provisions MultiLevelMarketingAndPyramidSellingProhibitionAct.provisions toMultiLevelMarketingAndPyramidSellingProhibitionAct .nil :=
  checked MultiLevelMarketingAndPyramidSellingProhibitionAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
44(3)(c) | 1 | severalDivisions"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1115, 526, 0, 0, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSecuritiesAndFuturesAct.size + toLegalProfessionAct.size + toMonetaryAuthorityOfSingaporeAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toMultiLevelMarketingAndPyramidSellingProhibitionAct.size, 0, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toMultiLevelMarketingAndPyramidSellingProhibitionAct_checked

end Law.BusinessTrustsAct
