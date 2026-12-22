/-!
# Drain cleaner in the wrong bottle is presumed to be meant for hurting someone

Provisions: Corrosive and Explosive Substances and Offensive Weapons Act 1958, s 11(2)(a) to (c).

Assumptions: a prosecution under s 3 or 5 is on foot; the accused keeps the substance at home, not for
a business; the substance is corrosive.
-/
namespace B19_04

structure Store where
  quantityMl : Nat
  ordinaryNeedMl : Nat
  concealedOrOddPlace : Bool
  usualContainer : Bool

/-- s 11(2): any one of the three limbs raises the presumption. -/
def Presumed (s : Store) : Prop :=
  s.quantityMl > s.ordinaryNeedMl ∨ s.concealedOrOddPlace = true ∨ s.usualContainer = false

/-- The intention stands unless the accused proves the contrary. -/
def IntentStands (s : Store) (contraryProved : Bool) : Prop :=
  Presumed s ∧ contraryProved = false

instance (s : Store) : Decidable (Presumed s) := by unfold Presumed; infer_instance

theorem bottle_alone_is_enough (s : Store) (h : s.usualContainer = false) :
    IntentStands s false := by simp [IntentStands, Presumed, h]

/-- For any innocent-looking store, only the bottle decides. -/
theorem only_the_bottle_decides (s : Store) (hq : s.quantityMl ≤ s.ordinaryNeedMl)
    (hp : s.concealedOrOddPlace = false) : Presumed s ↔ s.usualContainer = false := by
  simp only [Presumed, hp]
  constructor
  · rintro (h | h | h)
    · omega
    · cases h
    · exact h
  · exact fun h => Or.inr (Or.inr h)

theorem example_neighbours :
    ¬ Presumed ⟨1000, 1000, false, true⟩ ∧ Presumed ⟨500, 1000, false, false⟩ := by decide

#print axioms bottle_alone_is_enough
#print axioms only_the_bottle_decides
#print axioms example_neighbours
end B19_04
