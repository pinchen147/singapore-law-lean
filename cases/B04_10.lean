/-!
# Your sister's bank shares can put you in breach of banking law, even if you own none

Banking Act 1970, s 15B(1), (3), (4)(c)(i) and s 17(3), (4), (5).

Assumptions: "alone or together with the person's associates" covers a person whose own holding is
zero. The bank is incorporated in Singapore. You have no prior approval or exemption. Holdings do
not overlap and are in hundredths of a percentage point. Voting power does not change the result.
-/
namespace B04_10

/-- s 15B(3): the person's own holding plus the holdings of the person's associates. -/
def combined (own : Nat) (associates : List Nat) : Nat := own + associates.sum

/-- s 15B(3): a 12% controller holds at least 12% together with associates and is not a 20% controller. -/
def controller12 (own : Nat) (associates : List Nat) : Prop :=
  1200 ≤ combined own associates ∧ combined own associates < 2000

/-- s 15B(3): a 20% controller. -/
def controller20 (own : Nat) (associates : List Nat) : Prop := 2000 ≤ combined own associates

/-- Facts for the family defence under s 17(4) where the person knew of the breach.
Days run from the day after the breach. The last day includes any extension under
Interpretation Act 1965 s 50 for a Sunday or public holiday. -/
structure Facts where
  /-- A relative listed in s 15B(4)(c)(i) increased their holding or voting power, causing the breach. -/
  causedByRelative : Bool
  /-- Any agreement or arrangement with that relative about acquiring, holding or disposing of
  shares or other interests in the bank, or to exercise voting power together. This includes
  oral, written, express and implied arrangements. -/
  disqualifyingAgreement : Bool
  notifiedOnDay : Option Nat
  extensionDays : Nat
  /-- The person followed every direction within the time set by the Minister. -/
  followedDirections : Bool

/-- The person must prove all the conditions in s 17(4). -/
def relativeDefence (f : Facts) : Prop :=
  f.causedByRelative = true ∧ f.disqualifyingAgreement = false ∧
  (∃ d, f.notifiedOnDay = some d ∧ d ≤ 14 + f.extensionDays) ∧ f.followedDirections = true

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
