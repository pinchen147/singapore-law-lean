import Law
import Tables.ChildrenAndYoungPersonsAct
import Tables.ProbationOfOffendersAct
import Tables.PenalCode
import Tables.PreventionOfHumanTraffickingAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.EmploymentAct
import Tables.CriminalProcedureCode
import Tables.FamilyJusticeAct
/-! Children and Young Persons Act 1993. 2020 Revised Edition. 497 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ChildrenAndYoungPersonsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3(4) | 3(4)
2(1)(b) | 54 | 54
2(1)(c) | 56(2) | 56(2)
2(1)(c) | 57 | 57
2(1)(c) | 56 | 56
2(1)(d) | 59 | 59
2(1)(b) | 6 | 6
2(1)(b) | 6 | Part6
2(1)(b) | 63 | 63
2(1)(b) | 63 | 63
2(1)(b) | 81(1) | 81(1)
2(1)(b) | 6 | Part6
2(1)(b) | 31 | 31
2(1)(b) | 10 | 10
2(1)(b) | 11 | 11
2(1)(b) | 54 | 54
2(1)(b) | 3(3) | 3(3)
2(1)(a) | 2 | Part2
2(1)(c) | 79(1) | 79(1)
2(1)(c) | 68 | 68
2(1)(c) | 15 | 15
2(1)(a) | 35 | 35
2(1)(a) | 36(1) | 36(1)
2(1)(a) | 37 | 37
2(1)(a) | 38 | 38
2(1)(a) | 39 | 39
2(1)(a) | 41 | 41
2(1)(a) | 42 | 42
2(1)(a) | 43 | 43
2(1)(a) | 44 | 44
2(1)(a) | 45 | 45
2(1)(a) | 46 | 46
2(1)(a) | 47 | 47
2(1)(a) | 49 | 49
2(1)(a) | 50 | 50
2(1)(a) | 60(1) | 60(1)
2(1)(a) | 79 | 79
2(1)(a) | 80 | 80
2(1)(a) | 81 | 81
2(2)(b) | (a) | 2(2)(a)
3(5) | (3) | 3(3)
5(2) | (1)(g) | 5(1)(g)
6(2) | (1) | 6(1)
6(2)(b) | (a) | 6(2)(a)
6(4) | (3)(c) | 6(3)(c)
6(6) | (7) | 6(7)
6(7) | (6) | 6(6)
6(8) | (7) | 6(7)
6(8)(a) | (6) | 6(6)
6(8)(b) | (6) | 6(6)
8(4) | (2)(b)(i) | 8(2)(b)(i)
8(4) | (3)(b)(i) | 8(3)(b)(i)
8(5) | (2)(b)(ii) | 8(2)(b)(ii)
8(5) | (3)(b)(ii) | 8(3)(b)(ii)
8(5) | (2)(a) | 8(2)(a)
8(5) | (3)(a) | 8(3)(a)
8(6) | (2) | 8(2)
8(6) | (3) | 8(3)
8(7) | (6) | 8(6)
8(8) | (6) | 8(6)
8(8) | (9) | 8(9)
8(9) | (8) | 8(8)
8(9) | (8) | 8(8)
8(10) | (1) | 8(1)
8(11) | (2) | 8(2)
8(11) | (3) | 8(3)
8(12) | (10) | 8(10)
8(12) | (11) | 8(11)
8(12) | (1)(a) | 8(1)(a)
8(12) | (b) | 8(1)(b)
8(12) | (2) | 8(2)
8(12) | (3) | 8(3)
8(12)(a) | (1)(a) | 8(1)(a)
8(12)(a) | (b) | 8(1)(b)
8(12)(a) | (2) | 8(2)
8(12)(a) | (3) | 8(3)
9(1) | (2) | 9(2)
9(1)(c) | 54(1) | 54(1)
9(1)(c) | 56(2) | 56(2)
9(1)(c) | 57 | 57
9(1)(c) | 56 | 56
9(1)(c) | 59(4) | 59(4)
9(1)(d) | 54(1) | 54(1)
9(1)(d) | 56(2) | 56(2)
9(1)(d) | 57 | 57
9(1)(d) | 56 | 56
9(1)(d) | 59(4) | 59(4)
9(2)(a) | (1)(a) | 9(1)(a)
9(2)(a) | (b) | 9(1)(b)
9(2)(a) | (c) | 9(1)(c)
9(2)(a) | (d) | 9(1)(d)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
9(5)(b) | (2) | 9(2)
9(6) | 26(b) | 26(b)
9(7)(a) | (1)(a) | 9(1)(a)
9(7)(a) | (b) | 9(1)(b)
9(7)(a) | (c) | 9(1)(c)
9(7)(a) | (d) | 9(1)(d)
9(7)(b)(ii) | 54(1)(b) | 54(1)(b)
9(7)(b)(ii) | 55 | 55
9(7)(b)(iii) | 56(2) | 56(2)
9(7)(b)(iii) | 58 | 58
9(7)(b)(iv) | 57 | 57
9(7)(b)(iv) | 56 | 56
9(7)(b)(iv) | 58 | 58
10(1)(b) | 54 | 54
10(2) | 11 | 11
10(2) | 12 | 12
11(1)(a) | 54 | 54
11(1)(b) | (a) | 11(1)(a)
11(2) | (3) | 11(3)
11(2) | 10 | 10
11(2) | 54 | 54
11(3) | (2) | 11(2)
11(3)(a) | (1) | 11(1)
11(3)(a) | (2) | 11(2)
11(4) | (1) | 11(1)
11(4)(a) | (2) | 11(2)
12(1) | 10 | 10
12(1) | 11 | 11
12(2) | (1) | 12(1)
12(3) | 115 | 115
12(3) | 115(1) | 115(1)
13(1) | 54 | 54
13(3) | 11(2) | 11(2)
13(3) | (3) | 11(3)
13(3) | (4) | 11(4)
13(3) | 12(1) | 12(1)
13(3) | (4) | 12(4)
13(3) | 11 | 11
14(2) | (1) | 14(1)
14(3) | (2) | 14(2)
15(2) | (1) | 15(1)
15(5) | (4) | 15(4)
20(f) | (e) | 20(e)
21(1) | 20 | 20
22 | 9 | 9
22 | 18 | 18
22 | 21 | 21
22 | 6 | 6
22 | 8 | 8
22 | 16 | 16
22 | 17 | 17
23(1)(b) | (a) | 23(1)(a)
23(1)(c) | (a) | 23(1)(a)
23(1)(d) | (a) | 23(1)(a)
25(2) | (1) | 25(1)
28(2)(c)(iii) | (i) | 28(2)(c)(i)
28(2)(c)(iii) | (ii) | 28(2)(c)(ii)
29(1) | 20(f) | 20(f)
32(3)(a) | 54(1)(b) | 54(1)(b)
32(3)(a) | 56(2) | 56(2)
32(3)(a) | 57 | 57
32(3)(a) | 56 | 56
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(3) | (2) | 36(2)
36(4) | (3) | 36(3)
37(1) | (2) | 37(2)
38(2) | (1) | 38(1)
39(4) | (1) | 39(1)
39(5) | (1) | 39(1)
39(5) | (2) | 39(2)
39(7) | (6) | 39(6)
43(2) | (1) | 43(1)
43(5) | (4) | 43(4)
44(4) | (1) | 44(1)
45(3) | (1) | 45(1)
47(6) | (5) | 47(5)
47(10) | (9) | 47(9)
47(11) | (9) | 47(9)
47(11)(c) | (a) | 47(11)(a)
47(11)(c) | (b) | 47(11)(b)
47(12) | (11)(b) | 47(11)(b)
49(1)(k)(ii) | (i) | 49(1)(k)(i)
49(1)(k)(ii) | 90 | 90
49(2) | (1) | 49(1)
49(2)(a) | (1)(b) | 49(1)(b)
49(2)(a) | (c) | 49(1)(c)
49(2)(a) | (d) | 49(1)(d)
49(2)(a) | (e) | 49(1)(e)
49(2)(a) | (f) | 49(1)(f)
49(2)(a) | (g) | 49(1)(g)
49(2)(a) | (h) | 49(1)(h)
49(2)(a) | (i) | 49(1)(i)
49(2)(a)(i) | (1)(b) | 49(1)(b)
49(2)(a)(i) | (c) | 49(1)(c)
49(2)(a)(i) | (d) | 49(1)(d)
49(2)(a)(i) | (e) | 49(1)(e)
49(2)(a)(i) | (f) | 49(1)(f)
49(2)(a)(i) | (j) | 49(1)(j)
49(2)(a)(ii) | (1)(g) | 49(1)(g)
49(2)(a)(ii) | (1)(d) | 49(1)(d)
49(2)(a)(ii) | (e) | 49(1)(e)
49(2)(a)(ii) | (j) | 49(1)(j)
49(2)(a)(iii) | (1)(h) | 49(1)(h)
49(2)(a)(iii) | (1)(c) | 49(1)(c)
49(2)(a)(iii) | (d) | 49(1)(d)
49(2)(a)(iii) | (e) | 49(1)(e)
49(2)(a)(iii) | (f) | 49(1)(f)
49(2)(a)(iii) | (j) | 49(1)(j)
49(2)(a)(iv) | (1)(i) | 49(1)(i)
49(2)(a)(iv) | (1)(d) | 49(1)(d)
49(2)(a)(iv) | (j) | 49(1)(j)
49(2)(b) | (a)(ii) | 49(2)(a)(ii)
49(2)(b) | (iii) | 49(2)(a)(iii)
49(2)(b) | (1)(h) | 49(1)(h)
49(2)(b) | (1)(g) | 49(1)(g)
49(3) | (1)(g) | 49(1)(g)
49(3) | (1)(e) | 49(1)(e)
49(4) | (1) | 49(1)
49(4)(a) | (1) | 49(1)
49(5) | (1)(g) | 49(1)(g)
49(5) | (i) | 49(1)(i)
49(5) | (1)(g) | 49(1)(g)
49(5) | (i) | 49(1)(i)
49(6)(b)(ii) | (1)(i) | 49(1)(i)
50(1) | 49 | 49
50(2)(b) | 49 | 49
50(3)(b) | 49 | 49
50(5) | (4) | 50(4)
51 | 103 | 103
53(1) | 54 | 54
53(1) | 56 | 56
53(1) | 57 | 57
53(1) | 56 | 56
53(1) | 59 | 59
53(3) | 54 | 54
53(3) | 56 | 56
53(3) | 57 | 57
53(3) | 56 | 56
53(3) | 59 | 59
53(4) | 54 | 54
53(4) | 56 | 56
53(4) | 57 | 57
53(4) | 56 | 56
53(4) | 59 | 59
54(1)(b)(ii) | 55 | 55
54(1)(c) | (a) | 54(1)(a)
54(1)(c) | (b) | 54(1)(b)
54(2) | (1)(b) | 54(1)(b)
54(3)(a) | (4) | 54(4)
54(3)(a) | (1)(b) | 54(1)(b)
54(4) | (3) | 54(3)
54(4) | (2) | 54(2)
54(4) | (3) | 54(3)
54(5) | (1)(b) | 54(1)(b)
54(5) | (2) | 54(2)
54(6) | (1)(b) | 54(1)(b)
54(6) | (2) | 54(2)
54(7) | (2) | 54(2)
54(7) | (1)(b)(i) | 54(1)(b)(i)
54(8) | (1) | 54(1)
54(9) | (1) | 54(1)
54(12) | (9) | 54(9)
54(12) | (1) | 54(1)
54(13) | (1) | 54(1)
54(14) | (13) | 54(13)
54(14)(e) | (1) | 54(1)
54(15) | (14)(c) | 54(14)(c)
54(17) | (1) | 54(1)
54(18) | (17) | 54(17)
54(18) | (1)(b) | 54(1)(b)
54(18) | (c) | 54(1)(c)
54(19) | (1)(a) | 54(1)(a)
55(1) | 54(1)(b) | 54(1)(b)
55(1)(b)(ii) | (2) | 55(2)
55(1)(c)(i)(A) | (b)(i) | 55(1)(b)(i)
55(1)(c)(ii) | (2) | 55(2)
55(1)(d) | (a) | 55(1)(a)
55(1)(d) | (c) | 55(1)(c)
55(2) | 54(1)(b) | 54(1)(b)
55(2) | (1)(b)(i) | 55(1)(b)(i)
55(3) | (1) | 55(1)
55(3) | (2) | 55(2)
55(4)(b) | 54(1)(b) | 54(1)(b)
56(1) | (2) | 56(2)
56(1) | 54(1)(b) | 54(1)(b)
56(2) | (3) | 56(3)
56(2)(b) | 58 | 58
56(3) | (2) | 56(2)
56(3)(a) | 54(1)(b) | 54(1)(b)
56(4) | (3)(c) | 56(3)(c)
56(4)(b)(ii) | 60(4) | 60(4)
56(5) | (2) | 56(2)
56(8) | (5) | 56(5)
56(8) | (2) | 56(2)
56(9) | (2) | 56(2)
56(10) | (2) | 56(2)
56(10)(b) | (11) | 56(11)
56(11) | (2) | 56(2)
56(12) | 57 | 57
57(1) | 56(1) | 56(1)
57(1)(b) | 56(2) | 56(2)
57(2) | (1) | 57(1)
57(2) | 56(2) | 56(2)
57(2) | (3) | 56(3)
57(2) | (4) | 56(4)
57(2) | (5) | 56(5)
57(2) | (6) | 56(6)
57(2) | (7) | 56(7)
57(2) | (8) | 56(8)
57(2) | (9) | 56(9)
57(2) | (10) | 56(10)
57(2) | (11) | 56(11)
57(2) | (12) | 56(12)
57(2) | (1) | 57(1)
57(2)(a) | (1) | 57(1)
57(2)(b) | 56(3)(a) | 56(3)(a)
58(1) | 56(2) | 56(2)
58(1) | 57 | 57
58(1) | 56 | 56
58(1)(d) | (a) | 58(1)(a)
58(1)(d) | (c) | 58(1)(c)
58(2) | 56(2) | 56(2)
58(2) | 57 | 57
58(2) | 56 | 56
59(1) | (4) | 59(4)
59(2) | (1) | 59(1)
59(3)(a) | (1)(b) | 59(1)(b)
59(3)(b) | (1)(b) | 59(1)(b)
59(4) | (1) | 59(1)
59(5) | (4)(b) | 59(4)(b)
59(5) | (c) | 59(4)(c)
59(5)(b) | (a) | 59(5)(a)
59(8)(a) | (9) | 59(9)
59(8)(a) | (4)(b) | 59(4)(b)
59(8)(a) | (c) | 59(4)(c)
59(9) | (8) | 59(8)
59(9) | (5)(b) | 59(5)(b)
59(9) | (8) | 59(8)
59(10) | (5)(b) | 59(5)(b)
59(10) | (4)(b) | 59(4)(b)
59(11) | (4)(a) | 59(4)(a)
59(11) | (b) | 59(4)(b)
59(11) | (c) | 59(4)(c)
59(12) | (4) | 59(4)
59(13) | (4)(a) | 59(4)(a)
59(13) | (b) | 59(4)(b)
59(13)(a)(i) | (4)(a) | 59(4)(a)
59(13)(a)(ii) | (4)(b) | 59(4)(b)
59(13)(a)(iii) | (4)(c) | 59(4)(c)
59(13)(b) | (a) | 59(13)(a)
59(14) | 54(8) | 54(8)
59(14) | (13) | 54(13)
59(14) | (14) | 54(14)
59(14) | (15) | 54(15)
59(14) | (4) | 59(4)
59(14) | 54(1) | 54(1)
59(15) | (4) | 59(4)
59(16) | (15) | 59(15)
59(17) | (1) | 59(1)
59(18) | (3)(b) | 59(3)(b)
60(1)(b) | 50(1)(a) | 50(1)(a)
60(1)(b) | (b) | 50(1)(b)
60(1)(b) | (c) | 50(1)(c)
60(1)(b) | (d) | 50(1)(d)
60(1)(b) | (e) | 50(1)(e)
60(1)(b) | (f) | 50(1)(f)
60(1)(b) | (4) | 60(4)
60(2)(a) | 54(1) | 54(1)
60(2)(b) | 56(2) | 56(2)
60(2)(c) | 57 | 57
60(2)(c) | 56 | 56
60(2)(c) | (4) | 60(4)
60(3) | 59 | 59
60(3) | (4) | 60(4)
60(4) | (1) | 60(1)
60(4) | (2) | 60(2)
60(4) | (3) | 60(3)
60(5) | (1) | 60(1)
60(5) | (2) | 60(2)
60(5) | (3) | 60(3)
60(6) | (1) | 60(1)
60(6) | (2) | 60(2)
60(6) | (3) | 60(3)
60(6) | (5) | 60(5)
61 | 59 | 59
62(2)(a) | (1) | 62(1)
63(6) | (5) | 63(5)
65(2) | (1) | 65(1)
66(2)(a) | 63 | 63
66(2)(b) | 73 | 73
67(2) | (1) | 67(1)
68(2) | (1) | 68(1)
68(4) | (1) | 68(1)
68(5) | (1) | 68(1)
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
70(2) | (1) | 70(1)
71(2) | (1) | 71(1)
72(3) | (1) | 72(1)
72(3) | (2) | 72(2)
73(1)(a) | 63 | 63
73(1)(b) | 69 | 69
73(3) | (2) | 73(2)
74(1) | 72 | 72
74(1) | 73 | 73
74(2) | (1) | 74(1)
74(2) | 76 | 76
75 | 71 | 71
76 | 63 | 63
76 | 73 | 73
77(1) | (2) | 77(2)
77(2) | 67 | 67
77(2) | 68 | 68
78(2) | (1) | 78(1)
80(3) | 49(1) | 49(1)
80(4) | (1) | 80(1)
80(5) | (1) | 80(1)
80(5) | (2) | 80(2)
82(3) | (2) | 82(2)
86(2) | (1) | 86(1)
88 | 85 | 85
89(1) | 90 | 90
91(1) | 90 | 90
91(2) | 90 | 90
91(2) | (1)(b) | 91(1)(b)
93(1) | 87 | 87
93(2) | (1) | 93(1)
94(1) | (2) | 94(2)
94(2) | (1) | 94(1)
94(3) | (1) | 94(1)
94(3) | (2) | 94(2)
94(3)(a) | (1) | 94(1)
94(4) | (1) | 94(1)
96(2) | (1) | 96(1)
99(2) | (1) | 99(1)
102(1) | 49 | 49
102(1) | 59 | 59
102(5) | (4) | 102(4)
110(2) | (1) | 110(1)
110(3) | (2) | 110(2)
110(3) | (1) | 110(1)
111(1)(a)(iv) | 59 | 59
111(1)(b) | (a) | 111(1)(a)
111(2)(a) | (1)(a) | 111(1)(a)
111(2)(b) | (1)(b) | 111(1)(b)
111(3) | (2) | 111(2)
111(4) | (1)(a) | 111(1)(a)
111(5) | (4) | 111(4)
111(5) | (1)(a) | 111(1)(a)
111(5) | (b) | 111(1)(b)
111(7) | 112(9) | 112(9)
112(1) | (2) | 112(2)
112(1)(c) | (a) | 112(1)(a)
112(2) | (1) | 112(1)
112(3)(a)(ii) | (1)(a) | 112(1)(a)
112(3)(a)(ii) | (b) | 112(1)(b)
112(3)(b) | (1)(c) | 112(1)(c)
112(4) | (3) | 112(3)
112(5) | (1) | 112(1)
112(6) | (5) | 112(5)
112(6) | (1)(a) | 112(1)(a)
112(6) | (b) | 112(1)(b)
112(6) | (c) | 112(1)(c)
112(8) | (1) | 112(1)
115(2) | (1) | 115(1)
115(3) | (1) | 115(1)
115(4) | (2) | 115(2)
115(5)(a) | (1) | 115(1)
115(5)(b) | (1) | 115(1)
116(2) | (1) | 116(1)
117(2) | (1) | 117(1)
118(2) | (1) | 118(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Probation of Offenders Act 1951. -/
noncomputable def toProbationOfOffendersAct : Tree Ref := refs% "
2(1) | 12 | 12"

theorem toProbationOfOffendersAct_checked : Checked provisions ProbationOfOffendersAct.provisions toProbationOfOffendersAct .nil :=
  checked ProbationOfOffendersAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
2(1)(b) | 16 | Chap16
9(6) | 177 | 177"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Prevention of Human Trafficking Act 2014. -/
noncomputable def toPreventionOfHumanTraffickingAct : Tree Ref := refs% "
20(d) | 2 | 2"

theorem toPreventionOfHumanTraffickingAct_checked : Checked provisions PreventionOfHumanTraffickingAct.provisions toPreventionOfHumanTraffickingAct .nil :=
  checked PreventionOfHumanTraffickingAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
33(b)(i) | 12B | 12B
33(b)(ii) | 12D | 12D"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
33(b)(iii) | 87A | 87A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
49(1)(k) | 305 | 305
49(6)(b) | 305 | 305"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
119(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
8(12)(b) | 7 | earlierVersion
55(3) | 49(1)(b) | earlierVersion
55(3) | (c) | earlierVersion
55(4)(a) | 49(1)(b) | earlierVersion
55(4)(a) | (c) | earlierVersion
56(1) | 49(1)(b) | earlierVersion
56(1) | (c) | earlierVersion
56(3)(a) | 49(1)(b) | earlierVersion
56(3)(a) | (c) | earlierVersion
56(4)(b)(i) | 51(1) | earlierVersion
111(2)(a) | 27A(1) | earlierVersion
111(6) | 27A(1) | earlierVersion
111(6) | 27A(2) | earlierLaw
111(6) | 27A(1) | earlierLaw
112(3)(a)(i) | 35(1)(a) | earlierVersion
112(3)(a)(i) | (b) | earlierVersion
112(7) | 35(1)(a) | earlierVersion
112(7) | (b) | earlierVersion
112(7) | 35(3) | earlierLaw
112(7) | 35(1)(a) | earlierLaw
112(7) | (b) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1059, 476, 0, 21, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toProbationOfOffendersAct.size + toPenalCode.size + toPreventionOfHumanTraffickingAct.size + toChildDevelopmentCoSavingsAct.size + toEmploymentAct.size + toCriminalProcedureCode.size + toFamilyJusticeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toProbationOfOffendersAct_checked
#print axioms toPenalCode_checked
#print axioms toPreventionOfHumanTraffickingAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toFamilyJusticeAct_checked

end Law.ChildrenAndYoungPersonsAct
