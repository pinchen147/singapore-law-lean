/-!
# When a child worker dies, the maximum penalty in the child labour section stays the same

Provisions: Employment Act 1968, s 74 (illegal employment of a child, and the case of serious injury
or death), s 71(2) (second offence of underpaying); Interpretation Act 1965, s 41 (a stated penalty is a maximum
unless the law expressly says otherwise).

Assumptions: only the penalties in this Part are modelled, not workplace safety law or the Penal Code.
-/
namespace B14_09

/-- Fine in dollars, jail in months (0 for none). -/
structure Sentence where
  fine : Nat
  jail : Nat

/-- s 74, ordinary case: fine up to $5,000, jail up to 2 years, or both. -/
def Ordinary (s : Sentence) : Prop := s.fine ≤ 5000 ∧ s.jail ≤ 24

/-- s 74, serious injury or death: a fine of $5,000, and jail up to 2 years. -/
def InjuryOrDeath (s : Sentence) : Prop := s.fine = 5000 ∧ s.jail ≤ 24

/-- The same words if s 41 of the Interpretation Act makes the $5,000 a maximum. -/
def InjuryOrDeathCapped (s : Sentence) : Prop := s.fine ≤ 5000 ∧ s.jail ≤ 24

/-- s 71(2): second offence against a minimum salary order for child workers. -/
def SecondUnderpayment (s : Sentence) : Prop := s.fine ≤ 10000 ∧ s.jail ≤ 24

/-- Every sentence allowed when the child dies was already allowed when nobody was hurt. -/
theorem death_adds_no_new_sentence (s : Sentence) (h : InjuryOrDeath s) : Ordinary s := by
  simp only [InjuryOrDeath, Ordinary] at *; omega

/-- If the $5,000 fine is compulsory, that floor is the only difference. -/
theorem floor_rises (s : Sentence) : InjuryOrDeath s ↔ (Ordinary s ∧ s.fine = 5000) := by
  simp only [InjuryOrDeath, Ordinary]; omega

/-- If the $5,000 is only a maximum, a death changes nothing at all. -/
theorem no_change_if_only_a_maximum (s : Sentence) : InjuryOrDeathCapped s ↔ Ordinary s := by
  simp only [InjuryOrDeathCapped, Ordinary]

/-- A second underpayment can be fined more than any sentence in the death case. -/
theorem underpaying_can_cost_more :
    ∃ s, SecondUnderpayment s ∧ ∀ d, InjuryOrDeath d → d.fine < s.fine ∧ d.jail ≤ s.jail := by
  refine ⟨⟨10000, 24⟩, ?_, ?_⟩
  · simp [SecondUnderpayment]
  · intro d h; simp only [InjuryOrDeath] at h; simp only; omega

#print axioms death_adds_no_new_sentence
#print axioms floor_rises
#print axioms no_change_if_only_a_maximum
#print axioms underpaying_can_cost_more
end B14_09
