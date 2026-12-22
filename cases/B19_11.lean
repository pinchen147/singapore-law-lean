/-!
# Confiscation orders: one dollar over $20,000 lifts maximum default jail from 2 to 5 years

Provisions: Corruption, Drug Trafficking and Other Serious Crimes (Confiscation of Benefits)
Act 1992, s 17(1)(b)(i) to (iv).

Assumptions: the whole amount is unpaid; maximum terms; whole dollars.
-/
namespace B19_11

/-- s 17(1)(b): longest default term in years for an order of `x` dollars. -/
def cap (x : Nat) : Nat :=
  if x ≤ 20000 then 2 else if x ≤ 50000 then 5 else if x ≤ 100000 then 7 else 10

theorem never_falls (x y : Nat) (h : x ≤ y) : cap x ≤ cap y := by
  simp only [cap]; repeat' split
  all_goals omega

/-- The only one-dollar jumps, and their sizes. -/
theorem jumps (x : Nat) : cap (x + 1) - cap x =
    if x = 20000 then 3 else if x = 50000 then 2 else if x = 100000 then 3 else 0 := by
  simp only [cap]; repeat' split
  all_goals omega

theorem flat_above_100000 (x : Nat) (h : x > 100000) : cap x = 10 := by
  simp only [cap]; repeat' split
  all_goals omega

theorem example_numbers : cap 20000 = 2 ∧ cap 20001 = 5 ∧ cap 100001 = cap 100000000 := by decide

#print axioms never_falls
#print axioms jumps
#print axioms flat_above_100000
#print axioms example_numbers
end B19_11
