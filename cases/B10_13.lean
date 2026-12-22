/-!
# Two members with 10% can call a company meeting; one with 99% must ask

Provisions: Companies Act 1967, s 177(1) ("Two or more members holding not less than 10%" of the
issued shares may call a meeting) and s 176(1), (3) (requisition by holders of 10%; if the directors do
not act within 21 days, the requisitionists may convene it).

Assumptions: the company has a share capital, all shares are fully paid voting shares, and its
constitution sets no lower number of members.
-/
namespace B10_13

/-- s 177(1): the holdings of the members who join in calling the meeting. -/
def canCall (holdings : List Nat) (issued : Nat) : Prop :=
  2 ≤ holdings.length ∧ issued ≤ 10 * holdings.sum

/-- s 176(1): the members can make the directors convene a meeting. -/
def canRequisition (holdings : List Nat) (issued : Nat) : Prop :=
  1 ≤ holdings.length ∧ issued ≤ 10 * holdings.sum

/-- One member alone can never call a meeting under s 177(1), whatever the holding. -/
theorem alone_never (holding issued : Nat) : ¬ canCall [holding] issued := by
  simp [canCall]

/-- Any two members who reach 10% together can. -/
theorem any_two_with_ten_percent (a b issued : Nat) (h : issued ≤ 10 * (a + b)) :
    canCall [a, b] issued := by
  simp [canCall]
  omega

/-- Of 100 shares: 5 and 5 can call it, 99 alone cannot, and must requisition instead. -/
theorem five_and_five_beat_ninety_nine :
    canCall [5, 5] 100 ∧ ¬ canCall [99] 100 ∧ canRequisition [99] 100 := by
  simp [canCall, canRequisition]

#print axioms alone_never
#print axioms any_two_with_ten_percent
#print axioms five_and_five_beat_ninety_nine

end B10_13
