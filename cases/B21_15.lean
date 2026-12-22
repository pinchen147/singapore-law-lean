/-!
# As written, throwing a ship's crate of beer overboard can bring up to 15 years and caning

Provisions: Penal Code 1871, s 130C(b) (piratical acts), s 379 (theft).

Assumptions: a Singapore ship; the crate is part of its cargo or supplies; the act is deliberate and the harm is not
too slight to complain of (s 95). The theft compared is simple theft on land. Jail is in years, value in dollars.
-/
namespace B21_15

/-- What was done to a thing on board. -/
inductive Act where
  | steals | throwsOverboard | damages | destroys

structure Item where
  value : Nat
  /-- part of the cargo, supplies or fittings in a Singapore ship -/
  partOfShip : Bool

/-- s 130C(b): stealing needs nothing more; the other three must be without lawful authority. -/
def piratical (a : Act) (authorised : Bool) (i : Item) : Bool :=
  i.partOfShip && (match a with | .steals => true | _ => !authorised)

/-- s 130C: up to 15 years. The value is not a factor. -/
def shipMax (a : Act) (authorised : Bool) (i : Item) : Nat := if piratical a authorised i then 15 else 0

/-- s 379: up to 3 years for simple theft on land, whatever the value. -/
def landTheftMax (_value : Nat) : Nat := 3

theorem anything_overboard_counts (value : Nat) (a : Act) : shipMax a false ⟨value, true⟩ = 15 := by
  cases a <;> rfl

theorem five_times_any_simple_theft_on_land (shipValue landValue : Nat) (a : Act) :
    shipMax a false ⟨shipValue, true⟩ = 5 * landTheftMax landValue := by
  cases a <;> rfl

theorem authority_excuses_dumping_but_not_stealing (value : Nat) :
    shipMax .throwsOverboard true ⟨value, true⟩ = 0 ∧ shipMax .steals true ⟨value, true⟩ = 15 := ⟨rfl, rfl⟩

#print axioms anything_overboard_counts
#print axioms five_times_any_simple_theft_on_land
#print axioms authority_excuses_dumping_but_not_stealing
end B21_15
