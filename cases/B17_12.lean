/-!
# As written, injuries adding to 101% can be neither partial nor total incapacity

Provision: Work Injury Compensation Act 2019, s 4(5).

Assumptions
* "Any employment" in s 4(5)(b)(i) means every job the worker could do before.
* The percentages come from the Fourth Schedule and are added.
-/
namespace B17_12

structure Worker where
  /-- s 4(5)(a)(i): earning capacity is reduced in every job he could do before -/
  reducedInEvery : Bool
  /-- s 4(5)(b)(i): he can do none of those jobs now -/
  unableForAll : Bool
  /-- aggregate percentage of loss of earning capacity -/
  percent : Nat

/-- s 4(5)(a): both limbs are needed. -/
def isPartial (w : Worker) : Prop := w.reducedInEvery = true ∧ w.percent < 100

/-- s 4(5)(b): both limbs are needed. -/
def isTotal (w : Worker) : Prop := w.unableForAll = true ∧ 100 ≤ w.percent

/-- At 100% or more, a worker who can still do one earlier job has neither kind of incapacity. -/
theorem gap_at_100 (w : Worker) (h : 100 ≤ w.percent) (hw : w.unableForAll = false) :
    ¬ isPartial w ∧ ¬ isTotal w := by
  constructor
  · intro hp
    have := hp.2
    omega
  · intro ht
    exact absurd ht.1 (by simp [hw])

/-- The full map of the gap, on both sides of 100%. -/
theorem neither_iff (w : Worker) :
    (¬ isPartial w ∧ ¬ isTotal w) ↔
      (100 ≤ w.percent ∧ w.unableForAll = false) ∨
      (w.percent < 100 ∧ w.reducedInEvery = false) := by
  cases w with
  | mk r u p =>
    cases r <;> cases u <;> simp [isPartial, isTotal] <;> omega

/-- The definitions never overlap. -/
theorem never_both (w : Worker) : ¬ (isPartial w ∧ isTotal w) := by
  intro h
  have h1 := h.1.2
  have h2 := h.2.2
  omega

/-- Deafness 60, thumb 30, two index finger joints 11: 101%, neither. With one joint (9): partial. -/
theorem example_proofreader :
    (¬ isPartial ⟨true, false, 60 + 30 + 11⟩ ∧ ¬ isTotal ⟨true, false, 60 + 30 + 11⟩) ∧
    isPartial ⟨true, false, 60 + 30 + 9⟩ := by simp [isPartial, isTotal]

#print axioms gap_at_100
#print axioms neither_iff
#print axioms never_both
#print axioms example_proofreader
end B17_12
