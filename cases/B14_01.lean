/-!
# Refusing army leave can mean up to 3 years in jail. Firing over a call-up, up to 6 months

Provisions: Enlistment Act 1970, s 23(2) (leave not granted), s 22(4) (dismissal because of service).

Assumptions: the worker must report for national service. The dismissal is solely or mainly
because of the service duty and neither s 22(1)(d) nor (e) applies. We compare only the fine
and jail ceilings in whole dollars and months, excluding compensation under s 22(4).
-/
namespace B14_01

inductive Offence where
  | refuseLeave
  | dismiss
deriving DecidableEq

/-- A sentence: fine in dollars and jail in months (0 for none). -/
structure Sentence where
  fine : Nat
  jail : Nat

/-- Maximum fine: s 23(2) and s 22(4). -/
def maxFine : Offence → Nat
  | .refuseLeave => 5000
  | .dismiss => 2000

/-- Maximum jail in months: s 23(2) and s 22(4). -/
def maxJail : Offence → Nat
  | .refuseLeave => 36
  | .dismiss => 6

/-- Fine, jail or both, within the maximums. -/
def Allowed (o : Offence) (s : Sentence) : Prop :=
  s.fine ≤ maxFine o ∧ s.jail ≤ maxJail o ∧ (0 < s.fine ∨ 0 < s.jail)

/-- Every nonzero combination within the dismissal ceilings fits within the leave ceilings. -/
theorem leave_covers_dismissal (s : Sentence) (h : Allowed .dismiss s) :
    Allowed .refuseLeave s := by
  simp only [Allowed, maxFine, maxJail] at *; omega

/-- Any jail above 6 and up to 36 months is open for refusing leave and closed for dismissal. -/
theorem harsher_only_for_leave (s : Sentence) (hf : s.fine ≤ 5000) (h1 : 6 < s.jail)
    (h2 : s.jail ≤ 36) : Allowed .refuseLeave s ∧ ¬ Allowed .dismiss s := by
  simp only [Allowed, maxFine, maxJail]; omega

theorem six_times_the_jail : maxJail .refuseLeave = 6 * maxJail .dismiss := by decide

#print axioms leave_covers_dismissal
#print axioms harsher_only_for_leave
#print axioms six_times_the_jail
end B14_01
