/-!
# Your sister's bank shares can put you in breach of banking law, even if you own none

Banking Act 1970, s 15B(1), (3), (4)(c)(i) and s 17(3), (4), (5).

Assumptions: "alone or together with the person's associates" covers a person whose own holding is
zero; the bank is incorporated in Singapore; no Minister's approval was given to you. Holdings are in
hundredths of a percent, so 12% is 1200 and 20% is 2000.
-/
namespace B04_10

/-- s 15B(3): the person's own holding plus the holdings of the person's associates. -/
def combined (own : Nat) (associates : List Nat) : Nat := own + associates.sum

/-- s 15B(3): a 12% controller holds at least 12% together with associates and is not a 20% controller. -/
def controller12 (own : Nat) (associates : List Nat) : Prop :=
  1200 ≤ combined own associates ∧ combined own associates < 2000

/-- s 15B(3): a 20% controller. -/
def controller20 (own : Nat) (associates : List Nat) : Prop := 2000 ≤ combined own associates

/-- The facts that matter to the two defences in s 17(3) and (4). Days run from the contravention. -/
structure Facts where
  aware : Bool
  causedByRelative : Bool
  votingPact : Bool
  notifiedOnDay : Option Nat
  followedDirections : Bool

/-- s 17(4): a relative's purchase, no pact, notice within 14 days, and any directions followed. -/
def relativeDefence (f : Facts) : Prop :=
  f.causedByRelative = true ∧ f.votingPact = false ∧
  (∃ d, f.notifiedOnDay = some d ∧ d ≤ 14) ∧ f.followedDirections = true

theorem member_le_sum (l : List Nat) (x : Nat) (h : x ∈ l) : x ≤ l.sum := by
  induction l with
  | nil => cases h
  | cons a t ih =>
    simp only [List.sum_cons]
    cases h with
    | head => omega
    | tail _ h => have := ih h; omega

/-- If any one associate holds 12% or more, a person owning nothing is a 12% or a 20% controller. -/
theorem owning_nothing (associates : List Nat) (x : Nat) (hx : x ∈ associates) (h : 1200 ≤ x) :
    controller12 0 associates ∨ controller20 0 associates := by
  have := member_le_sum associates x hx
  unfold controller12 controller20 combined
  omega

/-- Someone who never notifies the Minister cannot use the s 17(4) defence, whatever the other facts. -/
theorem silence_loses_defence (f : Facts) (h : f.notifiedOnDay = none) : ¬ relativeDefence f := by
  rintro ⟨_, _, ⟨d, hd, _⟩, _⟩
  rw [h] at hd
  cases hd

/-- Your sister holds exactly 12% and you hold nothing: you are a 12% controller. At 11.99% you are not. -/
theorem example_sister : controller12 0 [1200] ∧ ¬ controller12 0 [1199] := by
  unfold controller12 combined; decide

#print axioms owning_nothing
#print axioms silence_loses_defence
#print axioms example_sister

end B04_10
