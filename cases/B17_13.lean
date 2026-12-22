/-!
# Adoption lawyers must report clients' adoption offences, and on its words offenders must report themselves

Provision: Adoption of Children Act 2022, s 60(1), (3), (4) and (5).

Assumptions
* The offence is one under Part 6 (other than s 60) or s 43, 48 or 65, connected with the adoption.
* A person's own offence is one she knows "has been committed".
-/
namespace B17_13

/-- s 60(1)(a) to (d), and people outside the list. -/
inductive Role
  | agencyWorker | relevantPerson | lawyer | lawyersEmployee | outsider
  deriving DecidableEq

def listed : List Role := [.agencyWorker, .relevantPerson, .lawyer, .lawyersEmployee]

structure Facts where
  role : Role
  knowsOrSuspects : Bool
  /-- she committed the offence herself -/
  ownOffence : Bool
  /-- she learned of it in a privileged conversation -/
  privileged : Bool
  reported : Bool

/-- s 60(1) and (3). Under s 60(4), `ownOffence` and `privileged` are no defence, so they do not
appear. -/
def silenceOffence (f : Facts) : Bool :=
  decide (f.role ∈ listed) && f.knowsOrSuspects && !f.reported

/-- Offences on the record: the original one if she did it, plus the silence. -/
def offences (f : Facts) : Nat :=
  (if f.ownOffence then 1 else 0) + (if silenceOffence f then 1 else 0)

/-- For everybody on the list who knows, staying silent is an offence, privileged or not, and
whoever did it. -/
theorem silence_always_punished (r : Role) (h : r ∈ listed) (own priv : Bool) :
    silenceOffence ⟨r, true, own, priv, false⟩ = true := by simp [silenceOffence, h]

/-- An offender on the list who keeps quiet has two offences; one who reports has one. -/
theorem quiet_offender_has_two (r : Role) (h : r ∈ listed) (priv : Bool) :
    offences ⟨r, true, true, priv, false⟩ = 2 ∧ offences ⟨r, true, true, priv, true⟩ = 1 := by
  simp [offences, silenceOffence, h]

/-- A lawyer told by the client in confidence must report. A stranger who hears it need not. -/
theorem example_lawyer :
    silenceOffence ⟨.lawyer, true, false, true, false⟩ = true ∧
    silenceOffence ⟨.outsider, true, false, false, false⟩ = false := by decide

#print axioms silence_always_punished
#print axioms quiet_offender_has_two
#print axioms example_lawyer
end B17_13
