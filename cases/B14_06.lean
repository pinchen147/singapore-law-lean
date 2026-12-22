/-!
# The army exit-permit rule for teenagers never says it covers only boys

Provisions: Enlistment Act 1970, s 32(1), (3), (4) and (5).

Assumptions: only the words of the Act are modelled. `exempted` stands for any exemption by notice,
or by regulations since Act 10 of 2024; we have not read any such notice or regulations.
-/
namespace B14_06

inductive Sex where
  | female
  | male
deriving DecidableEq

structure Traveller where
  sex : Sex
  citizenOrPR : Bool
  /-- Age in completed months. -/
  ageMonths : Nat
  hasPermit : Bool
  exempted : Bool

/-- s 32(5): citizen or permanent resident, at least 13 years and under 16 years 6 months. -/
def RelevantChild (t : Traveller) : Prop :=
  t.citizenOrPR = true ∧ 13 * 12 ≤ t.ageMonths ∧ t.ageMonths < 16 * 12 + 6

/-- s 32(1) and (3): a relevant child who leaves without a permit commits an offence. -/
def ChildOffence (t : Traveller) : Prop :=
  RelevantChild t ∧ t.hasPermit = false ∧ t.exempted = false

/-- s 32(3) and (4): maximum fines for the child and for each parent, in dollars. -/
def maxFamilyFine (parents : Nat) : Nat := 2000 + parents * 2000

/-- Changing only the sex of the traveller never changes the result. -/
theorem sex_is_irrelevant (t : Traveller) (s : Sex) :
    ChildOffence { t with sex := s } ↔ ChildOffence t := Iff.rfl

/-- Every citizen girl from 13 up to 16 and a half who leaves with no permit and no exemption. -/
theorem every_girl_in_range (m : Nat) (h1 : 156 ≤ m) (h2 : m < 198) :
    ChildOffence ⟨.female, true, m, false, false⟩ := by
  simp [ChildOffence, RelevantChild]; omega

/-- A 14-year-old girl travelling with two parents: up to $6,000 for the family. -/
theorem example_family :
    ChildOffence ⟨.female, true, 14 * 12, false, false⟩ ∧ maxFamilyFine 2 = 6000 := by
  simp [ChildOffence, RelevantChild, maxFamilyFine]

#print axioms sex_is_irrelevant
#print axioms every_girl_in_range
#print axioms example_family
end B14_06
