/-!
# Delaying a food inspector, even unintentionally, risks four times the fine for impersonating one

Provisions: Food Safety and Security Act 2025, ss 253(2)(b), 253(4)(a), 255(1).

Assumptions: the case arises on or after 28 November 2025, when these sections started; both offenders are individuals; the inspector has shown who he or she is
(s 253(5)); the delay is not excused as a careful accident under the Penal Code, s 80; only these two
offences are compared. Fines in dollars, jail in months.
-/
namespace B09_04

inductive Conduct
  | delays (intended : Bool)   -- s 253(2)(b): "intentionally or otherwise"
  | impersonates               -- s 255(1)(c)

structure Sentence where
  fine : Nat
  months : Nat

/-- Sentences the court may pass on an individual: s 253(4)(a) and s 255(1). -/
def Allowed : Conduct → Sentence → Prop
  | .delays _, s => s.fine ≤ 10000 ∧ s.months ≤ 6
  | .impersonates, s => s.fine ≤ 2500 ∧ s.months ≤ 6

/-- Every sentence open for posing as an inspector is open for delaying one, intended or not. -/
theorem impersonation_never_costs_more (i : Bool) (s : Sentence)
    (h : Allowed .impersonates s) : Allowed (.delays i) s := by
  obtain ⟨h1, h2⟩ := h
  exact ⟨by omega, h2⟩

/-- For an unintended delay the fine can reach any amount up to four times the impostor's ceiling. -/
theorem unintended_delay_reaches_four_times (f : Nat) :
    Allowed (.delays false) ⟨4 * f, 6⟩ ↔ Allowed .impersonates ⟨f, 6⟩ := by
  simp only [Allowed]; omega

theorem ten_thousand_only_for_the_delay :
    Allowed (.delays false) ⟨10000, 6⟩ ∧ ¬ Allowed .impersonates ⟨10000, 6⟩ := by
  simp [Allowed]

#print axioms impersonation_never_costs_more
#print axioms unintended_delay_reaches_four_times
#print axioms ten_thousand_only_for_the_delay
end B09_04
