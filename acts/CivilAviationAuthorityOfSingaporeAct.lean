import Law
import Tables.CivilAviationAuthorityOfSingaporeAct
import Tables.AirNavigationAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.EmploymentAct
import Tables.AccountingStandardsAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Civil Aviation Authority of Singapore Act 2009. 2020 Revised Edition. 462 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CivilAviationAuthorityOfSingaporeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 6(2) | 6(2)
Sch1:13(8) | (7) | Sch1:13(7)
Sch2 | 8(1) | 8(1)
Sch2:7 | 6A | Part6A
2(1)(b) | 3 | 3
2(1)(b) | 87A | 87A
2(1)(b) | 36 | 36
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | 56 | 56
2(1)(b) | 76 | 76
2(1)(b) | 25A | 25A
2(1)(b) | 44 | 44
2(1)(b) | 71C(1)(a) | 71C(1)(a)
2(1)(b) | 43 | 43
2(1)(b) | 86 | 86
2(1)(b) | 48 | 48
2(1)(d) | 91 | 91
2(1)(d) | 71C(1)(b) | 71C(1)(b)
2(1)(d) | 71D(1)(b) | 71D(1)(b)
2(1)(d) | 88 | 88
2(1)(d) | 71D(1)(a) | 71D(1)(a)
2(1)(d) | 89 | 89
2(1)(d) | 27(1) | 27(1)
2(1)(d) | 26 | 26
3(1)(b) | (a) | 3(1)(a)
3(2) | (1) | 3(1)
6(2) | First | Sch1
7(2) | (1) | 7(1)
8(1) | Second | Sch2
8(2) | (1) | 8(1)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
13(1) | (2) | 13(2)
13(2)(a) | 92 | 92
13(3) | (2) | 13(2)
14(2) | (1) | 14(1)
16(1)(a) | 17 | 17
25A(1)(b) | 46A | 46A
25A(1)(b) | 87A | 87A
25A(3) | (1)(f) | 25A(1)(f)
25B(1) | 25A | 25A
25B(1)(a)(i) | 49(4) | 49(4)
25B(1)(c) | (a) | 25B(1)(a)
25B(1)(c) | (b) | 25B(1)(b)
25B(1)(d) | (a) | 25B(1)(a)
25B(1)(d) | (b) | 25B(1)(b)
25B(1)(d) | (c) | 25B(1)(c)
27(1)(b) | (4) | 27(4)
27(4) | (1)(b) | 27(1)(b)
27(5) | (4)(a) | 27(4)(a)
27(6) | (2) | 27(2)
27(6) | (4) | 27(4)
27(9) | (7) | 27(7)
27(10) | (8) | 27(8)
27(11) | (7) | 27(7)
27(11) | (8) | 27(8)
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (1) | 28(1)
28(5) | (1) | 28(1)
29(1) | 28 | 28
29(2)(a) | 28 | 28
29(3)(b) | 28 | 28
29(5) | 28(1) | 28(1)
30 | 28 | 28
31 | 27 | 27
31 | 28 | 28
34(2) | 27 | 27
35(5) | 5 | Part5
36(1)(b) | 43 | 43
36(4)(c) | 7 | 7
36(6) | (1) | 36(1)
37(2) | (1) | 37(1)
37(4) | (2) | 37(2)
38(3) | (2) | 38(2)
38(4) | 55 | 55
38(5) | (2) | 38(2)
39(1)(b) | 14(2) | 14(2)
39(1)(b) | 24(2) | 24(2)
39(1)(b) | 49(3) | 49(3)
39(1)(b) | 53(3) | 53(3)
39(1)(b) | 54(3) | 54(3)
39(1)(b) | 57(6) | 57(6)
39(1)(b) | 60(7) | 60(7)
39(1)(c) | 38(3) | 38(3)
39(1)(c) | 40 | 40
39(1)(c) | 45(4) | 45(4)
39(1)(c) | 59(2) | 59(2)
39(1)(c) | 70(1) | 70(1)
39(1)(k) | 46A(1) | 46A(1)
39(1)(k) | (2) | 46A(2)
39(1)(k) | (3) | 46A(3)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(4) | (6) | 39(6)
39(4) | (1) | 39(1)
39(5) | 55 | 55
39(7)(a) | (1) | 39(1)
39(7)(b) | (1) | 39(1)
39(7)(b) | 51 | 51
39(7)(b) | 52 | 52
39(7)(b) | 52(1) | 52(1)
39(8) | (7) | 39(7)
40(1)(d) | 38(3) | 38(3)
40(1)(d) | 45(4) | 45(4)
40(1)(d) | 59(2) | 59(2)
40(1)(d) | 70(1) | 70(1)
40(2) | 39 | 39
42(2) | (1) | 42(1)
43(1) | 36(1) | 36(1)
43(2) | (1) | 43(1)
43(2)(a) | (1) | 43(1)
43(2)(b) | (1) | 43(1)
43(2)(c) | (1) | 43(1)
43(3) | (1) | 43(1)
43(4) | (2)(a) | 43(2)(a)
43(5) | (4) | 43(4)
44(1)(c) | (a) | 44(1)(a)
44(1)(c) | (b) | 44(1)(b)
44(4) | (1) | 44(1)
44(4)(b) | (a) | 44(4)(a)
44(5) | (4) | 44(4)
44(7) | (8) | 44(8)
45(1)(f) | 7 | 7
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
46(2)(a) | 44 | 44
46A(2) | (1) | 46A(1)
46A(3) | (1) | 46A(1)
46A(4) | (2) | 46A(2)
46B(1) | 46A(1) | 46A(1)
46B(1) | 46A(2)(a) | 46A(2)(a)
46B(1) | (b) | 46A(2)(b)
46B(1) | (3) | 46A(3)
46B(4) | 46A(2)(a) | 46A(2)(a)
46B(4) | (b) | 46A(2)(b)
46C | 46A | 46A
46C | 39 | 39
46C | 46A(1) | 46A(1)
46C | (2) | 46A(2)
46C | (3) | 46A(3)
46C | 46A(1) | 46A(1)
46C | (2) | 46A(2)
46C | (3) | 46A(3)
47(1) | 48 | 48
47(3) | 48 | 48
47(4) | 48 | 48
48(2)(a) | 47(2) | 47(2)
48(4)(b) | (1) | 48(1)
49(1) | 98 | 98
49(2) | 98 | 98
49(3) | (1) | 49(1)
49(3) | (2) | 49(2)
51(1) | (2) | 51(2)
51(1) | (3) | 51(3)
51(2) | 52(1) | 52(1)
51(5) | 52 | 52
51(5)(c) | (1) | 51(1)
52(2) | (1) | 52(1)
53(1)(b) | (a) | 53(1)(a)
53(1)(d) | (a) | 53(1)(a)
53(3)(a) | (1) | 53(1)
53(3)(a) | (2) | 53(2)
54(2) | (1) | 54(1)
54(3)(a) | (1) | 54(1)
54(3)(a) | (2) | 54(2)
55(1)(a)(i) | 36 | 36
55(1)(a)(ii) | 37 | 37
55(1)(a)(iii) | 38 | 38
55(1)(a)(iv) | 39 | 39
55(1)(a)(v) | 41 | 41
55(1)(a)(vi) | 42(1) | 42(1)
55(1)(a)(vii) | 48 | 48
55(1)(a)(viii) | 59(1) | 59(1)
55(1)(b) | 40 | 40
55(1)(b) | 45 | 45
55(1)(b) | 60 | 60
55(1)(c) | 52 | 52
55(1)(d) | 83(2)(b) | 83(2)(b)
55(2) | 60 | 60
55(3) | (1) | 55(1)
55(3) | (2) | 55(2)
55(4) | (1) | 55(1)
55(4) | (2) | 55(2)
55(5) | (3) | 55(3)
55(5) | (4) | 55(4)
55(8) | (7) | 55(7)
56(1) | 55(1) | 55(1)
56(1) | (2) | 55(2)
56(1) | 55 | 55
56(1) | 55(1) | 55(1)
56(1) | (2) | 55(2)
57(2) | (1) | 57(1)
57(6) | (1) | 57(1)
57(6) | (5) | 57(5)
57(7) | (1) | 57(1)
57(7)(a) | (1) | 57(1)
57(7)(b) | (1) | 57(1)
57(8) | (1) | 57(1)
57(9) | (5) | 57(5)
57(9)(a) | (5) | 57(5)
57(9)(b) | (5) | 57(5)
57(10) | (7) | 57(7)
57(10) | (8) | 57(8)
57(10) | (1) | 57(1)
57(10) | (5) | 57(5)
57(10) | (1) | 57(1)
57(10) | (5) | 57(5)
58(1) | 57(1) | 57(1)
58(1) | 57(1) | 57(1)
58(2) | (1) | 58(1)
58(5) | (1) | 58(1)
58(6) | (1) | 58(1)
59(2) | (1) | 59(1)
60(1) | (2) | 60(2)
60(1) | (3) | 60(3)
60(1)(a) | 57(1) | 57(1)
60(1)(a) | 58(1) | 58(1)
60(1)(b) | 57(1) | 57(1)
60(1)(b) | 57(1) | 57(1)
60(1)(c) | 58(1) | 58(1)
60(1)(c) | 58(1) | 58(1)
60(1)(c) | 58(1) | 58(1)
60(1)(d) | 57 | 57
60(1)(d) | 58 | 58
60(1)(e) | 57 | 57
60(1)(e) | 58 | 58
60(1)(f) | 57 | 57
60(1)(f) | 58 | 58
60(2)(b) | 61 | 61
60(3) | 58(1) | 58(1)
60(4) | (2) | 60(2)
60(4) | (3) | 60(3)
60(5) | (4) | 60(4)
60(7) | (6) | 60(6)
61(1) | 60 | 60
61(2) | 60(2)(a) | 60(2)(a)
61(2) | (b) | 60(2)(b)
62(2) | (1) | 62(1)
63(1)(c) | 59 | 59
63(4) | (3) | 63(3)
63(5) | (3) | 63(3)
64(1) | (3) | 64(3)
65(3) | (1) | 65(1)
66(2) | (1) | 66(1)
67(1) | 63 | 63
67(1) | 66 | 66
68(9) | (8) | 68(8)
68A(2) | (1) | 68A(1)
68A(2)(b) | (a) | 68A(2)(a)
68A(3) | (1) | 68A(1)
68A(5) | (4)(g) | 68A(4)(g)
68A(6) | (4)(h) | 68A(4)(h)
68A(7)(a) | (1) | 68A(1)
68A(7)(a) | (4)(h) | 68A(4)(h)
68A(7)(b) | (1) | 68A(1)
68A(7)(b) | (4)(h) | 68A(4)(h)
68A(8) | (1) | 68A(1)
68A(8) | (4)(h) | 68A(4)(h)
68A(9) | (1) | 68A(1)
68A(9) | (4)(h) | 68A(4)(h)
68A(10) | (8) | 68A(8)
68A(11)(a) | 68 | 68
68A(11)(b) | 68 | 68
68A(11)(c) | 68 | 68
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
69A(1)(a) | 68 | 68
69A(1)(b) | 69 | 69
69A(2) | (9) | 69A(9)
69A(2) | (1) | 69A(1)
69A(3) | (1) | 69A(1)
69A(3) | (9) | 69A(9)
69A(3) | (4) | 69A(4)
69A(4) | (3) | 69A(3)
69A(4)(b) | 92(3)(a) | 92(3)(a)
69A(4)(b) | (b) | 92(3)(b)
69A(4)(b) | (c) | 92(3)(c)
69A(5) | (3) | 69A(3)
69A(5)(a) | 9 | Part9
69A(5)(b) | 9 | Part9
69A(6) | (3) | 69A(3)
69A(7) | (3) | 69A(3)
69A(8)(a) | (1) | 69A(1)
70(2) | (1) | 70(1)
70(3) | 71 | 71
70(3) | (1) | 70(1)
70(4) | (1) | 70(1)
70(5) | (1) | 70(1)
71(1)(a) | 70(1) | 70(1)
71(2) | (1)(b) | 71(1)(b)
71(2) | 70(1) | 70(1)
71(2) | (1) | 71(1)
71(3) | (1) | 71(1)
71(4) | (1) | 71(1)
71(4) | (2) | 71(2)
71B(c) | (a) | 71B(a)
71B(c) | (b) | 71B(b)
71B(b) | 71G | 71G
71C(2) | (1) | 71C(1)
71C(3) | (2) | 71C(2)
71D(1) | (2) | 71D(2)
71D(2) | (1) | 71D(1)
71D(3) | (1) | 71D(1)
71D(4) | (3) | 71D(3)
71E(1)(a) | 71D(1)(a) | 71D(1)(a)
71E(1)(b) | 71D(1)(b) | 71D(1)(b)
71E(2) | (1) | 71E(1)
71F(3) | (1) | 71F(1)
71F(3) | (2) | 71F(2)
71G(2)(c) | 71J | 71J
71G(2)(f) | (b) | 71G(2)(b)
71G(2)(f) | (c) | 71G(2)(c)
71I(1) | (3) | 71I(3)
71I(2) | (1) | 71I(1)
71I(3) | (1) | 71I(1)
71I(4) | (1) | 71I(1)
71I(5) | (4) | 71I(4)
71I(5) | (1) | 71I(1)
71I(5)(a) | 68 | 68
71J(1)(c)(i) | 71F(1) | 71F(1)
71J(1)(c)(ii) | 71F(1) | 71F(1)
71J(1)(d) | 71I(4) | 71I(4)
71J(1)(d) | (2) | 71J(2)
71J(2) | (1) | 71J(1)
71J(2)(c) | (1)(a) | 71J(1)(a)
71J(2)(c) | (b) | 71J(1)(b)
71J(2)(c) | (c) | 71J(1)(c)
71J(2)(c) | (d) | 71J(1)(d)
71J(3) | (1)(a) | 71J(1)(a)
71J(3) | (b) | 71J(1)(b)
71J(3) | (c) | 71J(1)(c)
71J(3) | (d) | 71J(1)(d)
71J(4) | (1) | 71J(1)
71J(5) | (1)(a) | 71J(1)(a)
71J(5) | (b) | 71J(1)(b)
71J(5) | (c) | 71J(1)(c)
71J(5) | (d) | 71J(1)(d)
71J(6) | (2)(c) | 71J(2)(c)
71K(1)(a) | 71F(2) | 71F(2)
71K(1)(b) | 71F(2) | 71F(2)
71K(1)(b) | (a) | 71K(1)(a)
71K(1)(b) | (b) | 71K(1)(b)
71K(2) | (1)(a) | 71K(1)(a)
71K(2) | (b) | 71K(1)(b)
71K(3) | (1) | 71K(1)
71K(4) | (1)(a) | 71K(1)(a)
71K(4) | (b) | 71K(1)(b)
71K(5) | (1) | 71K(1)
71L(1) | 71J | 71J
71L(1) | 71K | 71K
71L(1)(a)(i) | 71D(1) | 71D(1)
71L(1)(b) | 71D(1) | 71D(1)
71L(3) | 71J | 71J
71L(4) | 71J | 71J
71L(4) | 71K | 71K
71L(4)(b) | 71J | 71J
71L(4)(b) | 71K | 71K
71M(1) | 71J | 71J
71M(1) | 71K | 71K
71M(2) | 71D(1) | 71D(1)
71M(2)(a) | 71J | 71J
71M(2)(a) | 71K | 71K
71M(2)(b) | (1) | 71M(1)
71M(3) | 71J | 71J
71M(3) | 71K | 71K
71M(3) | (1) | 71M(1)
72(1) | (2) | 72(2)
72(2) | (1) | 72(1)
72(3) | (1) | 72(1)
72(4) | (1) | 72(1)
72(5) | (1)(c) | 72(1)(c)
72(7) | 5 | Part5
73(1) | 72(1)(a) | 72(1)(a)
74(1) | 73 | 73
74(2) | (1)(a) | 74(1)(a)
74(2) | (b) | 74(1)(b)
74(3) | (1)(a) | 74(1)(a)
74(3) | (b) | 74(1)(b)
74(4) | (3) | 74(3)
78(2) | (1) | 78(1)
81(2)(a) | (1) | 81(1)
81(2)(b) | (1) | 81(1)
82(2) | (1) | 82(1)
82(3) | (1) | 82(1)
82(4)(a) | (1) | 82(1)
82(4)(b) | (1) | 82(1)
82(5) | (1) | 82(1)
82(6) | (1) | 82(1)
82(7) | (1) | 82(1)
82(7) | (6) | 82(6)
83(2)(b)(ii) | (i) | 83(2)(b)(i)
83(2)(c) | 55 | 55
83(3) | (2) | 83(2)
83(4) | (2)(a) | 83(2)(a)
84(2) | (1) | 84(1)
86(1) | (2) | 86(2)
86(2) | (1) | 86(1)
86(2)(e)(ii) | (d) | 86(2)(d)
87(1)(a) | 86 | 86
87(1)(b) | 86 | 86
87(1)(c) | (3)(b) | 87(3)(b)
87(2) | 86 | 86
87(3) | 86(2)(d) | 86(2)(d)
87(3) | 86 | 86
87(3)(c) | 86 | 86
87A(1)(b) | (2) | 87A(2)
87A(3) | (2) | 87A(2)
87A(3)(e)(ii) | (d) | 87A(3)(d)
87A(5) | (3)(d) | 87A(3)(d)
90(1) | 89 | 89
90(1) | 94 | 94
90(3) | 93 | 93
90(3)(b) | (a) | 90(3)(a)
90(3)(b) | (a) | 90(3)(a)
90(4)(b) | 93 | 93
93(2) | 92 | 92
93(3) | 92(3) | 92(3)
93(5) | 92 | 92
94(3) | (1) | 94(1)
94(3) | (2) | 94(2)
94(4) | (1) | 94(1)
94(4) | (2) | 94(2)
94(5) | (1) | 94(1)
95(1) | 89 | 89
95(1) | 92 | 92
95(1) | 93 | 93
96(1) | (2) | 96(2)
98 | 36 | 36
100(1) | (3) | 100(3)
100(2)(a) | (1) | 100(1)
102(2) | (1) | 102(1)
102(2)(e) | 85 | 85
102(2)(f) | 71J | 71J
102(2)(f) | 71K | 71K"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
7(1)(ga) | 2A | Part2A
69A(9)(b) | 44 | 44"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
9 | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
20 | 33A | 33A
25B(1)(g) | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
29(2)(b) | 9 | 9
29(3)(a) | 9 | 9"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
29(2)(b) | 76 | 76
29(3)(a) | 76 | 76
29(4) | 18A | 18A"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
46A(4) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
63(1)(b) | 2 | 2
63(1)(b) | 2 | 2
63(1)(b) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
63(1)(b) | 4(1) | 4(1)
63(1)(b) | 4(1) | 4(1)
63(1)(b) | 4(1) | 4(1)
63(1)(a) | 7 | 7
63(1)(b) | 4(1) | 4(1)
63(1)(b) | 4(1) | 4(1)
75(1)(d) | 210 | 210
75(2)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
72(6) | 125(2) | 125(2)
73(3) | 7 | Part7
75(1)(b) | 7 | Part7
75(1)(d) | 71 | 71
75(2)(b) | 71 | 71"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

def counts : Counts := ⟨1326, 462, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAirNavigationAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toChildDevelopmentCoSavingsAct.size + toEmploymentAct.size + toAccountingStandardsAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAirNavigationAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toEmploymentAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.CivilAviationAuthorityOfSingaporeAct
