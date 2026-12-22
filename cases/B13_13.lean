/-!
# A knowing lie to CareShield Life can carry a $0 penalty under its own Act

Provision: CareShield Life and Long-Term Care Act 2019, s 48(2), (3) and (4).

Assumptions: the offender is convicted under s 48(1) and only this Act is applied. The penalty is a
maximum (Interpretation Act 1965, s 41). Money in dollars.
-/
namespace B13_13

/-- s 48(4): premium undercharged and benefit overpaid because of the lie, actual or hypothetical. -/
structure Effect where
  undercharged : Nat
  overpaid : Nat

def relevantAmount (e : Effect) : Nat := e.undercharged + e.overpaid

/-- s 48(2): the most that can be imposed, and the whole punishment for a knowing falsehood without proof of intent to gain. -/
def plainPenalty (individual : Bool) (e : Effect) : Nat :=
  if individual then relevantAmount e else 5 * relevantAmount e

/-- s 48(3): the most money payable when intent to gain is proved (individuals also risk 12 months). -/
def intentMaximum (individual : Bool) (e : Effect) : Nat :=
  if individual then 5000 + 2 * relevantAmount e else 10000 + 4 * relevantAmount e

/-- The penalty is zero exactly when the lie moved no money, for individuals and companies alike. -/
theorem zero_iff_no_money (i : Bool) (e : Effect) :
    plainPenalty i e = 0 ↔ e.undercharged = 0 ∧ e.overpaid = 0 := by
  cases i <;> simp only [plainPenalty, relevantAmount] <;> simp <;> omega

/-- For an individual, proof of intent always raises the ceiling by at least $5,000. -/
theorem intent_adds_at_least_5000 (e : Effect) :
    plainPenalty true e + 5000 ≤ intentMaximum true e := by
  simp only [plainPenalty, intentMaximum, relevantAmount]; simp; omega

/-- Full premium paid, no claim yet: penalty $0, against a ceiling of $5,000 with intent. -/
theorem example_no_claim :
    plainPenalty true ⟨0, 0⟩ = 0 ∧ plainPenalty false ⟨0, 0⟩ = 0 ∧ intentMaximum true ⟨0, 0⟩ = 5000 := by
  decide

#print axioms zero_iff_no_money
#print axioms intent_adds_at_least_5000
#print axioms example_no_claim
end B13_13
