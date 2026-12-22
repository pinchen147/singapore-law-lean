/-!
# MAS can use up a bank's required reserve, then penalise the bank's shortfall

Banking Act 1970, s 38(1), (4), (6A), (7), (8).

Assumptions: a single minimum amount of liquid assets, past the grace period in s 38(3); the
Authority uses no more than the bank holds; the daily formula set by order gives a positive amount.
Amounts are in whole dollars.
-/
namespace B04_05

/-- s 38(6A): what is left after the Authority uses some of the assets to settle the bank's payments. -/
def afterUse (held used : Nat) : Nat := held - used

/-- s 38(1) with s 38(8): the bank is in breach when it is below the minimum, whoever caused it. -/
def inBreach (minimum left : Nat) : Prop := left < minimum

/-- s 38(4): no new advances during a breach without the Authority's approval. -/
def mayLend (minimum left : Nat) (approved : Prop) : Prop := ¬ inBreach minimum left ∨ approved

/-- s 38(7): the penalty that can be called for, for each day or part of a day of the breach. -/
def penalty (minimum left daily days : Nat) : Nat := if left < minimum then daily * days else 0

/-- However large the bank's cushion, some use of its assets by the Authority puts it in breach. -/
theorem no_cushion_is_safe (minimum held : Nat) (h : 0 < minimum) :
    ∃ used, used ≤ held ∧ inBreach minimum (afterUse held used) :=
  ⟨held, Nat.le_refl _, by unfold inBreach afterUse; omega⟩

/-- A bank that met the minimum is in breach exactly when the Authority uses more than the cushion. -/
theorem breach_iff (minimum held used : Nat) (h : minimum ≤ held) (hu : used ≤ held) :
    inBreach minimum (afterUse held used) ↔ held - minimum < used := by
  unfold inBreach afterUse; omega

/-- In that case a compliant bank owed nothing before, can be charged after, and cannot lend unapproved. -/
theorem consequences (minimum held used daily days : Nat) (h : minimum ≤ held) (hu : used ≤ held)
    (over : held - minimum < used) (hd : 0 < daily) (hn : 0 < days) :
    penalty minimum held daily days = 0 ∧
    0 < penalty minimum (afterUse held used) daily days ∧
    ¬ mayLend minimum (afterUse held used) False := by
  have b : afterUse held used < minimum := (breach_iff minimum held used h hu).mpr over
  refine ⟨by simp [penalty, Nat.not_lt.mpr h], ?_, by simp [mayLend, inBreach, b]⟩
  simp only [penalty, b, ite_true]
  exact Nat.mul_pos hd hn

/-- Minimum $100m, held $100m, $5m used: $95m is left and the bank is in breach. -/
theorem example_100m :
    afterUse 100000000 5000000 = 95000000 ∧ inBreach 100000000 (afterUse 100000000 5000000) := by
  unfold inBreach afterUse; decide

#print axioms no_cushion_is_safe
#print axioms breach_iff
#print axioms consequences
#print axioms example_100m

end B04_05
