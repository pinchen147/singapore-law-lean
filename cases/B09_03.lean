/-!
# Under a 2025 law not yet started, donating biscuits brought back from holiday can be a crime

Provisions: Food Safety and Security Act 2025, ss 8(3)(a), 8(5)(b), 160(1), 161(1), 161(2), 164(3), 171(3).

Assumptions: the sections quoted are treated as in force, though no start notice was found as of December 2026; the food came in under the private consumption allowance and is neither
prohibited food nor food of higher regulatory concern; no exemption under s 320 or 321.
-/
namespace B09_03

/-- Where the food goes. -/
inductive Use
  | eatIt
  | giveToFriend    -- to an individual, as part of a non-commercial personal relationship
  | donate          -- to a food bank or other charity
  | sell
  deriving DecidableEq

/-- s 8(3)(a): supply includes selling and donating or giving away for nothing. -/
def IsSupplyInWords : Use → Bool
  | .eatIt => false
  | _ => true

/-- s 8(5)(b): the Act does not extend to gifts within a personal relationship. -/
def OutsideAct : Use → Bool
  | .giveToFriend => true
  | _ => false

/-- One disposal of food. -/
structure Disposal where
  use : Use
  imported : Bool
  privateOnly : Bool         -- imported on the basis that it was for private consumption only
  prohibitedOrHighConcern : Bool
  knew : Bool                -- knew, or ought reasonably to have known, that basis

/-- s 161(1): no mental element, because s 161(2) makes liability strict. -/
def StrictOffence (d : Disposal) : Prop :=
  (IsSupplyInWords d.use = true ∧ OutsideAct d.use = false) ∧
  d.prohibitedOrHighConcern = false ∧ d.imported = true ∧ d.privateOnly = true

/-- s 160(1): the same with knowledge. -/
def KnowingOffence (d : Disposal) : Prop := StrictOffence d ∧ d.knew = true

/-- For food brought in on the personal allowance, the offence is complete exactly when the food is
donated or sold. What the giver knew makes no difference. -/
theorem guilty_exactly_when_donated_or_sold (u : Use) (k : Bool) :
    StrictOffence ⟨u, true, true, false, k⟩ ↔ u = .donate ∨ u = .sell := by
  cases u <;> simp [StrictOffence, IsSupplyInWords, OutsideAct]

/-- Donating is treated exactly like selling, for every kind of food and state of mind. -/
theorem charity_is_treated_like_a_sale (i p h k : Bool) :
    StrictOffence ⟨.donate, i, p, h, k⟩ ↔ StrictOffence ⟨.sell, i, p, h, k⟩ := by
  simp [StrictOffence, IsSupplyInWords, OutsideAct]

/-- The traveller who knows how the food came in also commits the heavier offence by donating it. -/
theorem same_box_friend_or_food_bank :
    ¬ StrictOffence ⟨.giveToFriend, true, true, false, true⟩ ∧
    KnowingOffence ⟨.donate, true, true, false, true⟩ := by
  simp [KnowingOffence, StrictOffence, IsSupplyInWords, OutsideAct]

#print axioms guilty_exactly_when_donated_or_sold
#print axioms charity_is_treated_like_a_sale
#print axioms same_box_friend_or_food_bank
end B09_03
