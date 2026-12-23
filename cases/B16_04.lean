/-!
# The rule that spares women from caning is missing from the military courts' list

Provisions: Singapore Armed Forces Act 1972, s 94(1), s 118(16), s 125(2), (5); Criminal Procedure Code 2010, s 325(1)(a), (b).

Assumptions: a Code section missing from the s 94(1) list does not bind military courts of its own force; no
regulation or order under s 93 or s 94(5) adds the bar; there is a single conviction for an offence listed in s 118(16); the sentence is
confirmed and a medical officer has certified fitness.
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

/-- Apply s 325(1)(a) and (b) to an otherwise applicable civilian limit of `n`. -/
def civilianMax (n : Nat) (p : Offender) : Nat := if barred p then 0 else n

/-- s 118(16): up to 12 strokes; the Code's bar counts only if s 94(1) brings s 325 in. -/
def section118Ceiling (p : Offender) : Nat := if applies 325 && barred p then 0 else 12

/-- Section 125(2) caps the whole trial. Apply both limits for a single conviction. -/
def militaryMax (p : Offender) : Nat :=
  min (section118Ceiling p) (if p.age < 16 then 10 else 24)

theorem section_325_is_skipped :
    applies 325 = false ∧ applies 320 = true ∧ ∀ s ∈ [326, 327, 328, 329, 330, 331, 332], applies s = true := by
  decide

theorem military_limit_by_age (p : Offender) :
    militaryMax p = if p.age < 16 then 10 else 12 := by
  have h : applies 325 = false := by decide
  by_cases ha : p.age < 16 <;> simp [militaryMax, section118Ceiling, h, ha]

theorem civilian_limit_is_zero_for_every_woman (n age : Nat) : civilianMax n ⟨true, age⟩ = 0 := by
  simp [civilianMax, barred]

#print axioms section_325_is_skipped
#print axioms military_limit_by_age
#print axioms civilian_limit_is_zero_for_every_woman
end B16_04
