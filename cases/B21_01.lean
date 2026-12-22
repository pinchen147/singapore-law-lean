/-!
# Dodging a haircut bill: up to 10 years. Simple theft of nuclear material: up to 5

Provisions: Penal Code 1871, s 420A(1), (2) (obtaining services dishonestly), s 379 (theft); Radiation Protection
Act 2007, s 30(1) and Second Schedule, item 1 (substituted term where the thing stolen is nuclear material).

Assumptions: simple theft under s 379 only, not theft in a building or by an employee; the customer acts
dishonestly; only the maximum jail terms of these sections are compared. Terms are in years, money in cents.
-/
namespace B21_01

/-- A service made available on the basis of payment, and what the customer paid and meant to pay. -/
structure Service where
  price : Nat
  paid : Nat
  dishonest : Bool
  knewPaymentExpected : Bool
  meantNotToPayInFull : Bool

/-- s 420A(1): dishonestly obtaining a paid service, without full payment, knowing payment is expected and
meaning not to pay in full. -/
def obtainsServices (s : Service) : Bool :=
  s.dishonest && decide (s.paid < s.price) && s.knewPaymentExpected && s.meantNotToPayInFull

/-- s 420A(2): up to 10 years. The price is not a factor. -/
def servicesMax (s : Service) : Nat := if obtainsServices s then 10 else 0

/-- A thing stolen by simple theft. -/
structure Theft where
  value : Nat
  nuclear : Bool
  knewNuclear : Bool

/-- s 379: up to 3 years. If the thing is nuclear material and the thief knew it, item 1 of the Second Schedule to
the Radiation Protection Act puts 5 years in place of 3. The value is not a factor. -/
def theftMax (t : Theft) : Nat := if t.nuclear && t.knewNuclear then 5 else 3

theorem no_simple_theft_exceeds_five (t : Theft) : theftMax t ≤ 5 := by
  unfold theftMax; split <;> omega

theorem any_dodged_bill_beats_any_simple_theft (s : Service) (t : Theft) (h : obtainsServices s = true) :
    servicesMax s > theftMax t := by
  have := no_simple_theft_exceeds_five t
  simp only [servicesMax, h, ite_true]; omega

/-- A $30 haircut never paid for; a $1,000,000 watch; nuclear material known to be so. -/
theorem example_numbers :
    servicesMax ⟨3000, 0, true, true, true⟩ = 10 ∧ theftMax ⟨100000000, false, false⟩ = 3 ∧
    theftMax ⟨0, true, true⟩ = 5 := by decide

#print axioms no_simple_theft_exceeds_five
#print axioms any_dodged_bill_beats_any_simple_theft
#print axioms example_numbers
end B21_01
