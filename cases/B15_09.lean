/-!
In mixed transport, declaring your cargo's value lifts the cap only with a water leg
Provisions: Multimodal Transport Act 2021, ss 17(1), (2) and 18.
Assumptions: one package; stage of loss unknown, so s 19 does not apply; no intent or recklessness
(s 23); the contract does not itself promise more (s 28(3)). Hundredths of an SDR, whole kilograms.
-/
namespace B15_09

/-- The most the operator must pay for a total loss. -/
def payable (seaLeg declared : Bool) (kg value : Nat) : Nat :=
  if seaLeg then
    -- s 17(2): "Subsection (1) does not apply" once the value is declared
    if declared then value else min value (max 66667 (200 * kg))
  else
    -- s 18: no exception for a declared value
    min value (833 * kg)

/-- With a sea leg, a declared value is payable in full, whatever it is. -/
theorem declared_with_sea_full (kg value : Nat) : payable true true kg value = value := by
  simp [payable]

/-- Without one, the declaration changes nothing, for every weight and value. -/
theorem declaration_useless_without_sea (kg value : Nat) :
    payable false true kg value = payable false false kg value := by
  simp [payable]

/-- Without a sea leg the declared value is paid in full only if it was within 8.33 SDR per kg anyway. -/
theorem full_value_without_sea_iff (kg value : Nat) :
    payable false true kg value = value ↔ value ≤ 833 * kg := by
  simp [payable]; omega

/-- 1 kg of watches declared at 50,000 SDR: 50,000 SDR by ship, 8.33 SDR by truck and plane. -/
theorem box_of_watches :
    payable true true 1 5000000 = 5000000 ∧ payable false true 1 5000000 = 833 := by decide

#print axioms declared_with_sea_full
#print axioms declaration_useless_without_sea
#print axioms full_value_without_sea_iff
#print axioms box_of_watches
end B15_09
