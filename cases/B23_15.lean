/-!
# A building appeal rule names the wrong section, so on its words covers nothing

Provisions: Building Control Act 1989, s 7A(3) (power to waive "subsection (1)", that is s 7A(1), on tests),
s 22(1)(d) (appeal over an application "under section 7A(3) for a waiver of the operation of section 7(1)").

Assumptions: cross-references are followed exactly as printed.
-/
namespace B23_15

/-- A subsection: section number and subsection number, as printed. -/
structure Ref where
  sec : String
  sub : Nat
  deriving DecidableEq

structure Application where
  madeUnder : Ref
  toWaive : Ref

/-- What each subsection of s 7A allows to be waived. Only subsection (3) gives a power, and only over s 7A(1). -/
def waivable (power : Ref) : List Ref := if power = ⟨"7A", 3⟩ then [⟨"7A", 1⟩] else []

/-- An application that s 7A lets somebody make. -/
def allowed (a : Application) : Prop := a.toWaive ∈ waivable a.madeUnder

/-- s 22(1)(d), as printed. -/
def appealable (a : Application) : Prop := a.madeUnder = ⟨"7A", 3⟩ ∧ a.toWaive = ⟨"7", 1⟩

theorem no_application_can_be_appealed (a : Application) : ¬ (allowed a ∧ appealable a) := by
  intro ⟨h, hu, hw⟩
  rw [allowed, hu, hw] at h
  exact absurd h (by decide)

/-- The one application s 7A(3) does allow: a real one, and outside the appeal rule. -/
theorem refused_test_waiver_has_no_appeal :
    allowed ⟨⟨"7A", 3⟩, ⟨"7A", 1⟩⟩ ∧ ¬ appealable ⟨⟨"7A", 3⟩, ⟨"7A", 1⟩⟩ := by
  constructor
  · simp [allowed, waivable]
  · intro h; exact absurd h.2 (by decide)

#print axioms no_application_can_be_appealed
#print axioms refused_test_waiver_has_no_appeal
end B23_15
