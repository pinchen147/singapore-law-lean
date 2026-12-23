/-!
# The Employment Act defines "employee" and "contract of service" by pointing each at the other

Provisions: Employment Act 1968, s 2(1) ("contract of service", "employee").

Assumptions
* Only the core of each definition is used. Apprenticeships, workmen, Government officers and the
  excluded groups are set aside.
* Neither word is given a meaning from outside the Act. Courts do supply one, from case law.
-/
namespace B31_02

/-- One person agrees to work for another. -/
structure Deal where
  worker : Nat
  boss : Nat

/-- "contract of service": one person agrees to employ another "as an employee".
"employee": a person who has entered into a "contract of service". Read together. -/
def Fits (deals : List Deal) (isEmployee : Nat → Prop) (isContract : Deal → Prop) : Prop :=
  (∀ d ∈ deals, (isContract d ↔ isEmployee d.worker)) ∧
  (∀ p, isEmployee p ↔ ∃ d ∈ deals, d.worker = p ∧ isContract d)

/-- Calling everyone with a deal an employee satisfies both definitions. -/
theorem everyone_fits (deals : List Deal) :
    Fits deals (fun p => ∃ d ∈ deals, d.worker = p) (fun _ => True) :=
  ⟨fun d hd => ⟨fun _ => ⟨d, hd, rfl⟩, fun _ => trivial⟩,
   fun _ => ⟨fun ⟨d, hd, e⟩ => ⟨d, hd, e, trivial⟩, fun ⟨d, hd, e, _⟩ => ⟨d, hd, e⟩⟩⟩

/-- So does saying that nobody is an employee. -/
theorem nobody_fits (deals : List Deal) : Fits deals (fun _ => False) (fun _ => False) :=
  ⟨fun _ _ => Iff.rfl, fun _ => ⟨False.elim, fun ⟨_, _, _, h⟩ => h⟩⟩

/-- So for any deal, the two definitions alone do not settle whether the worker is an employee. -/
theorem words_do_not_settle_it (deals : List Deal) (d : Deal) (hd : d ∈ deals) :
    ∃ E₁ C₁ E₂ C₂, Fits deals E₁ C₁ ∧ Fits deals E₂ C₂ ∧ E₁ d.worker ∧ ¬ E₂ d.worker :=
  ⟨_, _, _, _, everyone_fits deals, nobody_fits deals, ⟨d, hd, rfl⟩, fun h => h⟩

#print axioms everyone_fits
#print axioms nobody_fits
#print axioms words_do_not_settle_it
end B31_02
