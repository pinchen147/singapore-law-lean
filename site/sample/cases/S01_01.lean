/-!
SAMPLE. The Umbrella Tax Act is made up.
Umbrella Tax Act, s 7(1) and s 7(2)(a). Assumes each umbrella rents for $12. Amounts are in cents.
-/
namespace S01_01

/-- s 7: no levy up to 1,000 umbrellas; above that, $4.80 on each one. -/
def levy (n : Nat) : Nat := if n ≤ 1000 then 0 else 480 * n

/-- What the stall keeps. -/
def keeps (n : Nat) : Int := 1200 * (n : Int) - (levy n : Int)

theorem levy_is_zero_below (n : Nat) (h : n ≤ 1000) : levy n = 0 := by
  simp [levy, h]

theorem one_more_costs : keeps 1000 - keeps 1001 = 479280 := by decide

#print axioms levy_is_zero_below
#print axioms one_more_costs

end S01_01
