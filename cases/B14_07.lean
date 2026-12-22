/-!
# As written, litter dumped from a car risks 25 times the maximum fine

Provisions: Environmental Public Health Act 1987, s 17(1) (littering), s 20(1) (dumping or disposing
of any refuse from a vehicle), s 21(1)(a) and (c) (penalties).

Assumptions: "disposes of any refuse" has no minimum size, as the words set none; the item is not a
deregistered vehicle, furniture or bulky article (s 17(1)(h) has its own penalty).
-/
namespace B14_07

/-- One piece of refuse left in a public place. -/
structure Act where
  grams : Nat
  fromVehicle : Bool

/-- Maximum fine in dollars by number of earlier convictions. From a vehicle s 21(1)(a) is open;
otherwise only s 21(1)(c). -/
def maxFine (a : Act) (earlier : Nat) : Nat :=
  if a.fromVehicle then (if earlier = 0 then 50000 else 100000)
  else (if earlier = 0 then 2000 else if earlier = 1 then 4000 else 10000)

/-- Maximum jail in months: s 21(1)(a) against s 21(1)(c), which has none. -/
def maxJail (a : Act) : Nat := if a.fromVehicle then 12 else 0

/-- Same item, first conviction: 25 times the fine if it left from a vehicle, whatever its weight. -/
theorem twenty_five_times (g : Nat) : maxFine ⟨g, true⟩ 0 = 25 * maxFine ⟨g, false⟩ 0 := by
  simp [maxFine]

/-- A cup from a car always faces a higher cap than any load dropped on foot, at any stage. -/
theorem cup_beats_any_load (cup load m n : Nat) :
    maxFine ⟨cup, true⟩ m > maxFine ⟨load, false⟩ n := by
  have a : maxFine ⟨cup, true⟩ m ≥ 50000 := by simp only [maxFine, ite_true]; split <;> omega
  have b : maxFine ⟨load, false⟩ n ≤ 10000 := by
    simp only [maxFine, Bool.false_eq_true, ite_false]; split
    · omega
    · split <;> omega
  omega

/-- Jail is possible only from the vehicle. -/
theorem jail_only_from_vehicle (g h : Nat) : maxJail ⟨g, true⟩ = 12 ∧ maxJail ⟨h, false⟩ = 0 := by
  simp [maxJail]

#print axioms twenty_five_times
#print axioms cup_beats_any_load
#print axioms jail_only_from_vehicle
end B14_07
