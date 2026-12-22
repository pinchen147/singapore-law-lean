import Law
import Tables.PoliceForceAct
import Tables.CompaniesAct
import Tables.CoronersAct
import Tables.CriminalProcedureCode
import Tables.RegistrationOfCriminalsAct
import Tables.GovernmentProceedingsAct
import Tables.EnvironmentalPublicHealthAct
import Tables.MiscellaneousOffencesPublicOrderAndNuisanceAct
import Tables.EnlistmentAct
import Tables.StateCourtsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Police Force Act 2004. 2020 Revised Edition. 489 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PoliceForceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 40(1) | 40(1)
Sch:1 | 36 | 36
2(1) | 9 | Part9
2(1) | 104 | 104
2(1) | 9 | Part9
2(1) | 65C | 65C
2(1) | 6(1) | 6(1)
2(1) | 4 | Part4
2(1) | the Schedule | Sch
2(1)(a) | 3 | Part3
2(1)(b) | 81(1) | 81(1)
2(1)(b) | 82(1) | 82(1)
2(1)(b) | 65A | 65A
2(1)(c) | 117 | 117
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (c) | 2(1)(c)
2(1)(a) | 3 | Part3
2(1)(b) | 8 | Part8
2(1)(b) | 85 | 85
2(1)(b) | 8 | Part8
2(1)(b) | 108(2) | 108(2)
2(1)(c) | 68 | 68
6(1) | (2) | 6(2)
9(3) | (2) | 9(2)
9(4) | (1) | 9(1)
9(4) | (2) | 9(2)
11(1) | 10 | 10
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(5) | (4) | 16(4)
16(6) | (4) | 16(4)
17(1) | 18 | 18
17(1) | 110A | 110A
17(2) | 18 | 18
18(2) | (1) | 18(1)
18(3) | 17(1) | 17(1)
20 | 5 | Part5
25(4) | 65B | 65B
26(2) | (1) | 26(1)
26(3)(a) | (1) | 26(1)
26(3)(b) | (a) | 26(3)(a)
26A(1) | 26B | 26B
26A(1) | 26C | 26C
26A(1) | 26D | 26D
26A(2) | 26B | 26B
26A(2) | 26C | 26C
26A(2) | 26D | 26D
26A(2)(a)(ii) | 65B | 65B
26B(1)(a) | 26A(1) | 26A(1)
26B(1)(b) | 26A(1) | 26A(1)
26B(2) | (1) | 26B(1)
26B(5) | (4) | 26B(4)
26C(1)(a) | 26A(1) | 26A(1)
26C(1)(b) | 26A(1) | 26A(1)
26C(1)(c) | 26A(1) | 26A(1)
26C(2) | (1) | 26C(1)
26C(5) | (4) | 26C(4)
26D(2) | (1) | 26D(1)
26D(3) | (2)(a) | 26D(2)(a)
26D(5) | (2)(b) | 26D(2)(b)
26D(6) | (2)(a) | 26D(2)(a)
26D(6) | (b) | 26D(2)(b)
26D(7)(a) | (2) | 26D(2)
26D(8) | (7) | 26D(7)
26D(8)(d) | (2)(b) | 26D(2)(b)
27(2) | (1) | 27(1)
29(2) | (1) | 29(1)
29(5) | (1) | 29(1)
29(6) | (4)(b) | 29(4)(b)
29(7) | 42 | 42
30(1)(b) | 29 | 29
30(2) | (1) | 30(1)
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
32(1) | 31 | 31
32(2) | (1) | 32(1)
32(2)(c) | 40(2) | 40(2)
32(2)(c) | (3) | 40(3)
32(2)(c) | (4) | 40(4)
32(2)(c) | (5) | 40(5)
32(3) | (1) | 32(1)
33(2) | (3) | 33(3)
33(2)(b) | (1) | 33(1)
34(3) | (1) | 34(1)
36(4) | (1) | 36(1)
40(1) | the Schedule | Sch
40(2) | (3) | 40(3)
40(2) | (4) | 40(4)
40(2) | (5) | 40(5)
40(3) | (3A) | 40(3A)
40(3)(a) | (2)(b) | 40(2)(b)
40(3)(a) | (h) | 40(2)(h)
40(3A) | (3)(b) | 40(3)(b)
40(3A)(b) | (2)(b) | 40(2)(b)
40(3A)(b) | (h) | 40(2)(h)
40(4) | (2) | 40(2)
40(4) | (3)(a) | 40(3)(a)
40(4) | (3A)(b) | 40(3A)(b)
40(5) | (2) | 40(2)
40(5) | (3)(a) | 40(3)(a)
40(5) | (3A)(b) | 40(3A)(b)
40(6) | (2) | 40(2)
40(6) | (3)(a) | 40(3)(a)
40(6) | (3A)(b) | 40(3A)(b)
40(6) | (4) | 40(4)
40(6) | (5) | 40(5)
40(7) | (6) | 40(6)
40(7) | (2) | 40(2)
40(7) | (3)(a) | 40(3)(a)
40(7) | (3A)(b) | 40(3A)(b)
40(7) | (4) | 40(4)
40(7) | (5) | 40(5)
40(8) | (6) | 40(6)
40(9) | (2) | 40(2)
40(10) | (5)(b) | 40(5)(b)
40(10)(c) | 10 | Part10
40A(1) | 40(6) | 40(6)
40A(2) | 40(6) | 40(6)
40A(3) | 40(6) | 40(6)
40A(3)(b) | (2) | 40A(2)
40A(4) | 40(6) | 40(6)
40A(4) | (3) | 40A(3)
40A(5) | 40(6) | 40(6)
41(1) | 40 | 40
41(2) | (1) | 41(1)
42(2) | (1) | 42(1)
44(1) | 8 | Part8
44(1) | 9 | Part9
44(3) | (1) | 44(1)
47(3) | (1) | 47(1)
47(3) | (2) | 47(2)
48(2) | (1) | 48(1)
53(2) | (1) | 53(1)
56(1) | (3) | 56(3)
56(1) | (7) | 56(7)
56(2) | (1) | 56(1)
56(3) | (1) | 56(1)
56(4) | (1) | 56(1)
56(5) | (4) | 56(4)
56(5) | (3) | 56(3)
56(6) | (1) | 56(1)
56(6) | (4) | 56(4)
57 | 59 | 59
57(a) | 56 | 56
57(c) | 56(1)(c) | 56(1)(c)
58(1) | 59 | 59
58(1)(a) | 56 | 56
58(1)(c) | 56(1)(c) | 56(1)(c)
58(2)(a) | 56 | 56
58(2)(c) | 56(1)(c) | 56(1)(c)
59(2) | (1) | 59(1)
59(3) | (2) | 59(2)
59(4)(a) | 3 | Part3
59(4)(a) | 8 | Part8
60(1) | 61(1) | 61(1)
60(3) | (2) | 60(2)
62(2) | (1) | 62(1)
62(3) | (1) | 62(1)
63(2) | (1) | 63(1)
64(3) | (2) | 64(2)
64(3)(b) | 25 | 25
64(5) | 25 | 25
65(1)(b) | 25 | 25
65(2) | 25 | 25
65(3) | 25 | 25
65A(4) | (3) | 65A(3)
65A(7) | (1)(b) | 65A(1)(b)
65A(8) | 16(1) | 16(1)
65A(8) | 16(2) | 16(2)
65B(1)(a) | (3) | 65B(3)
65B(2) | (1) | 65B(1)
65B(3) | (1) | 65B(1)
65B(3)(b)(vi) | (v) | 65B(3)(b)(v)
65B(4) | (1) | 65B(1)
65B(4)(a) | (3) | 65B(3)
65B(4)(b) | (3) | 65B(3)
65B(4)(c) | (3) | 65B(3)
65B(4)(d) | (3) | 65B(3)
65B(4)(e) | (3) | 65B(3)
65B(4)(f) | (3) | 65B(3)
65B(5) | (1) | 65B(1)
65B(5) | (3) | 65B(3)
65B(6) | 25 | 25
65B(6)(b) | (1) | 65B(1)
65B(6)(b) | (5) | 65B(5)
65B(7) | 25 | 25
65B(8)(a) | (3) | 65B(3)
65B(9) | (3) | 65B(3)
65B(9) | (1) | 65B(1)
65B(9) | (5) | 65B(5)
65B(10)(e) | (d) | 65B(10)(d)
65C(4) | (3) | 65C(3)
65C(7) | (1) | 65C(1)
65D(1) | (3) | 65D(3)
65D(3)(c)(i) | (a) | 65D(3)(a)
65D(3)(c)(ii) | (a) | 65D(3)(a)
65D(3)(c)(iii) | (2)(b) | 65D(2)(b)
65D(3)(d) | (c) | 65D(3)(c)
65D(4) | (1) | 65D(1)
65D(4)(a) | (3) | 65D(3)
65D(4)(b) | (3) | 65D(3)
65D(4)(c) | (3) | 65D(3)
65D(4)(d) | (3) | 65D(3)
65D(5) | (1) | 65D(1)
65D(5) | (3) | 65D(3)
65D(6) | (5) | 65D(5)
65D(6)(a) | (1) | 65D(1)
65D(9) | 65C | 65C
66(2)(c) | 68 | 68
67(1) | (2) | 67(2)
67(1)(c) | 25 | 25
67(2) | (1) | 67(1)
67(2)(c) | 68 | 68
67(3) | (1) | 67(1)
67(3) | (2) | 67(2)
67(3) | 73 | 73
68(1) | (2) | 68(2)
68(2) | (1) | 68(1)
68(3) | (2) | 68(2)
69(3) | (1) | 69(1)
69(3) | (2) | 69(2)
70(1) | 68 | 68
70(2) | (1) | 70(1)
72(2) | 66(2)(a) | 66(2)(a)
72(2) | (b) | 66(2)(b)
72(3) | 73 | 73
72(3A) | 68(1) | 68(1)
74(2) | (1) | 74(1)
75(1) | 66(2)(a) | 66(2)(a)
75(1) | (b) | 66(2)(b)
75(2) | 66(2)(a) | 66(2)(a)
75(2) | (b) | 66(2)(b)
75(4) | (1) | 75(1)
76(1) | 66(2)(a) | 66(2)(a)
76(1) | (b) | 66(2)(b)
76(3) | (1) | 76(1)
77(1) | 81 | 81
77(1) | 82 | 82
77(2) | (1) | 77(1)
78(3) | (1) | 78(1)
78(3) | (2) | 78(2)
79(2) | (1) | 79(1)
79(3) | (1) | 79(1)
81(3) | (5) | 81(5)
81(3) | (6) | 81(6)
81(4) | (5) | 81(5)
81(4) | (6) | 81(6)
81(6) | (3) | 81(3)
81(6) | (4) | 81(4)
81(7) | (3) | 81(3)
81(7) | (4) | 81(4)
81(7) | (6) | 81(6)
81(8) | (7) | 81(7)
81(9) | (7) | 81(7)
81(9) | 10 | Part10
81(10) | (6) | 81(6)
81(11) | (10) | 81(10)
81(12) | (3) | 81(3)
81(12) | (4) | 81(4)
81(12) | (6) | 81(6)
81(12) | (7) | 81(7)
81(12) | (10) | 81(10)
81(13) | (12) | 81(12)
81(13) | (3) | 81(3)
81(13) | (4) | 81(4)
81(13) | (6) | 81(6)
81(13) | (7) | 81(7)
81(14) | (12) | 81(12)
81(15) | (14) | 81(14)
82(3) | (5) | 82(5)
82(3) | (6) | 82(6)
82(4) | (5) | 82(5)
82(4) | (6) | 82(6)
82(6) | (3) | 82(3)
82(6) | (4) | 82(4)
82(7) | (3) | 82(3)
82(7) | (4) | 82(4)
82(7) | (6) | 82(6)
82(8) | (7) | 82(7)
82(9) | (7) | 82(7)
82(9) | 10 | Part10
82(10) | (6) | 82(6)
82(11) | (10) | 82(10)
82(12) | (3) | 82(3)
82(12) | (4) | 82(4)
82(12) | (6) | 82(6)
82(12) | (7) | 82(7)
82(12) | (10) | 82(10)
82(13) | (12) | 82(12)
82(13) | (3) | 82(3)
82(13) | (4) | 82(4)
82(13) | (6) | 82(6)
82(13) | (7) | 82(7)
82(13) | (10) | 82(10)
82(14) | (12) | 82(12)
82(15) | (14) | 82(14)
82(16) | (3)(a) | 82(3)(a)
83 | 72(2) | 72(2)
84(1) | 115 | 115
84(1) | 72(2) | 72(2)
84(2) | (1) | 84(1)
84(3) | (1) | 84(1)
84(3) | (2) | 84(2)
85(2) | (1) | 85(1)
86(2) | (1) | 86(1)
86(3) | (2) | 86(2)
86(3)(a) | (1) | 86(1)
86(4) | (2) | 86(2)
86(5) | (4) | 86(4)
86(6) | (5) | 86(5)
86(6)(b) | (7) | 86(7)
86(7) | (2) | 86(2)
86(7) | (4) | 86(4)
86(8) | (7) | 86(7)
87(2) | (1) | 87(1)
87(6) | (3) | 87(3)
87(6) | (5) | 87(5)
88(2) | (4) | 88(4)
88(2)(b) | (1)(b) | 88(1)(b)
88(3) | (1) | 88(1)
88(3) | (2) | 88(2)
88(5) | (4) | 88(4)
88(6) | (1) | 88(1)
88(6) | (2) | 88(2)
88(6)(a) | (1)(a) | 88(1)(a)
88(6)(a) | (2)(a) | 88(2)(a)
88(6)(b) | (1)(b) | 88(1)(b)
88(6)(b) | (2)(b) | 88(2)(b)
88(9) | (1) | 88(1)
88(9) | (2) | 88(2)
88(10) | (1) | 88(1)
88(10) | (2) | 88(2)
88(10)(a) | (1) | 88(1)
88(10)(a) | (2) | 88(2)
88(10)(b) | (1) | 88(1)
88(11) | (10) | 88(10)
88(11) | (1) | 88(1)
88(11) | (2) | 88(2)
90(1) | 89(1) | 89(1)
90(1) | (3) | 89(3)
90(2)(b) | 89(1) | 89(1)
90(2)(c) | 89(3) | 89(3)
90(2)(d) | 86(2) | 86(2)
90(2)(d) | (4) | 86(4)
90(3) | 89(5) | 89(5)
90(3)(a) | (2) | 90(2)
90(3)(a) | 89(1) | 89(1)
90(3)(a) | 89(3) | 89(3)
90(3)(a) | 86(2) | 86(2)
90(3)(a) | (4) | 86(4)
90(3)(d)(i) | 89(1) | 89(1)
90(3)(d)(i) | 89(3) | 89(3)
90(3)(d)(i) | 86(2) | 86(2)
90(3)(d)(i) | (4) | 86(4)
90(3)(d)(v)(A) | 86(1) | 86(1)
90(3)(d)(v)(B) | 86(2) | 86(2)
90(3)(d)(vi)(A) | 86(1) | 86(1)
90(3)(d)(vi)(B) | 86(2) | 86(2)
90(3)(d)(vii)(A) | 89(1) | 89(1)
90(3)(d)(vii)(B) | 89(3) | 89(3)
90(3)(d)(vii)(B) | 86(2) | 86(2)
90(3)(d)(vii)(B) | (4) | 86(4)
90(4) | (3) | 90(3)
90(5) | (3) | 90(3)
90(7) | (3) | 90(3)
90(7) | (6) | 90(6)
90(8) | (7) | 90(7)
90(10) | (7) | 90(7)
90(11) | (3)(vii) | 90(3)(vii)
90(11) | 86 | 86
91(1)(a) | 89(1) | 89(1)
91(2) | (1)(a) | 91(1)(a)
91(3) | (1)(a) | 91(1)(a)
91(5) | 89(1) | 89(1)
91(7) | (1) | 91(1)
91(8) | (7) | 91(7)
91(9) | (7) | 91(7)
91(9) | (10) | 91(10)
91(10)(a) | (7) | 91(7)
92(3) | (2) | 92(2)
92(4) | (1) | 92(1)
92(4) | (2) | 92(2)
92(7) | 89(3) | 89(3)
93(3) | 16 | 16
93(3) | 16(4) | 16(4)
94(2) | (1) | 94(1)
94(3) | (1) | 94(1)
94(3) | (2) | 94(2)
95(1) | (2) | 95(2)
95(4) | (2) | 95(2)
95(6) | (5) | 95(5)
95(7) | (5) | 95(5)
97(7) | (6) | 97(6)
97(7)(a) | (6)(a) | 97(6)(a)
97(7)(b) | (6)(b) | 97(6)(b)
98(1) | 97 | 97
98(2) | (1) | 98(1)
98(3)(b) | (5) | 98(5)
98(4)(c) | (6) | 98(6)
98(5) | (3) | 98(3)
98(5) | (4) | 98(4)
98(6) | (4) | 98(4)
98(7) | (5) | 98(5)
98(7) | (6) | 98(6)
99(1) | 98 | 98
99(2) | (1) | 99(1)
100(2)(b) | (b) | 100(2)(b)
102(2) | (1) | 102(1)
103(4) | 1 | Part9Div1
103(5) | (4) | 103(4)
103(5)(b) | 88 | 88
104(2) | (1) | 104(1)
106(4) | (2)(i) | 106(2)(i)
108(2) | (1) | 108(1)
108(5) | (1) | 108(1)
108(5) | (1) | 108(1)
108(6) | (1) | 108(1)
109(2) | (1) | 109(1)
109(5) | (4) | 109(4)
110(1) | 108 | 108
110(1) | 109 | 109
110(1)(d) | 108 | 108
110(1)(d) | 109 | 109
110(2) | (3) | 110(3)
110(2) | 108 | 108
110(2) | 109 | 109
110(3) | 108 | 108
110(3) | 109 | 109
110(3)(a) | (2)(a) | 110(2)(a)
110(3)(b) | (2)(b) | 110(2)(b)
110(3)(b) | 108 | 108
110(3)(b) | 109 | 109
110A | 108 | 108
110A | 109 | 109
110A | 110 | 110
112(2) | (1) | 112(1)
113(3) | (2) | 113(2)
113(3) | (5) | 113(5)
113(3) | 115 | 115
115(1) | (2) | 115(2)
115(3) | (1) | 115(1)
117(2)(k) | 8 | Part8
117(2)(k) | 9 | Part9
118(2) | (1) | 118(1)
120A(1)(d)(i) | (4)(a) | 120A(4)(a)
120A(3) | (1)(a) | 120A(1)(a)
120A(3) | (2) | 120A(2)
120A(4)(b) | (2) | 120A(2)
120A(4)(c) | (3) | 120A(3)
120A(5) | (4) | 120A(4)
120A(5)(a)(ii) | (3) | 120A(3)
120A(5)(b)(i) | (2) | 120A(2)
120A(6) | (1) | 120A(1)
120A(6) | (2) | 120A(2)
120A(6) | (4) | 120A(4)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
90(11) | (3)(vii) | 90(3)(vii) | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(1)(c) | 4(1) | 4(1)
87(8) | 4(1) | 4(1)
88(12)(a) | 7 | 7
88(12)(b) | 7 | 7"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Coroners Act 2010. -/
noncomputable def toCoronersAct : Tree Ref := refs% "
26A(1)(b) | 2 | 2"

