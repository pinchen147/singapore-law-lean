/-!
# A 2025 rule on silence after job interviews, not yet started, seems to cancel itself out

Provisions: Workplace Fairness Act 2025, s 5(2) and s 5(3)(b) (inserted by Act 22 of 2025, s 3).

Assumptions: "hired within the meaning of subsection (2)" looks at every step the employer has taken
up to the one-month date; "has not (i) or (ii)" means neither has happened. Days are numbered.
-/
namespace B18_03

inductive Step where
  | offer               -- s 5(2)(a)
  | inviteToInterview   -- s 5(2)(b)(i)
  | askForDocuments     -- s 5(2)(b)(ii)
  | nothingRelevant
  deriving DecidableEq

/-- s 5(2): does this step count as "hiring"? -/
def hires : Step → Bool
  | .offer | .inviteToInterview | .askForDocuments => true
  | .nothingRelevant => false

/-- Everything the employer did, with the day. -/
abbrev History := List (Nat × Step)

def HiredBy (h : History) (day : Nat) : Prop := ∃ e ∈ h, e.1 ≤ day ∧ hires e.2 = true

/-- s 5(3)(b)(ii): a further invitation after the interview. -/
def InvitedAgain (h : History) (interview day : Nat) : Prop :=
  ∃ e ∈ h, interview < e.1 ∧ e.1 ≤ day ∧ e.2 = .inviteToInterview

/-- s 5(3)(b): rejection is presumed at `day`, one month after the interview. -/
def PresumedRejected (h : History) (interview day : Nat) : Prop :=
  ¬ HiredBy h day ∧ ¬ InvitedAgain h interview day

/-- Whoever was invited to the interview can never have the benefit of the presumption. -/
theorem invited_candidates_never_covered (h : History) (invited interview day : Nat)
    (hi : (invited, Step.inviteToInterview) ∈ h) (h1 : invited ≤ interview)
    (h2 : interview ≤ day) : ¬ PresumedRejected h interview day := by
  rintro ⟨hn, _⟩
  exact hn ⟨_, hi, Nat.le_trans h1 h2, rfl⟩

/-- Limb (ii) adds nothing: a further invitation is already "hiring" under limb (i). -/
theorem second_limb_is_redundant (h : History) (interview day : Nat) :
    PresumedRejected h interview day ↔ ¬ HiredBy h day := by
  constructor
  · exact fun hp => hp.1
  · intro hn
    refine ⟨hn, ?_⟩
    rintro ⟨e, he, _, hd, hs⟩
    exact hn ⟨e, he, hd, by rw [hs]; rfl⟩

/-- Mei: invited on day 1, interviewed on day 10, silence until day 41. -/
theorem mei_is_not_presumed_rejected :
    ¬ PresumedRejected [(1, .inviteToInterview)] 10 41 :=
  invited_candidates_never_covered _ 1 10 41 (by simp) (by decide) (by decide)

#print axioms invited_candidates_never_covered
#print axioms second_limb_is_redundant
#print axioms mei_is_not_presumed_rejected
end B18_03
