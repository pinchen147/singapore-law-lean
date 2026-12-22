/-!
# Keeping a password to break in can be fined double the break-in itself

Provisions: Computer Misuse Act 1993, ss 3(1), 10(1)(a)(i), 10(2)(b), 10(3) and 12(1).

Assumptions
* The access causes no damage (s 3(2)) and the computer is not a protected computer (s 11).
* Each person is charged with one offence only.
-/
namespace B24_03

structure Max where
  fine : Nat
  jailYears : Nat
deriving DecidableEq

/-- s 3(1): plain unauthorised access. -/
def access : (repeated : Bool) → Max
  | false => ⟨5000, 2⟩
  | true => ⟨10000, 3⟩

/-- s 10(3): obtaining or keeping a password, intending to use it for an offence such as s 3. -/
def keepPassword : (repeated : Bool) → Max
  | false => ⟨10000, 3⟩
  | true => ⟨20000, 5⟩

/-- s 12(1): any other act preparatory to the access gets the punishment for the access itself. -/
def otherPreparation (repeated : Bool) : Max := access repeated

/-- First offender or repeat offender: the password offence has double the fine and more jail. -/
theorem password_worse_than_access (r : Bool) :
    (keepPassword r).fine = 2 * (access r).fine ∧ (access r).jailYears < (keepPassword r).jailYears := by
  cases r <;> decide

/-- A first-time password keeper faces the same maximum as a repeat intruder. -/
theorem first_password_equals_second_access : keepPassword false = access true := by decide

/-- Other preparation is never punished above the password offence, nor above the access. -/
theorem other_preparation_lower (r : Bool) :
    (otherPreparation r).fine < (keepPassword r).fine ∧
    (otherPreparation r).jailYears < (keepPassword r).jailYears := by
  cases r <;> decide

#print axioms password_worse_than_access
#print axioms first_password_equals_second_access
#print axioms other_preparation_lower
end B24_03
