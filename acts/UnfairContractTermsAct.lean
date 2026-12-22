import Law
import Tables.UnfairContractTermsAct
import Tables.SaleOfGoodsAct
import Tables.HirePurchaseAct
import Tables.SupplyOfGoodsAct
import Tables.MisrepresentationAct
/-! Unfair Contract Terms Act 1977. 2020 Revised Edition. 59 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.UnfairContractTermsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 1(2) | 1(2)
Sch1:1 | 2 | 2
Sch1:1 | 4 | 4
Sch1:2 | 2(1) | 2(1)
Sch1:2(c) | 2 | 2
Sch1:2(c) | 4 | 4
Sch1:2(c) | 7 | 7
Sch1:3(b) | 2(2) | 2(2)
Sch1:3(b) | 3 | 3
Sch1:3(b) | 4 | 4
Sch1:4 | (1) | 2(1)
Sch1:4 | (2) | 2(2)
Sch1:4 | 2 | 2
Sch2 | 11(2) | 11(2)
Sch2 | 6(3) | 6(3)
Sch2 | 7(3) | 7(3)
Sch2 | (4) | 7(4)
1(2) | 3 | Part3
1(2) | 2 | 2
1(2) | 4 | 4
1(2) | 7 | 7
1(2) | First | Sch1
1(3) | 2 | 2
1(3) | 7 | 7
1(3) | 6(4) | 6(4)
6(3) | (2) | 6(2)
6(4) | 1(3) | 1(3)
7(1) | (2) | 7(2)
7(1) | (4) | 7(4)
7(4)(b) | (3A) | 7(3A)
11(2) | 6 | 6
11(2) | Second | Sch2
11(4) | (2) | 11(2)
12(1)(c) | 7 | 7
13(1)(c) | 2 | 2
13(1)(c) | 5 | 5
13(1)(c) | 7 | 7
14 | 1(1) | 1(1)
26(1) | (3) | 26(3)
26(2) | 3 | 3
26(2) | 4 | 4
26(3) | (4) | 26(4)
26(4) | (3) | 26(3)
27(1) | 2 | 2
27(1) | 7 | 7
29(2) | 1 | Part1"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Sale of Goods Act 1979. -/
noncomputable def toSaleOfGoodsAct : Tree Ref := refs% "
6(1)(a) | 12 | 12
6(2)(a) | 13 | 13
6(2)(a) | 14 | 14
6(2)(a) | 15 | 15"

theorem toSaleOfGoodsAct_checked : Checked provisions SaleOfGoodsAct.provisions toSaleOfGoodsAct .nil :=
  checked SaleOfGoodsAct.sorted (by decide +kernel)

/-- To Hire-Purchase Act 1969. -/
noncomputable def toHirePurchaseAct : Tree Ref := refs% "
6(1)(b) | 6 | 6
6(2)(b) | 6A | 6A
6(2)(b) | 6B | 6B
6(2)(b) | 6C | 6C"

theorem toHirePurchaseAct_checked : Checked provisions HirePurchaseAct.provisions toHirePurchaseAct .nil :=
  checked HirePurchaseAct.sorted (by decide +kernel)

/-- To Supply of Goods Act 1982. -/
noncomputable def toSupplyOfGoodsAct : Tree Ref := refs% "
7(3A) | 2 | 2"

theorem toSupplyOfGoodsAct_checked : Checked provisions SupplyOfGoodsAct.provisions toSupplyOfGoodsAct .nil :=
  checked SupplyOfGoodsAct.sorted (by decide +kernel)

/-- To Misrepresentation Act 1967. -/
noncomputable def toMisrepresentationAct : Tree Ref := refs% "
11(1) | 3 | 3"

theorem toMisrepresentationAct_checked : Checked provisions MisrepresentationAct.provisions toMisrepresentationAct .nil :=
  checked MisrepresentationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
14 | 15 | unusedNumber
14 | 25 | unusedNumber
30(2) | 5 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨127, 56, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfGoodsAct.size + toHirePurchaseAct.size + toSupplyOfGoodsAct.size + toMisrepresentationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfGoodsAct_checked
#print axioms toHirePurchaseAct_checked
#print axioms toSupplyOfGoodsAct_checked
#print axioms toMisrepresentationAct_checked

end Law.UnfairContractTermsAct
