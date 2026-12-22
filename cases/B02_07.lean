/-!
Mispricing between related parties can draw a bigger surcharge than tax avoidance.
Provisions: Income Tax Act 1947, s 33A(2) and s 34E(1).
Assumptions: each case falls under only one of the rules; the same adjustment in each;
nothing is remitted; year of assessment 2023 or later.
Units: adjustment `a` in dollars, tax rate `r` in tenths of a per cent, surcharges in
hundred-thousandths of a dollar.
-/
namespace B02_07

/-- s 33A(2): 50% of the additional tax, which is `r`/1000 of the adjustment. -/
def avoidance (a r : Nat) : Nat := 50 * (a * r)

/-- s 34E(1): 5% of the adjustment itself, whatever the tax rate. -/
def mispricing (a : Nat) : Nat := 5 * (a * 1000)

/-- For every adjustment, mispricing draws the larger surcharge exactly when the rate is
below 10%. -/
theorem mispricing_worse_iff (a r : Nat) (ha : a > 0) :
    mispricing a > avoidance a r ↔ r < 100 := by
  unfold mispricing avoidance
  have h : a * 100 > a * r ↔ r < 100 := by
    constructor
    · intro h; exact Nat.lt_of_mul_lt_mul_left h
    · intro h; exact Nat.mul_lt_mul_of_pos_left h ha
  omega

/-- Where no extra tax results, avoidance draws nothing and mispricing still draws 5%. -/
theorem no_tax_still_pays (a : Nat) (ha : a > 0) : avoidance a 0 = 0 ∧ mispricing a > 0 := by
  unfold avoidance mispricing; omega

/-- On $1,000,000: at 5%, $25,000 against $50,000; at 17%, $85,000 against $50,000. -/
theorem example_million :
    avoidance 1000000 50 = 25000 * 100000 ∧ mispricing 1000000 = 50000 * 100000 ∧
    avoidance 1000000 170 = 85000 * 100000 := by decide

#print axioms mispricing_worse_iff
#print axioms no_tax_still_pays
#print axioms example_million
end B02_07
