/-!
# Losing a fire hazard appeal can cost more than ignoring the order

Provisions: Fire Safety Act 1993, ss 31(5)(a) and 32(1), (4) and (5).

Assumptions
* The order is an abatement order that requires structural works, so it can be appealed.
* The appellant cannot prove both parts of the s 32(5) defence.
* The person who ignored the order complies as soon as convicted.
* Days are days on which the order was not complied with. Fines are maximums in dollars.
-/
namespace B24_06

/-- s 31(5)(a): the maximum for ignoring the order. Daily fines run only after conviction. -/
def ignored (daysBefore daysAfterConviction : Nat) : Nat :=
  if daysBefore = 0 then 0 else 10000 + 1000 * daysAfterConviction

/-- s 32(4) and (5): the maximum after a dismissed or abandoned appeal. -/
def lostAppeal (days : Nat) (substantialGround forDelay : Bool) : Nat :=
  if substantialGround && !forDelay then 0 else 1000 * days

/-- The failed appeal has the higher maximum exactly from day 11. -/
theorem appeal_worse_iff (d : Nat) (h : 0 < d) :
    ignored d 0 < lostAppeal d false true ↔ 11 ≤ d := by
  have : d ≠ 0 := by omega
  simp [ignored, lostAppeal, this]
  omega

/-- There is no cap: any sum is passed by a long enough failed appeal. -/
theorem no_cap (x : Nat) : ∃ d, x < lostAppeal d false true :=
  ⟨x + 1, by simp [lostAppeal]; omega⟩

/-- Substantial ground alone does not save an appeal brought merely for delay. -/
theorem ground_not_enough (d : Nat) : lostAppeal d true true = lostAppeal d false true := by
  simp [lostAppeal]

/-- 100 days: $10,000 for ignoring, $100,000 for appealing and losing. -/
theorem example_100 : ignored 100 0 = 10000 ∧ lostAppeal 100 false true = 100000 := by decide

#print axioms appeal_worse_iff
#print axioms no_cap
#print axioms ground_not_enough
#print axioms example_100
end B24_06
