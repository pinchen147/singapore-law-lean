/-!
# The smallest civil penalty is twice the largest criminal fine

Provisions: Securities and Futures Act 2001, s 133(1) and (2), s 134(1) and (2), s 137ZD(1) and (2).

Assumptions
* The person is a director of a listed company, and hides the holding intentionally or recklessly.
* The daily fine for continuing after conviction is left out.
* The civil order is not made by consent under s 137ZD(3), where other terms can be agreed.
-/
namespace B08_07

/-- The matters a director must notify under s 133(1)(a) to (f). -/
inductive Item
  | ownShares | relatedShares          -- (a)(i), (a)(ii)
  | ownDebentures | relatedDebentures  -- (b)(i), (b)(ii)
  | ownOptions | relatedOptions        -- (c)(i), (c)(ii)
  | ownContracts | relatedContracts    -- (d)(i), (d)(ii)
  | ownFund | relatedFund              -- (e)(i), (e)(ii)
  | prescribed                         -- (f)
  deriving DecidableEq

/-- s 134(1)(a): the items the serious offence lists. -/
def seriousList : List Item :=
  [.ownShares, .ownDebentures, .ownOptions, .ownContracts, .prescribed]

/-- The maximum fine for deliberate silence: s 134(1) if the item is listed, otherwise s 134(2). -/
def criminalMax (i : Item) : Nat := if i ∈ seriousList then 250000 else 25000

/-- s 137ZD(2): the amounts a court may order. s 137ZD(1)(a)(i) covers the whole of s 133(1). -/
def civilAllowed (penalty : Nat) : Prop := 50000 ≤ penalty ∧ penalty ≤ 2000000

/-- For every item left out of the serious offence, every fine a criminal court may impose is at
most half of every penalty a civil court may order. -/
theorem civil_floor_twice_criminal_ceiling (i : Item) (h : i ∉ seriousList)
    (fine penalty : Nat) (hf : fine ≤ criminalMax i) (hp : civilAllowed penalty) :
    2 * fine ≤ penalty := by
  simp only [criminalMax, h, ite_false] at hf
  unfold civilAllowed at hp
  omega

/-- Shares, debentures, options and contracts in a related company are all left out. -/
theorem related_company_items_left_out :
    ∀ i ∈ [Item.relatedShares, .relatedDebentures, .relatedOptions, .relatedContracts],
      i ∉ seriousList ∧ criminalMax i = 25000 := by decide

/-- The same silence about the director's own company: up to $250,000. -/
theorem example_own_company : criminalMax .ownShares = 250000 := by decide

#print axioms civil_floor_twice_criminal_ceiling
#print axioms related_company_items_left_out
#print axioms example_own_company
end B08_07
