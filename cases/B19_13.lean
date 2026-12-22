/-!
# Six workers with no union cannot give a valid strike notice

Provisions: Criminal Law (Temporary Provisions) Act 1955, ss 6(2)(a), 6(5)(b) and 8.

Assumptions: an essential service other than water, gas and electricity; no conciliation or court
proceedings are pending; the strike starts on or after the date in the notice and before it expires.
-/
namespace B19_13

structure Workplace where
  workers : Nat
  /-- union representatives available to sign; 0 when the workers have no union -/
  unionReps : Nat

/-- A notice: how many workers and how many union representatives signed. -/
structure Notice where
  workerSigs : Nat
  repSigs : Nat
  daysBefore : Nat

/-- Signatures can only come from people who exist. -/
def Possible (w : Workplace) (n : Notice) : Prop :=
  n.workerSigs ≤ w.workers ∧ n.repSigs ≤ w.unionReps

/-- s 6(2)(a) and s 6(5)(b). -/
def Valid (n : Notice) : Prop := (n.workerSigs ≥ 7 ∨ n.repSigs ≥ 7) ∧ n.daysBefore ≥ 14

/-- A strike is legal with a valid notice, or in answer to an illegal lock-out (s 8). -/
def CanStrike (w : Workplace) (illegalLockout : Bool) : Prop :=
  illegalLockout = true ∨ ∃ n, Possible w n ∧ Valid n

theorem strike_possible_iff (w : Workplace) :
    CanStrike w false ↔ w.workers ≥ 7 ∨ w.unionReps ≥ 7 := by
  constructor
  · rintro (h | ⟨n, ⟨h1, h2⟩, h3, _⟩)
    · cases h
    · omega
  · intro h
    exact Or.inr ⟨⟨w.workers, w.unionReps, 14⟩, ⟨Nat.le_refl _, Nat.le_refl _⟩, h, Nat.le_refl _⟩

theorem small_workplace_never (k : Nat) (h : k ≤ 6) : ¬ CanStrike ⟨k, 0⟩ false := by
  rw [strike_possible_iff]; simp; omega

theorem example_six_seven : ¬ CanStrike ⟨6, 0⟩ false ∧ CanStrike ⟨7, 0⟩ false ∧
    CanStrike ⟨6, 7⟩ false ∧ CanStrike ⟨6, 0⟩ true := by
  refine ⟨small_workplace_never 6 (by decide), ?_, ?_, Or.inl rfl⟩ <;>
    rw [strike_possible_iff] <;> decide

#print axioms strike_possible_iff
#print axioms small_workplace_never
#print axioms example_six_seven
end B19_13
