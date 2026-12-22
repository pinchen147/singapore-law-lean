/-!
# Marriage usually cancels your will and CPF nomination, but not your insurance nomination

Provisions: Wills Act 1838, s 13; Central Provident Fund Act 1953, s 25(5); Insurance Act 1966,
s 133(4), (5)(a), (7) and (8)(a).

Assumptions: a revocable nomination under s 133(2); the will is not an exercise of a power of
appointment; circumstances prescribed in CPF regulations are left out. Whole dollars.
-/
namespace B06_04

/-- Things that can happen after the papers are signed. -/
inductive Event where
  | marries (willContemplatedIt : Bool)
  | revokesInsuranceNomination
  | noNomineeSurvives
  | dealsWithPolicy
  | makesWillCoveringPolicy
  | makesNewInsuranceNomination
  deriving DecidableEq

/-- Wills Act s 13(1), (2): marriage revokes a will unless it was made in contemplation of it. (A later
will also replaces an earlier one.) -/
def revokesWill : Event → Bool
  | .marries contemplated => !contemplated
  | .makesWillCoveringPolicy => true
  | _ => false

/-- CPF Act s 25(5)(a). -/
def revokesCpf : Event → Bool
  | .marries _ => true
  | _ => false

/-- Insurance Act s 133(4), (5)(a), (7)(a), (b), (c): the complete list. -/
def revokesInsurance : Event → Bool
  | .marries _ => false
  | .revokesInsuranceNomination | .noNomineeSurvives | .dealsWithPolicy
  | .makesWillCoveringPolicy | .makesNewInsuranceNomination => true

/-- What a person named in all three papers receives after the events. -/
def receives (cpf savings insurance : Nat) (es : List Event) : Nat :=
  (if es.any revokesCpf then 0 else cpf) + (if es.any revokesWill then 0 else savings) +
    (if es.any revokesInsurance then 0 else insurance)

/-- However many marriages follow, they never revoke the insurance nomination. -/
theorem marriages_never_revoke_insurance (cs : List Bool) :
    (cs.map Event.marries).any revokesInsurance = false := by
  induction cs with
  | nil => rfl
  | cons c cs ih => simp [revokesInsurance]

/-- For every set of amounts, one marriage leaves the named person exactly the insurance money. -/
theorem only_insurance_survives (cpf savings insurance : Nat) :
    receives cpf savings insurance [] = cpf + savings + insurance ∧
    receives cpf savings insurance [.marries false] = insurance := by
  simp [receives, revokesCpf, revokesWill, revokesInsurance]

theorem example_numbers :
    receives 200000 200000 200000 [] = 600000 ∧
    receives 200000 200000 200000 [.marries false] = 200000 := by decide

#print axioms marriages_never_revoke_insurance
#print axioms only_insurance_survives
#print axioms example_numbers
end B06_04
