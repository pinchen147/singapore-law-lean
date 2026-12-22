/-!
# As written, an arbitration appeal deadline can pass before you may appeal

Provisions: Arbitration Act 2001, ss 43(4), 43(5), 48(2), 50(2)(b), 50(3).

Assumptions: the award left out a claim, so s 43 recourse is available; a s 43 request is not an
"arbitral process of appeal or review" (s 50(2) lists them separately); no extension of time. Days
are counted from the date of the award, which is also the day it was received.
-/
namespace B18_10

/-- s 50(2)(b), (3): an appeal on day `t` is allowed only after the request is answered on day
`answered`, and no later than day 28. -/
def AppealAllowed (answered t : Nat) : Prop := answered ≤ t ∧ t ≤ 28

/-- s 43(4), (5): request within 30 days, additional award within 60 days of the request. -/
def InTime (requested answered : Nat) : Prop :=
  requested ≤ 30 ∧ requested ≤ answered ∧ answered ≤ requested + 60

/-- There is a day to appeal exactly when the tribunal answers by day 28. -/
theorem appeal_possible_iff (answered : Nat) :
    (∃ t, AppealAllowed answered t) ↔ answered ≤ 28 :=
  ⟨fun ⟨_, h⟩ => Nat.le_trans h.1 h.2, fun h => ⟨28, h, Nat.le_refl 28⟩⟩

/-- However early the party asks, a tribunal that takes the full 60 days it is allowed closes the
appeal for good, with nobody late. -/
theorem everyone_in_time_but_no_appeal (requested : Nat) (h : requested ≤ 30) :
    InTime requested (requested + 60) ∧ ¬ ∃ t, AppealAllowed (requested + 60) t := by
  refine ⟨⟨h, by omega, Nat.le_refl _⟩, ?_⟩
  rw [appeal_possible_iff]
  omega

/-- A request on day 29 or 30 is still in time under s 43, but the appeal is already lost. -/
theorem request_window_outlasts_appeal (requested answered : Nat) (h : 29 ≤ requested)
    (hi : InTime requested answered) : ¬ ∃ t, AppealAllowed answered t := by
  rw [appeal_possible_iff]
  have := hi.2.1
  omega

/-- Award 1 June (day 0), request 5 June (day 4), answer 4 August (day 64): 36 days too late. -/
theorem worked_example :
    InTime 4 64 ∧ (¬ ∃ t, AppealAllowed 64 t) ∧ 64 - 28 = 36 := by
  refine ⟨⟨by decide, by decide, by decide⟩, ?_, by decide⟩
  rw [appeal_possible_iff]
  decide

#print axioms appeal_possible_iff
#print axioms everyone_in_time_but_no_appeal
#print axioms request_window_outlasts_appeal
#print axioms worked_example
end B18_10
