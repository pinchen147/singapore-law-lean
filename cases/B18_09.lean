/-!
# In an Act not yet started, insiders who leak health records face half an outsider's first-offence maximum

Provisions: Health Information Act 2026, ss 38(4), 38(5), 39(2), 40(3), 40(4).

Assumptions: no exception or permission applies. "Prior" means an earlier conviction that counts for
the section. Maximum fine in dollars, maximum term in months.
-/
namespace B18_09

inductive Person where
  | insider   -- a user or an authorised individual of a user
  | outsider  -- anyone else
  deriving DecidableEq

inductive Act where
  | disclose
  | access (excludedPurpose : Bool)  -- s 38(5): e.g. an excluded purpose
  deriving DecidableEq

structure Max where
  fine : Nat
  months : Nat
  deriving DecidableEq

/-- The maximum penalty; `prior` says whether there is an earlier conviction. -/
def maximum : Person → Act → Bool → Max
  | .outsider, _, _ => ⟨100000, 48⟩                  -- ss 39(2), 40(4)
  | .insider, .disclose, false => ⟨50000, 24⟩        -- s 40(3)(a)
  | .insider, .disclose, true => ⟨100000, 48⟩        -- s 40(3)(b)
  | .insider, .access false, false => ⟨50000, 24⟩    -- s 38(4)(a)
  | .insider, .access false, true => ⟨100000, 48⟩    -- s 38(4)(b)
  | .insider, .access true, false => ⟨100000, 48⟩    -- s 38(5)(a)
  | .insider, .access true, true => ⟨200000, 84⟩     -- s 38(5)(b)

/-- On a first conviction the outsider's maximum is exactly double, for leaking and for snooping
without an excluded purpose. -/
theorem first_time_outsider_double (a : Act) (h : a ≠ .access true) :
    (maximum .outsider a false).fine = 2 * (maximum .insider a false).fine ∧
    (maximum .outsider a false).months = 2 * (maximum .insider a false).months := by
  cases a with
  | disclose => decide
  | access b => cases b with
    | false => decide
    | true => exact absurd rfl h

/-- For leaking, no record of earlier convictions ever puts the insider above a first-time outsider. -/
theorem leaking_insider_never_above_outsider (prior : Bool) :
    (maximum .insider .disclose prior).fine ≤ (maximum .outsider .disclose false).fine ∧
    (maximum .insider .disclose prior).months ≤ (maximum .outsider .disclose false).months := by
  cases prior <;> decide

/-- A second leak by an insider has the same maximum as a first leak by an outsider. -/
theorem second_leak_equals_outsiders_first :
    maximum .insider .disclose true = maximum .outsider .disclose false := by decide

#print axioms first_time_outsider_double
#print axioms leaking_insider_never_above_outsider
#print axioms second_leak_equals_outsiders_first
end B18_09
