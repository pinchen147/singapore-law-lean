/-!
# On the Act's words, selling 2% silver solder makes a shop a precious metals dealer

Provisions: Precious Stones and Precious Metals (Prevention of Money Laundering and Terrorism Financing)
Act 2019, s 2 ("precious metal", "precious product", "regulated dealing"), s 6 and Schedule, Part 1, items 2 and 9.

Assumptions: solder is an alloy and not a "finished product"; no exemption order or prescribed exclusion
applies; selling it is part of the shop's business. Weights in milligrams, values in cents.
-/
namespace B07_08

/-- Schedule, Part 1, item 9: at least 2% in weight of a listed metal such as silver. -/
def PreciousAlloy (silver weight : Nat) : Prop := 100 * silver ≥ 2 * weight

/-- s 2, "precious product" (b) as in the 2020 edition: at least 50% of the value is the metal. -/
def PreciousProduct (metalValue value : Nat) : Prop := 100 * metalValue ≥ 50 * value

/-- s 6(1): someone in the business of selling the alloy commits an offence unless registered. -/
def Offence (sellsAsBusiness registered : Bool) (silver weight : Nat) : Prop :=
  sellsAsBusiness = true ∧ PreciousAlloy silver weight ∧ registered = false

instance (s w : Nat) : Decidable (PreciousAlloy s w) := by unfold PreciousAlloy; infer_instance
instance (a b : Nat) : Decidable (PreciousProduct a b) := by unfold PreciousProduct; infer_instance
instance (b r : Bool) (s w : Nat) : Decidable (Offence b r s w) := by unfold Offence; infer_instance

/-- Only the proportion matters: cutting or multiplying the quantity never changes the answer. -/
theorem quantity_is_irrelevant (k silver weight : Nat) (hk : 0 < k) :
    PreciousAlloy (k * silver) (k * weight) ↔ PreciousAlloy silver weight := by
  unfold PreciousAlloy
  rw [Nat.mul_left_comm 100, Nat.mul_left_comm 2]
  exact Nat.mul_le_mul_left_iff hk

/-- For every reel, one milligram below the 2% line and the line itself fall on different sides. -/
theorem one_milligram_line (n : Nat) (hn : 0 < n) :
    PreciousAlloy n (50 * n) ∧ ¬ PreciousAlloy (n - 1) (50 * n) := by
  unfold PreciousAlloy; omega

/-- 100 g reels with 2.0 g and 1.9 g of silver, sold by an unregistered shop. -/
theorem two_reels :
    Offence true false 2000 100000 ∧ ¬ Offence true false 1900 100000 := by decide

/-- A finished item in which the metal is 2% of the value is far from the 50% test for products. -/
theorem finished_item_fails_value_test (v : Nat) (hv : 0 < v) :
    ¬ PreciousProduct (2 * v) (100 * v) := by
  unfold PreciousProduct; omega

#print axioms quantity_is_irrelevant
#print axioms one_milligram_line
#print axioms two_reels
#print axioms finished_item_fails_value_test
end B07_08
