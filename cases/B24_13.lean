/-!
# Read literally, the ban on unlicensed district cooling can never catch anyone

Provisions: District Cooling Act 2001, s 2 ("district cooling service", "licensee"), ss 10(1) and 32.

Assumptions
* The s 2 definitions are applied word for word. They apply "unless the context otherwise requires",
  and a court would very probably use that phrase to save the offence.
-/
namespace B24_13

/-- A supply of coolant. `licensed p a` elsewhere says that p holds a licence for area a. -/
structure Supply where
  provider : Nat
  area : Nat
  sellsCoolantForCooling : Bool
  centralPlant : Bool   -- a plant able to pipe coolant to more than one building in the area

/-- s 2, "licensee": in relation to a service area, a person authorised by a licence for that area. -/
def isLicensee (licensed : Nat → Nat → Prop) (s : Supply) : Prop := licensed s.provider s.area

/-- s 2, "district cooling service": the sale of coolant for space cooling in a service area "by a
licensee operating a central plant". -/
def isService (licensed : Nat → Nat → Prop) (s : Supply) : Prop :=
  s.sellsCoolantForCooling = true ∧ s.centralPlant = true ∧ isLicensee licensed s

/-- s 32: providing district cooling services to a service area without a licence. -/
def offence32 (licensed : Nat → Nat → Prop) (s : Supply) : Prop :=
  isService licensed s ∧ ¬ licensed s.provider s.area

/-- Whoever holds licences and whatever is supplied, nobody can commit the offence. -/
theorem nobody_can_commit_it (licensed : Nat → Nat → Prop) (s : Supply) :
    ¬ offence32 licensed s := fun h => h.2 h.1.2.2

/-- The offence as presumably meant: the same service, whoever provides it. -/
def intended (licensed : Nat → Nat → Prop) (s : Supply) : Prop :=
  s.sellsCoolantForCooling = true ∧ s.centralPlant = true ∧ ¬ licensed s.provider s.area

/-- With "by a licensee" dropped, an unlicensed plant is caught, so those words empty the offence. -/
theorem intended_catches_pirate : intended (fun _ _ => False) ⟨1, 1, true, true⟩ :=
  ⟨rfl, rfl, fun h => h⟩

#print axioms nobody_can_commit_it
#print axioms intended_catches_pirate
end B24_13
