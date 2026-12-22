/-!
# Defying a transport emergency order: fine up to $5,000. Late shareholding notice: up to $50,000

Provisions: Rapid Transit Systems Act 1995, ss 21F, 21R, 27C(1)(b) and 27F(2); Bus Services
Industry Act 2015, ss 28F, 28R, 33B, 33D(1)(b) and 33G(2), all inserted by Act 20 of 2024.

Assumptions
* Only criminal maximums are compared. A licensed train operator that is convicted also faces loss of
  its licence or a separate penalty under s 19 of the Rapid Transit Systems Act 1995.
* The investor knew of the contravention, so the s 21F and s 28F defences do not apply.
-/
namespace B17_10

inductive Firm
  | railLicensee          -- runs the trains
  | designatedRailFirm    -- designated but not licensed
  | busLicensee           -- Class 1 bus, depot or interchange licence
  | designatedBusFirm     -- designated but not licensed
  deriving DecidableEq

/-- s 27A(1) (rail: licensees and designated entities) and s 33B (bus: licensees left out):
the maximum fine for defying the Minister's order to act, where that power applies. -/
def defyFine : Firm → Option Nat
  | .railLicensee => some 5000
  | .designatedRailFirm => some 5000
  | .busLicensee => none
  | .designatedBusFirm => some 5000

/-- ss 21F and 28F: the 5% holder must give notice within 7 days. -/
def late (days : Nat) : Bool := 7 < days

/-- ss 21R and 28R: maximum fine for late notice, plus $5,000 for each day the offence goes on
after conviction. -/
def lateFine (days daysAfterConviction : Nat) : Nat :=
  if late days then 50000 + 5000 * daysAfterConviction else 0

/-- Wherever the emergency power applies, the late notice carries at least ten times the fine. -/
theorem late_notice_ten_times (f : Firm) (fine days after : Nat)
    (hf : defyFine f = some fine) (hd : 7 < days) : 10 * fine ≤ lateFine days after := by
  have h5 : fine = 5000 := by cases f <;> simp [defyFine] at hf <;> exact hf.symm
  simp [lateFine, late, hd, h5]

/-- One day after conviction costs the late investor as much as the whole maximum for defying
the order. -/
theorem one_extra_day (days : Nat) (hd : 7 < days) :
    lateFine days 1 - lateFine days 0 = 5000 := by simp [lateFine, late, hd]

/-- Day 7: nothing. Day 8: $50,000. -/
theorem example_days : lateFine 7 0 = 0 ∧ lateFine 8 0 = 50000 := by decide

#print axioms late_notice_ten_times
#print axioms one_extra_day
#print axioms example_days
end B17_10
