/-!
# Pay a penalty and unapproved building can count as never breaking the approval law

Provisions: Building Control Act 1989, s 20(1) (no approved plans: up to $200,000), s 21(1) (sum of up to 10 times the
plan fees) and s 21(5) (deemed carried out without contravening s 20).

Assumptions: the Commissioner chooses to require the sum and accepts it before any conviction; daily fines, other
offences and demolition orders are left out. Whole dollars.
-/
namespace B23_14

structure Works where
  plansApproved : Bool
  penaltyAccepted : Bool
  planFees : Nat

/-- s 20(1) read with the deeming words of s 21(5). -/
def contravenes20 (w : Works) : Bool := !w.plansApproved && !w.penaltyAccepted

/-- The most a court can fine under s 20(1)(c). -/
def maxCourtFine (w : Works) : Nat := if contravenes20 w then 200000 else 0

/-- s 21(1): the most the Commissioner can ask for. -/
def maxPenalty (w : Works) : Nat := 10 * w.planFees

theorem payment_works_as_well_as_approval (w : Works) :
    contravenes20 { w with penaltyAccepted := true } = contravenes20 { w with plansApproved := true } := by
  simp [contravenes20]

theorem no_fine_left_after_acceptance (w : Works) (h : w.penaltyAccepted = true) : maxCourtFine w = 0 := by
  simp [maxCourtFine, contravenes20, h]

theorem cheaper_than_court_when_fees_under_20000 (w : Works) (h1 : w.plansApproved = false)
    (h2 : w.penaltyAccepted = false) : maxPenalty w < maxCourtFine w ↔ w.planFees < 20000 := by
  have : contravenes20 w = true := by simp [contravenes20, h1, h2]
  simp only [maxPenalty, maxCourtFine, this, ite_true]; omega

/-- Fees of $1,000: pay at most $10,000 instead of facing $200,000. -/
theorem thousand_dollar_fees : maxPenalty ⟨false, false, 1000⟩ = 10000 ∧
    maxCourtFine ⟨false, false, 1000⟩ = 200000 ∧ maxCourtFine ⟨false, true, 1000⟩ = 0 := by decide

#print axioms payment_works_as_well_as_approval
#print axioms no_fine_left_after_acceptance
#print axioms cheaper_than_court_when_fees_under_20000
#print axioms thousand_dollar_fees
end B23_14
