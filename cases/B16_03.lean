/-!
# Driving your grandmother to vote could cost you your own vote for three years

Provisions: Presidential Elections Act 1991, s 53(1), (1A), (2), (3), s 61(1).

Assumptions: the driver acts knowingly; the purpose of the trip is to take each passenger to or from the poll;
nobody in the example is married to anyone else in it; the driver, not the voter, is the person using the car (s 53(2) lets
a voter employ a car for himself or herself); no Election Judge excuses the act under s 69.
-/
namespace B16_03

/-- A passenger's relation to the driver. -/
inductive Relation where
  | self | spouse | parent | child | grandparent | grandchild | sibling | inLaw | friend
deriving DecidableEq

/-- s 53(2), (3): the driver, or the driver's "spouse, parents and children". -/
def exempt : Relation → Bool
  | .self | .spouse | .parent | .child => true
  | _ => false

/-- s 53(1), (1A): an illegal practice if any voter carried is outside the exemption. -/
def illegalPractice (voters : List Relation) : Bool := voters.any (fun r => !exempt r)

theorem one_outsider_taints_any_trip (family : List Relation) (r : Relation) (h : exempt r = false) :
    illegalPractice (r :: family) = true := by simp [illegalPractice, h]

theorem grandparents_siblings_inlaws_left_out :
    exempt .grandparent = false ∧ exempt .grandchild = false ∧ exempt .sibling = false ∧ exempt .inLaw = false := by
  decide

inductive Person where
  | grandmother | mother | ben | sister
deriving DecidableEq

def motherOf : Person → Option Person
  | .mother => some .grandmother
  | .ben | .sister => some .mother
  | .grandmother => none

/-- s 53(2), (3) applied to a family tree. -/
def mayDrive (driver voter : Person) : Bool :=
  driver == voter || motherOf driver == some voter || motherOf voter == some driver

/-- Ben may drive his mother, and his mother may drive hers, but Ben may not drive his grandmother or sister. -/
theorem same_car_different_driver :
    mayDrive .ben .mother = true ∧ mayDrive .mother .grandmother = true ∧
    mayDrive .ben .grandmother = false ∧ mayDrive .ben .sister = false := by decide

#print axioms one_outsider_taints_any_trip
#print axioms grandparents_siblings_inlaws_left_out
#print axioms same_car_different_driver
end B16_03
