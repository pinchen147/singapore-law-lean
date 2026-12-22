/-!
# A guardian needs court leave to spend over $100 a month of a child's income

Provisions: Guardianship of Infants Act 1934, s 18(1).

Assumptions: the guardian acts under this Act alone, with no will, trust or court order giving more.
Whole dollars per month. The further limit to "reasonable provision" is not modelled.
-/
namespace B14_10

/-- s 18(1): may this much of the property's income be applied to the child's keep in a month? -/
def MaySpend (income spend : Nat) (courtLeave : Bool) : Prop :=
  spend ≤ income ∧ (spend ≤ 100 ∨ courtLeave = true)

/-- Without leave, a richer child gets no more: at any income from $100 the most is exactly $100. -/
theorem most_is_100 (income : Nat) (h : 100 ≤ income) :
    MaySpend income 100 false ∧ ∀ s, MaySpend income s false → s ≤ 100 := by
  simp only [MaySpend]
  exact ⟨by simp [h], fun s hs => by simpa using hs.2⟩

/-- So everything above $100 a month must wait for a court. -/
theorem rest_is_locked (income s : Nat) (h : MaySpend income s false) :
    income - s ≥ income - 100 := by
  simp only [MaySpend] at h
  have : s ≤ 100 := by simpa using h.2
  omega

/-- A flat earning $3,000 a month: $100 is fine, $101 needs a court. -/
theorem example_flat :
    MaySpend 3000 100 false ∧ ¬ MaySpend 3000 101 false ∧ MaySpend 3000 101 true := by
  simp [MaySpend]

#print axioms most_is_100
#print axioms rest_is_locked
#print axioms example_flat
end B14_10
