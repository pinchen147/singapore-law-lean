/-!
# Refusing refuge and altering a public shelter

Civil Defence Shelter Act 1997, ss 1(3), 6 and 11.
Section 11 is in operation during a period required or designated by the Minister.
The owner or occupier has no exemption or s 11(3) defence. The alteration is
likely to damage the shelter or impair its use and lacks written permission.
Only the initial penalties for these two offences are compared.
-/
namespace B24_08

structure Sentence where
  fine : Nat
  jailDays : Nat

/-- The number of days in six calendar months from the relevant start date. -/
structure CalendarLimit where
  sixMonths : Nat
  positive : 0 < sixMonths

/-- Section 11(2) lists a fine alone. -/
def refusalAllows (s : Sentence) : Prop :=
  0 < s.fine ∧ s.fine ≤ 10000 ∧ s.jailDays = 0

/-- Section 6(2) lists a fine, imprisonment or both. Zero denotes an absent component. -/
def alterationAllows (c : CalendarLimit) (s : Sentence) : Prop :=
  s.fine ≤ 10000 ∧ s.jailDays ≤ c.sixMonths ∧ (0 < s.fine ∨ 0 < s.jailDays)

theorem refusal_never_jail (s : Sentence) (h : refusalAllows s) : ¬ 0 < s.jailDays := by
  simp [h.2.2]

theorem alteration_covers_refusal (c : CalendarLimit) (s : Sentence) (h : refusalAllows s) :
    alterationAllows c s :=
  ⟨h.2.1, by simp [h.2.2], Or.inl h.1⟩

theorem alteration_goes_further (c : CalendarLimit) :
    ∃ s, alterationAllows c s ∧ 0 < s.jailDays ∧ ¬ refusalAllows s :=
  ⟨⟨0, c.sixMonths⟩, ⟨Nat.zero_le _, Nat.le_refl _, Or.inr c.positive⟩,
    c.positive, fun h => refusal_never_jail _ h c.positive⟩

#print axioms refusal_never_jail
#print axioms alteration_covers_refusal
#print axioms alteration_goes_further
end B24_08
