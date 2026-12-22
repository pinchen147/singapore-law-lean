import Law
import Tables.InfectiousDiseasesAct
import Tables.EnvironmentalPublicHealthAct
import Tables.SaleOfFoodAct
import Tables.TraditionalChineseMedicinePractitionersAct
import Tables.CriminalProcedureCode
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Infectious Diseases Act 1976. 2020 Revised Edition. 334 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InfectiousDiseasesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 70 | 70
Sch2 | 2 | 2
Sch2 | 21A(1) | 21A(1)
Sch2 | (2) | 21A(2)
Sch2 | (3) | 21A(3)
Sch2 | (6) | 21A(6)
Sch2 | 70 | 70
Sch3 | 31(1) | 31(1)
Sch3 | 70 | 70
Sch4 | 46(1) | 46(1)
Sch4 | 70 | 70
2(a)(i) | 5 | 5
2(a)(ii) | 28 | 28
2(a)(ii) | 29 | 29
2(a)(ii) | 33 | 33
2(a)(ii) | 45 | 45
2(b) | Second | Sch2
2(b) | 4 | 4
2(a) | First | Sch1
2(b) | 7 | 7
2(b) | 8 | 8
2(b) | 9 | 9
2(b) | 10 | 10
2(b) | 13 | 13
2(b) | 14 | 14
2(b) | 15 | 15
2(b) | 16 | 16
2(b) | 17 | 17
2(b) | 17A | 17A
2(b) | 19 | 19
2(b) | 55 | 55
2(b) | 57A | 57A
2(b) | 59A | 59A
2(b) | (a) | 2(a)
2(b) | (f) | 2(f)
2(f) | (a) | 2(a)
2(f) | (e) | 2(e)
3(1) | 3 | Part3
3(1) | 4 | Part4
3(1) | 6 | Part6
3(1) | 7A | Part7A
3(1) | 26 | 26
3(1) | 27 | 27
3(1) | 31 | 31
3(1) | 32 | 32
3(1) | 45A | 45A
3(1) | 45B | 45B
3(2) | 5 | Part5
3(2) | 26 | 26
3(2) | 27 | 27
3(2) | 31 | 31
3(2) | 32 | 32
3(2) | 45A | 45A
3(2) | 45B | 45B
3(3) | 3 | Part3
3(4) | 3 | Part3
3(4) | (3) | 3(3)
3(5) | 5 | Part5
3(5) | 5 | Part5
6(3)(b) | (a) | 6(3)(a)
6(3)(b) | (b) | 6(3)(b)
6(6) | (1) | 6(1)
6(6) | (2) | 6(2)
6(6) | (3) | 6(3)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (2)(a)(ii) | 7(2)(a)(ii)
8(2) | (1) | 8(1)
10(2) | (1) | 10(1)
10(3) | (1)(a) | 10(1)(a)
10(4) | (1)(a) | 10(1)(a)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
12(3) | (1) | 12(1)
12(4) | (3) | 12(3)
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
13(3) | (1) | 13(1)
13(4) | (3) | 13(3)
14(2) | (1) | 14(1)
14(3) | (2)(b) | 14(2)(b)
15(3) | (1) | 15(1)
15(3) | (2) | 15(2)
15(4) | (1) | 15(1)
15(4) | (2) | 15(2)
15(5) | (3) | 15(3)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(4) | (2) | 16(2)
17(2) | (1) | 17(1)
17(4) | (3) | 17(3)
17(5) | (3) | 17(3)
17(6) | (3) | 17(3)
17(7) | 15 | 15
17(7) | (6) | 17(6)
17(8) | (3) | 17(3)
17(8) | 55(2) | 55(2)
17(8) | (3) | 55(3)
17(8) | 55(1)(c) | 55(1)(c)
17A(3) | (4) | 17A(4)
17A(3) | (1) | 17A(1)
17A(4) | (1) | 17A(1)
17A(4) | (2) | 17A(2)
17A(5) | (1) | 17A(1)
17A(5) | (2) | 17A(2)
17A(5) | (4) | 17A(4)
17A(6) | (1) | 17A(1)
17A(6) | (2) | 17A(2)
17A(6) | (4) | 17A(4)
17A(6) | (3) | 17A(3)
17A(7) | (2)(b) | 17A(2)(b)
17A(8) | (2) | 17A(2)
17A(8) | (7) | 17A(7)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
18(4) | (2) | 18(2)
18(4) | (1) | 18(1)
18(5) | (4) | 18(4)
18(6) | (1) | 18(1)
18(7) | (6) | 18(6)
18(7) | (1) | 18(1)
19(2) | (1)(a) | 19(1)(a)
19(3) | (7) | 19(7)
19(3) | (1) | 19(1)
19(4) | (1)(a) | 19(1)(a)
19(5) | (3) | 19(3)
19(5) | (1) | 19(1)
19(6) | (5) | 19(5)
19(7) | (1) | 19(1)
19(8) | (7) | 19(7)
19(8) | (1) | 19(1)
19A(1)(c) | (b) | 19A(1)(b)
19A(2) | (1) | 19A(1)
19A(3) | (2) | 19A(2)
19A(3) | (1) | 19A(1)
19A(4) | (3) | 19A(3)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
20(5) | (1) | 20(1)
20(6) | (5) | 20(5)
20(6) | (1) | 20(1)
21(2) | (1) | 21(1)
21(2)(c) | (a) | 21(2)(a)
21(2)(c) | (b) | 21(2)(b)
21(3) | (1) | 21(1)
21(4) | (1) | 21(1)
21(5) | (1) | 21(1)
21(6) | (1) | 21(1)
21(6) | (5) | 21(5)
21A(1) | Second | Sch2
21A(2) | Second | Sch2
21A(2) | (1) | 21A(1)
21A(3) | Second | Sch2
21A(4) | (1) | 21A(1)
21A(4) | (2) | 21A(2)
21A(4) | (3) | 21A(3)
21A(5) | (4) | 21A(4)
21A(5) | (1) | 21A(1)
21A(5) | (2) | 21A(2)
21A(5) | (1) | 21A(1)
21A(5) | (2) | 21A(2)
21A(6) | Second | Sch2
21A(6) | (5)(a) | 21A(5)(a)
21A(7) | (3) | 21A(3)
21B(1)(c) | (a) | 21B(1)(a)
21B(2) | (1)(b) | 21B(1)(b)
21B(2) | (1)(a) | 21B(1)(a)
21B(3) | (1)(c) | 21B(1)(c)
21B(3) | (2) | 21B(2)
21B(4)(a) | (1) | 21B(1)
21B(4)(b) | (3) | 21B(3)
22(2) | (1) | 22(1)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(6) | (2) | 23(2)
24(3) | (1) | 24(1)
25(2) | (1) | 25(1)
25(3) | (1)(a) | 25(1)(a)
25A(2) | (1) | 25A(1)
25A(3) | (4) | 25A(4)
25A(4) | (3) | 25A(3)
25A(5) | (4)(b) | 25A(4)(b)
25A(5) | (c) | 25A(4)(c)
25A(6) | (5) | 25A(5)
25A(7) | (8) | 25A(8)
25A(7) | (10) | 25A(10)
25A(8) | (7) | 25A(7)
25A(8)(b) | 25(1)(a) | 25(1)(a)
25A(8)(c) | (1) | 25A(1)
25A(8)(c) | (3) | 25A(3)
25A(8)(c) | (6) | 25A(6)
25A(8)(c) | 25(1) | 25(1)
25A(9) | (7) | 25A(7)
25A(11) | (10) | 25A(10)
26(2) | (1) | 26(1)
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
31(1)(a) | Third | Sch3
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
34(2) | (1) | 34(1)
34(3) | 33 | 33
35(2) | (1) | 35(1)
37(2) | (1) | 37(1)
39(2) | (1) | 39(1)
40(2) | (1) | 40(1)
42(3) | (2) | 42(2)
43(3) | (1) | 43(1)
43(3) | (2) | 43(2)
43(4) | (1) | 43(1)
43(4) | (2) | 43(2)
45A(2) | (1) | 45A(1)
45B(1) | 17A(1) | 17A(1)
45B(2) | (1) | 45B(1)
46(1) | Fourth | Sch4
47(2) | (1) | 47(1)
47(3) | (1) | 47(1)
47(3) | (2) | 47(2)
47(4) | (1) | 47(1)
47(4) | (2) | 47(2)
51 | 46 | 46
51 | 47 | 47
55(1)(e)(ii) | (i) | 55(1)(e)(i)
55(1)(e)(ii) | (ii) | 55(1)(e)(ii)
55(1)(g) | (5) | 55(5)
55(1)(h) | (6) | 55(6)
55(1)(h) | (7) | 55(7)
55(1)(i) | (g) | 55(1)(g)
55(1)(i) | (h)(i) | 55(1)(h)(i)
55(2) | (1)(c) | 55(1)(c)
55(3)(a) | (2)(b) | 55(2)(b)
55(3)(b) | (2)(b)(i) | 55(2)(b)(i)
55(4) | (1)(e) | 55(1)(e)
55(5) | (1)(g) | 55(1)(g)
55(6) | (1)(h) | 55(1)(h)
55(7) | (1)(h) | 55(1)(h)
55(8) | (1)(d) | 55(1)(d)
55(8) | (e) | 55(1)(e)
55(8) | (f) | 55(1)(f)
55(8) | (g) | 55(1)(g)
55(8) | (i) | 55(1)(i)
55(9) | (1)(e) | 55(1)(e)
55A(1)(a)(ii) | (i) | 55A(1)(a)(i)
55A(1)(a)(ii) | (ii) | 55A(1)(a)(ii)
55A(1)(c) | (b) | 55A(1)(b)
55A(1)(d) | (a) | 55A(1)(a)
55A(1)(d) | (b) | 55A(1)(b)
55A(2) | (1)(a) | 55A(1)(a)
55A(3)(a) | (1) | 55A(1)
55A(4) | (3) | 55A(3)
55A(5) | (1)(a)(i) | 55A(1)(a)(i)
55B(2) | (1)(c) | 55B(1)(c)
56(1) | 11(1) | 11(1)
56(1) | 20(3) | 20(3)
56(1) | 21A(4) | 21A(4)
56(1) | 23(3) | 23(3)
56(1) | 24(3) | 24(3)
56(1) | 55(8) | 55(8)
56(2) | (1) | 56(1)
56(3) | (8) | 56(8)
56(3)(c) | (a) | 56(3)(a)
56(3)(c) | (b) | 56(3)(b)
56(4) | (3)(a) | 56(3)(a)
56(4) | (b) | 56(3)(b)
56(5) | (2) | 56(2)
56(6) | (5) | 56(5)
56(7) | (3) | 56(3)
56(8) | (3) | 56(3)
56(9) | (8) | 56(8)
57(3) | (1) | 57(1)
57(3) | (2) | 57(2)
57A(1) | (2) | 57A(2)
57A(2) | (1)(a) | 57A(1)(a)
57A(3) | (1)(a) | 57A(1)(a)
57A(4)(a) | (2) | 57A(2)
57A(4)(b) | (3) | 57A(3)
57B(2) | (1) | 57B(1)
57B(3) | (1) | 57B(1)
57B(4)(a) | (2) | 57B(2)
57B(4)(b) | (3) | 57B(3)
58(2) | (1) | 58(1)
59A(2) | (1) | 59A(1)
59A(4) | (3) | 59A(3)
59A(5)(c) | (a) | 59A(5)(a)
59A(5)(c) | (b) | 59A(5)(b)
59A(7)(a) | (3) | 59A(3)
59A(7)(b) | (5) | 59A(5)
59A(7)(c) | (5) | 59A(5)
59A(8) | (1) | 59A(1)
59A(8)(a) | (3)(b) | 59A(3)(b)
59A(8)(b) | (a) | 59A(8)(a)
61 | 60 | 60
67 | 17A(7) | 17A(7)
67A(b) | 57B | 57B
67B(3) | (2) | 67B(2)
67B(5) | (2) | 67B(2)
67C(3) | (2) | 67C(2)
67C(5) | (2) | 67C(2)
68(1) | (2) | 68(2)
68(1) | (3) | 68(3)
68(1) | 73 | 73
68(1) | (4) | 68(4)
68(2) | 28 | 28
68(2) | 29 | 29
68(2) | 33 | 33
68(2) | 37 | 37
68(2) | 40 | 40
68(2) | 45 | 45
68(2) | 73 | 73
68(2) | (4) | 68(4)
68(3) | 38 | 38
68(3) | 39 | 39
68(3) | 73 | 73
68(3) | (4) | 68(4)
68(4) | (1) | 68(1)
68(4) | (2) | 68(2)
68(4) | (3) | 68(3)
73(2) | (1) | 73(1)
73(4)(a) | 6 | 6
73(4)(b) | 21B | 21B"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2(b) | 3(1) | 3(1)"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2(b) | 3(1) | 3(1)"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- To Traditional Chinese Medicine Practitioners Act 2000. -/
noncomputable def toTraditionalChineseMedicinePractitionersAct : Tree Ref := refs% "
10(5)(e) | 14 | 14"

theorem toTraditionalChineseMedicinePractitionersAct_checked : Checked provisions TraditionalChineseMedicinePractitionersAct.provisions toTraditionalChineseMedicinePractitionersAct .nil :=
  checked TraditionalChineseMedicinePractitionersAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
25(1)(c) | 22 | 22
25(1)(c) | 424 | 424
55B(1)(a) | 364(1) | 364(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
67B(4)(a) | 5 | Chap5
67B(4)(a) | 5A | Chap5A
67C(4)(a) | 5 | Chap5
67C(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
67B(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨695, 334, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnvironmentalPublicHealthAct.size + toSaleOfFoodAct.size + toTraditionalChineseMedicinePractitionersAct.size + toCriminalProcedureCode.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toSaleOfFoodAct_checked
#print axioms toTraditionalChineseMedicinePractitionersAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.InfectiousDiseasesAct
