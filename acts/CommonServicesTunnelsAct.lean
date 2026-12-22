import Law
import Tables.CommonServicesTunnelsAct
import Tables.BuildingControlAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Common Services Tunnels Act 2018. 2020 Revised Edition. 92 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommonServicesTunnelsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(d) | 5(1) | 5(1)
2(1)(d) | 9(7) | 9(7)
2(1)(d) | 6 | 6
2(1)(a) | 4 | 4
2(1)(b) | 4 | 4
4(2) | (1) | 4(1)
4(2)(b) | (a) | 4(2)(a)
4(3) | (1) | 4(1)
5(3) | (1) | 5(1)
5(4) | (1)(b) | 5(1)(b)
6(3) | (1) | 6(1)
7(1)(a) | 6(1) | 6(1)
7(1)(b) | 6(1) | 6(1)
7(2) | (1)(b) | 7(1)(b)
8(1) | 6(1) | 6(1)
8(1) | 7(1)(b) | 7(1)(b)
8(2) | (1) | 8(1)
8(3) | (2)(b) | 8(2)(b)
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
9(3)(b) | 22 | 22
9(4)(a) | (1) | 9(1)
9(7)(b)(v) | (iii) | 9(7)(b)(iii)
9(7)(b)(v) | (iv) | 9(7)(b)(iv)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(3)(a) | (2) | 10(2)
10(4)(a) | (3)(a) | 10(3)(a)
10(4)(a) | (2) | 10(2)
10(4)(b) | (3)(b) | 10(3)(b)
10(5) | (1) | 10(1)
10(5) | (2) | 10(2)
10(6)(a) | (1) | 10(1)
10(6)(c) | (1) | 10(1)
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
11(4) | (1) | 11(1)
11(4) | (2) | 11(2)
11(5) | (2) | 11(2)
11(5) | (4) | 11(4)
11(6) | (5) | 11(5)
11(6) | (2) | 11(2)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
12(4) | (2) | 12(2)
12(5) | (1) | 12(1)
12(5) | (2) | 12(2)
12(6) | (5)(b) | 12(5)(b)
12(6) | (c) | 12(5)(c)
12(6) | (8) | 12(8)
12(7) | (6) | 12(6)
12(7) | (5)(b) | 12(5)(b)
12(7) | (c) | 12(5)(c)
12(8) | (1) | 12(1)
12(8) | (2) | 12(2)
12(8) | (5) | 12(5)
12(9)(a) | (1) | 12(1)
12(9)(b) | (1) | 12(1)
13(1) | 12 | 12
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(5)(a) | (1) | 13(1)
13(5)(b) | (3) | 13(3)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
16(3) | (2) | 16(2)
16(5) | (2) | 16(2)
17(3) | (2) | 17(2)
17(5) | (2) | 17(2)
18(1) | 4 | Part4
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
20(1)(a) | 10(1) | 10(1)
20(1)(a) | 12(1) | 12(1)
20(1)(a) | 13(1) | 13(1)
20(1)(b) | 10(2) | 10(2)
20(1)(b) | 11(2) | 11(2)
20(1)(b) | 12(5) | 12(5)
20(1)(c) | 12(2) | 12(2)
20(1)(c) | 13(3) | 13(3)
20(2) | (1) | 20(1)
21(1) | 20 | 20
21(2) | 20 | 20
21(2) | (1) | 21(1)
25(2) | (1) | 25(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
12(9)(a) | 2(1) | 2(1)"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
16(4)(a) | 5 | Chap5
16(4)(a) | 5A | Chap5A
17(4)(a) | 5 | Chap5
17(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
16(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨288, 92, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingControlAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingControlAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.CommonServicesTunnelsAct
