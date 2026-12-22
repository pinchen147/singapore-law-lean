/-!
# Refusing army leave can bring three years' jail; sacking the soldier, six months

Provisions: Enlistment Act 1970, s 23(2) (leave not granted), s 22(4) (dismissal because of service).

Assumptions: the two offences are compared by what a court may impose. Compensation of up to three
months' pay under s 22(4) goes to the worker and is not part of the sentence.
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
def Allowed (o : Offence) (s : Sentence) : Prop := s.fine ≤ maxFine o ∧ s.jail ≤ maxJail o

/-- Whatever a court may do to a boss who dismisses, it may also do to one who refuses leave. -/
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
