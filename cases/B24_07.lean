/-!
# Carelessly damaging civil defence gear can bring more jail than losing it forever

Provisions: Civil Defence Act 1986, ss 37 and 37A(1) and (2).

Assumptions
* The person is subject to the service offences.
* The loss is not also charged as destruction (s 37) or negligent performance of duty (s 52).
* Reckless loss is left out, because s 37A names only wilful and negligent loss.
-/
namespace B24_07

inductive Fault where
  | deliberate | negligent
deriving DecidableEq

/-- s 37: maximum years for destroying or damaging, whichever the fault. -/
def damage : Fault → Nat
  | _ => 3

/-- s 37A(1) and (2): maximum years for causing irrecoverable loss. -/
def loss : Fault → Nat
  | .deliberate => 3
  | .negligent => 2

/-- Losing it for good is never treated as worse than damaging it. -/
theorem loss_never_worse (f : Fault) : loss f ≤ damage f := by cases f <;> decide

/-- Damage has the higher maximum exactly when the person was careless. -/
theorem damage_worse_iff_careless (f : Fault) : loss f < damage f ↔ f = .negligent := by
  cases f <;> decide

#print axioms loss_never_worse
#print axioms damage_worse_iff_careless
end B24_07
