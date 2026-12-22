/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
As written, the new vet law has no exception for an owner who diagnoses a pet, not even under supervision.
Provisions: Veterinary Practice Act 2026, s 2 "animal" and "practice of veterinary medicine";
s 29(1) to (7).
Assumptions: working out the animal's disease is an act "usually carried out or given by
veterinarians"; the person is not doing licensed scientific work; no exemption order under s 86.
-/
namespace B30_11

/-- Kinds of act inside the practice of veterinary medicine that matter here. -/
inductive Act | diagnose | medicate | inoculate
deriving DecidableEq

/-- Who is acting. -/
structure Person where
  /-- s 3: registered, with a valid practising certificate, not suspended. -/
  qualifiedVet : Bool
  /-- s 29(2)(b): a veterinary student acting in the course of training. -/
  studentInTraining : Bool
  /-- s 29(2)(c), (5): under the supervision of a duly qualified veterinarian. -/
  supervised : Bool
  /-- s 29(3): an authorised officer or a licensed inoculator. -/
  inoculator : Bool

/-- s 29(7): acts a supervised helper may not do. -/
def excluded : Act → Bool
  | .diagnose => true
  | _ => false

/-- s 29(1) read with the exceptions in (2), (3) and (5). -/
def allowed (p : Person) (a : Act) : Bool :=
  p.qualifiedVet
  || (p.studentInTraining && p.supervised)
  || (p.inoculator && decide (a = .inoculate))
  || (p.supervised && !excluded a)

/-- Anyone who is neither a vet nor a student in training may never diagnose, supervised or not. -/
theorem owner_never_diagnoses (sup inoc : Bool) :
    allowed ⟨false, false, sup, inoc⟩ .diagnose = false := by
  cases sup <;> cases inoc <;> rfl

/-- An owner may give medicine exactly when a vet supervises. -/
theorem owner_medicates_iff_supervised (sup inoc : Bool) :
    allowed ⟨false, false, sup, inoc⟩ .medicate = sup := by
  cases sup <;> cases inoc <;> rfl

#print axioms owner_never_diagnoses
#print axioms owner_medicates_iff_supervised
end B30_11
