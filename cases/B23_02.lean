/-!
# An airport can sell your unclaimed car and keep everything left over

Provisions: Civil Aviation Authority of Singapore Act 2009, s 69A(6) (order of payment); Building Control Act 1989,
s 41(2) (contrast: the owner may demand the proceeds less expenses).

Assumptions: the vehicle became unclaimed, notice was given and it was sold under s 69A(3). Whole dollars.
-/
namespace B23_02

/-- What each party receives from the sale. -/
structure Shares where
  saleCosts : Nat
  storage : Nat
  parking : Nat
  airportBalance : Nat

/-- s 69A(6): pay (a) sale expenses, (b) storage, (c) parking, each as far as the money goes, then (d) the balance. -/
def airportSale (price costs storage parking : Nat) : Shares :=
  let afterCosts := price - costs
  let afterStorage := afterCosts - storage
  { saleCosts := min price costs
    storage := min afterCosts storage
    parking := min afterStorage parking
    airportBalance := afterStorage - parking }

/-- Whatever s 69A(6) has not given to somebody else is all that could be left for the owner. -/
def leftForOwner (price costs storage parking : Nat) : Nat :=
  let s := airportSale price costs storage parking
  price - (s.saleCosts + s.storage + s.parking + s.airportBalance)

/-- Building Control Act s 41(2): the owner may demand the proceeds less expenses. -/
def buildingRegulatorOwes (price expenses : Nat) : Nat := price - expenses

theorem owner_always_gets_nothing (price costs storage parking : Nat) :
    leftForOwner price costs storage parking = 0 := by
  simp only [leftForOwner, airportSale]; omega

theorem airport_keeps_whole_surplus (price costs storage parking : Nat) :
    (airportSale price costs storage parking).airportBalance =
      buildingRegulatorOwes price (costs + storage + parking) := by
  simp only [airportSale, buildingRegulatorOwes]; omega

/-- A $50,000 car with $3,000 of charges: $47,000 to the airport, $0 to the owner. -/
theorem fifty_thousand_dollar_car :
    (airportSale 50000 1000 1500 500).airportBalance = 47000 ∧ leftForOwner 50000 1000 1500 500 = 0 ∧
    buildingRegulatorOwes 50000 3000 = 47000 := by decide

#print axioms owner_always_gets_nothing
#print axioms airport_keeps_whole_surplus
#print axioms fifty_thousand_dollar_car
end B23_02
