/-!
# First drug-use conviction: up to 10 years. Third: capped at 7

Misuse of Drugs Act 1973, s 33(3A), s 33A(1)(b), (g), (h), s 33A(2).

Assumptions: every offence is consumption of a specified drug, committed on or after 1 April 2019; no
admissions to an approved institution and no urine or hair test offences; `history` lists what the person
has already been convicted under. Only the length of imprisonment is compared. Terms are in months.
-/
namespace B20_01

/-- The provision each earlier conviction was punished under. -/
inductive Under where
  | s33 | s33A1 | s33A2
deriving DecidableEq

/-- s 33A(2): "has been convicted under subsection (1)". Anyone punished under s 33A(2) was. -/
def underS33A (history : List Under) : Bool := history.any (· != .s33)

/-- The provision that fixes the punishment for the next conviction. -/
def nextUnder (history : List Under) : Under :=
  if underS33A history then .s33A2
  else if 2 ≤ history.length then .s33A1
  else .s33

/-- Is a term of `m` months within the range? A first conviction is under s 33(3A), 1 to 10 years. A second
is under s 33(4), not less than 3 years, which states no maximum. s 33A(1): 5 to 7. s 33A(2): 7 to 13. -/
def lawfulTerm (history : List Under) (m : Nat) : Prop :=
  match nextUnder history with
  | .s33A2 => 84 ≤ m ∧ m ≤ 156
  | .s33A1 => 60 ≤ m ∧ m ≤ 84
  | .s33 => if history.length = 0 then 12 ≤ m ∧ m ≤ 120 else 36 ≤ m

/-- The whole range for a first conviction. -/
theorem first_range (m : Nat) : lawfulTerm [] m ↔ 12 ≤ m ∧ m ≤ 120 := by
  simp [lawfulTerm, nextUnder, underS33A]

/-- The whole range for a third conviction. -/
theorem third_range (m : Nat) : lawfulTerm [.s33, .s33] m ↔ 60 ≤ m ∧ m ≤ 84 := by
  simp [lawfulTerm, nextUnder, underS33A]

/-- Terms open for a first conviction but not a third, and at least as long as the third-timer's minimum,
are exactly those above 7 years and up to 10. -/
theorem harsher_only_for_first (m : Nat) :
    (lawfulTerm [] m ∧ ¬ lawfulTerm [.s33, .s33] m ∧ 60 ≤ m) ↔ (84 < m ∧ m ≤ 120) := by
  rw [first_range, third_range]; omega

/-- Eight years: lawful the first time, not the third, lawful again for the fourth. -/
theorem eight_years : lawfulTerm [] 96 ∧ ¬ lawfulTerm [.s33, .s33] 96 ∧
    lawfulTerm [.s33, .s33, .s33A1] 96 := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [lawfulTerm, nextUnder, underS33A]

#print axioms first_range
#print axioms third_range
#print axioms harsher_only_for_first
#print axioms eight_years
end B20_01
