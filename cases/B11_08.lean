/-!
# A creditor's fine for wronging a bankrupt's estate can end up with the bankrupt

Provisions: Insolvency, Restructuring and Dissolution Act 2018, ss 313(4), 313(5) and 391(1).

Assumptions: the fine is imposed and paid; `claims` is everything s 391(1) puts first (creditors in full,
interest, costs); no court order holds the surplus back under s 391(2). Whole dollars.
-/
namespace B11_08

/-- s 391(1): the bankrupt is entitled to any surplus after all claims are paid. -/
def surplus (estate claims : Nat) : Nat := estate - claims

/-- s 313(5): the fine is deemed to be part of the property of the bankrupt. -/
def estateAfterFine (estate fine : Nat) : Nat := estate + fine

/-- If the estate already covers every claim, the bankrupt gets the whole fine. -/
theorem solvent_estate_keeps_it_all (estate claims fine : Nat) (h : claims ≤ estate) :
    surplus (estateAfterFine estate fine) claims = surplus estate claims + fine := by
  simp only [surplus, estateAfterFine]; omega

/-- Otherwise creditors are topped up first and the bankrupt gets what is left of the fine. -/
theorem short_estate_gets_the_rest (estate claims fine : Nat) (h : estate ≤ claims) :
    surplus (estateAfterFine estate fine) claims = fine - (claims - estate) := by
  simp only [surplus, estateAfterFine]; omega

/-- Claims $100,000, estate $95,000, fine $15,000 (the s 313(4) maximum): $10,000 for the bankrupt. -/
theorem example_10k :
    surplus 95000 100000 = 0 ∧ surplus (estateAfterFine 95000 15000) 100000 = 10000 := by decide

#print axioms solvent_estate_keeps_it_all
#print axioms short_estate_gets_the_rest
#print axioms example_10k

end B11_08
