/-!
# Repainting a national monument carries a higher maximum than defacing it

Provisions: Preservation of Monuments Act 2009, ss 15(1)(b), 15(4), 22(1); Vandalism Act 1966, ss 2, 3.

Assumptions: maximum penalties for a single charge, leaving out daily fines for continuing offences. The Vandalism
Act applies only where its own definition is met, for example wilful damage to public property.
-/
namespace B27_04

inductive Offender
  | individual | other

inductive Charge
  | s15Works          -- repainting and other works without written permission
  | s22Defacing       -- wilfully defacing, damaging or interfering
  | vandalismAct      -- an act of vandalism

/-- Maximum fine in dollars. -/
def maxFine : Charge → Offender → Nat
  | .s15Works, .individual => 100000
  | .s15Works, .other => 200000
  | .s22Defacing, _ => 30000
  | .vandalismAct, _ => 2000

/-- Maximum jail in months for an individual. -/
def maxMonths : Charge → Nat
  | .s15Works => 12
  | .s22Defacing => 6
  | .vandalismAct => 36

/-- Whoever the offender is, the fine for unauthorised repainting is more than three times the fine for defacing. -/
theorem repainting_fine_over_triple (o : Offender) :
    3 * maxFine .s22Defacing o < maxFine .s15Works o := by cases o <;> decide

/-- The jail ceiling for repainting is exactly double. -/
theorem repainting_jail_double : maxMonths .s15Works = 2 * maxMonths .s22Defacing := by decide

/-- The limit of the finding: where the Vandalism Act applies, its jail ceiling is above both. -/
theorem vandalism_act_longer_jail :
    maxMonths .s15Works < maxMonths .vandalismAct ∧ maxMonths .s22Defacing < maxMonths .vandalismAct := by
  decide

#print axioms repainting_fine_over_triple
#print axioms repainting_jail_double
#print axioms vandalism_act_longer_jail

end B27_04
