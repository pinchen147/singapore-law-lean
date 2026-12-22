import Law
import Tables.FrustratedContractsAct
import Tables.SaleOfGoodsAct
/-! Frustrated Contracts Act 1959. 2020 Revised Edition. 10 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FrustratedContractsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 3 | 3
2(2) | (3) | 2(3)
2(3) | (2) | 2(2)
2(4) | (2) | 2(2)
2(4)(a) | (3) | 2(3)
2(7) | (4) | 2(4)
3(3) | 2 | 2
3(4) | 2 | 2
3(5)(b) | 2(6) | 2(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Sale of Goods Act 1979. -/
noncomputable def toSaleOfGoodsAct : Tree Ref := refs% "
3(5)(c) | 7 | 7"

theorem toSaleOfGoodsAct_checked : Checked provisions SaleOfGoodsAct.provisions toSaleOfGoodsAct .nil :=
  checked SaleOfGoodsAct.sorted (by decide +kernel)

def counts : Counts := ⟨20, 10, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfGoodsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfGoodsAct_checked

end Law.FrustratedContractsAct
