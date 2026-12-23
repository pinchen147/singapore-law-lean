/-!
# Inheriting land decades later can put your executive condominium at risk

Provisions: Executive Condominium Housing Scheme Act 1996, ss 2(1) and 9(1)(a), (b), (c), (d), (i), (10).

Assumptions
* Inheritance is an acquisition "by operation of law or otherwise".
* The home still belongs to the original purchaser and no exemption was given under s 14.
* Commercial consent means prior written consent from the Minister. The standard limit applies.
* The inherited interest is in a residential house outside s 9(10).
* A ground only opens the Minister's power; he need not use it.
-/
namespace B24_09

/-- What the purchaser did. The value of commercial property is in dollars. -/
inductive Event where
  | movedOut
  | usedOtherwise
  | sublet (consent : Bool)
  | gaveUpCitizenship
  | acquiredLand (viaInheritance : Bool)
  | acquiredCommercial (value : Nat) (consent : Bool)

/-- s 2(1): years counts completed years since the temporary occupation permit. -/
def withinMinimum (years : Nat) : Bool := decide (years < 5)

/-- s 9(1) and (10): is there a ground for compulsory acquisition? (No higher value allowed.) -/
def ground (years : Nat) : Event → Bool
  | .movedOut => withinMinimum years
  | .usedOtherwise => withinMinimum years
  | .sublet consent => withinMinimum years && !consent
  | .gaveUpCitizenship => withinMinimum years
  | .acquiredLand _ => true
  | .acquiredCommercial value consent => !(consent && decide (value ≤ 250000))

/-- After five years these events no longer trigger the grounds modelled here. -/
theorem others_expire (y : Nat) (h : 5 ≤ y) (c : Bool) :
    ground y .movedOut = false ∧ ground y .usedOtherwise = false ∧
    ground y (.sublet c) = false ∧ ground y .gaveUpCitizenship = false := by
  have : ¬ y < 5 := by omega
  simp [ground, withinMinimum, this]

/-- Among those events, only acquiring property is still a ground after five years. -/
theorem only_acquiring_survives (y : Nat) (h : 5 ≤ y) (e : Event) (hg : ground y e = true) :
    (∃ i, e = .acquiredLand i) ∨ (∃ v c, e = .acquiredCommercial v c) := by
  have hy : ¬ y < 5 := by omega
  cases e <;> simp_all [ground, withinMinimum]
  all_goals omega

/-- Year 7, moved out: no ground. Year 21, inherited a share of a house: a ground. -/
theorem example_years :
    ground 6 .movedOut = false ∧ ground 20 (.acquiredLand true) = true := by decide

#print axioms others_expire
#print axioms only_acquiring_survives
#print axioms example_years
end B24_09
