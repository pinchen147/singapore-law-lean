import Law
import Tables.PrivateSecurityIndustryAct
import Tables.ImmigrationAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Private Security Industry Act 2007. 2020 Revised Edition. 120 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PrivateSecurityIndustryAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 38(1) | 38(1)
Sch:5 | 1 | Sch:1
Sch:5 | 4 | Sch:4
2(e) | 4(1) | 4(1)
2(e) | 4(2) | 4(2)
2(c) | the Schedule | Sch
4(3) | (2) | 4(2)
5(1) | (2) | 5(2)
5(2)(c) | (a) | 5(1)(a)
5(2)(c) | (e) | 5(1)(e)
5(2)(c) | (1) | 5(1)
6(2) | (1) | 6(1)
7(2) | (1) | 7(1)
8(2) | (1) | 8(1)
8(4) | (3) | 8(3)
9(1)(b) | (a) | 9(1)(a)
9(2)(b) | (a) | 9(2)(a)
9(3) | (1) | 9(1)
9(3) | (2)(b) | 9(2)(b)
9(4) | (2) | 9(2)
10(2) | (1) | 10(1)
11(1)(b) | (2) | 11(2)
11(2)(b)(v) | (i) | 11(2)(b)(i)
11(2)(b)(v) | (ii) | 11(2)(b)(ii)
11(2)(b)(v) | (iii) | 11(2)(b)(iii)
11(2)(b)(v) | (iv) | 11(2)(b)(iv)
11(3) | (1) | 11(1)
11(4) | (1) | 11(1)
11(4) | (3) | 11(3)
11(5) | (1) | 11(1)
11(5) | (2)(b) | 11(2)(b)
11(5) | (2)(b) | 11(2)(b)
11(6) | (1) | 11(1)
11(8) | (1) | 11(1)
11(11) | (1) | 11(1)
12(4) | (1) | 12(1)
12(4) | (2) | 12(2)
12(4) | (3) | 12(3)
12(5)(b) | (a) | 12(5)(a)
12(5)(c) | (3) | 12(3)
12(6) | (5) | 12(5)
14(2) | (1) | 14(1)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
16(4) | (3) | 16(3)
17(1)(b) | (a) | 17(1)(a)
17(2)(b) | (a) | 17(2)(a)
17(3) | (1) | 17(1)
17(3) | (2)(b) | 17(2)(b)
17(4) | (2) | 17(2)
18(1)(i) | (a) | 18(1)(a)
18(1)(i) | (h) | 18(1)(h)
18(1)(j) | (a) | 18(1)(a)
18(1)(j) | (i) | 18(1)(a)(i)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
20(3) | (1) | 20(1)
20(5) | (4) | 20(4)
21(3) | (1) | 21(1)
21(5) | (4) | 21(4)
21(6) | (1) | 21(1)
21(6) | (2) | 21(2)
21(6) | (3) | 21(3)
21(9) | (8) | 21(8)
22(2) | (1) | 22(1)
22(4) | (3)(b) | 22(3)(b)
24(1) | (3) | 24(3)
24(2) | (3) | 24(3)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
24(4) | (1) | 24(1)
24(4) | (2) | 24(2)
24(5) | (3) | 24(3)
24(5)(a) | (7) | 24(7)
24(5)(a) | 26 | 26
24(5)(b) | (a) | 24(5)(a)
24(5)(b) | (7) | 24(7)
24(6) | (5) | 24(5)
24(6) | (a) | 24(5)(a)
24(6) | (7) | 24(7)
24(8) | (7) | 24(7)
24(9) | 26 | 26
24(9) | (1) | 24(1)
24(9) | (2) | 24(2)
24(9) | (7)(a) | 24(7)(a)
24(9) | (b) | 24(7)(b)
24(9) | (4) | 24(4)
24(9) | (8) | 24(8)
24(12) | (11) | 24(11)
25(2) | (1)(b) | 25(1)(b)
26(1)(a) | 11(1) | 11(1)
26(2) | 11(1) | 11(1)
26(3) | 24(1) | 24(1)
26(3) | (2) | 24(2)
26(3) | (7)(a) | 24(7)(a)
26(3) | (b) | 24(7)(b)
26(5) | 24(1) | 24(1)
26(5) | (2) | 24(2)
26(5) | (7)(a) | 24(7)(a)
26(5) | (b) | 24(7)(b)
26A(1) | 26 | 26
26A(2) | 24(5)(a) | 24(5)(a)
26A(2) | (1) | 26A(1)
28(2) | (1) | 28(1)
30(2) | (1) | 30(1)
30(2)(a) | (1)(b) | 30(1)(b)
30(2)(a) | (1)(c) | 30(1)(c)
30(2)(b) | (1)(c) | 30(1)(c)
32(2) | (1) | 32(1)
36(1) | (3) | 36(3)
36(2)(a) | (1) | 36(1)
36(2)(b) | (1) | 36(1)
37(2) | (1) | 37(1)
38(1) | the Schedule | Sch
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
39(2) | (1) | 39(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2 | 2 | 2"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
32(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨441, 120, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toImmigrationAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toImmigrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PrivateSecurityIndustryAct
