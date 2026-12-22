/-!
# Bus owners can face two deadlines and two maximum fines for one police question

Provisions: Road Traffic Act 1961, s 107(2) and (3); s 81(1), (1A) and (7)(a), kept in substance by the new ss 81
and 81B(7) in Act 18 of 2026, s 21.

Assumptions: the vehicle is both a public service vehicle and a motor vehicle, such as a bus; the owner knows who was
driving; a police officer asks once and both sections apply; first conviction. Days are counted from the request.
-/
namespace B28_12

/-- s 107(3): an offence if the information is not given within 7 days. `reply` is the day it was given, if ever. -/
def breaks107 (reply : Option Nat) : Bool := match reply with | none => true | some d => decide (d > 7)

/-- s 81(1) and (1A): an offence if the information is not given within 14 days. -/
def breaks81 (reply : Option Nat) : Bool := match reply with | none => true | some d => decide (d > 14)

/-- Highest fine in dollars, and longest jail in months, under each section. -/
def limit107 : Nat × Nat := (100, 0)
def limit81 : Nat × Nat := (1000, 3)

theorem missing_81_means_missing_107 (reply : Option Nat) (h : breaks81 reply = true) : breaks107 reply = true := by
  cases reply with
  | none => rfl
  | some d => simp only [breaks81, breaks107, decide_eq_true_eq] at *; omega

theorem days_8_to_14_break_only_107 (d : Nat) :
    (breaks107 (some d) = true ∧ breaks81 (some d) = false) ↔ (8 ≤ d ∧ d ≤ 14) := by
  simp only [breaks81, breaks107, decide_eq_true_eq, decide_eq_false_iff_not]; omega

/-- Asked on 1 June, answered on 10 June, 9 days later. Silence breaks both, with a tenfold gap in fines. -/
theorem example_numbers : breaks107 (some 9) = true ∧ breaks81 (some 9) = false ∧
    breaks107 none = true ∧ breaks81 none = true ∧ limit81.1 = 10 * limit107.1 ∧ limit107.2 < limit81.2 := by decide

#print axioms missing_81_means_missing_107
#print axioms days_8_to_14_break_only_107
#print axioms example_numbers
end B28_12
