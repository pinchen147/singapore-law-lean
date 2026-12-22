/-!
# A $2,000 fine removes an appointed town councillor; an MP councillor survives $9,999

Provisions: Town Councils Act 1988, ss 13(2) and 14(8)(f); Constitution, Arts 45(1)(e) and 46(2)(e).
Assumptions: no free pardon and no removal of the disqualification; no other ground for losing the
seat; any appeal has ended; the offence is not an election offence.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_05

structure Sentence where
  fine : Nat
  months : Nat

/-- Town Councils Act, s 14(8)(f): at least one year or a fine of at least $2,000. -/
def AppointedOut (s : Sentence) : Prop := 12 ≤ s.months ∨ 2000 ≤ s.fine

/-- Constitution, Art 45(1)(e)(i): not less than one year or a fine of not less than $10,000. -/
def MpDisqualified (s : Sentence) : Prop := 12 ≤ s.months ∨ 10000 ≤ s.fine

/-- s 13(2): an elected member leaves only on ceasing to be the MP. -/
def ElectedOut (s : Sentence) : Prop := MpDisqualified s

instance (s : Sentence) : Decidable (AppointedOut s) := by unfold AppointedOut; infer_instance
instance (s : Sentence) : Decidable (ElectedOut s) := by
  unfold ElectedOut MpDisqualified; infer_instance

theorem mp_rule_never_stricter (s : Sentence) (h : ElectedOut s) : AppointedOut s := by
  simp only [ElectedOut, MpDisqualified, AppointedOut] at *; omega

theorem only_appointed_goes_iff (s : Sentence) :
    (AppointedOut s ∧ ¬ ElectedOut s) ↔ (s.months < 12 ∧ 2000 ≤ s.fine ∧ s.fine < 10000) := by
  simp only [ElectedOut, MpDisqualified, AppointedOut]; omega

/-- The same fine for both people, at five amounts. -/
theorem example_fines :
    (¬ AppointedOut ⟨1999, 0⟩ ∧ ¬ ElectedOut ⟨1999, 0⟩) ∧
    (AppointedOut ⟨2000, 0⟩ ∧ ¬ ElectedOut ⟨2000, 0⟩) ∧
    (AppointedOut ⟨5000, 0⟩ ∧ ¬ ElectedOut ⟨5000, 0⟩) ∧
    (AppointedOut ⟨9999, 0⟩ ∧ ¬ ElectedOut ⟨9999, 0⟩) ∧
    (AppointedOut ⟨10000, 0⟩ ∧ ElectedOut ⟨10000, 0⟩) := by decide

#print axioms mp_rule_never_stricter
#print axioms only_appointed_goes_iff
#print axioms example_fines
end B29_05
