/-!
# Miss one vote, pay the $50 too late, and you cannot run for President

Provisions: Presidential Elections Act 1991, s 6(3), s 26(5), (7), (8), (9), (11); Constitution, Arts 19(2)(c), 44(2)(c);
Parliamentary Elections Act 1954, s 6(1)(h) (an unrestored name may not enter any other register either).

Assumptions: the person was struck off for not voting and meets every other qualification; the name must be on the
register on nomination day. A valid written application has been made. No Sunday or public holiday delays
restoration under Interpretation Act s 50. A restoration due on writ day is treated as caught by the freeze.
-/
namespace B16_08

/-- The last day of the freeze is nomination day or, if there is a poll, polling day.
The max keeps nomination day as a lower bound in either case. -/
def freezeEnd (nomination : Nat) (poll : Option Nat) : Nat :=
  max nomination (poll.getD nomination)

/-- Earliest possible restoration, not a promise of immediate action after the freeze.
Section 26(9) counts from payment or acceptance of the reason, not from the application. -/
def restoredOn (cleared writ nomination : Nat) (poll : Option Nat) : Nat :=
  if cleared + 1 < writ then cleared + 1
  else max (cleared + 1) (freezeEnd nomination poll + 1)

/-- Can the name be back on the register by nomination day? -/
def canStand (cleared writ nomination : Nat) (poll : Option Nat) : Prop :=
  restoredOn cleared writ nomination poll ≤ nomination

theorem two_days_before_the_writ_is_the_deadline (cleared writ nomination : Nat)
    (poll : Option Nat) (h : writ ≤ nomination) :
    canStand cleared writ nomination poll ↔ cleared + 2 ≤ writ := by
  unfold canStand restoredOn freezeEnd
  split <;> omega

theorem every_day_of_the_gap_is_useless (cleared writ nomination : Nat) (poll : Option Nat)
    (hgap : writ + 10 ≤ nomination) (h1 : writ ≤ cleared) : ¬ canStand cleared writ nomination poll := by
  rw [two_days_before_the_writ_is_the_deadline cleared writ nomination poll (by omega)]
  omega

/-- A poll extends the freeze through polling day under s 26(11). -/
theorem after_poll (cleared writ nomination polling : Nat) (h : writ ≤ cleared + 1) :
    polling < restoredOn cleared writ nomination (some polling) := by
  simp only [restoredOn, ite_eq_right (Nat.not_lt.mpr h), freezeEnd, Option.getD]
  omega

theorem example_days :
    restoredOn 98 100 110 none = 99 ∧ restoredOn 99 100 110 none = 111 ∧
    restoredOn 101 100 110 none = 111 ∧ restoredOn 98 100 110 (some 120) = 99 ∧
    restoredOn 99 100 110 (some 120) = 121 ∧ restoredOn 101 100 110 (some 120) = 121 := by decide

#print axioms two_days_before_the_writ_is_the_deadline
#print axioms every_day_of_the_gap_is_useless
#print axioms after_poll
#print axioms example_days
end B16_08
