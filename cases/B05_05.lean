/-!
CPF mortgage insurance and the date of the crime leading to execution.
Central Provident Fund Act 1953, s 36(1), (8), (9)(b) to (d), (10) and (12).
Interpretation Act 1965, s 2(1), "year".
The crime occurs during cover and death is proved. Apart from the crime and the
war or riot condition below, no ground in s 36(9) or (10) applies. We model the
duty to pay the prescribed amount, without a premium deduction. A discretionary
payment under s 36(12) is outside this duty. No mortgage payoff is inferred.
-/
namespace B05_05

/-- Both offsets count days from the start of cover. Supply the last included
day of the statutory year for that start date using the Gregorian calendar. -/
structure Execution where
  insuredAtDeath : Bool
  daysFromCoverToCrime : Nat
  lastDayOfFirstYear : Nat
  warOrRiot : Bool

def withinOneYear (e : Execution) : Prop :=
  e.daysFromCoverToCrime ≤ e.lastDayOfFirstYear

/-- The same crime has the same time limit under s 36(9)(b) and (c).
The final flag covers war, warlike operations and participation in a riot. -/
def excluded (e : Execution) : Prop :=
  withinOneYear e ∨ e.warOrRiot = true

def boardMustPay (e : Execution) : Prop := e.insuredAtDeath = true ∧ ¬ excluded e

theorem must_pay_iff_crime_after_year_one (e : Execution)
    (hi : e.insuredAtDeath = true) (hw : e.warOrRiot = false) :
    boardMustPay e ↔ e.lastDayOfFirstYear < e.daysFromCoverToCrime := by
  simp [boardMustPay, excluded, withinOneYear, hi, hw]

/-- Only the crime date changes. The end of the statutory year stays fixed. -/
theorem later_crime_never_worse (e : Execution) (d : Nat) (h : boardMustPay e)
    (hd : e.daysFromCoverToCrime ≤ d) :
    boardMustPay { e with daysFromCoverToCrime := d } := by
  simp only [boardMustPay, excluded, withinOneYear, not_or] at *
  exact ⟨h.1, by omega, h.2.2⟩

/-- Cover began on 1 January 2020. The anniversary is 366 days later.
The June dates are 152 and 517 days later. The result holds for any
supplied end from 31 December 2020 through 31 January 2021. -/
theorem two_members (lastDay : Nat) (lo : 365 ≤ lastDay) (hi : lastDay ≤ 396) :
    ¬ boardMustPay ⟨true, 152, lastDay, false⟩ ∧
      boardMustPay ⟨true, 517, lastDay, false⟩ := by
  simp [boardMustPay, excluded, withinOneYear]
  omega

#print axioms must_pay_iff_crime_after_year_one
#print axioms later_crime_never_worse
#print axioms two_members
end B05_05
