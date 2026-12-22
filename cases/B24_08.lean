/-!
# Turning people away from a public bomb shelter: fine only. Altering it: possible jail

Provisions: Civil Defence Shelter Act 1997, ss 6(1)(a) and (2), 8(2) and 11(1)(a), (2) and (3).

Assumptions
* Part 5 has been brought into operation by an order under s 1(3).
* Only offences under this Act are compared.
* The shelter is a public or an improvised shelter. For a storey shelter, s 4(2) has no jail either.
-/
namespace B24_08

/-- A sentence: fine in dollars, jail in days. -/
structure Sentence where
  fine : Nat
  jailDays : Nat

/-- s 11(2): what a court may impose for refusing entry (continuing fine left out). -/
def refusalAllows (s : Sentence) : Prop := s.fine ≤ 10000 ∧ s.jailDays = 0

/-- ss 6(2) and 8(2): fine, jail of up to 6 months (184 days at most), or both. -/
def alterationAllows (s : Sentence) : Prop := s.fine ≤ 10000 ∧ s.jailDays ≤ 184

/-- No sentence for turning people away can include a single day in jail. -/
theorem refusal_never_jail (s : Sentence) (h : refusalAllows s) : ¬ 0 < s.jailDays := by
  have := h.2
  omega

/-- Every sentence open for refusal is also open for alteration. -/
theorem alteration_covers_refusal (s : Sentence) (h : refusalAllows s) : alterationAllows s := by
  have := h.2
  exact ⟨h.1, by omega⟩

/-- But not the other way round: jail is open only for the alteration. -/
theorem alteration_goes_further : ∃ s, alterationAllows s ∧ ¬ refusalAllows s :=
  ⟨⟨10000, 180⟩, by unfold alterationAllows; decide, by unfold refusalAllows; decide⟩

#print axioms refusal_never_jail
#print axioms alteration_covers_refusal
#print axioms alteration_goes_further
end B24_08
