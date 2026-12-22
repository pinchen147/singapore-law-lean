/-!
# Sole owners risk jail for not reporting a house move, but not a closure

Provisions: Business Names Registration Act 2014, ss 19(1), 19(2), 22(1), 22(3), 35(3).

Assumptions: a registered individual proprietor; no advance notice of closing under s 22(2).
Fines in dollars, jail in months. `days` is the number of days since the event with nothing lodged.
-/
namespace B09_12

inductive Event
  | movedHome (toldIdentityCardOffice : Bool)  -- s 19(1); reporting it there counts, s 19(2)
  | closedBusiness                             -- s 22(1)

structure Maximum where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- The offence, if any, for lodging nothing with the Registrar for `days` days. -/
def penalty (e : Event) (days : Nat) : Option Maximum :=
  if days ≤ 14 then none
  else match e with
    | .movedHome true => none
    | .movedHome false => some ⟨5000, 12⟩   -- s 35(3)
    | .closedBusiness => some ⟨5000, 0⟩     -- s 22(3): fine only

/-- Equally late by any number of days: same fine, but only the house move can lead to jail. -/
theorem equally_late_only_the_move_risks_jail (d : Nat) (h : 14 < d) :
    ∃ move shop, penalty (.movedHome false) d = some move ∧ penalty .closedBusiness d = some shop ∧
      move.fine = shop.fine ∧ move.months = 12 ∧ shop.months = 0 := by
  refine ⟨⟨5000, 12⟩, ⟨5000, 0⟩, ?_, ?_, rfl, rfl, rfl⟩ <;>
  · unfold penalty
    rw [ite_eq_right (by omega)]

/-- However long the closure goes unreported, jail is never available for it. -/
theorem closure_never_risks_jail (d : Nat) (m : Maximum)
    (h : penalty .closedBusiness d = some m) : m.months = 0 := by
  unfold penalty at h
  split at h
  · cases h
  · cases h; rfl

theorem day_fifteen :
    penalty (.movedHome false) 14 = none ∧ penalty (.movedHome false) 15 = some ⟨5000, 12⟩ ∧
    penalty .closedBusiness 15 = some ⟨5000, 0⟩ := by decide

#print axioms equally_late_only_the_move_risks_jail
#print axioms closure_never_risks_jail
#print axioms day_fifteen
end B09_12
