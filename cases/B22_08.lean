/-!
# As written, clothes, bedding and tools worth $1,001 lose protection given at $1,000

Provision: Supreme Court of Judicature Act 1969, s 13(a).

Assumptions: "when the value ... does not exceed $1,000" is a condition on the whole set, not an amount to be
kept; the value is the total for clothes, bedding and trade tools; the debtor is not an artisan (s 13(b)).
Whole dollars.
-/
namespace B22_08

/-- s 13(a): the value kept safe from seizure when the whole set is worth `v`. -/
def safe (v : Nat) : Nat := if v ≤ 1000 then v else 0

/-- What a creditor may seize from the set. -/
def seizable (v : Nat) : Nat := v - safe v

/-- Every family above the line keeps less under s 13(a) than every family at or below it that owns anything. -/
theorem richer_keeps_less (poor rich : Nat) (h0 : poor > 0) (h1 : poor ≤ 1000) (h2 : rich > 1000) :
    safe rich < safe poor := by
  have : ¬ rich ≤ 1000 := by omega
  simp [safe, h1, this]; omega

/-- Above the line all of it can be taken; at or below it, nothing. -/
theorem all_or_nothing (v : Nat) : (v ≤ 1000 → seizable v = 0) ∧ (v > 1000 → seizable v = v) := by
  constructor
  · intro h; simp [seizable, safe, h]
  · intro h
    have : ¬ v ≤ 1000 := by omega
    simp [seizable, safe, this]

/-- A $1 scarf turns $0 seizable into $1,001. -/
theorem example_numbers : seizable 1000 = 0 ∧ seizable 1001 = 1001 := by decide

#print axioms richer_keeps_less
#print axioms all_or_nothing
#print axioms example_numbers
end B22_08
