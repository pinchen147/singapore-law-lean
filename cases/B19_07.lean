/-!
# Reporting and a later use charge
Chemical Weapons (Prohibition) Act 2000, s 8(1)(a) and (b), (2) and (3)(b).
Only unauthorised acts involving the same object are considered.
Times are ordered instants, allowing distinct events on the same day.
-/
namespace B19_07

inductive Charge where
  | uses | develops | produces
  deriving DecidableEq

structure Facts where
  charge : Charge
  firstKnowledgeOrSuspicion : Nat
  stepsAt : Nat
  /-- Latest time consistent with acting as soon as reasonably practicable. -/
  promptDeadline : Nat
  /-- The accused proves all reasonable steps to inform an authorised officer. -/
  provedSteps : Bool
  officerReached : Bool
  actTime : Nat
  onPurpose : Bool

def TimelySteps (f : Facts) : Prop :=
  f.provedSteps = true ∧ f.firstKnowledgeOrSuspicion < f.stepsAt ∧
  f.stepsAt ≤ f.promptDeadline

/-- Only the reporting defence, for the three charges modelled. -/
def Defence (f : Facts) : Prop :=
  f.charge = .uses ∧ TimelySteps f

theorem later_deliberate_use_covered (f : Facts) (ha : f.charge = .uses)
    (ht : TimelySteps f) (delay : Nat) :
    Defence { f with actTime := f.stepsAt + delay + 1, onPurpose := true } :=
  ⟨ha, ht⟩

theorem defence_ignores_use (f : Facts) (d : Nat) (b : Bool) :
    Defence { f with actTime := d, onPurpose := b } ↔ Defence f := Iff.rfl

theorem maker_has_no_defence (f : Facts)
    (ha : f.charge = .develops ∨ f.charge = .produces) : ¬ Defence f := by
  rcases ha with h | h <;> simp [Defence, h]

theorem premature_steps (f : Facts) (h : f.stepsAt ≤ f.firstKnowledgeOrSuspicion) :
    ¬ Defence f := fun hd => Nat.not_lt_of_ge h hd.2.2.1

theorem notification_outcome (f : Facts) (b : Bool) :
    Defence { f with officerReached := b } ↔ Defence f := Iff.rfl

/-- First knowledge and prompt report on Monday (1 and 2), deliberate use on Tuesday (3). -/
theorem example_monday_tuesday : Defence ⟨.uses, 1, 2, 2, true, true, 3, true⟩ :=
  ⟨rfl, rfl, by decide, by decide⟩

#print axioms later_deliberate_use_covered
#print axioms defence_ignores_use
#print axioms maker_has_no_defence
#print axioms premature_steps
#print axioms notification_outcome
#print axioms example_monday_tuesday
end B19_07
