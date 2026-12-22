/-!
# Robbery at 7.01 p.m. doubles the minimum caning, whether or not it is dark

Provisions: Penal Code 1871, s 392 (robbery, with a night range), s 393 (attempted robbery, no night range).

Assumptions: a man who may lawfully be caned; nobody is hurt (s 394 would apply); the facts are otherwise identical.
The time is in minutes after midnight, 0 to 1439. Jail is in years.
-/
namespace B21_13

structure Penalty where
  minJail : Nat
  maxJail : Nat
  minStrokes : Nat
  deriving DecidableEq

/-- "after 7 p.m. and before 7 a.m." -/
def night (minute : Nat) : Prop := minute > 19 * 60 ∨ minute < 7 * 60

instance (m : Nat) : Decidable (night m) := inferInstanceAs (Decidable (_ ∨ _))

/-- s 392. -/
def robbery (minute : Nat) : Penalty := if night minute then ⟨3, 14, 12⟩ else ⟨2, 10, 6⟩

theorem day_rate_runs_from_7am_to_7pm_inclusive (m : Nat) :
    robbery m = ⟨2, 10, 6⟩ ↔ 420 ≤ m ∧ m ≤ 1140 := by
  unfold robbery
  by_cases h : night m
  · simp only [h, ite_true]; simp only [night] at h
    constructor
    · intro e; exact absurd e (by decide)
    · intro e; omega
  · simp only [h, ite_false, true_iff]; simp only [night] at h; omega

theorem night_doubles_minimum_caning (m n : Nat) (hm : night m) (hn : ¬ night n) :
    (robbery m).minStrokes = 2 * (robbery n).minStrokes ∧ (robbery m).minJail = (robbery n).minJail + 1 := by
  simp [robbery, hm, hn]

/-- 6.59 p.m., 7.00 p.m. and 7.01 p.m. -/
theorem example_two_minutes :
    robbery (18 * 60 + 59) = ⟨2, 10, 6⟩ ∧ robbery (19 * 60) = ⟨2, 10, 6⟩ ∧
    robbery (19 * 60 + 1) = ⟨3, 14, 12⟩ := by decide

#print axioms day_rate_runs_from_7am_to_7pm_inclusive
#print axioms night_doubles_minimum_caning
#print axioms example_two_minutes
end B21_13
