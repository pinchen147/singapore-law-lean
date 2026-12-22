/-!
# A ship's pilot who carelessly wrecks a tanker owes at most $1,000 plus the pilotage fee

Maritime and Port Authority of Singapore Act 1996, s 72(1), (2), (4).

Assumptions: an authorised pilot who gave the bond; the fault is neglect, want of skill or incapacity in
office; `fee` is the amount payable to the Authority for pilotage on that voyage. Whole dollars.
-/
namespace B26_12

/-- s 72(2): the bond. -/
def bond : Nat := 1000

/-- s 72(1): not liable beyond the bond plus the pilotage amount for the voyage. -/
def pilotOwes (damage fee : Nat) : Nat := min damage (bond + fee)

/-- However great the damage, the pilot never owes more than $1,000 plus the fee. -/
theorem never_more (damage fee : Nat) : pilotOwes damage fee ≤ 1000 + fee := Nat.min_le_right _ _

/-- Past the cap the size of the disaster makes no difference. -/
theorem disaster_size_irrelevant (d₁ d₂ fee : Nat) (h₁ : 1000 + fee ≤ d₁) (h₂ : 1000 + fee ≤ d₂) :
    pilotOwes d₁ fee = pilotOwes d₂ fee := by
  unfold pilotOwes bond; omega

/-- With a $2,000 fee: $5,000 of damage and $500 million of damage both cost the pilot $3,000. -/
theorem example_fee_2000 : pilotOwes 5000 2000 = 3000 ∧ pilotOwes 500000000 2000 = 3000 := by decide

#print axioms never_more
#print axioms disaster_size_irrelevant
#print axioms example_fee_2000
end B26_12
