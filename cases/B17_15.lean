/-!
# Single women may adopt boys; single men need special circumstances to adopt girls

Provision: Adoption of Children Act 2022, s 5(1)(b), (c) and (2)(a), (c).

Assumptions
* An unmarried applicant applies alone and meets the residence and criminal record rules.
* `kin` means within the prohibited degrees of consanguinity, as an uncle and niece are taken to be.
Two readings of s 5(2)(a) are modelled: the sensible one, where kinship cures only the age rules,
and the literal one, where it opens the door whenever an age rule is broken.
-/
namespace B17_15

structure Case where
  man : Bool
  girl : Bool
  age : Nat
  childAge : Nat
  kin : Bool
  /-- s 5(2)(c): special circumstances justify an exceptional measure -/
  special : Bool

/-- s 5(1)(b): under 25, or less than 21 years older than the child. -/
def ageProblem (c : Case) : Bool := decide (c.age < 25) || decide (c.age < c.childAge + 21)

/-- s 5(1)(c): a man alone and a girl. -/
def sexProblem (c : Case) : Bool := c.man && c.girl

/-- Sensible reading: kinship lifts the age rules only. -/
def allowed (c : Case) : Bool :=
  ((!ageProblem c || c.kin) && !sexProblem c) || c.special

/-- Literal reading: the court may make an order "despite" subsection (1) in any case where an
age rule applies and the applicant is kin. -/
def allowedLiteral (c : Case) : Bool :=
  (!ageProblem c && !sexProblem c) || (ageProblem c && c.kin) || c.special

/-- A man alone may adopt a girl only in special circumstances, whatever his age or kinship. -/
theorem man_girl_iff_special (age childAge : Nat) (kin sp : Bool) :
    allowed ⟨true, true, age, childAge, kin, sp⟩ = sp := by simp [allowed, sexProblem]

/-- A woman's case never turns on whether the child is a boy or a girl. -/
theorem woman_any_child (age childAge : Nat) (kin sp : Bool) :
    allowed ⟨false, true, age, childAge, kin, sp⟩ =
      allowed ⟨false, false, age, childAge, kin, sp⟩ := by
  simp [allowed, sexProblem, ageProblem]

/-- Aunt of 45 with a nephew of 5: allowed. Uncle of 45 with a niece of 5: not allowed. -/
theorem example_aunt_uncle :
    allowed ⟨false, false, 45, 5, true, false⟩ = true ∧
    allowed ⟨true, true, 45, 5, true, false⟩ = false := by decide

/-- On the literal reading an uncle qualifies for his niece exactly when he breaks an age rule. -/
theorem literal_uncle_iff_age_problem (age childAge : Nat) :
    allowedLiteral ⟨true, true, age, childAge, true, false⟩ = true ↔
      age < 25 ∨ age < childAge + 21 := by
  simp [allowedLiteral, sexProblem, ageProblem]

/-- Literally, an uncle of 24 qualifies for a niece of 5 and an uncle of 45 does not. -/
theorem example_literal :
    allowedLiteral ⟨true, true, 24, 5, true, false⟩ = true ∧
    allowedLiteral ⟨true, true, 45, 5, true, false⟩ = false := by decide

#print axioms man_girl_iff_special
#print axioms woman_any_child
#print axioms example_aunt_uncle
#print axioms literal_uncle_iff_age_problem
#print axioms example_literal
end B17_15
