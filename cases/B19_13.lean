/-!
# Six eligible workers with no union cannot meet the signature requirement

Criminal Law (Temporary Provisions) Act 1955, s 6(5)(b).
This compares signatures only. All other notice and strike requirements are assumed
satisfied, and s 8 is outside the comparison.
-/
namespace B19_13

structure Workplace where
  /-- Workers employed by this employer and concerned in the strike. -/
  workers : Nat
  /-- Representatives available from the union to which the workers belong. -/
  unionReps : Nat

structure Signatures where
  workers : Nat
  reps : Nat

def CanSign (w : Workplace) : Prop :=
  ∃ s : Signatures, s.workers ≤ w.workers ∧ s.reps ≤ w.unionReps ∧
    (s.workers ≥ 7 ∨ s.reps = 7)

theorem strike_possible_iff (w : Workplace) :
    CanSign w ↔ w.workers ≥ 7 ∨ w.unionReps ≥ 7 := by
  constructor
  · rintro ⟨s, hw, hr, h⟩
    omega
  · rintro (h | h)
    · exact ⟨⟨7, 0⟩, h, Nat.zero_le _, Or.inl (Nat.le_refl _)⟩
    · exact ⟨⟨0, 7⟩, Nat.zero_le _, h, Or.inr rfl⟩

theorem small_workplace_never (k : Nat) (h : k ≤ 6) : ¬ CanSign ⟨k, 0⟩ := by
  rw [strike_possible_iff]
  simp
  omega

theorem example_six_seven : ¬ CanSign ⟨6, 0⟩ ∧ CanSign ⟨7, 0⟩ ∧ CanSign ⟨6, 7⟩ := by
  simp only [strike_possible_iff]
  decide

#print axioms strike_possible_iff
#print axioms small_workplace_never
#print axioms example_six_seven
end B19_13
