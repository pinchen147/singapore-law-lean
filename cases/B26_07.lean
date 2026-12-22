/-!
# As written, one owner's one-dollar loss can block a whole en bloc sale

Land Titles (Strata) Act 1967, s 84A(7), (8).

Assumptions: the objector did not sign and re-filed the objection in the High Court; proceeds are after the
deductions the court allows; no top-up order is made under s 84A(7A); the tests in s 84A(9) are met; no
mortgage is left unpaid. Whole dollars.
-/
namespace B26_07

structure Objector where
  paid : Nat
  proceeds : Nat
  boughtAfterSaleSigned : Bool

/-- s 84A(8)(a) and (c): proceeds below the price paid, unless bought after the sale was signed. -/
def loss (o : Objector) : Prop := o.proceeds < o.paid ∧ o.boughtAfterSaleSigned = false
instance (o : Objector) : Decidable (loss o) := by unfold loss; infer_instance

/-- s 84A(7): the court is to order the sale unless some objector will incur a financial loss. -/
def mustOrder (objectors : List Objector) : Prop := ∀ o ∈ objectors, ¬ loss o

/-- At any price paid, one dollar decides: a dollar short is a loss, breaking even is not. -/
theorem one_dollar (p : Nat) (h : 0 < p) :
    loss ⟨p, p - 1, false⟩ ∧ ¬ loss ⟨p, p, false⟩ := by
  constructor
  · exact ⟨by show p - 1 < p; omega, rfl⟩
  · intro l; exact Nat.lt_irrefl _ l.1

/-- One losing objector is enough, whoever else is in the list. -/
theorem one_is_enough (os : List Objector) (o : Objector) (ho : o ∈ os) (hl : loss o) :
    ¬ mustOrder os := fun h => h o ho hl

/-- An owner who bought after the sale was signed never counts, however large the loss. -/
theorem late_buyer_never_counts (paid proceeds : Nat) : ¬ loss ⟨paid, proceeds, true⟩ := by
  simp [loss]

/-- Paid $1,500,000: proceeds of $1,499,999 lift the duty to order the sale, $1,500,000 do not. -/
theorem example_1500000 :
    ¬ mustOrder [⟨1500000, 1499999, false⟩] ∧ mustOrder [⟨1500000, 1500000, false⟩] ∧
    mustOrder [⟨1500000, 1499999, true⟩] := by
  unfold mustOrder; decide

#print axioms one_dollar
#print axioms one_is_enough
#print axioms late_buyer_never_counts
#print axioms example_1500000
end B26_07
