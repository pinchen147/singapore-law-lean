import Law
import Tables.CrossBorderRailwaysAct
import Tables.PoliceForceAct
import Tables.LandAcquisitionAct
import Tables.PlanningAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CompaniesAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.ArmsAndExplosivesAct
import Tables.LandTransportAuthorityOfSingaporeAct
/-! Cross-Border Railways Act 2018. 2020 Revised Edition. 284 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CrossBorderRailwaysAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | 25 | 25
1(2) | 29 | 29
1(2) | 6 | Part6
1(2) | 9 | Part9
1(2) | 68 | 68
1(2) | 72 | 72
1(2) | 77 | 77
1(2) | 78(c) | 78(c)
2(b) | 36 | 36
2(b) | 58 | 58
2(b) | 31 | 31
2(b) | 49 | 49
2(h) | (a) | 2(a)
2(h) | (g) | 2(g)
2(j) | 50 | 50
2(b) | 5(1) | 5(1)
2(b) | (5) | 5(5)
2(f) | 22 | 22
2(f) | 31 | 31
2(b) | 59 | 59
4 | 5(1) | 5(1)
4 | 5(5) | 5(5)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (3)(b) | 5(3)(b)
5(4)(b) | (3)(c) | 5(3)(c)
5(5) | (1) | 5(1)
5(6) | (2) | 5(2)
5(6) | (3) | 5(3)
5(6) | (4) | 5(4)
5(6) | (1) | 5(1)
5(6) | (4)(a) | 5(4)(a)
5(7) | (1) | 5(1)
5(7) | (5) | 5(5)
5(8)(a) | (2) | 5(2)
5(8)(b) | (3)(b) | 5(3)(b)
5(8)(b) | (4) | 5(4)
6(1) | 5(1) | 5(1)
6(1) | 5(5) | 5(5)
6(2) | 5(1) | 5(1)
6(2) | 5(5) | 5(5)
6(3) | 5(1) | 5(1)
6(3) | 5(5) | 5(5)
8(2)(a) | (3) | 8(3)
8(3) | (2) | 8(2)
8(4) | (3) | 8(3)
8(4)(c) | (a) | 8(4)(a)
9(1) | (3) | 9(3)
9(1) | (2) | 9(2)
9(1)(d) | 12(1) | 12(1)
9(3) | (1) | 9(1)
10(1) | (3) | 10(3)
10(1) | (2) | 10(2)
10(3) | (1) | 10(1)
10(4) | (3) | 10(3)
10(5) | (3) | 10(3)
10(6) | (1)(b) | 10(1)(b)
10(8)(a) | (1) | 10(1)
11(2) | (1) | 11(1)
11(2)(c) | (b) | 11(2)(b)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3)(c) | (b) | 12(3)(b)
12(4) | (1) | 12(1)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(3) | 5(1) | 5(1)
14(3) | 5(5) | 5(5)
15(1) | 8 | 8
15(1)(b) | (a) | 15(1)(a)
15(1)(b) | (a) | 15(1)(a)
15(1)(b) | (b) | 15(1)(b)
15(4) | 16 | 16
15(4) | 8 | 8
15(4) | 16 | 16
15(5) | 16 | 16
15(5)(b) | (a) | 15(5)(a)
15(5)(b) | (b) | 15(5)(b)
16(1) | 15(1) | 15(1)
16(2) | 15(1) | 15(1)
16(2)(a) | 15(1) | 15(1)
16(2)(b) | 8 | 8
16(2)(c) | 15 | 15
16(2)(d)(i) | 8 | 8
16(2)(d)(ii) | 8 | 8
16(3) | 15 | 15
17 | 3 | Part3
18(2) | (1) | 18(1)
18(2) | 2 | Part2Div2
18(2) | 2 | Part2
19(2) | (1) | 19(1)
19(3)(c) | (1) | 19(1)
19(4) | 17 | 17
19(5) | (4) | 19(4)
20(1) | 17 | 17
20(3) | (2) | 20(2)
21(1) | 3 | Part3
22(4) | (3) | 22(3)
22(5) | (2) | 22(2)
23(2) | (1) | 23(1)
24(3) | (2) | 24(2)
25(1)(b) | (a) | 25(1)(a)
25(2) | (1) | 25(1)
26 | 3 | Part3
27(3) | (2) | 27(2)
27(4) | (1) | 27(1)
28(2) | (1) | 28(1)
29(1)(b) | (a) | 29(1)(a)
29(2) | (1) | 29(1)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
31(4) | (1) | 31(1)
31(4) | 35 | 35
32(2) | 39 | 39
34(2)(e)(iii) | 37 | 37
34(3)(e)(iii) | 37 | 37
34(4) | (2)(e) | 34(2)(e)
34(4) | (3)(e) | 34(3)(e)
35(2) | (1) | 35(1)
35(3) | (2)(b) | 35(2)(b)
35(4)(a) | (3)(a) | 35(3)(a)
35(4)(b) | (3)(b) | 35(3)(b)
35(5)(a) | 40(1) | 40(1)
35(6) | (2)(b) | 35(2)(b)
35(6) | (2) | 35(2)
36(1)(c) | (a) | 36(1)(a)
36(1)(c) | (b) | 36(1)(b)
36(3) | (1) | 36(1)
36(3)(b) | (a) | 36(3)(a)
36(4) | (3) | 36(3)
37(2) | (5) | 37(5)
37(2) | (1) | 37(1)
37(3) | (1) | 37(1)
37(3)(b) | (a)(ii) | 37(3)(a)(ii)
38(1) | (5) | 38(5)
38(1) | (6) | 38(6)
38(1)(b)(ii) | 39 | 39
38(3) | 39 | 39
38(4) | (5) | 38(5)
38(4) | (6) | 38(6)
38(4) | (7) | 38(7)
38(8) | (5) | 38(5)
39(1) | (2) | 39(2)
39(1)(d) | 37 | 37
39(1)(e) | 38 | 38
39(1)(f) | 56 | 56
39(1)(ii) | (2) | 39(2)
39(2) | (1)(ii) | 39(1)(ii)
39(3) | (1)(h) | 39(1)(h)
40(1)(a) | 34(2) | 34(2)
40(1)(a) | (3) | 34(3)
40(1)(b) | 35 | 35
40(1)(c) | 37 | 37
40(1)(d) | 39(1)(i) | 39(1)(i)
40(1)(d) | (ii) | 39(1)(ii)
40(1)(e) | 38 | 38
40(2) | (3) | 40(3)
40(2) | 35(5) | 35(5)
40(3) | 39(1)(ii) | 39(1)(ii)
40(7) | (1) | 40(1)
40(7) | (2) | 40(2)
41(1)(a) | 31 | 31
41(1)(b) | 39(1)(ii) | 39(1)(ii)
41(2)(a) | 31 | 31
41(2)(b) | 39(1)(ii) | 39(1)(ii)
41(2)(c) | (1) | 41(1)
42(2) | (1)(a) | 42(1)(a)
43 | 42 | 42
45(1) | (2) | 45(2)
45(1) | 3 | Part3
45(1)(b) | 46 | 46
45(2) | (1) | 45(1)
46(2) | 45(1) | 45(1)
46(5) | (1) | 46(1)
46(7) | (6) | 46(6)
47(2) | (1) | 47(1)
47(6) | (3) | 47(3)
50(3) | (4) | 50(4)
50(4) | (3) | 50(3)
50(5) | (3) | 50(3)
51(3) | (1) | 51(1)
51(3) | (2) | 51(2)
51(3) | (1) | 51(1)
51(3) | (2) | 51(2)
51(4) | (1) | 51(1)
51(4) | (2) | 51(2)
51(4) | (3) | 51(3)
52(1)(d) | (a) | 52(1)(a)
52(1)(d) | (b) | 52(1)(b)
52(1)(d) | (c) | 52(1)(c)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
52(3)(c) | (b) | 52(3)(b)
52(3)(e) | (1)(c) | 52(1)(c)
52(3)(f) | (1)(c) | 52(1)(c)
53(2) | (1) | 53(1)
53(3)(a) | 51 | 51
55(2) | (1) | 55(1)
55(3) | (2) | 55(2)
57(1) | 56 | 56
57(4) | (1) | 57(1)
59(1)(d) | (a) | 59(1)(a)
59(1)(d) | (b) | 59(1)(b)
59(1)(d) | (c) | 59(1)(c)
59(2) | (1) | 59(1)
59(3)(a) | (1) | 59(1)
59(4) | (3) | 59(3)
59(5) | (1) | 59(1)
59(5)(b) | (1) | 59(1)
59(6)(f)(iii) | (5) | 59(5)
60(1)(a)(ii) | 59(1)(a) | 59(1)(a)
60(1)(b) | (a) | 60(1)(a)
60(1)(d) | (c) | 60(1)(c)
60(1)(f) | (a) | 60(1)(a)
60(1)(h) | (g) | 60(1)(g)
60(1)(j) | (i) | 60(1)(i)
60(2) | (1) | 60(1)
60(2)(b)(i) | (1)(a)(i) | 60(1)(a)(i)
60(2)(b)(i) | (ii) | 60(1)(a)(ii)
60(2)(b)(i) | (c) | 60(1)(c)
60(2)(b)(i) | (d) | 60(1)(d)
60(2)(b)(ii) | (1)(e) | 60(1)(e)
60(2)(b)(ii) | (1)(a) | 60(1)(a)
60(2)(b)(ii) | (d) | 60(1)(d)
60(2)(b)(iii) | (1)(f) | 60(1)(f)
60(2)(b)(iii) | (1)(a)(iii) | 60(1)(a)(iii)
61(1) | 60 | 60
61(1)(b) | (a) | 61(1)(a)
61(2) | (3) | 61(3)
61(3) | (1) | 61(1)
61(3) | (2) | 61(2)
64(1)(c) | (b) | 64(1)(b)
64(1)(d) | 61 | 61
64(2) | (1) | 64(1)
66(5) | (1) | 66(1)
67 | 8 | 8
67 | 9 | 9
67 | 10 | 10
67 | 11 | 11
67 | 12 | 12
68(2) | (1) | 68(1)
69(2) | (1) | 69(1)
71(3) | (2) | 71(2)
71(5) | (2) | 71(2)
72(3) | (2) | 72(2)
72(5) | (2) | 72(2)
74 | 9 | Part9
75(2)(i) | 59 | 59"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(g) | 9 | Part9"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
5(7) | 3 | 3
5(7) | 4 | 4
9(2) | 5 | 5
16(1) | 49 | 49
16(2) | 49 | 49
16(2) | 49A | 49A
16(2)(a) | 49(1) | 49(1)
16(2)(b) | 42 | 42
16(2)(d) | 49A | 49A
16(2)(d) | 42 | 42"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
5(8)(a) | 5 | 5
5(8)(b) | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
20(1)(c) | 94(3) | 94(3)
20(1)(d) | 71 | 71
20(2)(c) | 94(7) | 94(7)
20(2)(d) | 71 | 71
24(1)(c) | 94(3) | 94(3)
24(1)(d) | 71 | 71
24(2)(c) | 94(7) | 94(7)
24(2)(d) | 71 | 71"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
20(1)(d) | 210 | 210
20(2)(d) | 210 | 210
24(1)(d) | 210 | 210
24(2)(d) | 210 | 210
39(3) | 254(2) | 254(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toCompaniesActMissing : Tree Ref := refs% "
39(3) | 254(2) | 254(2) | not started"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct toCompaniesActMissing :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
71(4)(a) | 5 | Chap5
71(4)(a) | 5A | Chap5A
72(4)(a) | 5 | Chap5
72(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
71(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Arms and Explosives Act 1913. -/
noncomputable def toArmsAndExplosivesAct : Tree Ref := refs% "
77(a) | 2(1) | 2(1)
77(b) | 31(c) | 31(c)"

theorem toArmsAndExplosivesAct_checked : Checked provisions ArmsAndExplosivesAct.provisions toArmsAndExplosivesAct .nil :=
  checked ArmsAndExplosivesAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
78(c) | (l) | 6(1)(l)
78(c) | 6(1) | 6(1)"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

def counts : Counts := ⟨815, 284, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size + toLandAcquisitionAct.size + toPlanningAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCompaniesAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toArmsAndExplosivesAct.size + toLandTransportAuthorityOfSingaporeAct.size, toCompaniesActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toPlanningAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCompaniesAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toArmsAndExplosivesAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked

end Law.CrossBorderRailwaysAct
