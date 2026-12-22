import Law
import Tables.FisheriesAct
import Tables.SaleOfFoodAct
/-! Fisheries Act 1966. 2020 Revised Edition. 8 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FisheriesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(2) | 3(2)
3(5) | (2) | 3(2)
8(3) | (2) | 8(2)
12(2) | (1) | 12(1)
12(3)(a) | (1) | 12(1)
15(2) | (1) | 15(1)
27(2) | (1) | 27(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2 | 3(1) | 3(1)"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

def counts : Counts := ⟨141, 8, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfFoodAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfFoodAct_checked

end Law.FisheriesAct
