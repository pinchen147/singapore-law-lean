/-!
# On paper, a dead fire inspector can be suspended, then put back on the register

Provisions: Fire Safety Act 1993, s 7(1), (3), (4), (6), (7) and (9).

Assumptions
* The words are applied exactly as written, with no implied rule about the dead.
* No other ground applies to the inspector.
-/
namespace B24_04

/-- The grounds in s 7(1)(a) to (f). -/
inductive Ground where
  | deceased | breach | convicted | unfit | fraud | otherRegistrationLost
deriving DecidableEq

/-- The two orders s 7(1) allows on any of the grounds. -/
inductive Order where
  | cancel | suspend (months : Nat)
deriving DecidableEq

/-- s 7(1): the same choice of orders, whichever ground applies; a suspension is up to 12 months. -/
def allowed : Ground → Order → Prop
  | _, .cancel => True
  | _, .suspend m => m ≤ 12

/-- s 7(3): the grounds listed as needing an opportunity to be heard. -/
def hearingList : List Ground := [.breach, .convicted, .unfit, .fraud, .otherRegistrationLost]

/-- s 7(9): the grounds after which a successful appeal requires reinstatement. -/
def reinstateList : List Ground := [.breach, .convicted, .unfit, .fraud, .otherRegistrationLost]

/-- s 7(4): the name must be restored after any suspension under subsection (1). -/
def mustRestoreAfter : Order → Bool
  | .suspend _ => true
  | .cancel => false

/-- Death is the one and only ground that needs no hearing. -/
theorem only_death_needs_no_hearing (g : Ground) : g ∉ hearingList ↔ g = .deceased := by
  cases g <;> decide

/-- Death is the one and only ground where winning the appeal carries no duty to reinstate. -/
theorem only_death_not_reinstated (g : Ground) : g ∉ reinstateList ↔ g = .deceased := by
  cases g <;> decide

/-- Any suspension of up to 12 months is open against the dead, and each must end in restoration. -/
theorem dead_suspended_then_restored (m : Nat) (h : m ≤ 12) :
    allowed .deceased (.suspend m) ∧ mustRestoreAfter (.suspend m) = true := ⟨h, rfl⟩

#print axioms only_death_needs_no_hearing
#print axioms only_death_not_reinstated
#print axioms dead_suspended_then_restored
end B24_04
