/-!
One extra day of overstaying can turn a fine into jail and caning.
Provisions: Immigration Act 1959, s 15(3)(a), (b); Criminal Procedure Code 2010, ss 325(1), 330(2).
Assumptions: convicted under s 15(3) with no reasonable cause; six months is counted as at most 184 days;
the extra jail a court may add under Criminal Procedure Code s 325(2), probation for some offenders under 21,
and remission of caning that cannot be carried out are left out.
-/
namespace B15_04

structure Sentence where
  fine : Nat
  jailDays : Nat
  strokes : Nat

/-- Sentences the court may pass. `canable` is false for women and men over 50 (Code s 325(1)). -/
def allowed (daysOver : Nat) (canable : Bool) (s : Sentence) : Prop :=
  if daysOver ≤ 90 then
    -- s 15(3)(a): fine up to $4,000, or up to 6 months, or both
    s.fine ≤ 4000 ∧ s.jailDays ≤ 184 ∧ s.strokes = 0 ∧ (0 < s.fine ∨ 0 < s.jailDays)
  else if canable then
    -- s 15(3)(b): imprisonment and also at least 3 strokes; Code s 330(2): at most 24
    1 ≤ s.jailDays ∧ s.jailDays ≤ 184 ∧ 3 ≤ s.strokes ∧ s.strokes ≤ 24 ∧ s.fine = 0
  else
    -- s 15(3)(b): imprisonment and, in lieu of caning, a fine up to $6,000
    1 ≤ s.jailDays ∧ s.jailDays ≤ 184 ∧ s.strokes = 0 ∧ 0 < s.fine ∧ s.fine ≤ 6000

/-- Up to and including day 90, a fine with no jail is open to the court for everyone. -/
theorem fine_only_until_90 (d : Nat) (c : Bool) (h : d ≤ 90) : allowed d c ⟨1000, 0, 0⟩ := by
  simp [allowed, h]

/-- After day 90, every possible sentence includes jail. -/
theorem jail_always_after_90 (d : Nat) (c : Bool) (s : Sentence) (h : 90 < d)
    (hs : allowed d c s) : 1 ≤ s.jailDays := by
  have hn : ¬ d ≤ 90 := by omega
  cases c <;> simp [allowed, hn] at hs <;> omega

/-- After day 90, every possible sentence for a person who can be caned has at least 3 strokes. -/
theorem three_strokes_after_90 (d : Nat) (s : Sentence) (h : 90 < d)
    (hs : allowed d true s) : 3 ≤ s.strokes := by
  have hn : ¬ d ≤ 90 := by omega
  simp [allowed, hn] at hs; omega

/-- For a person who can be caned, no sentence is lawful on both sides of the line. -/
theorem no_common_sentence (s : Sentence) : ¬ (allowed 90 true s ∧ allowed 91 true s) := by
  intro ⟨a, b⟩
  simp [allowed] at a b; omega

#print axioms fine_only_until_90
#print axioms jail_always_after_90
#print axioms three_strokes_after_90
#print axioms no_common_sentence
end B15_04
