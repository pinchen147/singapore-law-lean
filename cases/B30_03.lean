/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
Fine caps for a cloud company: defying an emergency order $50,000, no licence $100,000 or more.
Provisions: Digital Infrastructure Act 2026, s 18(4) and s 7(2); Schedule, para 3 (revenue line).
Assumptions: the offender is a company, so jail cannot be imposed on it; one offence each.
Units: whole dollars; months of jail.
-/
namespace B30_03

/-- The two offences. -/
inductive Offence | defyEmergencyOrder | noLicence

/-- Maximum fine; `d` is days of continuing after conviction. s 18(4) has no daily fine; s 7(2)
adds $10,000 a day. -/
def maxFine : Offence → Nat → Nat
  | .defyEmergencyOrder, _ => 50000
  | .noLicence, d => 100000 + 10000 * d

/-- Maximum jail for a human offender: 10 years under s 18(4), none under s 7(2). -/
def maxJail : Offence → Nat
  | .defyEmergencyOrder => 120
  | .noLicence => 0

/-- For any number of days, the company's fine for having no licence is at least double. -/
theorem no_licence_at_least_double (d : Nat) :
    maxFine .noLicence d ≥ 2 * maxFine .defyEmergencyOrder d := by
  simp [maxFine]

/-- A cloud provider at or above the $100 million revenue line risks at most 0.05% of a year's
Singapore revenue by defying the order. -/
theorem tiny_share_of_revenue (revenue d : Nat) (h : 100000000 ≤ revenue) :
    2000 * maxFine .defyEmergencyOrder d ≤ revenue := by
  simp [maxFine]; omega

/-- Thirty days after conviction: $400,000 against $50,000. -/
theorem thirty_days :
    maxFine .noLicence 30 = 400000 ∧ maxFine .defyEmergencyOrder 30 = 50000 := by decide

/-- For a human being the ranking is the other way: only defiance carries jail. -/
theorem people_reversed : maxJail .noLicence < maxJail .defyEmergencyOrder := by decide

#print axioms no_licence_at_least_double
#print axioms tiny_share_of_revenue
#print axioms thirty_days
#print axioms people_reversed
end B30_03
