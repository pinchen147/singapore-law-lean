/-!
# The phone-in-hand driving offence stops when the car stops

Provisions: Road Traffic Act 1961, s 65B(1), as amended by Act 18 of 2026, s 10, and the new s 65B(1B).

Assumptions: the case arises on or after 1 December 2026, when the change started; the vehicle is on a road or in a public place; the
device is not a wearable; only s 65B is modelled, not careless driving or the Road Traffic Rules.
-/
namespace B28_04

/-- Where the phone is: in the driver's hand, or touched while secured in a proper mounting. -/
inductive Phone | inHand | mounted
  deriving DecidableEq

structure Moment where
  speed : Nat
  phone : Phone
  operating : Bool

/-- s 65B(1) before the 2026 change: holding AND operating, while the vehicle is in motion. -/
def offenceBefore (m : Moment) : Prop := m.phone = .inHand ∧ m.operating = true ∧ 0 < m.speed

/-- s 65B(1) and (1B) after the change: holding, while the vehicle is in motion. A driver who touches a phone
secured in a mounting "does not hold the device". -/
def offenceAfter (m : Moment) : Prop := m.phone = .inHand ∧ 0 < m.speed

theorem stationary_is_never_an_offence (m : Moment) (h : m.speed = 0) : ¬ offenceBefore m ∧ ¬ offenceAfter m :=
  ⟨fun o => by have := o.2.2; omega, fun o => by have := o.2; omega⟩

theorem mounted_is_never_an_offence (speed : Nat) (operating : Bool) :
    ¬ offenceAfter ⟨speed, .mounted, operating⟩ := fun o => Phone.noConfusion o.1

theorem any_motion_in_hand_is_an_offence (speed : Nat) (operating : Bool) (h : 0 < speed) :
    offenceAfter ⟨speed, .inHand, operating⟩ := ⟨rfl, h⟩

theorem idle_phone_only_caught_since_2026 (speed : Nat) (h : 0 < speed) :
    ¬ offenceBefore ⟨speed, .inHand, false⟩ ∧ offenceAfter ⟨speed, .inHand, false⟩ :=
  ⟨fun o => Bool.noConfusion o.2.1, rfl, h⟩

#print axioms stationary_is_never_an_offence
#print axioms mounted_is_never_an_offence
#print axioms any_motion_in_hand_is_an_offence
#print axioms idle_phone_only_caught_since_2026
end B28_04
