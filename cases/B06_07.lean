/-!
# Charged with using a child, a repeat loan shark can face less caning

Provisions: Moneylenders Act 2008, s 47(1)(d)(ii), (2)(b) and (3)(c), (d); s 49(1)(b) and (2)(b).

Assumptions: the adult is at least 21, can be caned, and has an earlier conviction under s 47; the child
is under 16 and commits the s 47 offence; the adult is charged under s 49 and not under s 47 or for
abetment under s 48.
-/
namespace B06_07

/-- A range of cane strokes. `min = 0` means the court need not order any. -/
structure Strokes where
  min : Nat
  max : Nat
  deriving DecidableEq

/-- s 47(3): strokes by whether it is a repeat conviction, hurt was caused, and property was damaged. -/
def s47 : (repeated hurt damage : Bool) → Strokes
  | false, false, false => ⟨0, 6⟩
  | false, false, true => ⟨3, 6⟩
  | false, true, false => ⟨5, 8⟩
  | false, true, true => ⟨6, 12⟩
  | true, false, false => ⟨0, 12⟩
  | true, false, true => ⟨5, 10⟩
  | true, true, false => ⟨6, 12⟩
  | true, true, true => ⟨9, 18⟩

/-- s 49(2)(b): one range for every case, whatever harm was done and whatever the record. -/
def s49 : Strokes := ⟨0, 12⟩

/-- Jail in years (min, max) and fine in dollars (min, max). -/
structure JailFine where
  jailMin : Nat
  jailMax : Nat
  fineMin : Nat
  fineMax : Nat
  deriving DecidableEq

/-- s 47(2)(a), (b); s 47(1)(d) is the same. A jail minimum of 0 means none is stated. -/
def jailFine47 : (repeated : Bool) → JailFine
  | false => ⟨0, 5, 5000, 50000⟩
  | true => ⟨2, 9, 6000, 60000⟩

/-- s 49(1)(b). -/
def jailFine49 : JailFine := ⟨2, 9, 6000, 60000⟩

/-- For a repeat offender the jail and fine ranges are the same with or without a child. -/
theorem same_jail_and_fine : jailFine47 true = jailFine49 := rfl

/-- Whenever hurt or damage is proved, doing it himself has a compulsory minimum; using a child has none. -/
theorem child_removes_minimum (r h d : Bool) (harm : h = true ∨ d = true) :
    s49.min = 0 ∧ 0 < (s47 r h d).min := by
  cases r <;> cases h <;> cases d <;> simp_all [s47, s49]

/-- Repeat offender, hurt and damage: the minimum falls by 9 strokes and the maximum by 6. -/
theorem worst_case_numbers :
    s47 true true true = ⟨9, 18⟩ ∧ (s47 true true true).min - s49.min = 9 ∧
    (s47 true true true).max - s49.max = 6 := by decide

/-- Hurt plus damage by a repeat offender is the only case where the maximum is lower with a child. -/
theorem only_case_with_lower_maximum (r h d : Bool) :
    s49.max < (s47 r h d).max ↔ r = true ∧ h = true ∧ d = true := by
  cases r <;> cases h <;> cases d <;> decide

#print axioms same_jail_and_fine
#print axioms child_removes_minimum
#print axioms worst_case_numbers
#print axioms only_case_with_lower_maximum
end B06_07
