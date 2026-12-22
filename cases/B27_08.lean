/-!
# Repeatedly failing to show insurance has a higher jail ceiling than having none

Provisions: Motor Vehicles (Third-Party Risks and Compensation) Act 1960, ss 3(2), 16(2), 16(3).

Assumptions: the certificate was not produced within the 5 days in s 16(3). Only maximum fines and jail are modelled,
not the disqualification in s 3(3). `prior` counts earlier convictions for the same offence.
-/
namespace B27_08

/-- Section 3(2): using a vehicle without insurance, the same maximum every time. -/
def uninsuredMonths (_prior : Nat) : Nat := 3
def uninsuredFine (_prior : Nat) : Nat := 1000

/-- Section 16(2): failing to give details and produce the certificate. -/
def notShownMonths (prior : Nat) : Nat := if prior = 0 then 0 else 6
def notShownFine (prior : Nat) : Nat := if prior = 0 then 500 else 1000

/-- The paperwork offence has the higher jail ceiling exactly when it is a repeat, whatever the other's record. -/
theorem paperwork_harsher_iff (prior other : Nat) :
    uninsuredMonths other < notShownMonths prior ↔ 1 ≤ prior := by
  unfold uninsuredMonths notShownMonths; split <;> omega

/-- From the second conviction on, it is exactly double, with the same maximum fine. -/
theorem repeat_is_double (prior : Nat) (h : 1 ≤ prior) :
    notShownMonths prior = 2 * uninsuredMonths prior ∧ notShownFine prior = uninsuredFine prior := by
  have : prior ≠ 0 := by omega
  simp [notShownMonths, uninsuredMonths, notShownFine, uninsuredFine, this]

#print axioms paperwork_harsher_iff
#print axioms repeat_is_double

end B27_08
