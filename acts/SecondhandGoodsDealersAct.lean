import Law
import Tables.SecondhandGoodsDealersAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Secondhand Goods Dealers Act 2007. 2020 Revised Edition. 39 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SecondhandGoodsDealersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
2(1) | the Schedule | Sch
2(1) | 5 | 5
2(1) | 3 | 3
4(1) | 5 | 5
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
5(3) | (2) | 5(2)
5(4) | (3) | 5(3)
5(6) | (1) | 5(1)
5(6) | (5) | 5(5)
7(2) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4) | (1) | 8(1)
8(4) | (3) | 8(3)
8(5) | (3) | 8(3)
8(6) | (1) | 8(1)
9(1) | 8(5) | 8(5)
9(2) | (1) | 9(1)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(5)(a) | (2) | 10(2)
10(5)(a) | (3) | 10(3)
10(5)(a) | (4) | 10(4)
10(5)(b) | (2) | 10(2)
10(5)(b) | (3) | 10(3)
10(5)(b) | (4) | 10(4)
11(2) | (1) | 11(1)
11(3) | (2)(a) | 11(2)(a)
12(4) | (1) | 12(1)
12(4) | (2) | 12(2)
13(2) | (1) | 13(1)
14(3) | (1) | 14(1)
15(2) | (1) | 15(1)
21 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
14(1) | 17 | Chap17"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
15(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨148, 39, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.SecondhandGoodsDealersAct
