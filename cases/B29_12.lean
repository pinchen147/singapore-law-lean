/-!
# When a seat changes party, redrawn boundaries can free 20% of town council surplus

Provisions: Town Councils Act 1988, s 48(3), (4)(b), (5) and (6).
Assumptions: a Town with one constituency; no fixed assets or capital commitments under s 48(7).
The surplus is in whole dollars; amounts are kept in hundredths of a dollar so 80% is exact.
-/
namespace B29_12

inductive Boundary
  /-- s 48(3): no prior alteration. -/
  | unchanged
  /-- s 48(4)(b): altered, and neither s 48(5) nor (6) applies. -/
  | altered
  /-- s 48(5) or (6): merged or split, with the Town's total area identical. -/
  | sameTotalArea

/-- Percentage of the surplus that must go into the sinking funds. -/
def rate : Boundary → (sameParty : Bool) → Nat
  | .altered, _ => 80
  | _, true => 80
  | _, false => 100

def locked (surplus : Nat) (b : Boundary) (same : Bool) : Nat := rate b same * surplus
def free (surplus : Nat) (b : Boundary) (same : Bool) : Nat := 100 * surplus - locked surplus b same

theorem party_change_unchanged_boundary_frees_nothing (s : Nat) :
    free s .unchanged false = 0 := by simp [free, locked, rate]

theorem party_change_altered_boundary_frees_a_fifth (s : Nat) :
    5 * free s .altered false = 100 * s := by simp only [free, locked, rate]; omega

theorem altered_boundary_ignores_party (s : Nat) :
    free s .altered true = free s .altered false := rfl

/-- $10 million surplus and a change of party: $0 against $2 million. -/
theorem example_ten_million :
    free 10000000 .unchanged false = 100 * 0 ∧
    free 10000000 .altered false = 100 * 2000000 := by decide

#print axioms party_change_unchanged_boundary_frees_nothing
#print axioms party_change_altered_boundary_frees_a_fifth
#print axioms altered_boundary_ignores_party
#print axioms example_ten_million
end B29_12
