import Law
import Tables.AirNavigationAct
import Tables.CivilAviationAuthorityOfSingaporeAct
import Tables.PoliceForceAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.GovernmentProceedingsAct
import Tables.FinancialProcedureAct
import Tables.SingaporeArmedForcesAct
/-! Air Navigation Act 1966. 2020 Revised Edition. 383 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AirNavigationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 51 | 51
2(1)(f) | 32(5)(b)(ii) | 32(5)(b)(ii)
2(1)(f) | 33(5)(b)(ii) | 33(5)(b)(ii)
2(1)(f) | 8 | 8
2(1)(f) | 9 | 9
2(1)(f) | 17A(8) | 17A(8)
2(1)(f) | 69 | 69
2(1)(f) | 2B | Part2B
2(1)(c) | 72 | 72
2(1)(c) | 51(1) | 51(1)
2(1)(c) | 51(2) | 51(2)
2(1)(c) | 64 | 64
2(1)(c) | 2B | Part2B
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (a) | 2(1)(a)
2(1)(d) | 13 | 13
2(1)(d) | 67 | 67
2(1)(b) | 46 | 46
3 | 6 | 6
3 | 7 | 7
3 | 88 | 88
4(1) | 6 | 6
4(1) | 7 | 7
4(1) | 2 | Part2
4(3) | 32 | 32
4(3) | 33 | 33
4(3) | 34 | 34
4(3) | 35 | 35
4(3) | 32 | 32
4(3) | 33 | 33
4(3) | 34 | 34
4(3) | 35 | 35
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
6 | 2A | Part2A
8(2) | (1) | 8(1)
8(2)(t) | 35 | 35
8(6) | (2)(n) | 8(2)(n)
8(8) | 9 | 9
9(1)(n) | 35 | 35
9(1)(q) | 29 | 29
9(2) | (1) | 9(1)
9(2)(b) | (a) | 9(2)(a)
9(4) | (1) | 9(1)
9(5) | (1) | 9(1)
9(6) | (1)(k) | 9(1)(k)
9(8) | (1)(r) | 9(1)(r)
10(2) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | (1) | 10(1)
10(4) | (5) | 10(5)
10(4) | (6) | 10(6)
10(5) | (1) | 10(1)
10(6) | (1) | 10(1)
11(2) | (4) | 11(4)
11(2)(b) | (1) | 11(1)
11(3) | (4) | 11(4)
11(3)(b) | 17 | 17
11(3)(b) | 18 | 18
11(3)(b) | 19 | 19
11(3)(b) | 22 | 22
11(3)(b) | 24 | 24
11(3)(b) | 25 | 25
11(3)(b) | 26 | 26
11(3)(b) | 28 | 28
11(3)(b) | (1) | 11(1)
11(4) | (2) | 11(2)
11(4) | (3) | 11(3)
12(1)(e) | 17 | 17
12(1)(e) | 18 | 18
12(1)(e) | 19 | 19
12(1)(e) | 22 | 22
12(1)(e) | 24 | 24
12(1)(e) | 25 | 25
12(1)(e) | 26 | 26
12(1)(e) | 28 | 28
12(1)(f) | 21 | 21
12(2) | (1) | 12(1)
12(2)(a) | (a) | 12(1)(a)
12(2)(a) | (b) | 12(1)(b)
12(2)(a) | (d) | 12(1)(d)
12(2)(a) | (e) | 12(1)(e)
12(2)(b) | (c) | 12(1)(c)
12(2)(b) | (f) | 12(1)(f)
12(3)(a) | (1) | 12(1)
12(3)(b) | 29 | 29
12(5) | (6) | 12(6)
12(6) | (5) | 12(5)
12(7) | 2B | Part2B
13(3) | (5) | 13(5)
13(4) | (5) | 13(5)
13(5)(c) | 23 | 23
13(5)(d) | 17 | 17
13(5)(d) | 18 | 18
13(5)(d) | 19 | 19
13(5)(d) | 21 | 21
13(6) | (3) | 13(3)
13(6) | (4) | 13(4)
14(2) | (1)(a) | 14(1)(a)
14(2) | (o) | 14(1)(o)
14(3) | (2) | 14(2)
14(4) | (3) | 14(3)
14(5) | (3) | 14(3)
14(5)(a) | (3) | 14(3)
14(5)(b) | 8 | 8
15(2)(b)(i) | (3) | 15(3)
15(2)(c) | 21 | 21
15(4) | (2)(b)(ii) | 15(2)(b)(ii)
16(1) | 14(1)(a) | 14(1)(a)
16(1) | (o) | 14(1)(o)
16(2) | (1) | 16(1)
17(2) | (1) | 17(1)
17(2) | (3) | 17(3)
17(3)(d) | 18 | 18
17(3)(e) | 18 | 18
17(4) | (3) | 17(3)
18(2) | (1) | 18(1)
18(5) | (4)(b) | 18(4)(b)
19(1) | (4) | 19(4)
19(1) | 17 | 17
19(1) | 18 | 18
19(3) | 17 | 17
19(3) | 18 | 18
19(4) | (5) | 19(5)
19(4) | (6) | 19(6)
19(4) | (7) | 19(7)
19(8) | (5) | 19(5)
20(1) | 17 | 17
20(1) | 18 | 18
20(1) | 19 | 19
20(1) | 21 | 21
20(2) | (1) | 20(1)
20(4) | (5) | 20(5)
20(4) | 17 | 17
20(5) | (4) | 20(4)
20(5) | 19 | 19
20(6) | 2B | Part2B
21(1) | 18 | 18
22(1) | (5) | 22(5)
22(1) | 17 | 17
22(1) | 18 | 18
22(1) | 19 | 19
22(2) | (1) | 22(1)
22(5) | (1) | 22(1)
22(6) | 17 | 17
22(6) | 18 | 18
22(6) | 19 | 19
22(6) | 17 | 17
22(6) | 18 | 18
23(1) | (2) | 23(2)
23(1) | (3) | 23(3)
23(1) | (4) | 23(4)
23(1) | (5) | 23(5)
23(4) | (3) | 23(3)
23(5) | (6) | 23(6)
23(6) | (1) | 23(1)
24(2) | (1) | 24(1)
24(2) | (1)(a) | 24(1)(a)
24(2) | (b) | 24(1)(b)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
25(1) | 24 | 24
25(1) | 26 | 26
26(3) | (1) | 26(1)
26(3) | (2) | 26(2)
26(4) | (1) | 26(1)
26(6) | (1) | 26(1)
26(6) | (2) | 26(2)
27(2) | (1) | 27(1)
27(3)(b) | (a) | 27(3)(a)
27(4) | (1) | 27(1)
27(5)(a) | (1) | 27(1)
27(5)(b) | (1) | 27(1)
27(6) | (1) | 27(1)
27(7) | (1) | 27(1)
28(2)(b) | (4) | 28(4)
28(2)(b) | (a)(i) | 28(2)(a)(i)
28(2)(b) | (ii) | 28(2)(a)(ii)
28(3) | (1) | 28(1)
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
28(4)(c) | (b) | 28(4)(b)
28(4)(e) | (d) | 28(4)(d)
28(6) | (5) | 28(5)
28(8) | (7) | 28(7)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(4) | (1) | 29(1)
29(4)(c) | 86 | 86
30(1) | (2) | 30(2)
30(2) | (1) | 30(1)
31(2) | 8 | 8
31(2) | 8(2)(n) | 8(2)(n)
31(3) | (4) | 31(4)
31(4) | (3) | 31(3)
32(3) | (2) | 32(2)
32(4) | (2) | 32(2)
32(4) | (2) | 32(2)
32(5) | (2) | 32(2)
33(1) | 32 | 32
33(2) | (1) | 33(1)
33(3) | (2) | 33(2)
33(4) | (2) | 33(2)
33(4) | (2) | 33(2)
33(5) | (2) | 33(2)
34(2) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4) | (1) | 35(1)
35(5) | (1) | 35(1)
35(6) | (4)(b) | 35(4)(b)
35(7) | 8 | 8
35(7) | 9 | 9
36(4) | (3) | 36(3)
36(5) | (1) | 36(1)
36(6) | (5) | 36(5)
36(7) | (5) | 36(5)
36(8) | (7) | 36(7)
36(8) | (5) | 36(5)
37(2) | (1) | 37(1)
38(5) | (3) | 38(3)
39(4) | (1) | 39(1)
39(4) | (2) | 39(2)
39(4) | (3) | 39(3)
39(5) | (4) | 39(4)
39(5) | (1) | 39(1)
39(5) | (2) | 39(2)
39(6) | (1) | 39(1)
39(6) | (2) | 39(2)
40(3) | (1) | 40(1)
40(3) | (2) | 40(2)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
41(3) | (1) | 41(1)
42(1) | (2) | 42(2)
42(1) | (3) | 42(3)
42(3) | (2) | 42(2)
43(3) | 8 | 8
43(3) | 9 | 9
44(2) | (1) | 44(1)
45(a) | 29 | 29
45(c) | 48(4) | 48(4)
45(a) | 2A | Part2A
45(b) | 2A | Part2A
45(c) | 2A | Part2A
45(d) | 2A | Part2A
45(f) | 29 | 29
45(g) | 29 | 29
45(i) | 63 | 63
46(2)(c)(ii) | (1) | 46(1)
46(2)(d) | 48(4) | 48(4)
46(2)(e) | (1) | 46(1)
47(1) | (4) | 47(4)
47(1)(b) | 86 | 86
47(3) | (2) | 47(2)
48(1) | (2) | 48(2)
48(2) | (1) | 48(1)
48(2)(b) | (3) | 48(3)
48(2)(c) | (4) | 48(4)
48(2)(d) | 86 | 86
48(5) | (3) | 48(3)
48(5) | (4) | 48(4)
51(5) | (4) | 51(4)
54(3) | (1) | 54(1)
55(1)(e) | 54(2) | 54(2)
55(3) | (1) | 55(1)
55(3) | (2) | 55(2)
55(7) | (6) | 55(6)
56(1) | (2) | 56(2)
56(2) | (1) | 56(1)
57(3) | (1) | 57(1)
57(3) | 55 | 55
58(2) | (1) | 58(1)
59(2) | (3) | 59(3)
59(3) | (2) | 59(2)
59(3)(b) | 86 | 86
59(5) | 51(7) | 51(7)
61(1)(c) | (a)(i) | 61(1)(a)(i)
61(4) | (3) | 61(3)
62(1)(c) | (b) | 62(1)(b)
62(1)(e) | (b) | 62(1)(b)
62(1)(g) | (b) | 62(1)(b)
62(1)(h) | (b) | 62(1)(b)
62(1)(i) | (b) | 62(1)(b)
63(1)(g) | (a) | 63(1)(a)
63(1)(g) | (f) | 63(1)(f)
64(3) | (2) | 64(2)
64(4) | (1) | 64(1)
64(6) | (5) | 64(5)
66(1) | (2) | 66(2)
66(1)(c) | 67(1) | 67(1)
66(2) | (1) | 66(1)
66(2)(a)(ii) | 67(1)(b) | 67(1)(b)
66(2)(a)(iii) | 67(1)(b) | 67(1)(b)
66(2)(b) | (a) | 66(2)(a)
66(2)(c) | 67(1)(b) | 67(1)(b)
66(2)(d) | (c) | 66(2)(c)
66(2)(d) | 67(1)(b) | 67(1)(b)
66(2)(e) | 67(1)(b) | 67(1)(b)
66(2)(f) | (a) | 66(2)(a)
66(2)(f) | 67(1)(b) | 67(1)(b)
66(2)(h) | (g) | 66(2)(g)
66(2)(j) | (i) | 66(2)(i)
66(2)(j) | 67(1)(b) | 67(1)(b)
66(3) | (2) | 66(2)
66(3)(b)(i) | (2)(a)(ii) | 66(2)(a)(ii)
66(3)(b)(i) | (c) | 66(2)(c)
66(3)(b)(i) | (d) | 66(2)(d)
66(3)(b)(ii) | (2)(e) | 66(2)(e)
66(3)(b)(ii) | (2)(a) | 66(2)(a)
66(3)(b)(ii) | (d) | 66(2)(d)
66(3)(b)(iii) | (2)(f) | 66(2)(f)
66(3)(b)(iii) | (2)(a)(iii) | 66(2)(a)(iii)
67(2) | (1) | 67(1)
67(3)(a) | (1) | 67(1)
67(4) | (3) | 67(3)
67(5) | (1) | 67(1)
67(6)(f)(iii) | (5) | 67(5)
68(3) | (1) | 68(1)
68(3) | (2) | 68(2)
68(4) | (1) | 68(1)
68(4) | (2) | 68(2)
69(1)(g) | 67 | 67
69(3)(g) | (a) | 69(3)(a)
69(3)(g) | (f) | 69(3)(f)
70(1) | (2) | 70(2)
70(2) | (1) | 70(1)
70(3) | (1) | 70(1)
70(4) | (1) | 70(1)
70(6) | (8) | 70(8)
70(7) | (6) | 70(6)
70(9)(a) | 8 | 8
71(1) | (2) | 71(2)
71(2) | (1) | 71(1)
74(1) | 73 | 73
74(1)(b) | 73 | 73
75(1) | (2) | 75(2)
77 | 75 | 75
78 | 73 | 73
79 | 76 | 76
79 | 77 | 77
79 | 78 | 78
80(2) | (1) | 80(1)
81(1) | 73 | 73
81(1) | 74 | 74
82(5)(a) | 2A | Part2A
82(5)(a) | 2B | Part2B
85(2)(a) | 82 | 82
86(2) | (1) | 86(1)
87(1) | 58 | 58
87(1)(c) | 2A | Part2A
87(1)(d) | 90 | 90
87(2) | (1) | 87(1)
89(1) | (3) | 89(3)
89(2) | (1) | 89(1)
89(3)(c) | 62 | 62
90(1)(b) | (3) | 90(3)
90(1)(b) | (2) | 90(2)
90(2) | (1) | 90(1)
90(3) | (1) | 90(1)
90(3)(a) | (2) | 90(2)
90(3)(b) | (2) | 90(2)
90(3)(c) | (2) | 90(2)
90(3)(d) | (2) | 90(2)
90(3)(e) | (2) | 90(2)
90(4) | (2)(a) | 90(2)(a)
90(5) | (2)(c) | 90(2)(c)
90(7)(d) | (2) | 90(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
2(1)(f) | 17A(8) | 17A(8) | renumbered"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Civil Aviation Authority of Singapore Act 2009. -/
noncomputable def toCivilAviationAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(f) | 4 | 4
63(1)(a) | 43 | 43
69(3)(a) | 43 | 43"

theorem toCivilAviationAuthorityOfSingaporeAct_checked : Checked provisions CivilAviationAuthorityOfSingaporeAct.provisions toCivilAviationAuthorityOfSingaporeAct .nil :=
  checked CivilAviationAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(f) | 9 | Part9"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
80(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
85(1)(b) | 397 | 397"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
85(1)(b) | 10 | 10"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
85(2)(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
90(8) | 201B | 201B"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1) | 83 | treaty
5(3) | 83 | treaty
60(3) | 8 | earlierVersion
92(2) | (3) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1154, 379, 1, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilAviationAuthorityOfSingaporeAct.size + toPoliceForceAct.size + toLimitedLiabilityPartnershipsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toGovernmentProceedingsAct.size + toFinancialProcedureAct.size + toSingaporeArmedForcesAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilAviationAuthorityOfSingaporeAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toSingaporeArmedForcesAct_checked

end Law.AirNavigationAct
