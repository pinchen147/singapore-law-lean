/-!
# A hotel's $500 cap on lost property covers laptops but not horses

Provisions: Innkeepers Act 1970, ss 2, 3(1).

Assumptions: the hotel is liable at common law for the lost item, animals included; no wilful act, default or
neglect by the hotel or its staff; no safe-custody deposit was made or refused; the s 5 notice is on display.
Whole dollars.
-/
namespace B25_05

inductive Item
  | horse | otherLiveAnimal | animalGear | car | carriage | otherGoods
  deriving DecidableEq

/-- Section 3(1): "not being a horse or other live animal, or any gear appertaining thereto or any car or carriage". -/
def outsideCap : Item → Bool
  | .otherGoods => false
  | _ => true

/-- Section 3(1): the most the guest can recover for an item of this value. -/
def maxClaim (i : Item) (value : Nat) : Nat :=
  if outsideCap i then value else min value 500

/-- Ordinary goods never bring more than $500. -/
theorem goods_at_most_500 (value : Nat) : maxClaim .otherGoods value ≤ 500 := by
  simp [maxClaim, outsideCap]; omega

/-- For equal value, an animal, its gear or a car beats ordinary goods exactly when the value is above $500. -/
theorem excluded_beats_goods_iff (i : Item) (value : Nat) (h : outsideCap i = true) :
    maxClaim .otherGoods value < maxClaim i value ↔ 500 < value := by
  have hi : maxClaim i value = value := by simp [maxClaim, h]
  have hg : maxClaim .otherGoods value = min value 500 := by simp [maxClaim, outsideCap]
  rw [hi, hg]; omega

/-- A $3,000 laptop: $500. A $3,000 saddle: $3,000. -/
theorem laptop_versus_saddle :
    maxClaim .otherGoods 3000 = 500 ∧ maxClaim .animalGear 3000 = 3000 := by decide

#print axioms goods_at_most_500
#print axioms excluded_beats_goods_iff
#print axioms laptop_versus_saddle

end B25_05
