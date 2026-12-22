/-!
# Urge 10 people to smoke illegally: a fine. Urge 11: up to five years' jail

Provisions: Penal Code 1871, s 117 (abetting an offence by more than 10 persons), s 109 (otherwise, the punishment
for the offence itself), s 40(2) (in Chapter 5 "offence" covers every written law); Smoking (Prohibition in Certain
Places) Act 1992, s 3(2) (fine up to $1,000).

Assumptions: the speaker instigates every person in a fixed group, not the public generally, and they do it.
Jail is in months.
-/
namespace B21_05

/-- The most jail the abetted offence itself carries, in months. -/
structure Offence where
  maxJail : Nat

/-- Most jail for the person who urges `n` people: 5 years if the number exceeds 10 (s 117), otherwise the
offence's own punishment (s 109). -/
def urgerMaxJail (o : Offence) (n : Nat) : Nat := if n > 10 then 60 else o.maxJail

/-- s 3(2) of the Smoking Act: a fine only. -/
def smoking : Offence := ⟨0⟩

theorem fine_only_offence_turns_jailable_exactly_at_11 (o : Offence) (h : o.maxJail = 0) (n : Nat) :
    urgerMaxJail o n > 0 ↔ n ≥ 11 := by
  unfold urgerMaxJail; split <;> omega

theorem eleventh_person_costs_more_for_every_minor_offence (o : Offence) (h : o.maxJail < 60) :
    urgerMaxJail o 10 < urgerMaxJail o 11 := by
  simp [urgerMaxJail, h]

theorem example_smokers :
    urgerMaxJail smoking 10 = 0 ∧ urgerMaxJail smoking 11 = 60 ∧ smoking.maxJail = 0 := by decide

#print axioms fine_only_offence_turns_jailable_exactly_at_11
#print axioms eleventh_person_costs_more_for_every_minor_offence
#print axioms example_smokers
end B21_05
