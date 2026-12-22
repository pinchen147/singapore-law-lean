/-!
# Molesting by force: at least 3 years' jail in a lift, 2 on the stairs

Provisions: Penal Code 1871, s 354A(1) (2 to 10 years), s 354A(2) (3 to 10 years in a lift, or if the victim is under 14).

Assumptions: the facts otherwise meet s 354A(1). Jail is in years.
-/
namespace B21_09

inductive Place where
  | lift | stairs | corridor | lockedRoom
  deriving DecidableEq

/-- s 354A(2): in a lift in any building, or against a person below 14. -/
def aggravated (p : Place) (victimAge : Nat) : Prop := p = .lift ∨ victimAge < 14

instance (p : Place) (a : Nat) : Decidable (aggravated p a) := inferInstanceAs (Decidable (_ ∨ _))

def minYears (p : Place) (victimAge : Nat) : Nat := if aggravated p victimAge then 3 else 2

theorem only_the_lift_adds_a_year (p : Place) (age : Nat) (h : age ≥ 14) :
    minYears p age = 3 ↔ p = .lift := by
  have : ¬ age < 14 := by omega
  cases p <;> simp [minYears, aggravated, this]

theorem place_is_irrelevant_below_14 (p q : Place) (age : Nat) (h : age < 14) :
    minYears p age = minYears q age := by
  simp [minYears, aggravated, h]

theorem example_adult : minYears .lift 30 = 3 ∧ minYears .stairs 30 = 2 ∧ minYears .lockedRoom 30 = 2 := by decide

#print axioms only_the_lift_adds_a_year
#print axioms place_is_irrelevant_below_14
#print axioms example_adult
end B21_09