theorem toCoronersAct_checked : Checked provisions CoronersAct.provisions toCoronersAct .nil :=
  checked CoronersAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
26A(2)(b) | 2(1) | 2(1)
26D(9) | 19 | Part19
65B(3)(b)(vii) | 34 | 34
65B(3)(b)(vii) | 35 | 35
65B(3)(b)(vii) | 39 | 39
65B(3)(b)(vii) | 40 | 40"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
65B(3)(e) | 3 | Part3
65B(3)(e) | 4 | Part4"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
65B(8)(b) | 14 | 14
65D(7)(b) | 14 | 14"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
65D(9) | 5 | Part5"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Miscellaneous Offences (Public Order and Nuisance) Act 1906. -/
noncomputable def toMiscellaneousOffencesPublicOrderAndNuisanceAct : Tree Ref := refs% "
65D(9) | 15 | 15"

theorem toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked : Checked provisions MiscellaneousOffencesPublicOrderAndNuisanceAct.provisions toMiscellaneousOffencesPublicOrderAndNuisanceAct .nil :=
  checked MiscellaneousOffencesPublicOrderAndNuisanceAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
67(2)(b) | 14 | 14
67(2)(b) | 16 | 16
67(2)(b) | 17 | 17
68A(1) | 14 | 14
68A(1) | 15 | 15
68A(1) | 21 | 21
68A(1) | 22 | 22
68A(1) | 30 | 30"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
101(2) | 9(3) | 9(3)
101(2) | 9(1) | 9(1)"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
112(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨1330, 489, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toCoronersAct.size + toCriminalProcedureCode.size + toRegistrationOfCriminalsAct.size + toGovernmentProceedingsAct.size + toEnvironmentalPublicHealthAct.size + toMiscellaneousOffencesPublicOrderAndNuisanceAct.size + toEnlistmentAct.size + toStateCourtsAct.size + toLimitedLiabilityPartnershipsAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toCoronersAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toMiscellaneousOffencesPublicOrderAndNuisanceAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PoliceForceAct
