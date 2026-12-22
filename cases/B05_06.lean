/-!
As written, some finance offences fine a company nothing if fixed before conviction.
Provisions: Finance Companies Act 1967, ss 8(4), 21(3), 48 (ss 14(5) and 29(3) follow the s 21(3) pattern);
Chit Funds Act 1971, ss 13(4), 48(2).
Assumptions: whole days; the default runs from day `start` up to but not including day `stop`; only the
company's own fine is counted (directors face separate offences); a daily fine counts as a penalty
"expressly provided", so s 48 does not apply.
-/
namespace B05_06

structure Default where
  start : Nat
  stop : Nat
  conviction : Nat

/-- "for every day during which the default continues after conviction". -/
def daysAfterConviction (d : Default) : Nat := d.stop - max d.start d.conviction

/-- "for every day during which the default continues", as in s 8(4). -/
def allDays (d : Default) : Nat := d.stop - d.start

/-- Section 48: the general fine of up to $20,000 applies only where "no penalty is expressly provided". -/
def maxFine (express : Option Nat) : Nat := express.getD 20000

/-- Section 21(3): up to $5,000 for each day after conviction. -/
def s21Max (d : Default) : Nat := maxFine (some (5000 * daysAfterConviction d))

/-- Section 8(4): up to $2,000 for each day of default. -/
def s8Max (d : Default) : Nat := maxFine (some (2000 * allDays d))

/-- However long the default lasted, ending it by the day of conviction makes the maximum fine zero. -/
theorem fixed_before_conviction_zero (d : Default) (h : d.stop ≤ d.conviction) : s21Max d = 0 := by
  have : daysAfterConviction d = 0 := by simp only [daysAfterConviction]; omega
  simp [s21Max, maxFine, this]

/-- The maximum is above zero only if the company is still in default after conviction. -/
theorem fine_only_if_still_in_default (d : Default) :
    0 < s21Max d ↔ d.start < d.stop ∧ d.conviction < d.stop := by
  simp only [s21Max, maxFine, daysAfterConviction, Option.getD_some]; omega

/-- 1,000 days of default ending the day before conviction: $0 under s 21(3), $2,000,000 under s 8(4). -/
theorem thousand_days :
    s21Max ⟨0, 1000, 1001⟩ = 0 ∧ s8Max ⟨0, 1000, 1001⟩ = 2000000 := by decide

#print axioms fixed_before_conviction_zero
#print axioms fine_only_if_still_in_default
#print axioms thousand_days
end B05_06
