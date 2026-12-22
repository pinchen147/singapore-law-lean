/-!
# In a 2023 drug table, slightly more weak opium can mean a far lighter sentence

Misuse of Drugs Act 1973, Second Schedule, entries for s 8(a), items (8) and (9), as replaced by the
Misuse of Drugs (Amendment) Act 2023, s 34(b).

Assumptions: the charge is possession under s 8(a), not trafficking; no previous s 8(a) conviction; opium
outside items (8)(a) to (c) falls to the general item (9). Weights are in milligrammes.
-/
namespace B20_03

/-- Punishment: minimum and maximum years, minimum and maximum strokes. -/
structure Punishment where
  minYears : Nat
  maxYears : Nat
  minStrokes : Nat
  maxStrokes : Nat
deriving DecidableEq

/-- Items (8)(a) and (9): "Maximum 10 years or $20,000 or both". No minimum, no caning. -/
def light : Punishment := ⟨0, 10, 0, 0⟩
/-- Item (8)(b): 10 to 20 years and 5 to 10 strokes. -/
def middle : Punishment := ⟨10, 20, 5, 10⟩
/-- Item (8)(c): 20 to 30 years and 10 to 15 strokes. -/
def heavy : Punishment := ⟨20, 30, 10, 15⟩

/-- Item (8)(b): 800 to 1,200 grammes "and containing not less than 20 grammes of morphine". -/
def item8b (opium morphine : Nat) : Prop :=
  800000 ≤ opium ∧ opium ≤ 1200000 ∧ 20000 ≤ morphine

/-- Item (8)(c): more than 1,200 grammes "and containing more than 30 grammes of morphine". -/
def item8c (opium morphine : Nat) : Prop := 1200000 < opium ∧ 30000 < morphine

instance (o m : Nat) : Decidable (item8b o m) := inferInstanceAs (Decidable (_ ∧ _))
instance (o m : Nat) : Decidable (item8c o m) := inferInstanceAs (Decidable (_ ∧ _))

/-- The table. What is in neither heavier band is item (8)(a) or the general item (9). -/
def punishment (opium morphine : Nat) : Punishment :=
  if item8c opium morphine then heavy
  else if item8b opium morphine then middle
  else light

/-- With 20 to 30 grammes of morphine, every weight of opium above 1,200 grammes gets the light entry. -/
theorem light_above_1200 (o m : Nat) (ho : 1200000 < o) (hm : m ≤ 30000) :
    punishment o m = light := by
  have h1 : ¬ item8c o m := by unfold item8c; omega
  have h2 : ¬ item8b o m := by unfold item8b; omega
  simp [punishment, h1, h2]

/-- The same morphine in 800 to 1,200 grammes of opium gets the 10-year minimum and caning. -/
theorem middle_up_to_1200 (o m : Nat) (lo : 800000 ≤ o) (hi : o ≤ 1200000) (hm : 20000 ≤ m) :
    punishment o m = middle := by
  have h1 : ¬ item8c o m := by unfold item8c; omega
  have h2 : item8b o m := ⟨lo, hi, hm⟩
  simp [punishment, h1, h2]

/-- So for all such morphine contents, the smaller holding is punished more than any larger one. -/
theorem more_opium_less_punishment (small large m : Nat) (lo : 800000 ≤ small)
    (hi : small ≤ 1200000) (hl : 1200000 < large) (m1 : 20000 ≤ m) (m2 : m ≤ 30000) :
    (punishment large m).maxYears < (punishment small m).maxYears ∧
    (punishment large m).minYears < (punishment small m).minYears ∧
    (punishment large m).maxStrokes < (punishment small m).minStrokes := by
  rw [light_above_1200 large m hl m2, middle_up_to_1200 small m lo hi m1]; decide

/-- 25 grammes of morphine: 1,200 grammes of opium against 1,201. -/
theorem example_25g : punishment 1200000 25000 = middle ∧ punishment 1201000 25000 = light := by
  decide

#print axioms light_above_1200
#print axioms middle_up_to_1200
#print axioms more_opium_less_punishment
#print axioms example_25g
end B20_03
