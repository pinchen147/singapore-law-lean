/-!
# As written, a bank that argues against an MAS lending recommendation always ends up bound

Banking Act 1970, s 42(3) to (6).

Assumptions: "may" in s 42(3) leaves the Authority free to do nothing, and "must thereupon issue" in
s 42(5) does not. The Authority finishes its consideration by rejecting the representations or
amending the recommendation, the only two outcomes that s 42(5) names.
-/
namespace B04_04

/-- What the banks do after a recommendation. -/
inductive Response
  | accept
  | silent
  | objectButSendNothing
  | objectAndArgue
  deriving DecidableEq

/-- How the process ends. -/
inductive Ending
  | noDirection
  | directionAsRecommended
  | directionAsAmended
  deriving DecidableEq

/-- s 42(3) covers acceptance, silence and missing representations: the Authority may direct that the
recommendation be followed, or not. s 42(5) covers representations: reject or amend, and in either
event issue a direction. -/
def permitted : Response → Ending → Bool
  | .objectAndArgue, .noDirection => false
  | .objectAndArgue, _ => true
  | _, .directionAsAmended => false
  | _, _ => true

/-- s 42(3) and (6): any direction binds the bank. -/
def binding : Ending → Bool
  | .noDirection => false
  | _ => true

/-- The process can end with no order exactly when the banks have not argued their case. -/
theorem free_ending_iff (r : Response) :
    (∃ e, permitted r e = true ∧ binding e = false) ↔ r ≠ .objectAndArgue := by
  constructor
  · rintro ⟨e, hp, hb⟩ rfl
    cases e <;> simp_all [permitted, binding]
  · intro h
    refine ⟨.noDirection, ?_, rfl⟩
    cases r <;> simp_all [permitted]

/-- Every permitted ending after representations binds the bank. -/
theorem arguing_always_binds (e : Ending) (h : permitted .objectAndArgue e = true) :
    binding e = true := by
  cases e <;> simp_all [permitted, binding]

#print axioms free_ending_iff
#print axioms arguing_always_binds

end B04_04
