/-!
# In a shared crash, birthdays can decide which spouse's parents get both insurance payouts

Provisions: Insurance Act 1966, s 133(5)(a), (6) and (9); Civil Law Act 1909, s 30; Intestate Succession
Act 1967, s 7, rule 5.

Assumptions: each spouse named only the other under s 133(2); order of death uncertain and no court
order; no wills, no descendants; a parent of each is alive. Birth is a day number, so a larger number is
younger. Whole dollars, before debts.
-/
namespace B06_05

structure Spouse where
  born : Nat
  policy : Nat

/-- s 133(6) and Civil Law Act s 30: the younger is deemed to have survived the elder. -/
def deemedToSurvive (x y : Spouse) : Prop := y.born < x.born

instance (x y : Spouse) : Decidable (deemedToSurvive x y) := by
  unfold deemedToSurvive; infer_instance

/-- What reaches `x`'s parents through `x`'s estate. Own policy: if the nominated spouse is deemed dead
first, the nomination lapses (s 133(5)(a)) and the money follows intestacy (s 133(9)(b)) to the parents
(rule 5). Spouse's policy: `x`'s estate takes it if `x` is deemed the survivor. -/
def parentsOf (x spouse : Spouse) : Nat :=
  (if deemedToSurvive spouse x then 0 else x.policy) +
    (if deemedToSurvive x spouse then spouse.policy else 0)

/-- For all policies and any age gap, the younger's parents take everything and the elder's nothing. -/
theorem younger_family_takes_all (elder younger : Spouse) (h : elder.born < younger.born) :
    parentsOf younger elder = younger.policy + elder.policy ∧ parentsOf elder younger = 0 := by
  have h' : ¬ younger.born < elder.born := by omega
  simp [parentsOf, deemedToSurvive, h, h']

/-- Moving one birthday from a day before to a day after the other's moves the whole sum across. -/
theorem two_days_move_everything (d a b : Nat) (hd : 0 < d) :
    parentsOf ⟨d - 1, a⟩ ⟨d, b⟩ = 0 ∧ parentsOf ⟨d + 1, a⟩ ⟨d, b⟩ = a + b := by
  constructor
  · exact (younger_family_takes_all ⟨d - 1, a⟩ ⟨d, b⟩ (by show d - 1 < d; omega)).2
  · exact (younger_family_takes_all ⟨d, b⟩ ⟨d + 1, a⟩ (by show d < d + 1; omega)).1

/-- $500,000 each, wife born one day later. -/
theorem example_numbers :
    parentsOf ⟨1001, 500000⟩ ⟨1000, 500000⟩ = 1000000 ∧
    parentsOf ⟨1000, 500000⟩ ⟨1001, 500000⟩ = 0 := by decide

#print axioms younger_family_takes_all
#print axioms two_days_move_everything
#print axioms example_numbers
end B06_05
