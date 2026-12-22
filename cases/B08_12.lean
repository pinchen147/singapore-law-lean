/-!
# Marry before 21 and your trust savings become yours early

Provisions: Trustees Act 1967, s 33(3) and (5).

Assumptions
* The trust deed does not say otherwise (s 2(2)), and took effect on or after 1 September 1929.
* The young person has a vested interest in the income only; the capital goes to someone else.
* "Infancy" lasts until 21; the Act does not define it.
* The trustees have not already spent the savings on the young person.
* The marriage is valid. Under 18 that needs a special licence (Women's Charter 1961, s 9).
-/
namespace B08_12

/-- What happens first during the infancy. -/
inductive Ending | reaches21 | marriesUnder21 | diesUnder21Unmarried
  deriving DecidableEq

inductive Source | trustIncome | annuity
  deriving DecidableEq

/-- Where the saved income goes. -/
structure Split where
  toPersonOrEstate : Nat
  toCapital : Nat
  deriving DecidableEq

/-- s 33(3)(a)(i) and (b) for a vested interest in income, and s 33(5) for a vested annuity. -/
def distribute (saved : Nat) : Source → Ending → Split
  | .annuity, _ => ⟨saved, 0⟩
  | .trustIncome, .reaches21 => ⟨saved, 0⟩
  | .trustIncome, .marriesUnder21 => ⟨saved, 0⟩
  | .trustIncome, .diesUnder21Unmarried => ⟨0, saved⟩

/-- For any savings, the person or the estate loses them exactly when they were trust income and the
person died under 21 without marrying. -/
theorem lost_iff (saved : Nat) (h : 0 < saved) (s : Source) (e : Ending) :
    (distribute saved s e).toPersonOrEstate = 0 ↔
      (s = .trustIncome ∧ e = .diesUnder21Unmarried) := by
  cases s <;> cases e <;> simp [distribute] <;> omega

/-- Nothing vanishes: what the estate loses goes to the capital. -/
theorem nothing_vanishes (saved : Nat) (s : Source) (e : Ending) :
    (distribute saved s e).toPersonOrEstate + (distribute saved s e).toCapital = saved := by
  cases s <;> cases e <;> simp [distribute]

/-- The twins, with $80,000 saved each. -/
theorem example_twins :
    distribute 80000 .trustIncome .marriesUnder21 = ⟨80000, 0⟩ ∧
    distribute 80000 .trustIncome .diesUnder21Unmarried = ⟨0, 80000⟩ := by decide

#print axioms lost_iff
#print axioms nothing_vanishes
#print axioms example_twins
end B08_12
