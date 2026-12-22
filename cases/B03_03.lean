/-!
# Stamp your home purchase papers one day late and the bill can double

Provisions: Stamp Duties Act 1929, ss 46(1)(a) to (c) and 47; First Schedule Article 3(a)(iii)(A).

Assumptions: signed in Singapore; no duty paid before; the Commissioner does not reduce or remit the penalty
under s 46(2); day 14 is not a Sunday or public holiday. Three months is a parameter `m`, in days, more
than 14. Whole dollars.
-/
namespace B03_03

/-- s 46(1): duty plus penalty when stamped `day` days after signing (s 47: the day after signing is day 1). -/
def bill (m duty day : Nat) : Nat :=
  if day ≤ 14 then duty
  else if day ≤ m then duty + max 10 duty
  else duty + max 25 (4 * duty)

/-- For any duty of $10 or more, day 14 costs the duty and day 15 costs exactly twice the duty. -/
theorem one_day_doubles (m duty : Nat) (hm : 14 < m) (h : 10 ≤ duty) :
    bill m duty 14 = duty ∧ bill m duty 15 = 2 * duty := by
  have h15 : 15 ≤ m := hm
  simp [bill, h15]; omega

/-- One day late and any later day within the three months cost the same. -/
theorem lateness_within_three_months_is_flat (m duty a b : Nat)
    (ha : 14 < a) (ham : a ≤ m) (hb : 14 < b) (hbm : b ≤ m) : bill m duty a = bill m duty b := by
  simp [bill, Nat.not_le.mpr ha, Nat.not_le.mpr hb, ham, hbm]

/-- After three months the bill is five times any duty of $7 or more. -/
theorem after_three_months_five_times (m duty day : Nat) (hm : 14 < m) (hd : m < day) (h : 7 ≤ duty) :
    bill m duty day = 5 * duty := by
  have h1 : ¬ day ≤ 14 := by omega
  have h2 : ¬ day ≤ m := by omega
  simp [bill, h1, h2]; omega

/-- Article 3(a)(iii)(A): buyer's duty on a home. -/
def homeDuty (price : Nat) : Nat :=
  (1 * min price 180000 + 2 * (min price 360000 - 180000) + 3 * (min price 1000000 - 360000)
    + 4 * (price - 1000000)) / 100

/-- A $1,000,000 home: $24,600, then $49,200, then $123,000. -/
theorem example_million_dollar_home :
    homeDuty 1000000 = 24600 ∧ bill 91 (homeDuty 1000000) 14 = 24600 ∧
    bill 91 (homeDuty 1000000) 15 = 49200 ∧ bill 91 (homeDuty 1000000) 92 = 123000 := by decide

#print axioms one_day_doubles
#print axioms lateness_within_three_months_is_flat
#print axioms after_three_months_five_times
#print axioms example_million_dollar_home
end B03_03
