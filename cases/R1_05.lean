/-!
# Port law cited a missing boat section; a new law took its number

Provisions: Maritime and Port Authority of Singapore Act 1996, ss 2, 97A(6), 102(2), 111(2)(b); Act 40 of 2017, s 9
(not started); Act 20 of 2024, s 40; Act 17 of 2025, s 6(a), (g), (h).

Assumptions: the 2024 Act started on 1 April 2025, before the 2025 Act was passed. The parts of the
2025 Act modelled here had not started by 22 December 2026, so the last stage has not come yet.
-/
namespace R1_05

/-- What a section of the Act is about. -/
inductive Topic | specialAdministration | inlandCraft
  deriving DecidableEq

inductive Stage | asPrinted2021 | after2024Act | after2025Act
  deriving DecidableEq

/-- The lettered sections after section 89, by letter, at each stage. -/
def lettered : Stage → List (Char × Topic)
  | .asPrinted2021 => []
  | .after2024Act => ['A', 'B', 'C', 'D', 'E', 'F', 'G'].map (·, .specialAdministration)
  | .after2025Act => ['A', 'B', 'C', 'D', 'E', 'F', 'G'].map (·, .specialAdministration) ++
      ['H', 'I', 'J'].map (·, .inlandCraft)

/-- The letters cited: first by the definition of "appointed officer", then by ss 97A(6), 102(2), 111(2)(b). -/
def cited : Stage → List Char
  | .after2025Act => ['H', 'J']
  | _ => ['A', 'C']

/-- What a cited letter leads to, if anything. -/
def leadsTo (s : Stage) (c : Char) : Option Topic := (lettered s).lookup c

/-- As printed in 2021, no section 89 with any letter exists, so every reference leads nowhere. -/
theorem nothing_there_in_2021 (c : Char) : leadsTo .asPrinted2021 c = none := rfl

/-- With only the 2024 Act running, every boat reference leads to the rules on special administration. -/
theorem wrong_target_after_2024 :
    ∀ c ∈ cited .after2024Act, leadsTo .after2024Act c = some .specialAdministration := by decide

/-- The boat references lead to the boat rules at the last stage, and at no earlier one. -/
theorem right_only_after_2025 (s : Stage) :
    (∀ c ∈ cited s, leadsTo s c = some .inlandCraft) ↔ s = .after2025Act := by
  cases s <;> decide

#print axioms nothing_there_in_2021
#print axioms wrong_target_after_2024
#print axioms right_only_after_2025
end R1_05
