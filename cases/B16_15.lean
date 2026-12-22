/-!
# A 1934 hospital law still offers life membership for $500

Provisions: Saint Andrew's Mission Hospital Ordinance 1934, s 7(2), (3).

Assumptions: a member pays exactly $12 in every second calendar year; the $12 subscriptions count towards the $500
"in the aggregate"; the member lives long enough.
-/
namespace B16_15

/-- Total subscribed after `n` payments of $12. -/
def subscribed (n : Nat) : Nat := 12 * n

/-- s 7(3): each payment covers the rest of that year and the next year, so paying every second year leaves no gap. -/
def yearsCovered (n : Nat) : Nat := 2 * n

/-- s 7(2): life membership once $500 has been subscribed in the aggregate. -/
def lifeMember (n : Nat) : Prop := subscribed n ≥ 500

theorem life_membership_at_payment_42 (n : Nat) : lifeMember n ↔ n ≥ 42 := by
  unfold lifeMember subscribed; omega

/-- 41 payments cost $492 and cover 82 calendar years; the 42nd, in year 83, buys life membership. -/
theorem example_years : subscribed 41 = 492 ∧ yearsCovered 41 = 82 ∧ subscribed 42 = 504 := by decide

#print axioms life_membership_at_payment_42
#print axioms example_years
end B16_15
