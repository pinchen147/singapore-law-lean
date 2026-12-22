/-!
# The rule that spares women from caning is missing from the military courts' list

Provisions: Singapore Armed Forces Act 1972, s 94(1), s 118(16); Criminal Procedure Code 2010, s 325(1)(a), (b).

Assumptions: a Code section missing from the s 94(1) list does not bind military courts of its own force; no
regulation or order under s 93 or s 94(5) adds the bar; the offence is one listed in s 118(16); the sentence is
confirmed and the person is medically fit.
-/
namespace B16_04

/-- s 94(1): the Code sections that apply in subordinate military courts, as inclusive ranges. -/
def applied : List (Nat × Nat) :=
  [(123, 148), (244, 256), (262, 268), (282, 282), (283, 283), (284, 284), (290, 290), (293, 293), (294, 294),
   (296, 296), (297, 297), (319, 319), (320, 320), (326, 332), (359, 359), (360, 360), (364, 364), (365, 365),
   (366, 366), (368, 372), (391, 391), (423, 423), (426, 426)]

def applies (s : Nat) : Bool := applied.any (fun r => decide (r.1 ≤ s ∧ s ≤ r.2))

structure Offender where
  woman : Bool
  age : Nat

/-- Code s 325(1)(a), (b): women, and men more than 50 years of age. -/
def barred (p : Offender) : Bool := p.woman || decide (p.age > 50)

/-- Most strokes a civilian court may order where the offence allows `n`. -/
def civilianMax (n : Nat) (p : Offender) : Nat := if barred p then 0 else n

/-- s 118(16): up to 12 strokes; the Code's bar counts only if s 94(1) brings s 325 in. -/
def militaryMax (p : Offender) : Nat := if applies 325 && barred p then 0 else 12

theorem section_325_is_skipped :
    applies 325 = false ∧ applies 320 = true ∧ ∀ s ∈ [326, 327, 328, 329, 330, 331, 332], applies s = true := by
  decide

theorem military_limit_ignores_sex_and_age (p : Offender) : militaryMax p = 12 := by
  have h : applies 325 = false := by decide
  simp [militaryMax, h]

theorem civilian_limit_is_zero_for_every_woman (n age : Nat) : civilianMax n ⟨true, age⟩ = 0 := by
  simp [civilianMax, barred]

#print axioms section_325_is_skipped
#print axioms military_limit_ignores_sex_and_age
#print axioms civilian_limit_is_zero_for_every_woman
end B16_04
