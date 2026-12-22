/-!
# Tourism cess evaders can be fined one dollar, but jail starts at six months

Provisions: Singapore Tourism (Cess Collection) Act 1972, s 18(1).
Assumptions: "not less than" is read as written; jail in default of paying a fine is left out;
limits from outside the section, such as the trial court's own sentencing power, are left out.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_11

/-- A sentence has a fine, a jail term, or both. -/
structure Sentence where
  fine : Option Nat
  jail : Option Nat

/-- s 18(1): a fine not exceeding $5,000, or jail of not less than 6 months, or both. -/
def Allowed (s : Sentence) : Prop :=
  (s.fine.isSome = true ∨ s.jail.isSome = true) ∧
  (∀ f ∈ s.fine, f ≤ 5000) ∧ (∀ m ∈ s.jail, 6 ≤ m)

theorem any_small_fine_allowed (f : Nat) (h : f ≤ 5000) : Allowed ⟨some f, none⟩ := by
  simp [Allowed, h]

theorem no_jail_under_six_months (m : Nat) (h : m < 6) (f : Option Nat) :
    ¬ Allowed ⟨f, some m⟩ := by
  intro ha
  have := ha.2.2 m rfl
  omega

/-- For any length you name, the section allows a longer jail term. -/
theorem section_sets_no_ceiling (n : Nat) : ∃ m, m > n ∧ Allowed ⟨none, some m⟩ :=
  ⟨n + 6, by omega, by simp [Allowed]⟩

theorem example_dollar_and_five_months :
    Allowed ⟨some 1, none⟩ ∧ ¬ Allowed ⟨none, some 5⟩ ∧ Allowed ⟨none, some 60⟩ := by
  simp [Allowed]

#print axioms any_small_fine_allowed
#print axioms no_jail_under_six_months
#print axioms section_sets_no_ceiling
#print axioms example_dollar_and_five_months
end B29_11
