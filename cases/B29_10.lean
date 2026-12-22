/-!
# Vigilante Corps Act: insulting an equal carries double the maximum for selling your ammunition

Provisions: Vigilante Corps Act 1967, ss 25(1) and 26(1).
Assumptions: only this Act is counted; paying back the value of the goods under s 26(1) is not
counted as punishment.
Fines are in whole dollars and jail terms in months.
-/
namespace B29_10

structure Sentence where
  fine : Nat
  months : Nat

/-- s 25(1), threat or insult: up to $1,000 or up to 6 months "or to both". -/
def InsultAllows (s : Sentence) : Prop := s.fine ≤ 1000 ∧ s.months ≤ 6

/-- s 26(1), selling issued arms or ammunition: up to $500 or up to 3 months, with no "or to both". -/
def SellingAllows (s : Sentence) : Prop :=
  s.fine ≤ 500 ∧ s.months ≤ 3 ∧ (s.fine = 0 ∨ s.months = 0)

instance (s : Sentence) : Decidable (InsultAllows s) := by unfold InsultAllows; infer_instance
instance (s : Sentence) : Decidable (SellingAllows s) := by unfold SellingAllows; infer_instance

/-- Even at double the size, any sentence for selling could be given for an insult. -/
theorem double_any_selling_sentence_fits_insult (s : Sentence) (h : SellingAllows s) :
    InsultAllows ⟨2 * s.fine, 2 * s.months⟩ := by
  simp only [SellingAllows, InsultAllows] at *; omega

theorem example_maximums :
    InsultAllows ⟨1000, 6⟩ ∧ ¬ SellingAllows ⟨1000, 6⟩ ∧
    SellingAllows ⟨500, 0⟩ ∧ SellingAllows ⟨0, 3⟩ ∧ ¬ SellingAllows ⟨500, 3⟩ := by decide

#print axioms double_any_selling_sentence_fits_insult
#print axioms example_maximums
end B29_10
