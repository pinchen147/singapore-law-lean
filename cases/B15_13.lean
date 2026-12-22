/-!
Under two care laws, fatal ill-treatment by psychiatric staff risks 14 years or seven.
Provisions: Mental Capacity Act 2008, s 42(1)(a), (2), (6); Mental Health (Care and Treatment) Act 2008,
s 22(1), (7)(a).
Assumptions: ill-treatment is proved; the accused has the care of the victim; only these two Acts are
compared, not the Penal Code; the prosecutor may choose the heavier Act when both apply.
-/
namespace B15_13

/-- Mental Capacity Act s 42(6), months: death, any other case. -/
def capacityActMonths (death : Bool) : Nat := if death then 168 else 96

/-- Mental Health Act s 22(7)(a), months: death, any other case. -/
def mentalHealthActMonths (death : Bool) : Nat := if death then 84 else 48

/-- Fines in dollars under the same two provisions. -/
def capacityActFine (death : Bool) : Nat := if death then 40000 else 8000
def mentalHealthActFine (death : Bool) : Nat := if death then 20000 else 5000

/-- Highest jail term open under the two Acts. `lacksCapacity` brings in s 42;
`psychStaff` (accused works there, victim is a patient) brings in s 22. -/
def maxMonths (lacksCapacity psychStaff death : Bool) : Nat :=
  max (if lacksCapacity then capacityActMonths death else 0)
      (if psychStaff then mentalHealthActMonths death else 0)

/-- For psychiatric staff, whether or not the patient dies, the maximum is exactly half when the
patient has capacity. -/
theorem half_if_patient_has_capacity (death : Bool) :
    maxMonths true true death = 2 * maxMonths false true death := by
  cases death <;> decide

/-- Working in a psychiatric institution never raises the maximum where the victim lacks capacity. -/
theorem staff_offence_adds_nothing (death : Bool) :
    maxMonths true true death = maxMonths true false death := by
  cases death <;> decide

/-- Deaths: 168 months and $40,000 for the home carer; 84 months and $20,000 for the staff offence. -/
theorem fatal_cases :
    maxMonths true false true = 168 ∧ maxMonths false true true = 84 ∧
    capacityActFine true = 2 * mentalHealthActFine true := by decide

#print axioms half_if_patient_has_capacity
#print axioms staff_offence_adds_nothing
#print axioms fatal_cases
end B15_13
