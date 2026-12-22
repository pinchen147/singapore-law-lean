/-!
# The formula for sharing out insider-trading compensation can hand out twice the pot

Provisions: Securities and Futures Act 2001, s 236(3A), s 234(2) and (6); compare s 236L(7).

Assumptions
* "All other claims" means the claims of everyone except the claimant whose share is worked out.
* "The relationship A bears to B" is the ratio A / B.
* Both headline totals need claims as big as the cap.
* All claims are of the capped kind, so each proven amount is at most the cap (s 234(2)).
* They are all dealt with in one order, so no earlier order has reduced the cap (s 234(6)).
* Money is in whole units, rounded down.
-/
namespace B08_01

/-- s 236(3A): the lesser of (a) the proven claim and (b) the cap times the claim over the total of
all OTHER claims. With no other claims, the ratio in (b) does not exist. -/
def share (cap claim others : Nat) : Option Nat :=
  if others = 0 then none else some (min claim (cap * claim / others))

/-- Every claimant's share when all claims are settled in one order. -/
def shares (cap : Nat) (claims : List Nat) : List (Option Nat) :=
  claims.map fun a => share cap a (claims.sum - a)

/-- s 236L(7), the sister rule: the pro-rating compares the claim with ALL amounts proved. -/
def sisterShare (pot total claim : Nat) : Nat := min claim (pot * claim / total)

theorem share_full (cap x y : Nat) (hy : 0 < y) (h : y ≤ cap) : share cap x y = some x := by
  have hle : x ≤ cap * x / y := by
    rw [Nat.le_div_iff_mul_le hy, Nat.mul_comm x y]
    exact Nat.mul_le_mul_right x h
  have hne : y ≠ 0 := by omega
  simp [share, hne, Nat.min_eq_left hle]

/-- With two claimants the sharing-out never reduces anybody: each is paid in full. -/
theorem two_victims_paid_in_full (cap x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (hxc : x ≤ cap) (hyc : y ≤ cap) : shares cap [x, y] = [some x, some y] := by
  have h1 : x + y - x = y := by omega
  have h2 : x + y - y = x := by omega
  simp [shares, h1, h2, share_full cap x y hy hyc, share_full cap y x hx hxc]

/-- So whenever two claims together exceed the cap, the shares together exceed the cap. -/
theorem two_victims_break_cap (cap x y : Nat) (hx : 0 < x) (hy : 0 < y)
    (hxc : x ≤ cap) (hyc : y ≤ cap) (hover : cap < x + y) :
    ∃ a b, shares cap [x, y] = [some a, some b] ∧ cap < a + b :=
  ⟨x, y, two_victims_paid_in_full cap x y hx hy hxc hyc, hover⟩

/-- A single claimant has no "other claims" to be compared with. -/
theorem lone_victim_undefined (cap x : Nat) : shares cap [x] = [none] := by
  simp [shares, share]

theorem sister_aux (pot total : Nat) (l : List Nat) :
    (l.map (sisterShare pot total)).sum * total ≤ pot * l.sum := by
  induction l with
  | nil => simp
  | cons a t ih =>
    have h1 : sisterShare pot total a * total ≤ pot * a :=
      Nat.le_trans (Nat.mul_le_mul_right total (Nat.min_le_right _ _)) (Nat.div_mul_le_self _ _)
    simp only [List.map_cons, List.sum_cons, Nat.add_mul, Nat.mul_add]
    exact Nat.add_le_add h1 ih

/-- Under the sister rule the shares never exceed the pot, for any list of claims. -/
theorem sister_rule_within_pot (pot : Nat) (claims : List Nat) (h : 0 < claims.sum) :
    (claims.map (sisterShare pot claims.sum)).sum ≤ pot :=
  Nat.le_of_mul_le_mul_right (sister_aux pot claims.sum claims) h

/-- Cap $100,000, two claims of $100,000: $100,000 each, $200,000 in all. -/
theorem example_two : shares 100000 [100000, 100000] = [some 100000, some 100000] := by decide

/-- Cap $100,000, three claims of $100,000: $50,000 each, $150,000 in all. -/
theorem example_three :
    shares 100000 [100000, 100000, 100000] = [some 50000, some 50000, some 50000] := by decide

/-- The sister rule on the two-claim facts: $50,000 each. -/
theorem example_sister :
    [100000, 100000].map (sisterShare 100000 200000) = [50000, 50000] := by decide

#print axioms two_victims_paid_in_full
#print axioms two_victims_break_cap
#print axioms lone_victim_undefined
#print axioms sister_rule_within_pot
#print axioms example_two
#print axioms example_three
#print axioms example_sister
end B08_01
