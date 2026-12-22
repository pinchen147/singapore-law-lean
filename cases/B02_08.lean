/-!
A lease one day over three years can lose its whole legal-fee deduction.
Provisions: Income Tax Act 1947, s 14ZE(1), (4)(a) and (5)(a).
Assumptions: premises used for the tenant's own trade; costs not deductible under s 14; no business
transfer and no sale and leaseback; each renewal is a real, separate renewal.
Money in whole dollars.
-/
namespace B02_08

/-- A lease, renewal or extension: its term in years and days, any option, and the costs. -/
structure Lease where
  years : Nat
  days : Nat
  optionYears : Nat
  cost : Nat

/-- s 14ZE(5)(a): the term, excluding any option, exceeds 3 years. -/
def tooLong (l : Lease) : Bool := l.years > 3 || (l.years == 3 && l.days > 0)

/-- s 14ZE(1) and (5)(a): all of the costs, or none. -/
def deduction (l : Lease) : Nat := if tooLong l then 0 else l.cost

/-- Total deduction for a lease and its successive renewals. -/
def total : List Lease → Nat
  | [] => 0
  | l :: rest => deduction l + total rest

/-- For any costs: 3 years keeps everything, 3 years and a day keeps nothing, and an option to
renew of any length changes neither. -/
theorem one_day (cost opt : Nat) :
    deduction ⟨3, 0, opt, cost⟩ = cost ∧ deduction ⟨3, 1, opt, cost⟩ = 0 := by
  simp [deduction, tooLong]

/-- `n` leases of 3 years in a row, 3n years in all, deduct every dollar of cost. -/
theorem chain_keeps_all (n cost : Nat) :
    total (List.replicate n ⟨3, 0, 0, cost⟩) = n * cost := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [List.replicate_succ, total, ih, (one_day cost 0).1, Nat.succ_mul, Nat.add_comm]

/-- $10,000 of costs: worth $1,700 of tax at 17% for 3 years, nothing for 3 years and a day. -/
theorem example_shop :
    deduction ⟨3, 0, 3, 10000⟩ * 17 / 100 = 1700 ∧ deduction ⟨3, 1, 0, 10000⟩ * 17 / 100 = 0 := by
  decide

#print axioms one_day
#print axioms chain_keeps_all
#print axioms example_shop
end B02_08
