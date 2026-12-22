/-!
# The egg diagram: B09_01 with the maximum penalty added

Provisions: Food Safety and Security Act 2025, ss 43(2)(a), 44(1)(c), 48(1), 48(3)(a).
Assumptions: those of B09_01, and that ss 42 to 48 are in force. No start notice for them was found by
22 December 2026. One traveller, food for private
use, no licence and permit. Weight in grams, eggs included.
-/
namespace Hero_B09_01

/-- A maximum penalty: jail in months and a fine in dollars. -/
structure Penalty where
  jail : Nat
  fine : Nat
  deriving DecidableEq

/-- s 44(1)(c): at most 15 kg in all, and at most 30 eggs. -/
def exempt (grams eggs : Nat) : Bool := grams ≤ 15000 && eggs ≤ 30

/-- s 48(3)(a), for an individual. The offence covers everything in the load. -/
def penalty (grams eggs : Nat) : Penalty := if exempt grams eggs then ⟨0, 0⟩ else ⟨3, 5000⟩

/-- How many of the eggs are imported without the licence they need: none, or all of them. -/
def unlicensedEggs (grams eggs : Nat) : Nat := if exempt grams eggs then 0 else eggs

theorem line_at_thirty (g n : Nat) (h : g ≤ 15000) : 0 < (penalty g n).jail ↔ 30 < n := by
  by_cases hn : n ≤ 30 <;> simp [penalty, exempt, h, hn] <;> omega

theorem the_whole_load (g n : Nat) (h : 30 < n) : unlicensedEggs g n = n := by
  have : ¬ n ≤ 30 := by omega
  simp [unlicensedEggs, exempt, this]

theorem heavy_load (g n : Nat) (h : 15000 < g) : 0 < (penalty g n).jail := by
  have : ¬ g ≤ 15000 := by omega
  simp [penalty, exempt, this]

#print axioms line_at_thirty
#print axioms the_whole_load
#print axioms heavy_load
end Hero_B09_01
