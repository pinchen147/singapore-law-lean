/-!
# Hotel refuses your $5,000 watch: it can owe $5,000. A $5,001 watch: $500

Provisions: Innkeepers Act 1970, ss 3(1), 3(3), 4.

Assumptions: the hotel refuses to take the goods for safe custody and they are then lost; the hotel is liable at
common law; no wilful act, default or neglect by the hotel or its staff; the s 5 notice is on display; the goods
are not animals, their gear, cars or carriages; the guest declares the true value and it is the guest's only
declaration. Whole dollars.
-/
namespace B25_02

/-- Section 3(1): without the exceptions, liability is at most $500. -/
def capped (loss : Nat) : Nat := min loss 500

/-- Sections 3(3) and 4: refusing goods declared at $5,000 or less costs the hotel the cap;
refusing goods declared above $5,000 is allowed and the cap stays. -/
def claimAfterRefusal (declared loss : Nat) : Nat :=
  if declared ≤ 5000 then loss else capped loss

/-- Up to $5,000 the guest can claim the whole value. -/
theorem full_value_up_to_5000 (v : Nat) (h : v ≤ 5000) : claimAfterRefusal v v = v := by
  simp [claimAfterRefusal, h]

/-- Above $5,000 the claim is $500, however valuable the goods. -/
theorem only_500_above_5000 (v : Nat) (h : 5000 < v) : claimAfterRefusal v v = 500 := by
  unfold claimAfterRefusal capped; split <;> omega

/-- Anything worth $501 to $5,000 brings a bigger claim than anything worth more than $5,000. -/
theorem cheaper_item_claims_more (a b : Nat) (ha : 500 < a) (ha' : a ≤ 5000) (hb : 5000 < b) :
    claimAfterRefusal b b < claimAfterRefusal a a := by
  rw [only_500_above_5000 b hb, full_value_up_to_5000 a ha']; exact ha

/-- One more declared dollar cuts the claim by $4,500. -/
theorem one_dollar_costs_4500 :
    claimAfterRefusal 5000 5000 = 5000 ∧ claimAfterRefusal 5001 5001 = 500 ∧
    claimAfterRefusal 5000 5000 - claimAfterRefusal 5001 5001 = 4500 := by decide

#print axioms full_value_up_to_5000
#print axioms only_500_above_5000
#print axioms cheaper_item_claims_more
#print axioms one_dollar_costs_4500

end B25_02
