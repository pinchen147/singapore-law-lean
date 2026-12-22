/-!
# One late election return: Parliament barred five years, presidency with no stated end date

Provisions: Constitution, Art 45(1)(d), (2) (bar for a late return, ending after 5 years), Art 19(2)(d) (the same bar
applies to the President); Parliamentary Elections Act 1954, s 74(3B) (not qualified to be elected as President),
s 61(2) (7 years after a conviction for bribery).

Assumptions: both the return and the statement were late at a parliamentary election; no judge allowed an excuse
under s 88; the President did not lift the Art 45 bar; no conviction followed; s 74(3B) is read as written and is
not cut down by the Constitution. Time is in whole years after the return was due (or after the conviction).
-/
namespace B21_04

/-- Art 45(1)(d), (2): the bar ceases at the end of 5 years from the date the return was due. -/
def art45Bar (yearsSinceDue : Nat) : Prop := yearsSinceDue < 5

/-- s 74(3B): a candidate who missed the deadline "shall not be qualified to be elected as President". The years
gone by play no part. -/
def s74Bar (missedDeadline : Bool) (_yearsSinceDue : Nat) : Prop := missedDeadline = true

/-- s 61(2): incapable of being elected for 7 years from conviction of a corrupt practice. -/
def briberyBar (yearsSinceConviction : Nat) : Prop := yearsSinceConviction < 7

def barredFromParliament (y : Nat) : Prop := art45Bar y
/-- Art 19(2)(d) brings in the Art 45 bar; s 74(3B) adds its own. -/
def barredFromPresidency (y : Nat) : Prop := art45Bar y ∨ s74Bar true y

theorem parliament_reopens_presidency_does_not (y : Nat) (h : y ≥ 5) :
    ¬ barredFromParliament y ∧ barredFromPresidency y := by
  refine ⟨?_, Or.inr rfl⟩
  simp only [barredFromParliament, art45Bar]; omega

theorem presidency_never_reopens : ¬ ∃ y, ¬ barredFromPresidency y :=
  fun ⟨_, h⟩ => h (Or.inr rfl)

theorem briber_is_free_first (y : Nat) (h : y ≥ 7) : ¬ briberyBar y ∧ barredFromPresidency y := by
  refine ⟨?_, Or.inr rfl⟩
  simp only [briberyBar]; omega

#print axioms parliament_reopens_presidency_does_not
#print axioms presidency_never_reopens
#print axioms briber_is_free_first
end B21_04
