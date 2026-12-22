import Law
import Tables.ResourceSustainabilityAct
import Tables.EnvironmentalPublicHealthAct
import Tables.LandTitlesStrataAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Resource Sustainability Act 2019. 2020 Revised Edition. 174 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ResourceSustainabilityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 51 | 51
Sch:1 | 7 | 7
1(2) | 5 | Part5
2(1) | 5(2) | 5(2)
2(1) | 29 | 29
2(1)(c) | the Schedule | Sch
4(1) | (2) | 4(2)
7(1) | 9(2) | 9(2)
7(1) | 12(2) | 12(2)
7(1) | 6 | 6
7(2) | (3) | 7(3)
8(1) | 9(2) | 9(2)
8(2) | (1) | 8(1)
9(1) | (2) | 9(2)
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
9(4) | (2) | 9(2)
10(1) | 9(2) | 9(2)
10(2) | 9(2) | 9(2)
10(4) | (3) | 10(3)
10(5) | (3) | 10(3)
10(6) | (3) | 10(3)
10(6) | (5) | 10(5)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
13(2) | (1)(a) | 13(1)(a)
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
13(4)(a) | (1)(b) | 13(1)(b)
13(4)(b) | (2) | 13(2)
13(5) | (4)(a) | 13(4)(a)
13(5) | (b) | 13(4)(b)
13(7) | (6) | 13(6)
13(8) | (6) | 13(6)
14(1)(b) | 12(2)(a) | 12(2)(a)
14(2) | (1) | 14(1)
14(2)(a) | (1) | 14(1)
14(3) | (2) | 14(2)
14(5) | (4) | 14(4)
14(6) | (4) | 14(4)
15(2)(b) | 12(2)(a) | 12(2)(a)
15(3) | (2) | 15(2)
15(5) | (4) | 15(4)
15(6) | (4) | 15(4)
16(2) | (1)(b) | 16(1)(b)
16(3) | (1) | 16(1)
16(3)(a) | (1)(a) | 16(1)(a)
16(3)(a) | (b) | 16(1)(b)
16(3)(b)(ii) | (1)(a) | 16(1)(a)
16(3)(b)(ii) | (b) | 16(1)(b)
16(4) | (1) | 16(1)
17(1) | 13 | 13
17(1) | 14 | 14
17(1) | 15 | 15
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(4)(c) | 16(1)(b) | 16(1)(b)
18(1)(b) | 13 | 13
18(2) | (1) | 18(1)
18(2)(a) | (1) | 18(1)
18(2)(b) | (1) | 18(1)
18(2)(c) | (1) | 18(1)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(4) | (3) | 18(3)
18(5) | (3) | 18(3)
19(2)(b)(ii) | (i) | 19(2)(b)(i)
19(2)(b)(ii) | (i) | 19(2)(b)(i)
19(2)(b)(iv) | (b)(i) | 19(2)(b)(i)
19(2)(b)(iv) | (b)(iii) | 19(2)(b)(iii)
20(3) | (1) | 20(1)
20(3)(b) | (1) | 20(1)
20(4) | (1) | 20(1)
20(5) | (4) | 20(4)
20(6) | (4) | 20(4)
21(1) | 20 | 20
21(2) | 52 | 52
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(4) | (3) | 21(3)
21(5) | (3) | 21(3)
22(1) | 52 | 52
22(3) | (2) | 22(2)
22(4) | (3) | 22(3)
22(5) | (3) | 22(3)
23(1) | 52 | 52
23(2) | (1) | 23(1)
23(2)(a) | (1) | 23(1)
23(2)(b) | (a) | 23(2)(a)
23(2)(b) | (1) | 23(1)
23(2)(c) | (1) | 23(1)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(4) | (3) | 23(3)
23(5) | (3) | 23(3)
25(1)(a) | 26(1) | 26(1)
25(2) | (1) | 25(1)
26(2) | (1) | 26(1)
26(3) | (2) | 26(2)
26(4) | (2) | 26(2)
27(1) | 26(1) | 26(1)
27(3) | (1) | 27(1)
27(3) | (2) | 27(2)
27(4) | (3) | 27(3)
27(5) | (3) | 27(3)
28(2) | (1) | 28(1)
28(3) | (2) | 28(2)
28(4) | (2) | 28(2)
29(3) | (2) | 29(2)
30(5) | (4) | 30(4)
31(2) | (1) | 31(1)
31(4)(a) | (3) | 31(3)
31(4)(b) | 45 | 45
32(2) | (1) | 32(1)
32(2) | 31(1) | 31(1)
32(3) | (2) | 32(2)
32(4) | (2) | 32(2)
32(5) | (4) | 32(4)
32(5) | (2) | 32(2)
34(1) | 52 | 52
34(2)(a) | (1) | 34(1)
34(2)(b) | (a) | 34(2)(a)
34(2)(c) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | (2) | 34(2)
34(4) | (3) | 34(3)
34(5) | (3) | 34(3)
36(1)(a) | 43(4)(c) | 43(4)(c)
36(1)(b) | 43(4)(c) | 43(4)(c)
36(2) | (1)(a) | 36(1)(a)
36(3) | (2) | 36(2)
36(4) | (2) | 36(2)
37(b) | 38 | 38
37(b) | 39 | 39
37(b) | 40 | 40
38(1) | 37 | 37
38(2) | (1) | 38(1)
38(2)(b) | (a) | 38(2)(a)
39(1) | 38 | 38
39(2)(a) | (1) | 39(1)
39(4) | (1) | 39(1)
40(1) | 37 | 37
40(2) | (1) | 40(1)
40(3) | (2) | 40(2)
42(2) | (1) | 42(1)
43(2)(b)(ii) | (i) | 43(2)(b)(i)
43(2)(c) | (3) | 43(3)
43(3) | (2)(b) | 43(2)(b)
43(4) | (2) | 43(2)
43(5) | (2)(a) | 43(2)(a)
45(2) | 44 | 44
45(2) | (1) | 45(1)
46(3) | (2) | 46(2)
46(5) | (2) | 46(2)
47(3) | (2) | 47(2)
47(5) | (2) | 47(2)
48(5) | (1) | 48(1)
51(1) | the Schedule | Sch
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
52(2) | (1) | 52(1)
52(2)(e) | 15 | 15"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2(1) | 23(1) | 23(1)
2(1) | 31 | 31
16(1) | 31 | 31
24(1)(b)(ii) | 23 | 23"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Land Titles (Strata) Act 1967. -/
noncomputable def toLandTitlesStrataAct : Tree Ref := refs% "
24(1)(b)(ii) | 3(1) | 3(1)
24(1)(d) | 3(1) | 3(1)"

theorem toLandTitlesStrataAct_checked : Checked provisions LandTitlesStrataAct.provisions toLandTitlesStrataAct .nil :=
  checked LandTitlesStrataAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
46(4)(a) | 5 | Chap5
46(4)(a) | 5A | Chap5A
47(4)(a) | 5 | Chap5
47(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
46(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨517, 174, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnvironmentalPublicHealthAct.size + toLandTitlesStrataAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toLandTitlesStrataAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.ResourceSustainabilityAct
