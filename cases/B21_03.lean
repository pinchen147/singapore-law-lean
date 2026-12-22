/-!
# The Penal Code's own attempted-robbery example breaks its 2-year minimum

Provisions: Penal Code 1871, s 512(2), (3), (4) and its illustration (attempts with no penalty of their own),
s 392 (robbery), s 393 (attempted robbery; caning words changed by Act 21 of 2025, s 58, jail term unchanged).

Assumptions: s 393 is an "express provision ... for the punishment of such attempt"; an adult sentenced to jail,
with no probation or other special order. Jail terms are in months; only jail is modelled.
-/
namespace B21_03

/-- A jail range in months. -/
structure Range where
  least : Nat
  most : Nat

/-- s 392, daytime robbery: 2 to 10 years. -/
def robbery : Range := ⟨24, 120⟩
/-- s 393, attempted robbery: 2 to 7 years. -/
def attemptedRobbery : Range := ⟨24, 84⟩

/-- Jail terms open to the court for an attempt. If the Code expressly punishes the attempt, that range applies.
Otherwise s 512(3) frees the court from the minimum for the full offence, up to its maximum. -/
def mayImpose (full : Range) (express : Option Range) (months : Nat) : Prop :=
  match express with
  | some r => r.least ≤ months ∧ months ≤ r.most
  | none => months ≤ full.most

/-- The term the illustration to s 512(4) says a court may give for attempted robbery. -/
def illustrationMonths : Nat := 6

theorem below_two_years_is_never_open (months : Nat) (h : months < 24) :
    ¬ mayImpose robbery (some attemptedRobbery) months := by
  simp only [mayImpose, attemptedRobbery]; omega

theorem illustration_only_works_without_section_393 :
    mayImpose robbery none illustrationMonths ∧
    ¬ mayImpose robbery (some attemptedRobbery) illustrationMonths := by
  simp [mayImpose, robbery, attemptedRobbery, illustrationMonths]

theorem shortfall_is_18_months (months : Nat) (h : mayImpose robbery (some attemptedRobbery) months) :
    illustrationMonths + 18 ≤ months := by
  simp only [mayImpose, attemptedRobbery] at h; simp only [illustrationMonths]; omega

#print axioms below_two_years_is_never_open
#print axioms illustration_only_works_without_section_393
#print axioms shortfall_is_18_months
end B21_03
