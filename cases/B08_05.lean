/-!
# The law presumes something "conclusively", unless you prove otherwise

Provisions: Securities and Futures Act 2001, s 341(5) (compare s 130(6)).

Assumptions
* "Conclusively presumed" has its usual meaning: contrary proof makes no difference.
* "In the absence of proof to the contrary" has its usual meaning: contrary proof defeats the
  presumption.
-/
namespace B08_05

/-- A presumption takes "did the employee know?" and "is there proof that the person did not?" and
says whether the person is treated as having known. -/
abbrev Presumption := Bool → Bool → Bool

/-- Conclusive: if the employee knew, the person is treated as knowing, whatever the proof. -/
def Conclusive (p : Presumption) : Prop := ∀ proof, p true proof = true

/-- Rebuttable: proof to the contrary defeats it. -/
def YieldsToProof (p : Presumption) : Prop := ∀ employeeKnew, p employeeKnew true = false

/-- No presumption can be both. -/
theorem cannot_be_both (p : Presumption) : ¬ (Conclusive p ∧ YieldsToProof p) := by
  intro ⟨hc, hy⟩
  have h1 := hc true
  have h2 := hy true
  rw [h1] at h2
  exact Bool.noConfusion h2

/-- The reading a court would probably take: an ordinary rebuttable presumption. -/
def rebuttableReading : Presumption := fun employeeKnew proof => employeeKnew && !proof

/-- The reading that gives "conclusively" its usual force. -/
def conclusiveReading : Presumption := fun employeeKnew _ => employeeKnew

/-- The readings part exactly when the employee knew and the person can prove he or she did not. -/
theorem readings_differ_iff (k proof : Bool) :
    rebuttableReading k proof ≠ conclusiveReading k proof ↔ (k = true ∧ proof = true) := by
  cases k <;> cases proof <;> decide

#print axioms cannot_be_both
#print axioms readings_differ_iff
end B08_05
