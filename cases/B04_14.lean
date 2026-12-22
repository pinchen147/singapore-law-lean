/-!
# As written, lying only about gambling penalty tax brings a 'special fine' of $0

Gambling Duties Act 2022, s 2 ("penalty tax"), s 13, s 30(1) and (2).

Assumptions: "gambling duty" in s 30(2) does not include penalty tax, because s 30(1) names both and
s 2 defines penalty tax as a separate charge. Amounts are in whole dollars.
-/
namespace B04_14

/-- What a lie hides. -/
structure Evasion where
  duty : Nat
  penaltyTax : Nat

/-- s 30(1): the lie is an offence if it is meant to evade either charge. -/
def offence (e : Evasion) : Prop := 0 < e.duty ∨ 0 < e.penaltyTax

/-- s 30(2): the special fine is 4 times the gambling duty underpaid. -/
def specialFine (e : Evasion) : Nat := 4 * e.duty

/-- The offences that carry no special fine are exactly those that hide only penalty tax. -/
theorem zero_fine_iff (e : Evasion) :
    offence e ∧ specialFine e = 0 ↔ e.duty = 0 ∧ 0 < e.penaltyTax := by
  unfold offence specialFine; omega

/-- Hiding $1 of duty allows a bigger special fine than hiding any amount of penalty tax alone. -/
theorem one_dollar_beats_any (p : Nat) : specialFine ⟨0, p⟩ < specialFine ⟨1, 0⟩ := by
  simp [specialFine]

/-- $10,000 of duty hidden: $40,000. $10,000 of penalty tax hidden: $0. -/
theorem example_10000 : specialFine ⟨10000, 0⟩ = 40000 ∧ specialFine ⟨0, 10000⟩ = 0 := by decide

#print axioms zero_fine_iff
#print axioms one_dollar_beats_any
#print axioms example_10000

end B04_14
