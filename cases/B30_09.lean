/-!
These sections had not started, as far as we could find, in December 2026; the model shows what they will do.
Leaking a scam order is punished harder than ignoring it, for individuals only.
Provisions: Protection from Scams Act 2025, new s 6F(2) and s 6M(6), inserted by Act 21 of 2026.
Assumptions: no reasonable excuse; one breach each; daily fines run only after conviction.
Units: whole dollars; months of jail.
-/
namespace B30_09

inductive Who | individual | company
inductive Breach | ignore | leak

/-- Maximum fine; `d` is days of continuing after conviction (only s 6F has a daily fine). -/
def maxFine : Who → Breach → Nat → Nat
  | .individual, .ignore, d => 20000 + 2000 * d
  | .individual, .leak, _ => 125000
  | .company, .ignore, d => 1000000 + 100000 * d
  | .company, .leak, _ => 250000

/-- Maximum jail for an individual: 12 months under s 6F(2)(a), 3 years under s 6M(6)(a). -/
def maxJail : Breach → Nat
  | .ignore => 12
  | .leak => 36

/-- An individual who ignores the order stays below the leaker's fine for 52 days after
conviction, and passes it from day 53. -/
theorem individual_leak_worse_iff (d : Nat) :
    maxFine .individual .ignore d < maxFine .individual .leak d ↔ d ≤ 52 := by
  simp [maxFine]; omega

/-- For a company, ignoring the order always risks at least four times the fine for leaking. -/
theorem company_flips (d : Nat) :
    maxFine .company .ignore d ≥ 4 * maxFine .company .leak d := by
  simp [maxFine]

/-- Individual at conviction: 6.25 times the fine and 3 times the jail for the leak. -/
theorem individual_ratios :
    4 * maxFine .individual .leak 0 = 25 * maxFine .individual .ignore 0 ∧
    maxJail .leak = 3 * maxJail .ignore := by decide

#print axioms individual_leak_worse_iff
#print axioms company_flips
#print axioms individual_ratios
end B30_09
