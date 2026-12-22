import Law
import Tables.GoodSamaritanFoodDonationAct2024
import Tables.SaleOfFoodAct
/-! Good Samaritan Food Donation Act 2024. Act 26 of 2024. 3 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GoodSamaritanFoodDonationAct2024

/-- To Sale of Food Act 1973. -/
noncomputable def toSaleOfFoodAct : Tree Ref := refs% "
2(e) | 2C | 2C
2(e) | 2D | 2D"

theorem toSaleOfFoodAct_checked : Checked provisions SaleOfFoodAct.provisions toSaleOfFoodAct .nil :=
  checked SaleOfFoodAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
5(1) | 4 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨23, 2, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, toSaleOfFoodAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms toSaleOfFoodAct_checked

end Law.GoodSamaritanFoodDonationAct2024
