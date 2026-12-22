/-!
# Condo windows that open are yours; sealed ones usually belong to everyone

Land Titles (Strata) Act 1967, s 3(2).

Assumptions: the window is on an exterior wall of a lot. The strata title plan may be silent or may
describe the window as part of the lot.
-/
namespace B26_06

inductive Owner | unit | everyone
deriving DecidableEq

/-- The kinds of window named in s 3(2)(a), and the rest. -/
inductive Window | louvres | casement | sliding | otherMovable | sealed
deriving DecidableEq

/-- s 3(2)(a): these are part of the lot. s 3(2)(b): all others are common property, "unless otherwise
described in a strata title plan". -/
def owner (w : Window) (planGivesToLot : Bool) : Owner :=
  match w with
  | .sealed => if planGivesToLot then .unit else .everyone
  | _ => .unit

/-- With a silent plan, a window is common property exactly when it is sealed. -/
theorem common_iff_sealed (w : Window) : owner w false = .everyone ↔ w = .sealed := by
  cases w <;> decide

/-- The plan matters only for sealed windows: an opening window is the unit's whatever the plan says. -/
theorem plan_cannot_move_opening (w : Window) (h : w ≠ .sealed) (plan : Bool) : owner w plan = .unit := by
  cases w <;> first | rfl | exact absurd rfl h

/-- Two panes in one room: the sliding one is the unit's, the fixed one is common property. -/
theorem example_two_panes : owner .sliding false = .unit ∧ owner .sealed false = .everyone := by decide

#print axioms common_iff_sealed
#print axioms plan_cannot_move_opening
#print axioms example_two_panes
end B26_06
