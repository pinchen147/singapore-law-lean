/-!
# The egg diagram: the law today, with the maximum penalty

Provisions: Animals and Birds Act 1965, ss 2 and 8(1), (3).
Assumptions: those of Part 1 of B09_01. One traveller, eggs for personal use, no licence.
-/
namespace Hero_B09_01

/-- A maximum penalty: jail in months and a fine in dollars. -/
structure Penalty where
  jail : Nat
  fine : Nat
  deriving DecidableEq

/-- s 8(3): a fine of up to $10,000, up to 12 months in jail, or both. -/
def penalty (eggs : Nat) : Penalty := if eggs ≤ 30 then ⟨0, 0⟩ else ⟨12, 10000⟩

theorem line_at_thirty (n : Nat) : 0 < (penalty n).jail ↔ 30 < n := by
  by_cases hn : n ≤ 30 <;> simp [penalty, hn] <;> omega

#print axioms line_at_thirty
end Hero_B09_01
