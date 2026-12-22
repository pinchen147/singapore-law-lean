/-!
# The tenth member can turn an unregistered hobby club into an unlawful society

Provisions: Societies Act 1966, s 2 ("society"), s 14(1), (2) and (3).
Assumptions: the group is a club or association active in Singapore; none of exclusions (a) to (i)
in s 2 applies unless `excluded` is true; the number 10 in s 2 is treated as a requirement, as
s 21(1)(c) suggests; the real number of members is proved.
Jail terms are in months.
-/
namespace B29_03

structure Club where
  members : Nat
  registered : Bool
  excluded : Bool

/-- s 2: 10 or more persons, whatever the object, unless excluded. -/
def Society (c : Club) : Prop := 10 ≤ c.members ∧ c.excluded = false

/-- s 14(1): every society that is not registered is deemed unlawful. -/
def Unlawful (c : Club) : Prop := Society c ∧ c.registered = false

instance (c : Club) : Decidable (Unlawful c) := by
  unfold Unlawful Society; infer_instance

inductive Role | manager | member

/-- s 14(2) for whoever manages, s 14(3) for whoever is a member. -/
def maxMonths (c : Club) (r : Role) : Nat :=
  if Unlawful c then (match r with | .manager => 60 | .member => 36) else 0

def join (c : Club) : Club := { c with members := c.members + 1 }

theorem unlawful_iff_ten (c : Club) (hr : c.registered = false) (hx : c.excluded = false) :
    Unlawful c ↔ 10 ≤ c.members := by
  simp [Unlawful, Society, hr, hx]

theorem one_joiner_flips_exactly_at_nine (c : Club) (hr : c.registered = false)
    (hx : c.excluded = false) : (¬ Unlawful c ∧ Unlawful (join c)) ↔ c.members = 9 := by
  simp [Unlawful, Society, join, hr, hx]; omega

theorem registering_removes_risk (c : Club) (r : Role) (h : c.registered = true) :
    maxMonths c r = 0 := by
  simp [maxMonths, Unlawful, h]

/-- A nine-member book club, then the tenth reader joins. -/
theorem example_book_club :
    maxMonths ⟨9, false, false⟩ .manager = 0 ∧ maxMonths ⟨9, false, false⟩ .member = 0 ∧
    maxMonths (join ⟨9, false, false⟩) .manager = 60 ∧
    maxMonths (join ⟨9, false, false⟩) .member = 36 := by decide

#print axioms unlawful_iff_ten
#print axioms one_joiner_flips_exactly_at_nine
#print axioms registering_removes_risk
#print axioms example_book_club
end B29_03
