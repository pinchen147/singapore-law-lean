import Law
import Tables.ArmsAndExplosivesAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Arms and Explosives Act 1913. 2020 Revised Edition. 70 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ArmsAndExplosivesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 45 | 45
Sch2 | 2(1) | 2(1)
Sch2 | 45 | 45
2(1)(c) | 19(1) | 19(1)
2(1)(c) | 21B(1) | 21B(1)
2(1)(c) | First | Sch1
2(1)(c) | 10(1)(a) | 10(1)(a)
2(1)(c) | Second | Sch2
2(1)(c) | 4 | 4
3(1) | (3) | 3(3)
3(3) | 5 | 5
3(3) | 8 | 8
3(3) | 8 | 8
3(3)(b) | (1) | 3(1)
3(3)(c) | (1)(f) | 3(1)(f)
3(3)(d) | (1)(g) | 3(1)(g)
5(2) | (1) | 5(1)
6(1) | (2) | 6(2)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(4) | 7 | 7
6(4)(b) | (2)(b) | 6(2)(b)
7(1) | (2) | 7(2)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | 5 | 5
8(1) | 6 | 6
8(1) | 7 | 7
8(2) | (1) | 8(1)
8(2) | 46(1) | 46(1)
8(2) | (1) | 8(1)
12(1)(a) | 9 | 9
12(1)(b) | 10 | 10
12(1)(b) | 11 | 11
12(2) | (1) | 12(1)
12(3) | 3(1)(f) | 3(1)(f)
12(3)(a) | 9 | 9
12(3)(b) | 10 | 10
12(3)(b) | 11 | 11
13(5) | (4) | 13(4)
13(6) | (1)(a) | 13(1)(a)
17(2) | (1) | 17(1)
18(2) | (1) | 18(1)
19(3) | 17 | 17
19(4) | (3) | 19(3)
21A(2) | (1) | 21A(1)
21D(1)(b) | 21E | 21E
21D(2) | (1) | 21D(1)
32 | 10 | 10
32 | 11 | 11
32 | 13 | 13
32 | 21A | 21A
32 | 21D | 21D
32 | 22 | 22
32 | 24 | 24
32 | 25 | 25
32 | 26 | 26
32 | 27(2) | 27(2)
32 | 30 | 30
36(2) | (1) | 36(1)
37(1) | 36 | 36
37(2) | (1) | 37(1)
40(1) | 9 | 9
40(1) | 10 | 10
40(1) | 11 | 11
44A(2) | (1) | 44A(1)
45 | First | Sch1
45 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(c) | 4(1) | 4(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨321, 70, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.ArmsAndExplosivesAct
