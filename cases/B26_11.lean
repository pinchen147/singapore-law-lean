/-!
# Owners of 25% of 999-year flats can make the landowner give the land away

Land Titles (Strata) Act 1967, s 125A(1), (4), with ss 125(6) and 126(5).

Assumptions: registered leases, all of the same length; no other estate gazetted by the Minister; the
survey, notice and registration steps are completed with no valid objection.
-/
namespace B26_11

structure Development where
  flats : Nat
  leaseYears : Nat

/-- s 125A(1): leases of 999 years or more, and owners of not less than 25% of all the flats agree.
The landowner's own consent is not an input: the landowner "is deemed to have agreed". -/
def landTransfers (d : Development) (agreeing : Nat) : Prop :=
  999 ≤ d.leaseYears ∧ 25 * d.flats ≤ 100 * agreeing
instance (d : Development) (a : Nat) : Decidable (landTransfers d a) := by
  unfold landTransfers; infer_instance

/-- The land passes even if the owners of three times as many flats are against it. -/
theorem three_to_one_against (yes years : Nat) (h : 999 ≤ years) :
    landTransfers ⟨yes + 3 * yes, years⟩ yes := by
  unfold landTransfers
  exact ⟨h, by show 25 * (yes + 3 * yes) ≤ 100 * yes; omega⟩

/-- With shorter leases, not even every flat owner together can trigger the deemed agreement. -/
theorem below_999_never (flats years yes : Nat) (h : years < 999) :
    ¬ landTransfers ⟨flats, years⟩ yes := fun t => absurd t.1 (Nat.not_le.mpr h)

/-- 12 flats on 999-year leases: 3 owners are enough, 2 are not; on 998-year leases, 12 are not. -/
theorem example_12_flats :
    landTransfers ⟨12, 999⟩ 3 ∧ ¬ landTransfers ⟨12, 999⟩ 2 ∧ ¬ landTransfers ⟨12, 998⟩ 12 := by decide

#print axioms three_to_one_against
#print axioms below_999_never
#print axioms example_12_flats
end B26_11
