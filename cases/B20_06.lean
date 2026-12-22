/-!
# Under one Act, a traffic-blocking kite risks $5,000; a stone thrown by the road, $1,000

Miscellaneous Offences (Public Order and Nuisance) Act 1906, ss 6(1), 6(2), 13(1)(e).

Assumptions: only fines in these two sections are compared; weapons laws and the Penal Code are left out.
Whole dollars.
-/
namespace B20_06

/-- What someone does in or near a public road. -/
structure Conduct where
  /-- fires a gun or airgun, or throws a stone or other missile, in or near a public road -/
  missile : Bool
  /-- the s 6(2) exception: firing on duty under a law on the destruction of dogs -/
  dogDuty : Bool
  /-- flies a kite, plays a game or does any other act that obstructs or interferes with the traffic -/
  obstructsTraffic : Bool

/-- s 6(1), fine up to $1,000, with the s 6(2) exception. -/
def s6 (c : Conduct) : Bool := c.missile && !c.dogDuty
/-- s 13(1)(e), fine up to $5,000. -/
def s13e (c : Conduct) : Bool := c.obstructsTraffic

/-- The highest fine open under the two sections. -/
def topFine (c : Conduct) : Nat := max (if s13e c then 5000 else 0) (if s6 c then 1000 else 0)

/-- Someone who fires or throws by the road faces $5,000 only if traffic is obstructed, else $1,000. -/
theorem missile_fine (c : Conduct) (h : s6 c = true) :
    topFine c = if c.obstructsTraffic then 5000 else 1000 := by
  unfold topFine s13e; rw [h]; cases c.obstructsTraffic <;> decide

/-- Any act that obstructs traffic outranks any shot or stone that does not. -/
theorem obstruction_outranks_missile (kite shot : Conduct) (hk : kite.obstructsTraffic = true)
    (hs : shot.obstructsTraffic = false) : topFine shot < topFine kite := by
  have h1 : topFine kite = 5000 := by
    unfold topFine s13e; rw [hk]; cases s6 kite <;> decide
  have h2 : topFine shot ≤ 1000 := by
    unfold topFine s13e; rw [hs]; cases s6 shot <;> decide
  omega

/-- A kite that stops cars: $5,000. A stone thrown by the road that stops none: $1,000. -/
theorem example_kite_stone :
    topFine ⟨false, false, true⟩ = 5000 ∧ topFine ⟨true, false, false⟩ = 1000 := by decide

#print axioms missile_fine
#print axioms obstruction_outranks_missile
#print axioms example_kite_stone
end B20_06
