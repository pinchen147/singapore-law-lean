/-!
# Knowingly lending $1,000 to a smuggling business can be fined more than smuggling

Provisions: Customs Act 1960, s 132 (knowingly advancing money) and s 128L(2) (first specified offence).

Assumptions: the smuggler is a first offender, no tobacco is involved, the duty can be ascertained, and the
smuggler is not also charged under s 132. Fines only, in whole dollars.
-/
namespace B01_06

/-- s 128L(2)(a): 10 times the duty or $5,000, whichever is less. -/
def smugglerMin (duty : Nat) : Nat := min (10 * duty) 5000

/-- s 128L(2)(b): 20 times the duty or $5,000, whichever is greater. -/
def smugglerMax (duty : Nat) : Nat := max (20 * duty) 5000

/-- s 132: the least fine for anyone who knowingly lends any amount above zero. -/
def lenderMin (lent : Nat) : Nat := if lent > 0 then 100000 else 0

theorem lender_floor_beats_smuggler_ceiling_iff (lent duty : Nat) (h : lent > 0) :
    smugglerMax duty < lenderMin lent ↔ duty < 5000 := by
  simp only [smugglerMax, lenderMin, h, ite_true]; omega

theorem lender_floor_is_at_least_20_smuggler_floors (lent duty : Nat) (h : lent > 0) :
    lenderMin lent ≥ 20 * smugglerMin duty := by
  simp only [smugglerMin, lenderMin, h, ite_true]; omega

/-- $1,000 of duty: $5,000 to $20,000 for the smuggler, at least $100,000 for the lender. -/
theorem example_numbers :
    smugglerMin 1000 = 5000 ∧ smugglerMax 1000 = 20000 ∧ lenderMin 1000 = 100000 := by decide

#print axioms lender_floor_beats_smuggler_ceiling_iff
#print axioms lender_floor_is_at_least_20_smuggler_floors
#print axioms example_numbers
end B01_06
