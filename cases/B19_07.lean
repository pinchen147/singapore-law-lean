/-!
# As written, reporting a chemical weapon first is a defence even to using it

Provisions: Chemical Weapons (Prohibition) Act 2000, s 8(1)(a), (b) and s 8(3)(b).

Assumptions: the person found the object and did not make it; only this Act is considered; days are
counted from any fixed date; `promptDays` is what was reasonably practicable.
-/
namespace B19_07

inductive Act where
  | uses | produces
  deriving DecidableEq

structure Facts where
  act : Act
  knewDay : Nat
  toldDay : Nat
  promptDays : Nat
  actDay : Nat
  onPurpose : Bool

/-- s 8(3) covers paragraphs (a), (c), (d), (e) and (g), but not (b) develops or produces. -/
def defenceOpen : Act → Bool
  | .uses => true
  | .produces => false

/-- s 8(3)(b): told an authorised officer as soon as reasonably practicable after first knowing. -/
def Defence (f : Facts) : Prop :=
  defenceOpen f.act = true ∧ f.toldDay ≤ f.knewDay + f.promptDays

theorem later_deliberate_use_covered (f : Facts) (ha : f.act = .uses)
    (ht : f.toldDay ≤ f.knewDay + f.promptDays) (d : Nat) :
    Defence { f with actDay := d, onPurpose := true } := by
  simp [Defence, defenceOpen, ha, ht]

theorem defence_ignores_use (f : Facts) (d : Nat) (b : Bool) :
    Defence { f with actDay := d, onPurpose := b } ↔ Defence f := Iff.rfl

theorem maker_has_no_defence (f : Facts) (ha : f.act = .produces) : ¬ Defence f := by
  simp [Defence, defenceOpen, ha]

/-- Found and reported on Monday (day 1), released on purpose on Tuesday (day 2). -/
theorem example_monday_tuesday : Defence ⟨.uses, 1, 1, 0, 2, true⟩ :=
  ⟨rfl, by decide⟩

#print axioms later_deliberate_use_covered
#print axioms defence_ignores_use
#print axioms maker_has_no_defence
#print axioms example_monday_tuesday
end B19_07
