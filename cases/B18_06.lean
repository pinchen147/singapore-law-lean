/-!
# Muslim couples living together unmarried: the woman can be held twice as long

Provisions: Administration of Muslim Law Act 1966, ss 129, 134(1), (2), (3).

Assumptions: the two people cohabit and are not lawfully married to each other; a place of safety
established under a written law exists. Terms in months; fines left out.
-/
namespace B18_06

inductive Sex where
  | man
  | woman
  deriving DecidableEq

inductive Order where
  | prison (months : Nat)
  | placeOfSafety (months : Nat)

def held : Order → Nat
  | .prison m => m
  | .placeOfSafety m => m

/-- s 134: the orders a court may make on conviction. Detention is for a woman only (s 134(3)). -/
def Allowed : Sex → Order → Prop
  | _, .prison m => m ≤ 6
  | .woman, .placeOfSafety m => m ≤ 12
  | .man, .placeOfSafety _ => False

/-- s 129 with s 134(1), (2): each partner is liable exactly if that partner is a Muslim. -/
def liable (isMuslim : Bool) : Bool := isMuslim

/-- No order can hold a man for more than 6 months. -/
theorem man_at_most_six (o : Order) (h : Allowed .man o) : held o ≤ 6 := by
  cases o with
  | prison m => exact h
  | placeOfSafety m => exact h.elim

/-- A woman can be held for 12 months and never longer. -/
theorem woman_up_to_twelve :
    (∃ o, Allowed .woman o ∧ held o = 12) ∧ ∀ o, Allowed .woman o → held o ≤ 12 := by
  refine ⟨⟨.placeOfSafety 12, Nat.le_refl 12, rfl⟩, ?_⟩
  intro o h
  cases o with
  | prison m => exact Nat.le_trans h (by decide)
  | placeOfSafety m => exact h

/-- Exactly one partner is liable if and only if exactly one is a Muslim. -/
theorem mixed_couple_one_offender (his hers : Bool) :
    (liable his != liable hers) = true ↔ his ≠ hers := by
  cases his <;> cases hers <;> decide

#print axioms man_at_most_six
#print axioms woman_up_to_twelve
#print axioms mixed_couple_one_offender
end B18_06
