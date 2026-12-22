/-!
# Miss one vote, pay the $50 too late, and you cannot run for President

Provisions: Presidential Elections Act 1991, s 6(3), s 26(5), (8), (9), (11); Constitution, Arts 19(2)(c), 44(2)(c);
Parliamentary Elections Act 1954, s 6(1)(h) (an unrestored name may not enter any other register either).

Assumptions: the person was struck off for not voting and meets every other qualification; the name must be on the
register on nomination day; whole days are used, and a name due back on the day of the writ is treated as caught by the freeze.
-/
namespace B16_08

/-- First day the name can be back on the register. `cleared` is the day the $50 is paid or the excuse accepted.
Normally the next day (s 26(9)); once the writ is out, not until after nomination day at the earliest (s 26(11)). -/
def restoredOn (cleared writ nomination : Nat) : Nat :=
  if cleared + 1 < writ then cleared + 1 else max (cleared + 1) (nomination + 1)

/-- Constitution, Arts 19(2)(c) and 44(2)(c): the name must appear in a current register. -/
def canStand (cleared writ nomination : Nat) : Prop := restoredOn cleared writ nomination ≤ nomination

theorem two_days_before_the_writ_is_the_deadline (cleared writ nomination : Nat) (h : writ ≤ nomination) :
    canStand cleared writ nomination ↔ cleared + 2 ≤ writ := by
  unfold canStand restoredOn
  split <;> omega

/-- s 6(3) leaves at least 10 days between writ and nomination, but none of them can be used. -/
theorem every_day_of_the_gap_is_useless (cleared writ nomination : Nat)
    (hgap : writ + 10 ≤ nomination) (h1 : writ ≤ cleared) : ¬ canStand cleared writ nomination := by
  rw [two_days_before_the_writ_is_the_deadline cleared writ nomination (by omega)]; omega

/-- Writ on day 100, nomination on day 110: paying on day 98 works, paying on day 99 or 101 does not. -/
theorem example_days :
    restoredOn 98 100 110 = 99 ∧ restoredOn 99 100 110 = 111 ∧ restoredOn 101 100 110 = 111 := by decide

#print axioms two_days_before_the_writ_is_the_deadline
#print axioms every_day_of_the_gap_is_useless
#print axioms example_days
end B16_08
