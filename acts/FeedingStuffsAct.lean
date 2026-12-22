import Law
import Tables.FeedingStuffsAct
import Tables.SaleOfFoodAct
/-! Feeding Stuffs Act 1965. 2020 Revised Edition. 11 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.FeedingStuffsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(2) | 3(2)
2 | 5 | 5
3(5) | (2) | 3(2)
4(5) | (4) | 4(4)
8A(2) | (1)(b) | 8A(1)(b)
8A(3) | (1) | 8A(1)
8A(4) | (1) | 8A(1)
10(1) | 5 | 5
10(2) | 6 | 6
11(2) | (1) | 11(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2 | 3(1) | 3(1)"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

def counts : Counts := ⟨72, 11, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSaleOfFoodAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSaleOfFoodAct_checked

end Law.FeedingStuffsAct
