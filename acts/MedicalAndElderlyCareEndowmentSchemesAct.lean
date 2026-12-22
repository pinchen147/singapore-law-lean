import Law
import Tables.MedicalAndElderlyCareEndowmentSchemesAct
/-! Medical and Elderly Care Endowment Schemes Act 2000. 2020 Revised Edition. 71 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MedicalAndElderlyCareEndowmentSchemesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 6(3) | 6(3)
2(1) | 8 | 8
2(1) | 23(5)(a) | 23(5)(a)
2(1) | 23(5)(a) | 23(5)(a)
2(1) | 6 | 6
2(1) | 18(1) | 18(1)
2(1) | 15 | 15
2(1) | 10 | 10
2(1) | 14 | 14
2(1)(c) | 3 | Part3
2(3) | 3(2)(c) | 3(2)(c)
2(3) | 18(1)(c) | 18(1)(c)
6(3) | The Schedule | Sch
9(2) | 5 | 5
9(3) | 5 | 5
10(1) | 5 | 5
10(2) | 5 | 5
11(1) | 17 | 17
11(2) | (1) | 11(1)
12(2) | 17 | 17
14(2) | (1) | 14(1)
14(2) | 15 | 15
14(3) | (1) | 14(1)
15(2) | (1) | 15(1)
16 | 15 | 15
17(1) | 15 | 15
17(2) | 7(2) | 7(2)
17(4) | (1) | 17(1)
17(4) | 7(2) | 7(2)
17(5) | (4) | 17(4)
17(5) | 15 | 15
23(2) | (1) | 23(1)
24(a) | 25 | 25
24(b) | 23(6) | 23(6)
25(1)(d) | 31(3) | 31(3)
25(1)(d) | (5) | 31(5)
25(3) | (2) | 25(2)
25(4)(a) | (2) | 25(2)
25(4)(b) | (3) | 25(3)
26(3) | (1) | 26(1)
26(5) | (4) | 26(4)
27(2) | (1) | 27(1)
28(2) | (1) | 28(1)
29(1) | 31(1) | 31(1)
29(1) | 27 | 27
29(2) | (1) | 29(1)
29(3) | (2) | 29(2)
29(4)(a) | (2) | 29(2)
29(4)(b) | (3) | 29(3)
29(5) | 25 | 25
30(2) | 29(1)(d) | 29(1)(d)
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
31(3) | (1) | 31(1)
31(3) | (2) | 31(2)
31(5) | (4) | 31(4)
32(1) | (2) | 32(2)
32(1)(f)(i) | (2) | 32(2)
32(2) | (1) | 32(1)
37(2) | (1)(b) | 37(1)(b)
38(2) | (1) | 38(1)
40(2) | 32(1) | 32(1)
43(2) | (1) | 43(1)
43(3) | (2)(c) | 43(2)(c)
47(2) | 7 | 7
47(3) | 14 | 14
47(4) | 10 | 10
47(5) | 6 | 6"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
47(2) | 9 | earlierLaw
47(3) | 12 | earlierLaw
47(4) | 11 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨293, 68, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.MedicalAndElderlyCareEndowmentSchemesAct
