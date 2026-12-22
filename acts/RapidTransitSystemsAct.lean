import Law
import Tables.RapidTransitSystemsAct
import Tables.PlanningAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.LandAcquisitionAct
import Tables.CompaniesAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Rapid Transit Systems Act 1995. 2020 Revised Edition. 215 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RapidTransitSystemsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(c) | 3(1) | 3(1)
2(c) | (3) | 3(3)
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
3(4)(b) | (2) | 3(2)
3(5) | (1) | 3(1)
3(5) | (3) | 3(3)
4(2) | (1) | 4(1)
4(3) | (2) | 4(2)
5(2) | (1) | 5(1)
5(3) | (2) | 5(2)
5(3)(c) | (a) | 5(3)(a)
7(1) | 5 | 5
7(1)(b) | (a) | 7(1)(a)
7(1)(b) | (a) | 7(1)(a)
7(1)(b) | (b) | 7(1)(b)
7(4) | 7A | 7A
7(4) | 5 | 5
7(4) | 7A | 7A
7(5) | 7A | 7A
7(5)(b) | (a) | 7(5)(a)
7(5)(b) | (b) | 7(5)(b)
7A(1) | 7(1) | 7(1)
7A(2) | 7(1) | 7(1)
7A(2)(a) | 7(1) | 7(1)
7A(2)(b) | 5 | 5
7A(2)(c) | 7 | 7
7A(2)(d)(i) | 5 | 5
7A(2)(d)(ii) | 5 | 5
7A(3) | 7 | 7
8 | 5(2) | 5(2)
8(d) | 11 | 11
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
9(4) | (1) | 9(1)
9(6)(a) | (1) | 9(1)
10(2) | (1) | 10(1)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
12(2) | (1) | 12(1)
13A(1) | 13(3) | 13(3)
13A(3) | (1) | 13A(1)
13A(3) | (1) | 13A(1)
15(2) | (1) | 15(1)
15(2)(e) | 16 | 16
16(1) | 13 | 13
16(2) | (1) | 16(1)
16(3) | (2)(b) | 16(2)(b)
16(4) | (3)(a) | 16(3)(a)
16(4) | (3)(b) | 16(3)(b)
16(5)(a) | 20(1) | 20(1)
16(6) | (2)(b) | 16(2)(b)
16(6) | (2) | 16(2)
16A(2) | (1) | 16A(1)
16B(2) | (1) | 16B(1)
16B(2) | 16 | 16
16B(3)(c) | (1) | 16B(1)
17(2) | (1) | 17(1)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3)(b) | (a)(ii) | 18(3)(a)(ii)
18A(2) | (1) | 18A(1)
18A(4) | (2) | 18A(2)
18A(4) | (3) | 18A(3)
18A(5) | (4) | 18A(4)
18A(7) | (2) | 18A(2)
18A(7) | (6) | 18A(6)
19(1) | (3) | 19(3)
19(1)(d) | 17 | 17
19(1)(e) | 18 | 18
19(1)(e) | 18A | 18A
19(1)(f) | 19A | 19A
19(1)(j) | (2) | 19(2)
19(1)(k) | (2) | 19(2)
19(2) | (1)(k) | 19(1)(k)
19(3) | (1) | 19(1)
19(4) | (1)(k) | 19(1)(k)
19(5) | (4) | 19(4)
19A(1) | (5) | 19A(5)
19A(1) | (6) | 19A(6)
19A(1)(b) | 19 | 19
19A(3) | 19 | 19
19A(4) | (5) | 19A(5)
19A(4) | (6) | 19A(6)
19A(4) | (7) | 19A(7)
19A(7)(b)(i) | (6) | 19A(6)
19A(8) | (5) | 19A(5)
19B(1)(a) | 13 | 13
19B(1)(b) | 13A | 13A
19B(1)(c) | 19(1)(k) | 19(1)(k)
19B(2)(a) | 13 | 13
19B(2)(b) | 13A | 13A
19B(2)(c) | 19(1)(k) | 19(1)(k)
19B(2)(d) | (1) | 19B(1)
20(1)(a) | 15(1)(f) | 15(1)(f)
20(1)(a) | (g) | 15(1)(g)
20(1)(a) | (2) | 15(2)
20(1)(b) | 16 | 16
20(1)(c) | 17 | 17
20(1)(d) | 18 | 18
20(1)(d) | 18A | 18A
20(1)(e) | 19(1)(i) | 19(1)(i)
20(1)(e) | (j) | 19(1)(j)
20(1)(e) | (k) | 19(1)(k)
20(1)(f) | 19A | 19A
20(2) | (3) | 20(3)
20(2) | 16(5) | 16(5)
20(3) | 19(1)(k) | 19(1)(k)
22(2) | 23 | 23
22(3) | 23 | 23
22(3) | (2) | 22(2)
22(4) | (3) | 22(3)
23(1)(d) | (c)(ii) | 23(1)(c)(ii)
23(2) | (1) | 23(1)
23(2)(b) | (a) | 23(2)(a)
23(3)(a) | (1)(c) | 23(1)(c)
23(3)(b) | 22(3) | 22(3)
23(3)(b) | (1)(c) | 23(1)(c)
23(3)(c) | 22(3) | 22(3)
23(3)(c) | (1) | 23(1)
23A(1)(a) | (2) | 23A(2)
23A(1)(d) | (2) | 23A(2)
23A(4) | (2)(d) | 23A(2)(d)
23A(4) | (e) | 23A(2)(e)
23A(4) | (f) | 23A(2)(f)
23A(4) | (g) | 23A(2)(g)
23A(4) | (h) | 23A(2)(h)
23A(4) | (2)(a) | 23A(2)(a)
23A(4) | (b) | 23A(2)(b)
23A(4) | (c) | 23A(2)(c)
23A(4) | (3) | 23A(3)
23A(5) | (6) | 23A(6)
23A(5)(a) | (2) | 23A(2)
23A(5)(a) | (3) | 23A(3)
23A(5)(b) | (2) | 23A(2)
23A(5)(b) | (3) | 23A(3)
23A(5)(c) | (3) | 23A(3)
23A(6) | (2) | 23A(2)
23A(6) | (3) | 23A(3)
23A(6) | (5) | 23A(5)
23A(7) | (6) | 23A(6)
23A(8) | (6) | 23A(6)
23A(9)(d) | (c) | 23A(9)(c)
23B(1) | (2) | 23B(2)
23B(2) | (1) | 23B(1)
23B(3) | (1) | 23B(1)
23B(4) | (5) | 23B(5)
23B(4) | (3) | 23B(3)
23B(5) | (3) | 23B(3)
23B(5) | (1) | 23B(1)
23B(6) | (3) | 23B(3)
23B(7) | (4) | 23B(4)
23B(8)(c) | (10) | 23B(10)
23B(9) | 37 | 37
23B(9) | (8) | 23B(8)
23B(10) | (8) | 23B(8)
23B(11)(a) | (1) | 23B(1)
23B(11)(a) | (7) | 23B(7)
23B(11)(b) | (8) | 23B(8)
23B(11)(b)(i) | (9)(a) | 23B(9)(a)
23B(11)(b)(ii) | (9)(b) | 23B(9)(b)
24(2) | (1) | 24(1)
24(4) | (1) | 24(1)
24(4)(a) | (3) | 24(3)
27(2) | (1) | 27(1)
27(3) | (2) | 27(2)
27A(1) | 27B | 27B
27B(1) | (2) | 27B(2)
27B(2) | (1) | 27B(1)
27B(3) | (1) | 27B(1)
27B(4) | (1) | 27B(1)
37(2)(h) | 45 | 45
37(3)(f) | 45 | 45
37(4)(f) | 45 | 45
38 | 5 | 5
38 | 8 | 8
38 | 9 | 9
38 | 10 | 10
38 | 11 | 11
39(2) | (1) | 39(1)
40(2) | (1) | 40(1)
41(2) | 23B | 23B
45(2) | (1) | 45(1)
45(2)(da) | 4A | Part4A
45(2)(da) | 27C | 27C
45(2)(f) | 4 | Part4
45(3) | (2)(a)(iii) | 45(2)(a)(iii)
45(3) | (v) | 45(2)(a)(v)
45(3) | (vi) | 45(2)(a)(vi)
45(3) | (vii) | 45(2)(a)(vii)
45(3) | (c) | 45(2)(c)
45(3) | (d) | 45(2)(d)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2 | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(a) | 11 | 11
23A(9)(e) | 11(3) | 11(3)
41(2) | 11 | 11
41(2) | 11A | 11A"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
7A(1) | 49 | 49
7A(2) | 49 | 49
7A(2) | 49A | 49A
7A(2)(a) | 49(1) | 49(1)
7A(2)(b) | 42 | 42
7A(2)(d) | 49A | 49A
7A(2)(d) | 42 | 42
8 | 5 | 5"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
18A(6) | 152 | 152
18A(8)(b) | 4(1) | 4(1)
27D(1)(d) | 210 | 210
27D(2)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
27B(5) | 125(2) | 125(2)
27D(1)(b) | 7 | Part7
27D(1)(d) | 71 | 71
27D(2)(b) | 71 | 71"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

def counts : Counts := ⟨549, 215, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPlanningAct.size + toLandTransportAuthorityOfSingaporeAct.size + toLandAcquisitionAct.size + toCompaniesAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPlanningAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toCompaniesAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.RapidTransitSystemsAct
