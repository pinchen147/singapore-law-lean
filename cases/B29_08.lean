/-!
# As written, neither limit on ending a pregnancy covers exactly 24 weeks

Provisions: Termination of Pregnancy Act 1974, s 4(1)(a) and (b).
Assumptions: the words "more than" and "less than" are read literally; the other conditions in s 3
still apply and are not modelled. Duration is measured first in days, then in completed weeks.
-/
namespace B29_08

/-- s 4(1)(a), duration in days: more than 24 weeks. -/
def EmergencyOnly (d : Nat) : Prop := d > 24 * 7

/-- s 4(1)(b), duration in days: more than 16 weeks but less than 24 weeks. -/
def SpecialSkillNeeded (d : Nat) : Prop := d > 16 * 7 ∧ d < 24 * 7

instance (d : Nat) : Decidable (EmergencyOnly d) := by unfold EmergencyOnly; infer_instance
instance (d : Nat) : Decidable (SpecialSkillNeeded d) := by
  unfold SpecialSkillNeeded; infer_instance

theorem gap_is_exactly_24_weeks (d : Nat) (h : d > 16 * 7) :
    (¬ EmergencyOnly d ∧ ¬ SpecialSkillNeeded d) ↔ d = 168 := by
  simp only [EmergencyOnly, SpecialSkillNeeded]; omega

/-- If duration is counted in completed weeks `d / 7`, the gap lasts seven days, not one. -/
theorem gap_in_completed_weeks (d : Nat) (h : d / 7 > 16) :
    (¬ d / 7 > 24 ∧ ¬ (d / 7 > 16 ∧ d / 7 < 24)) ↔ (168 ≤ d ∧ d ≤ 174) := by omega

theorem example_three_days :
    (¬ EmergencyOnly 167 ∧ SpecialSkillNeeded 167) ∧
    (¬ EmergencyOnly 168 ∧ ¬ SpecialSkillNeeded 168) ∧
    (EmergencyOnly 169 ∧ ¬ SpecialSkillNeeded 169) := by decide

#print axioms gap_is_exactly_24_weeks
#print axioms gap_in_completed_weeks
#print axioms example_three_days
end B29_08
