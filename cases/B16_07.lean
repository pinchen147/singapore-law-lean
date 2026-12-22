/-!
# You may drive a frail parent to vote, but waiting outside looks like an offence

Provisions: Presidential Elections Act 1991, s 53(1), (2), (3), (4), s 64(1)(d), (3).

Assumptions: "wait outside any polling station" is read as written and covers waiting beside a car parked just
outside; it is polling day between 8 a.m. and 8 p.m.; the car is within 100 metres.
-/
namespace B16_07

structure Trip where
  /-- the voter is the driver's spouse, parent or child -/
  closeFamily : Bool
  /-- the voter is sick, infirm or disabled -/
  frail : Bool
  minutesParked : Nat
  minutesNeeded : Nat
  minutesWaitingOutside : Nat
  /-- the driver is waiting to go in and cast his or her own vote -/
  waitingToVote : Bool

/-- s 53(1) to (3). -/
def drivingLawful (t : Trip) : Bool := t.closeFamily

/-- s 53(4): parking is allowed for a frail voter, for as long as reasonably necessary. -/
def parkingLawful (t : Trip) : Bool :=
  t.minutesParked == 0 || (t.frail && decide (t.minutesParked ≤ t.minutesNeeded))

/-- s 64(1)(d): the only exception is waiting to enter and vote. -/
def waitingOffence (t : Trip) : Bool := decide (t.minutesWaitingOutside > 0) && !t.waitingToVote

/-- However lawful the drive and the parking, any wait outside by a driver not going in to vote is an offence. -/
theorem lawful_trip_unlawful_wait (needed waited : Nat) (h : waited > 0) :
    let t : Trip := ⟨true, true, needed, needed, waited, false⟩
    drivingLawful t = true ∧ parkingLawful t = true ∧ waitingOffence t = true := by
  simp [drivingLawful, parkingLawful, waitingOffence, h]

theorem voters_frailty_is_no_excuse (t : Trip) (b : Bool) :
    waitingOffence { t with frail := b } = waitingOffence t := rfl

theorem only_two_ways_out (t : Trip) :
    waitingOffence t = false ↔ t.minutesWaitingOutside = 0 ∨ t.waitingToVote = true := by
  cases h : t.waitingToVote <;> simp [waitingOffence, h]

#print axioms lawful_trip_unlawful_wait
#print axioms voters_frailty_is_no_excuse
#print axioms only_two_ways_out
end B16_07
