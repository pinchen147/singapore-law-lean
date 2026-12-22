/-!
Employing six immigration offenders at once can bring caning; five, then five more, cannot.
Provisions: Immigration Act 1959, s 57(1)(e), (1AA)(c), (1A).
Assumptions: every worker is an immigration offender and the offence under s 57(1)(e) is proved for
each; the employer is a person who can be caned. Days are numbered.
-/
namespace B15_11

/-- Two teams: the first (size `a`) works up to and including day `last`, the second (size `b`)
from day `first`. Offenders employed on day `d`. -/
def headcount (a b last first d : Nat) : Nat :=
  (if d ≤ last then a else 0) + (if first ≤ d then b else 0)

/-- s 57(1A): "at the same time employed more than 5 immigration offenders". -/
def mustCane (a b last first : Nat) : Prop := ∃ d, 5 < headcount a b last first d

/-- For any two teams of at most five that together exceed five, caning follows exactly when
the teams overlap by at least one day. -/
theorem caned_iff_overlap (a b last first : Nat) (ha : a ≤ 5) (hb : b ≤ 5) (hab : 5 < a + b) :
    mustCane a b last first ↔ first ≤ last := by
  constructor
  · intro ⟨d, hd⟩
    unfold headcount at hd
    split at hd <;> split at hd <;> omega
  · intro h
    exact ⟨last, by simp [headcount, h, hab]⟩

/-- Ten workers as five then five: no caning. Six workers in one team: caning. -/
theorem ten_in_turn_or_six_at_once : ¬ mustCane 5 5 31 32 ∧ mustCane 6 0 31 32 := by
  constructor
  · rw [caned_iff_overlap 5 5 31 32 (by omega) (by omega) (by omega)]; omega
  · exact ⟨1, by decide⟩

/-- The same ten workers with a single shared day: caning. -/
theorem one_day_overlap : mustCane 5 5 31 31 :=
  (caned_iff_overlap 5 5 31 31 (by omega) (by omega) (by omega)).2 (by omega)

#print axioms caned_iff_overlap
#print axioms ten_in_turn_or_six_at_once
#print axioms one_day_overlap
end B15_11
