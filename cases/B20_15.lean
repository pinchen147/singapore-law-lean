/-!
# One vote can decide whether a whole team loses its election deposits

Parliamentary Elections Act 1954, s 28(4A)(a), (b), (6)(a).

Assumptions: the candidates are not elected; each of the `n` members of the group made the required
deposit `d`. Votes are valid votes only.
-/
namespace B20_15

/-- s 28(4A): forfeited if the votes do "not exceed one-eighth of the total number of votes polled". -/
def forfeited (votes total : Nat) : Prop := 8 * votes ≤ total

instance (v t : Nat) : Decidable (forfeited v t) := inferInstanceAs (Decidable (_ ≤ _))

/-- s 28(4A)(b): the group's votes decide each member's deposit, so the group loses all or nothing. -/
def groupLoss (n d votes total : Nat) : Nat := if forfeited votes total then n * d else 0

/-- For every total there is one vote that settles it: at `total / 8` lost, at one more kept. -/
theorem one_vote (total : Nat) : forfeited (total / 8) total ∧ ¬ forfeited (total / 8 + 1) total := by
  unfold forfeited; omega

/-- That vote moves the whole team's money at once. -/
theorem one_vote_whole_team (n d total : Nat) :
    groupLoss n d (total / 8) total = n * d ∧ groupLoss n d (total / 8 + 1) total = 0 := by
  have h := one_vote total
  simp [groupLoss, h.1, h.2]

/-- Exactly one-eighth is not enough, whatever the size of the electorate. -/
theorem exactly_one_eighth_loses (k : Nat) : forfeited k (8 * k) := Nat.le_refl _

/-- 100,000 valid votes, five members: 12,500 loses all five deposits, 12,501 loses none. -/
theorem example_100000 (d : Nat) :
    groupLoss 5 d 12500 100000 = 5 * d ∧ groupLoss 5 d 12501 100000 = 0 :=
  one_vote_whole_team 5 d 100000

#print axioms one_vote
#print axioms one_vote_whole_team
#print axioms exactly_one_eighth_loses
#print axioms example_100000
end B20_15
