/-!
# Criminal fine limits for a transport order and a late notice

Rapid Transit Systems Act 1995, ss 21F, 21R, 27A, 27C(1)(b) and 27F(2).
Bus Services Industry Act 2015, ss 28F, 28R, 33B, 33D(1)(b) and 33G(2).
Interpretation Act 1965, s 50.

The emergency order is valid. Only criminal maximums are compared.
The notice concerns a person who becomes a 5% controller through an increase
in equity or voting power on or after the effective designation date.
Day one is the following day. The examples use the investor's own purchase,
awareness at the time of breach and a seventh day that is neither a Sunday
nor a public holiday. Neither statutory defence is available in those examples.
-/
namespace B17_10

inductive Firm
  | railLicensee
  | designatedRailOperator   -- not a licensee
  | excludedBusOperator      -- Class 1 bus service, bus depot or bus interchange licence
  | designatedBusOperator    -- none of the three excluded licences
  | equityHolderOnly         -- no operating designation or rail licence
  deriving DecidableEq

def defyFine : Firm → Option Nat
  | .railLicensee | .designatedRailOperator | .designatedBusOperator => some 5000
  | .excludedBusOperator | .equityHolderOnly => none

structure Notice where
  /-- Consecutive Sundays or public holidays starting at day seven. -/
  extensionDays : Nat
  /-- All conditions of subsection (3), including timely notice after discovery. -/
  unawareDefence : Bool
  /-- All conditions of subsection (4), including timely notice of the breach. -/
  associateDefence : Bool

def ordinary : Notice := ⟨0, false, false⟩

def late (n : Notice) (days : Nat) : Bool := 7 + n.extensionDays < days

/-- Count each day or part-day of a continuing offence after conviction once.
The count is zero if the offence does not continue after conviction. -/
def lateFine (n : Notice) (days continuingDays : Nat) : Nat :=
  if late n days && !n.unawareDefence && !n.associateDefence then
    50000 + 5000 * continuingDays
  else 0

theorem late_notice_ten_times (f : Firm) (fine days after : Nat)
    (hf : defyFine f = some fine) (hd : 7 < days) : 10 * fine ≤ lateFine ordinary days after := by
  have h5 : fine = 5000 := by cases f <;> simp [defyFine] at hf <;> exact hf.symm
  simp [lateFine, late, ordinary, hd, h5]

theorem one_extra_day (days after : Nat) (hd : 7 < days) :
    lateFine ordinary days (after + 1) - lateFine ordinary days after = 5000 := by
  simp [lateFine, late, ordinary, hd, Nat.mul_add]
  omega

theorem example_days : lateFine ordinary 7 0 = 0 ∧ lateFine ordinary 8 0 = 50000 := by decide

#print axioms late_notice_ten_times
#print axioms one_extra_day
#print axioms example_days
end B17_10
