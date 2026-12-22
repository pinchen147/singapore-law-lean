/-!
# Prisoners of war can be punished for failed escapes, but not successful ones

Provisions: Geneva Conventions Act 1973, Third Schedule, Arts 90, 91, 92.

Assumptions: the prisoner of war is recaptured; no other offence was committed while escaping; the Convention's
articles are applied as rules.
-/
namespace B25_06

structure Escape where
  joinedOwnOrAlliedForces : Bool
  leftEnemyTerritory : Bool
  joinedOwnOrAlliedShip : Bool
  earlierAttempts : Nat

/-- Article 91: the three ways an escape is deemed to have succeeded. -/
def succeeded (e : Escape) : Bool :=
  e.joinedOwnOrAlliedForces || e.leftEnemyTerritory || e.joinedOwnOrAlliedShip

/-- Arts 90 to 92: after recapture, nothing for an escape that succeeded; otherwise disciplinary punishment only,
at most 30 days, "even if it is a repeated offence". -/
def maxDays (e : Escape) : Nat := if succeeded e then 0 else 30

/-- A recaptured prisoner can be punished for the escape exactly when it failed. -/
theorem punishable_iff_failed (e : Escape) : 0 < maxDays e ↔ succeeded e = false := by
  unfold maxDays; cases succeeded e <;> simp

/-- Every successful escaper faces less than every failed one, whatever their records. -/
theorem success_always_better (s f : Escape) (hs : succeeded s = true) (hf : succeeded f = false) :
    maxDays s < maxDays f := by
  simp [maxDays, hs, hf]

/-- Earlier attempts never raise the maximum. -/
theorem repeats_do_not_matter (e : Escape) (n : Nat) :
    maxDays { e with earlierAttempts := n } = maxDays e := rfl

/-- Caught at the fence on a tenth try: up to 30 days. Crossed out, rejoined the army, caught later: 0. -/
theorem fence_versus_home :
    maxDays ⟨false, false, false, 9⟩ = 30 ∧ maxDays ⟨true, true, false, 0⟩ = 0 := by decide

#print axioms punishable_iff_failed
#print axioms success_always_better
#print axioms repeats_do_not_matter
#print axioms fence_versus_home

end B25_06
