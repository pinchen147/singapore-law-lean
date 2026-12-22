/-!
# Defying a condo tribunal's order: up to 5 years' jail. A loose window: up to 1

Provision: Building Maintenance and Strata Management Act 2004, s 120(2), against every other section
of the Act that provides for prison. The window offence, s 9(1), was moved by Act 12 of 2020 (ss 21 and 48(d))
to s 25H(1) of the Building Control Act 1989 on 1 October 2025.

Assumptions: only this Act is applied; the list below is every section of the Act that named a prison
term before the move, s 9 included (s 136 is the ceiling for lift and escalator regulations).
-/
namespace B13_07

/-- Sections of the Act that provide for prison, with the maximum term in months. -/
def jailTerms : List (Nat × Nat) :=
  [(9, 12), (14, 12), (60, 12), (61, 12), (96, 24), (118, 6), (120, 60), (126, 3), (127, 6), (136, 12)]

/-- s 120(2): contravening any order, interim orders included. -/
def boardOrderMonths : Nat := 60

/-- Every other jail term in the Act is at most two fifths of the one for defying an order. -/
theorem board_order_is_longest :
    ∀ e ∈ jailTerms, e.1 ≠ 120 → 5 * e.2 ≤ 2 * boardOrderMonths := by decide

/-- The unsafe window offence, before and after its move to the Building Control Act. -/
inductive Version | oldS9 | newS25H

/-- Maximum jail in months: s 9(1), then s 25H(1). -/
def windowMonths : Version → Nat
  | .oldS9 => 12
  | .newS25H => 12

/-- Maximum fine in dollars: s 9(1), then s 25H(1). -/
def windowFine : Version → Nat
  | .oldS9 => 10000
  | .newS25H => 20000

/-- Under either version, defying an order carries five times the jail of an unsafe window. -/
theorem five_times_the_window (v : Version) : boardOrderMonths = 5 * windowMonths v := by
  cases v <;> decide

/-- The move doubled the maximum fine and left the jail term alone. -/
theorem move_doubles_only_the_fine :
    windowFine .newS25H = 2 * windowFine .oldS9 ∧ windowMonths .newS25H = windowMonths .oldS9 := by decide

#print axioms board_order_is_longest
#print axioms five_times_the_window
#print axioms move_doubles_only_the_fine
end B13_07
