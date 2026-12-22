/-!
# Undercharging a bus passenger is an offence; undercutting a taxi fare, by itself, isn't

Provisions: Public Transport Council Act 1987, s 41(1), (3), (7), (8).

Assumptions: amounts in cents; the published bus fare is within the approved maximum and policy; the taxi fare
taken fits any pricing policy order under s 43; no published concession covers the passenger.
-/
namespace B16_10

/-- s 41(1)(a), (c): a bus fare above the approved maximum, or different from the published fare. -/
def busOffence (approvedMax published taken : Nat) : Bool := decide (taken > approvedMax) || taken != published

/-- s 41(3)(b): a street-hail fare more than the published fare. -/
def taxiOffence (published taken : Nat) : Bool := decide (taken > published)

theorem any_discount_splits_bus_from_taxi (approvedMax published taken : Nat) (h : taken < published) :
    busOffence approvedMax published taken = true ∧ taxiOffence published taken = false := by
  have h1 : taken ≠ published := by omega
  have h2 : ¬ taken > published := by omega
  simp [busOffence, taxiOffence, h1, h2]

theorem only_one_lawful_bus_fare (approvedMax published taken : Nat) (h : published ≤ approvedMax) :
    busOffence approvedMax published taken = false ↔ taken = published := by
  simp only [busOffence, Bool.or_eq_false_iff, decide_eq_false_iff_not, bne_eq_false_iff_eq]; omega

theorem example_fares : busOffence 200 200 150 = true ∧ taxiOffence 2000 1500 = false := by decide

#print axioms any_discount_splits_bus_from_taxi
#print axioms only_one_lawful_bus_fare
#print axioms example_fares
end B16_10
