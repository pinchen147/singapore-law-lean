/-!
# Foreigners need no approval to buy 99 of 100 condo units, only all 100

Provisions: Residential Property Act 1976, s 4(1)(b), (2)(b), (3).

Assumptions: only this Act is considered; the buyer has no approval; purchases are not leases of 7 years or less
(s 4(7)); the remaining unit belongs to someone independent.
-/
namespace B16_12

/-- Units acquired over a series of transactions. -/
def owned (purchases : List Nat) : Nat := purchases.sum

/-- s 4(2)(b), (3): an offence only on acquiring "all the units", in one transaction or a series. -/
def offence (units : Nat) (purchases : List Nat) : Prop := owned purchases ≥ units

instance (u : Nat) (p : List Nat) : Decidable (offence u p) := inferInstanceAs (Decidable (owned p ≥ u))

theorem all_but_one_is_free (units : Nat) (h : units ≥ 1) (purchases : List Nat)
    (hp : owned purchases = units - 1) : ¬ offence units purchases ∧ offence units (1 :: purchases) := by
  have : owned (1 :: purchases) = 1 + owned purchases := by simp [owned]
  unfold offence; omega

/-- Two foreigners who divide a whole development between them each stay outside the rule. -/
theorem two_buyers_can_take_everything (units a b : Nat) (ha : a > 0) (hb : b > 0) (h : a + b = units) :
    ¬ offence units [a] ∧ ¬ offence units [b] := by
  simp only [offence, owned, List.sum_cons, List.sum_nil]; omega

theorem example_hundred : ¬ offence 100 [60, 39] ∧ offence 100 [60, 39, 1] := by decide

#print axioms all_but_one_is_free
#print axioms two_buyers_can_take_everything
#print axioms example_hundred
end B16_12
