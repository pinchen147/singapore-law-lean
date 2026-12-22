/-!
# Filing a flawed carbon plan: up to $50,000. Filing no plan: up to $1,000

Provisions: Carbon Pricing Act 2018, s 57(1) to (4).

Assumptions: only s 57 is counted; maximum fines are compared. Whole dollars.
-/
namespace B23_09

/-- What the company did about its monitoring plan. -/
inductive Conduct
  | noPlan
  | filed (accurate selfReported approvedByAgency : Bool)

/-- The highest fine s 57 allows. Approval is ignored, as s 57(4) requires. -/
def maxFine : Conduct → Nat
  | .noPlan => 1000
  | .filed accurate selfReported _ => if accurate || selfReported then 0 else 50000

theorem approval_never_helps (accurate selfReported : Bool) :
    maxFine (.filed accurate selfReported true) = maxFine (.filed accurate selfReported false) := rfl

theorem unreported_error_costs_fifty_times_no_plan (approved : Bool) :
    maxFine (.filed false false approved) = 50 * maxFine .noPlan := rfl

theorem filing_is_worse_exactly_when_wrong_and_unreported (accurate selfReported approved : Bool) :
    maxFine (.filed accurate selfReported approved) > maxFine .noPlan ↔
      (accurate = false ∧ selfReported = false) := by
  cases accurate <;> cases selfReported <;> simp [maxFine]

#print axioms approval_never_helps
#print axioms unreported_error_costs_fifty_times_no_plan
#print axioms filing_is_worse_exactly_when_wrong_and_unreported
end B23_09
