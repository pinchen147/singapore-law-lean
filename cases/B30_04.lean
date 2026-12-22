/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
Fine caps for a company: ignoring the data centre regulator's notice $100,000, lying in reply $10,000.
Provisions: Digital Infrastructure Act 2026, s 34(3) and s 51(1) and (3).
Assumptions: the offender is a company; the silent one keeps operating the building; the lie is
charged under s 51 and is not also treated as a failure to comply with the notice.
Units: whole dollars; months of jail.
-/
namespace B30_04

/-- How the company deals with the notice. -/
inductive Reply | silent | lie

/-- Maximum fine; `d` is days of continuing after conviction. s 34(3) adds $5,000 a day; s 51(3)
has no daily fine. -/
def maxFine : Reply → Nat → Nat
  | .silent, d => 100000 + 5000 * d
  | .lie, _ => 10000

/-- Maximum jail for a human offender: none under s 34(3), 12 months under s 51(3). -/
def maxJail : Reply → Nat
  | .silent => 0
  | .lie => 12

/-- Silence always risks at least ten times the fine for lying. -/
theorem silence_ten_times (d : Nat) : maxFine .silent d ≥ 10 * maxFine .lie d := by
  simp [maxFine]

/-- The gap is $90,000 at conviction and grows by $5,000 a day. -/
theorem gap_grows (d : Nat) : maxFine .silent d - maxFine .lie d = 90000 + 5000 * d := by
  simp [maxFine]; omega

/-- For a human being the jail ranking is the other way. -/
theorem people_reversed : maxJail .silent < maxJail .lie := by decide

#print axioms silence_ten_times
#print axioms gap_grows
#print axioms people_reversed
end B30_04
