/-!
# Missing with an umbrella can mean life in jail; a bruising punch, three years

Provisions: Corrosive and Explosive Substances and Offensive Weapons Act 1958, ss 2 and 4;
Penal Code 1871, s 323; Criminal Law (Miscellaneous Amendments) Act 2025, ss 15 to 17.

Assumptions: the umbrella counts as an offensive weapon; the act is unlawful, malicious and meant to
hurt; the attacker is a man aged 50 or under; s 323A, 324 and 334 do not apply.
-/
namespace B19_05

structure Attack where
  weapon : Bool
  hurtCaused : Bool

inductive Jail where
  | months (n : Nat) | life
  deriving DecidableEq

structure Punishment where
  maxJail : Jail
  minStrokes : Nat
  deriving DecidableEq

/-- s 4 of the 1958 Act: using or attempting to use a weapon, "whether any hurt has actually been
caused or not". -/
def weaponsAct (a : Attack) : Option Punishment :=
  if a.weapon then some ⟨.life, 6⟩ else none

/-- Penal Code s 323: hurt must be caused. -/
def penalCode (a : Attack) : Option Punishment :=
  if a.hurtCaused then some ⟨.months 36, 0⟩ else none

theorem missing_makes_no_difference (a : Attack) (h : Bool) :
    weaponsAct { a with hurtCaused := h } = weaponsAct a := rfl

theorem miss_and_punch (a b : Attack) (ha : a.weapon = true) (hb : b.weapon = false)
    (hh : b.hurtCaused = true) :
    weaponsAct a = some ⟨.life, 6⟩ ∧ weaponsAct b = none ∧ penalCode b = some ⟨.months 36, 0⟩ := by
  simp [weaponsAct, penalCode, ha, hb, hh]

/-- Sections of the 1958 Act whose fixed caning the 2025 Act makes optional. -/
def softened2025 : List Nat := [3, 6, 7]

theorem section_4_not_softened : 4 ∉ softened2025 := by decide

#print axioms missing_makes_no_difference
#print axioms miss_and_punch
#print axioms section_4_not_softened
end B19_05
