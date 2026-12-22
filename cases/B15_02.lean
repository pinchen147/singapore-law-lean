/-!
Buy a kidney for yourself: up to one year's jail. For your child: ten.
Provisions: Human Organ Transplant Act 1987, s 13(1), (2) and (3)(a).
Assumptions: the buyer agrees to pay a living donor more than the expenses allowed by s 13(4);
no donor swap (s 13(8)); "his or her body" means the body of the person who pays.
-/
namespace B15_02

/-- A paid organ purchase. People are numbered. -/
structure Purchase where
  buyer : Nat
  donor : Nat
  recipient : Nat

/-- s 13(2): entering into any contract for the sale of an organ from a person's body. -/
def basicOffenceMonths : Nat := 12

/-- s 13(3)(a): paying for an organ from another person's body "other than for the purpose of
transplantation to his or her body". -/
def heavyOffence (p : Purchase) : Prop := p.donor ≠ p.buyer ∧ p.recipient ≠ p.buyer

instance (p : Purchase) : Decidable (heavyOffence p) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Longest jail term available, in months. -/
def maxMonths (p : Purchase) : Nat := if heavyOffence p then 120 else basicOffenceMonths

/-- Buying from someone else, the ten-year maximum applies exactly when the organ is for another. -/
theorem ten_years_iff_for_another (p : Purchase) (h : p.donor ≠ p.buyer) :
    maxMonths p = 120 ↔ p.recipient ≠ p.buyer := by
  by_cases hr : p.recipient = p.buyer <;>
    simp [maxMonths, heavyOffence, basicOffenceMonths, h, hr]

/-- Same buyer, same donor: saving anyone else multiplies the maximum by ten. -/
theorem saving_another_is_ten_times (buyer donor other : Nat) (h : donor ≠ buyer)
    (ho : other ≠ buyer) :
    maxMonths ⟨buyer, donor, other⟩ = 10 * maxMonths ⟨buyer, donor, buyer⟩ := by
  simp [maxMonths, heavyOffence, basicOffenceMonths, h, ho]

/-- Mother is 1, donor 2, son 3: 120 months for the son, 12 for herself. -/
theorem mother_and_son : maxMonths ⟨1, 2, 3⟩ = 120 ∧ maxMonths ⟨1, 2, 1⟩ = 12 := by decide

#print axioms ten_years_iff_for_another
#print axioms saving_another_is_ten_times
#print axioms mother_and_son
end B15_02
