/-!
# Dropping a harmless paper flower from a drone indoors is a crime without a permit

Provisions: Air Navigation Act 1966, s 35(1), (2)(a), (4), (5), (8).

Assumptions: the machine is an unmanned aircraft; it is flown in Singapore; the drop is deliberate, so only the
permit defence in s 35(4)(c) is modelled; no exemption in subsidiary legislation. First offence, dollars.
-/
namespace B22_14

structure Drop where
  /-- dropped from an unmanned aircraft in flight, not thrown by hand -/
  fromDrone : Bool
  indoors : Bool
  /-- s 35(5)(a) -/
  someoneHurt : Bool
  /-- s 35(5)(b) -/
  propertyDamaged : Bool
  /-- s 35(5)(c) -/
  hazardCaused : Bool
  /-- s 35(4)(c): dropped as a discharge permit allows -/
  underPermit : Bool

/-- s 35(1) and (4)(c). By s 35(5) the harm caused is no part of the test, and s 35(1)(a) covers "indoors or
at any height". -/
def offence (d : Drop) : Bool := d.fromDrone && !d.underPermit

/-- s 35(2)(a). -/
def maxFine (d : Drop) : Nat := if offence d then 50000 else 0

/-- Two drops that differ only in harm and place get the same answer. -/
theorem harm_and_place_irrelevant (d : Drop) (indoors hurt damaged hazard : Bool) :
    maxFine { d with indoors := indoors, someoneHurt := hurt, propertyDamaged := damaged, hazardCaused := hazard }
      = maxFine d := by
  simp [maxFine, offence]

/-- For a deliberate drop from a drone, the permit is the only way out. -/
theorem only_a_permit_helps (d : Drop) (h : d.fromDrone = true) : maxFine d = 0 ↔ d.underPermit = true := by
  cases hp : d.underPermit <;> simp [maxFine, offence, h, hp]

/-- The flower at the wedding: from the drone, by hand, and from the drone with a permit. -/
theorem example_numbers :
    maxFine ⟨true, true, false, false, false, false⟩ = 50000 ∧
    maxFine ⟨false, true, false, false, false, false⟩ = 0 ∧
    maxFine ⟨true, true, false, false, false, true⟩ = 0 := by decide

#print axioms harm_and_place_irrelevant
#print axioms only_a_permit_helps
#print axioms example_numbers
end B22_14
