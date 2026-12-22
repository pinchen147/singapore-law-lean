import Law
import Tables.BusServicesIndustryAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.RoadTrafficAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Bus Services Industry Act 2015. 2020 Revised Edition. 170 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BusServicesIndustryAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 43 | 43
2 | 4 | Part4
2 | 4 | Part4
2(b) | 3 | Part3
2(b) | 37 | 37
2(b) | 32 | 32
2(b) | 2 | Part2
2(d) | 39(1) | 39(1)
2(d) | (2) | 39(2)
2(d) | 30 | 30
5(2) | (1) | 5(1)
6(2) | (1) | 6(1)
7(4) | (3) | 7(3)
8(4) | (1) | 8(1)
10(1)(a) | 6(2) | 6(2)
10(1)(b) | 17 | 17
10(2) | (1) | 10(1)
11(1)(d) | (a) | 11(1)(a)
11(1)(d) | (b) | 11(1)(b)
11(2) | (1) | 11(1)
13(3) | (2)(f) | 13(2)(f)
13(3)(b) | 39 | 39
13(5) | (2) | 13(2)
13(5) | (3) | 13(3)
13(5) | (4) | 13(4)
13(6) | (1) | 13(1)
13(6) | 16 | 16
14(2) | 39 | 39
15(2)(d)(ii) | 39 | 39
15(2)(f)(iii) | 38 | 38
15(3) | (2)(f) | 15(2)(f)
15(4)(e)(ii) | 39 | 39
16(3) | (2) | 16(2)
16(4)(a) | (3)(a) | 16(3)(a)
16(4)(b) | (3)(b) | 16(3)(b)
16(4)(c) | (2)(b) | 16(2)(b)
16(4)(c) | (2) | 16(2)
16(4)(c) | (3) | 16(3)
17(2) | (1) | 17(1)
17(2) | 16 | 16
17(3)(c) | (1) | 17(1)
19(3)(a) | (1) | 19(1)
19(3)(b) | (1) | 19(1)
19(3)(c) | (2) | 19(2)
19(5) | (3) | 19(3)
20(2) | (1) | 20(1)
22(1)(d) | (a) | 22(1)(a)
22(1)(d) | (b) | 22(1)(b)
22(2) | (1) | 22(1)
24(1) | 23 | 23
24(2) | (1) | 24(1)
24(3) | (2)(d) | 24(2)(d)
24(3)(b) | 39 | 39
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
25(2) | 39 | 39
25(5) | 23 | 23
25(5) | 24 | 24
25(6) | 27 | 27
26(2) | (1) | 26(1)
27(3) | (2) | 27(2)
27(4)(a) | (3)(a) | 27(3)(a)
27(4)(b) | (3)(b) | 27(3)(b)
27(4)(c) | (2)(b) | 27(2)(b)
27(4)(c) | (2) | 27(2)
27(4)(c) | (3) | 27(3)
28(2) | (1) | 28(1)
28(2) | 27 | 27
28(3)(c) | (1) | 28(1)
30(3)(d)(ii) | (b) | 30(3)(b)
30(3)(d)(iii) | (1) | 30(1)
30(4) | (1) | 30(1)
30(7) | (6) | 30(6)
31(1) | 30(3) | 30(3)
31(2) | (1)(a) | 31(1)(a)
31(2) | (b) | 31(1)(b)
31(3) | (1)(a) | 31(1)(a)
31(3) | (b) | 31(1)(b)
31(4) | (3) | 31(3)
31(5) | (1) | 31(1)
34(1) | (4) | 34(4)
34(1)(b) | (a) | 34(1)(a)
34(1)(d) | (a) | 34(1)(a)
34(3)(a) | (1) | 34(1)
34(3)(a) | (2) | 34(2)
34(4) | (1) | 34(1)
35(2) | (1) | 35(1)
35(3)(a) | (1) | 35(1)
35(3)(a) | (2) | 35(2)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(4)(a) | (1) | 36(1)
36(4)(b) | (1) | 36(1)
36(5) | (1) | 36(1)
36(6) | (1) | 36(1)
36(7) | (1) | 36(1)
36(7) | (6) | 36(6)
36(8) | (1) | 36(1)
36(8) | (2) | 36(2)
36(9) | (1) | 36(1)
36(9) | (2) | 36(2)
37(1) | (2) | 37(2)
37(1)(c) | (a) | 37(1)(a)
37(1)(c) | (b) | 37(1)(b)
37(2) | (1) | 37(1)
37(5) | (1) | 37(1)
37(5)(b) | (a) | 37(5)(a)
37(6) | (5) | 37(5)
37(8) | (9) | 37(9)
38(1)(c)(iv) | 26(2)(f)(i) | 26(2)(f)(i)
38(1)(c)(iv) | (ii) | 26(2)(f)(ii)
38(1)(c)(iv) | (iii) | 26(2)(f)(iii)
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(4) | (3)(b) | 38(3)(b)
38(5) | (4) | 38(4)
38(6) | 41 | 41
38(6) | (5) | 38(5)
39(1) | (3) | 39(3)
39(1)(a)(iv) | 38 | 38
39(1)(a)(iv) | (2)(d) | 39(2)(d)
39(1)(a)(iv) | (f) | 39(2)(f)
39(1)(e) | 19(3) | 19(3)
39(2) | (1) | 39(1)
39(2)(f)(i) | (1)(a) | 39(1)(a)
39(3) | (1) | 39(1)
39(3) | (2) | 39(2)
39(3)(b) | (1) | 39(1)
39(3)(b) | (2) | 39(2)
39(4) | (3)(c) | 39(3)(c)
39(4) | (2) | 39(2)
39(5) | (4) | 39(4)
39(6) | 41 | 41
39(6) | (2) | 39(2)
39(6) | (5) | 39(5)
39(8) | (2) | 39(2)
39(10) | (1)(c) | 39(1)(c)
41(1) | 39 | 39
41(2)(a) | 13(1)(b) | 13(1)(b)
41(2)(a) | 25(3)(b) | 25(3)(b)
41(2)(b) | 15 | 15
41(2)(b) | 26 | 26
41(2)(c) | 16 | 16
41(2)(c) | 27 | 27
41(2)(d) | 37 | 37
41(2)(e) | 39(1) | 39(1)
41(2)(e) | (2) | 39(2)
41(2)(f) | 19(3) | 19(3)
41(2)(f) | 38 | 38
41(3) | 13 | 13
41(3) | 24 | 24
41(5) | (4) | 41(4)
41(8) | (7) | 41(7)
42 | 41 | 41
44(2) | (1) | 44(1)
45(5)(b) | 49 | 49
45(6) | (1) | 45(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
19(4) | 152 | 152
21(1)(d) | 210 | 210
21(2)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(b)(iii) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
13(3)(c)(i) | 5 | Part5
24(3)(c)(i) | 5 | Part5"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
21(1)(b) | 7 | Part7
21(1)(d) | 71 | 71
21(2)(b) | 71 | 71
33(1) | 7 | Part7
39(10) | 125(2) | 125(2)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

def counts : Counts := ⟨588, 170, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toRoadTrafficAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.BusServicesIndustryAct
