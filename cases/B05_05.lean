/-!
CPF mortgage insurance can refuse after an execution, but only for year-one crimes.
Provisions: Central Provident Fund Act 1953, s 36(1), (8), (9)(b), (c), (d).
Assumptions: cover is in force at death; no false statement or non-disclosure under s 36(10); regulations
under s 36(12) do not change the result; "within one year" is counted as at most 365 days.
-/
namespace B05_05

/-- A death by capital punishment, with the days from the start of cover to the crime. -/
structure Execution where
  insuredAtDeath : Bool
  daysFromCoverToCrime : Nat
  warOrRiot : Bool

/-- "committed within one year from the date that he or she is insured". -/
def withinOneYear (days : Nat) : Prop := days ≤ 365

/-- Section 36(9)(b): capital punishment for a criminal act within the year. Paragraph (c),
death arising from the member's own intentional criminal act, has the same one-year limit.
Paragraph (d): war or riot. Paragraph (a) is about suicide and does not arise. -/
def excluded (e : Execution) : Prop :=
  withinOneYear e.daysFromCoverToCrime ∨ e.warOrRiot = true

/-- Section 36(1): the Board "must, upon proof of death, pay", unless s 36(9) releases it. -/
def boardMustPay (e : Execution) : Prop := e.insuredAtDeath = true ∧ ¬ excluded e

/-- For every insured member executed for a crime unconnected with war or riot, the Board must
pay exactly when the crime came after the first year. -/
theorem must_pay_iff_crime_after_year_one (e : Execution)
    (hi : e.insuredAtDeath = true) (hw : e.warOrRiot = false) :
    boardMustPay e ↔ 365 < e.daysFromCoverToCrime := by
  simp [boardMustPay, excluded, withinOneYear, hi, hw]

/-- Waiting can only help: if the Board must pay, it must also pay for any later crime. -/
theorem later_crime_never_worse (e : Execution) (d : Nat) (h : boardMustPay e)
    (hd : e.daysFromCoverToCrime ≤ d) :
    boardMustPay { e with daysFromCoverToCrime := d } := by
  simp only [boardMustPay, excluded, withinOneYear, not_or] at *
  exact ⟨h.1, by omega, h.2.2⟩

/-- Cover from 1 January 2020. Crime on 1 June 2020 (day 152): no duty to pay.
Crime on 1 June 2021 (day 517): the Board must pay. -/
theorem two_members :
    ¬ boardMustPay ⟨true, 152, false⟩ ∧ boardMustPay ⟨true, 517, false⟩ := by
  simp [boardMustPay, excluded, withinOneYear]

#print axioms must_pay_iff_crime_after_year_one
#print axioms later_crime_never_worse
#print axioms two_members
end B05_05
