/-!
# Ignoring a condo fee demand for two weeks can be a crime, whatever the amount

Provision: Building Maintenance and Strata Management Act 2004, s 40(9) and (10).

Assumptions: the levy and the demand are valid. Days are counted from the day the fee fell due (day 0);
the "14th day after" service on day `s` is day `s + 14`. Money in dollars.
-/
namespace B13_12

/-- s 40(9): a demand may be served once the fee was not paid on or before the 30th day after it fell due. -/
def demandAllowed (served : Nat) : Prop := 30 < served

/-- s 40(10): an offence unless paid before the 14th day after service. -/
def offence (served paid : Nat) : Prop := ¬ paid < served + 14

/-- Largest fine on conviction, and the further daily fine after conviction. -/
def maxFine : Nat := 10000
def maxDaily : Nat := 100

/-- Paying on the 14th day itself is already too late; the 13th is the last safe day. -/
theorem fourteenth_day_too_late (served : Nat) :
    offence served (served + 14) ∧ ¬ offence served (served + 13) := by
  unfold offence; omega

/-- Nobody commits the offence who pays within 44 days of the fee falling due. -/
theorem safe_for_44_days (served paid : Nat) (h : demandAllowed served) (hp : paid ≤ 44) :
    ¬ offence served paid := by
  unfold offence demandAllowed at *; omega

/-- A $250 fee: the maximum fine is 40 times the debt. -/
theorem example_250 : maxFine = 40 * 250 ∧ maxFine + 30 * maxDaily = 13000 := by decide

#print axioms fourteenth_day_too_late
#print axioms safe_for_44_days
#print axioms example_250
end B13_12
