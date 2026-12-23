/-!
# As written, "export" and "re-export" contradict each other in the Endangered Species Act

Provisions: Endangered Species (Import and Export) Act 2006, s 2(1) ("export", "re-export").

Assumptions
* The s 2 definitions are applied word for word. They apply "unless the context otherwise requires",
  and a court would very probably use that phrase to give "re-export" its ordinary meaning.
* "The export of" in the definition of "re-export" uses the defined word "export".
-/
namespace B31_01

/-- A scheduled species leaving, or not leaving, Singapore. -/
structure Trip where
  takenOut : Prop    -- taken out of Singapore by land, sea or air
  inTransit : Prop   -- in transit in Singapore
  imported : Prop    -- previously imported

/-- "export": taking out a scheduled species not in transit, "but does not include re-export". -/
def ExportRule (t : Trip) (isExport isReexport : Prop) : Prop :=
  isExport ↔ t.takenOut ∧ ¬ t.inTransit ∧ ¬ isReexport

/-- "re-export": "the export of any scheduled species that has previously been imported". -/
def ReexportRule (t : Trip) (isExport isReexport : Prop) : Prop :=
  isReexport ↔ isExport ∧ t.imported

/-- Under the two definitions, nothing is ever a re-export. -/
theorem nothing_is_a_reexport {t : Trip} {x r : Prop}
    (hx : ExportRule t x r) (hr : ReexportRule t x r) : ¬ r :=
  fun h => (hx.mp (hr.mp h).1).2.2 h

/-- Send abroad something that was imported before: no answer to "is it an export?" and
"is it a re-export?" satisfies both definitions. -/
theorem no_answer_fits (t : Trip) (out : t.takenOut) (nt : ¬ t.inTransit) (im : t.imported) :
    ¬ ∃ x r : Prop, ExportRule t x r ∧ ReexportRule t x r := fun ⟨_, _, hx, hr⟩ =>
  have h := nothing_is_a_reexport hx hr
  h (hr.mpr ⟨hx.mpr ⟨out, nt, h⟩, im⟩)

/-- With "taking out" in place of "the export of", both words have an answer for every trip. -/
theorem repair_works (t : Trip) : ∃ x r : Prop,
    ExportRule t x r ∧ (r ↔ (t.takenOut ∧ ¬ t.inTransit) ∧ t.imported) :=
  ⟨_, _, Iff.rfl, Iff.rfl⟩

#print axioms nothing_is_a_reexport
#print axioms no_answer_fits
#print axioms repair_works
end B31_01
