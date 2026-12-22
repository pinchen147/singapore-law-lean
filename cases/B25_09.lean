/-!
# A war-crime killing carries up to life in prison; intentional murder carries death

Provisions: Geneva Conventions Act 1973, s 3(1)(e) and (f); Penal Code 1871, ss 300(a), 302(1).

Assumptions: the killing is intentional and has no defence or exception; it is tried in the ordinary courts under
the one Act charged, and the Penal Code applies to it; the offender is not under 18 or pregnant.
-/
namespace B25_09

inductive Charge
  | geneva | penalCode
  deriving DecidableEq

inductive Penalty
  | none | lifeInPrison | death
  deriving DecidableEq

def rank : Penalty → Nat
  | .none => 0 | .lifeInPrison => 1 | .death => 2

/-- Heaviest penalty for an intentional killing. Geneva Conventions Act s 3(1)(e) covers only protected victims;
Penal Code s 302(1) covers any victim. -/
def heaviest (c : Charge) (victimProtected : Bool) : Penalty :=
  match c, victimProtected with
  | .geneva, true => .lifeInPrison
  | .geneva, false => .none
  | .penalCode, _ => .death

/-- Whoever the victim is, the war-crime charge never reaches the penalty for ordinary murder. -/
theorem geneva_always_lighter (protected₁ protected₂ : Bool) :
    rank (heaviest .geneva protected₁) < rank (heaviest .penalCode protected₂) := by
  cases protected₁ <;> cases protected₂ <;> decide

/-- Death is possible exactly when the charge is the ordinary one. -/
theorem death_iff_ordinary_charge (c : Charge) (p : Bool) :
    heaviest c p = .death ↔ c = .penalCode := by
  cases c <;> cases p <;> decide

/-- The same protected prisoner, killed intentionally: up to life in prison on one charge, death on the other. -/
theorem same_killing_two_answers :
    heaviest .geneva true = .lifeInPrison ∧ heaviest .penalCode true = .death := by decide

#print axioms geneva_always_lighter
#print axioms death_iff_ordinary_charge
#print axioms same_killing_two_answers

end B25_09
