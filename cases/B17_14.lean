/-!
# As written, convicts who ask for their fingerprints are refused; if they never ask, they're destroyed

Provision: Women's Charter 1961, s 170(3).

Assumption: "unless ... convicted" limits only the duty to deliver, which is where it is placed,
and not the later duty to destroy. A court may read it as covering both.
-/
namespace B17_14

inductive Outcome
  | delivered | destroyed | noDutyToLetGo
  deriving DecidableEq

/-- s 170(3): `applied` means applying within 3 months after the 5 years; `convicted` means a
conviction under Part 11 within the 5 years. -/
def outcome (applied convicted : Bool) : Outcome :=
  if applied then
    if convicted then .noDutyToLetGo else .delivered
  else .destroyed

/-- The Director-General may keep the records only of a convicted person who asked for them. -/
theorem kept_iff (applied convicted : Bool) :
    outcome applied convicted = .noDutyToLetGo ↔ applied = true ∧ convicted = true := by
  cases applied <;> cases convicted <;> decide

/-- For people who never ask, a conviction changes nothing. -/
theorem silence_ignores_conviction (convicted : Bool) : outcome false convicted = .destroyed := by
  cases convicted <;> decide

/-- If the exception covered both duties, asking would make no difference to the convicted. -/
def otherReading (applied convicted : Bool) : Outcome :=
  if convicted then .noDutyToLetGo else if applied then .delivered else .destroyed

/-- The two readings differ in exactly one case: convicted and silent. -/
theorem readings_differ_iff (applied convicted : Bool) :
    outcome applied convicted ≠ otherReading applied convicted ↔
      applied = false ∧ convicted = true := by
  cases applied <;> cases convicted <;> decide

#print axioms kept_iff
#print axioms silence_ignores_conviction
#print axioms readings_differ_iff
end B17_14
