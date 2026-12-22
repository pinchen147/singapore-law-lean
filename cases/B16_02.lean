/-!
# Two soldiers are enough for a mutiny, and a violent mutiny is punished with death

Provisions: Singapore Armed Forces Act 1972, s 15(1) and (3) (mutiny), s 19(1A)(b) as inserted by Act 24 of 2022.

Assumptions: everyone is subject to military law; the violence is used on a superior to resist lawful authority;
no active service and no enemy; two or more act as a combination, not by chance; the charge is s 15 when its elements are met and s 19 otherwise.
-/
namespace B16_02

inductive Penalty where
  | jailUpTo (years : Nat)
  | death
deriving DecidableEq

/-- s 15(3)(a): a combination of 2 or more persons to resist lawful authority. -/
def isMutiny (people : Nat) : Prop := people ≥ 2

instance (n : Nat) : Decidable (isMutiny n) := inferInstanceAs (Decidable (n ≥ 2))

/-- Penalty for each of `people` soldiers who jointly resist authority. Mutiny: up to 10 years, but "shall be
punished with death" if it involves the use of violence (s 15(1)). Alone: s 19(1)(a), up to 4 years for violence or
offering violence. -/
def penalty (people : Nat) (violenceUsed : Bool) : Penalty :=
  if isMutiny people then (if violenceUsed then .death else .jailUpTo 10) else .jailUpTo 4

theorem death_exactly_from_the_second_person (people : Nat) :
    penalty people true = .death ↔ people ≥ 2 := by
  by_cases h : people ≥ 2 <;> simp [penalty, isMutiny, h]

theorem threat_without_violence_is_never_death (people : Nat) : penalty people false ≠ .death := by
  by_cases h : people ≥ 2 <;> simp [penalty, isMutiny, h]

theorem example_one_two :
    penalty 1 true = .jailUpTo 4 ∧ penalty 2 true = .death ∧ penalty 2 false = .jailUpTo 10 := by decide

#print axioms death_exactly_from_the_second_person
#print axioms threat_without_violence_is_never_death
#print axioms example_one_two
end B16_02
