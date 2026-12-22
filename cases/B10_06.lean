/-!
# A co-op with exactly 3,000 members fits neither delegate-meeting rule

Provisions: Co-operative Societies Act 1979, s 51(1) ("more than 3,000 members") and s 51(7) ("less
than 3,000 members", on application to the Registrar).

Assumption: these are the only two routes to a meeting of delegates for a primary society, and the
Minister has made no exemption order under s 97 or s 97A.
-/
namespace B10_06

/-- s 51(1): the society may use delegates without asking. -/
def asOfRight (members : Nat) : Prop := members > 3000

/-- s 51(7): the society may apply to the Registrar. -/
def mayApply (members : Nat) : Prop := members < 3000

/-- Exactly one size of society has no route at all: 3,000. -/
theorem gap_is_exactly_3000 (n : Nat) : (¬ asOfRight n ∧ ¬ mayApply n) ↔ n = 3000 := by
  unfold asOfRight mayApply
  omega

/-- One member fewer or one member more restores a route. -/
theorem neighbours_have_a_route : mayApply 2999 ∧ asOfRight 3001 := by
  unfold asOfRight mayApply
  omega

#print axioms gap_is_exactly_3000
#print axioms neighbours_have_a_route

end B10_06
