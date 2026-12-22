/-!
# A therapist can be suspended longer before an illness finding than after it

Provisions: Allied Health Professions Act 2011, ss 58(1)(a), 61(1)(a), 65(2).

Assumptions: a health case, so the finding is made by a Health Committee; one final suspension order;
the interim order is not revoked and the inquiry has not ended. Periods in months.
-/
namespace B13_14

/-- s 61(1)(a) with s 65(2): 18 months, plus up to 12 for each High Court extension. -/
def interimMax (extensions : Nat) : Nat := 18 + 12 * extensions

/-- s 58(1)(a): the longest suspension a Health Committee may order on finding unfitness. -/
def finalMax : Nat := 12

/-- However long the final order is, the interim one may lawfully have been at least 6 months longer. -/
theorem interim_can_outlast_every_final (final n : Nat) (h : final ≤ finalMax) :
    final + 6 ≤ interimMax n := by
  unfold finalMax at h; unfold interimMax; omega

/-- With enough High Court extensions the interim suspension can pass any length. -/
theorem no_overall_limit (months : Nat) : ∃ n, months < interimMax n :=
  ⟨months, by unfold interimMax; omega⟩

/-- 18 months before the finding and 12 after it: 30 months in all. -/
theorem example_total : interimMax 0 = 18 ∧ interimMax 0 + finalMax = 30 := by decide

#print axioms interim_can_outlast_every_final
#print axioms no_overall_limit
#print axioms example_total
end B13_14
