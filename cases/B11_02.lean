/-!
# If results alternate every year, year one can decide audit duty for good

Provisions: Companies Act 1967, s 205C(1); Thirteenth Schedule, paras 1(a), 2, 3, 5, 6 and 13(a).

Assumptions: private company throughout, incorporated after 1 July 2015, not a parent or subsidiary, no
other audit exemption. Para 5(b) is read as failing the test in both preceding years. The other reading
(failing in either year) is modelled separately at the end.
-/
namespace B11_02

/-- `pass n` says whether at least 2 of the 3 size criteria are met in financial year `n` (from 1).
Year 1 and 2: para 3, with para 6 keeping a status already gained. Later years: para 5(b) ends the
status after two failing years; para 2(b) starts it after two passing years. -/
def small (pass : Nat → Bool) : Nat → Bool
  | 0 => false
  | 1 => pass 1
  | 2 => small pass 1 || pass 2
  | n + 3 =>
    if small pass (n + 2) then pass (n + 1) || pass (n + 2)
    else pass (n + 1) && pass (n + 2)

/-- s 205C(1): a small company needs no audit for that year. -/
def needsAudit (pass : Nat → Bool) (n : Nat) : Bool := !small pass n

/-- A company that passes in year 1 and never fails two years running never needs an audit. -/
theorem never_audited (pass : Nat → Bool) (h1 : pass 1 = true)
    (h : ∀ n, 1 ≤ n → (pass n || pass (n + 1)) = true) :
    ∀ n, needsAudit pass (n + 1) = false := by
  intro n
  have key : small pass (n + 1) = true := by
    induction n with
    | zero => simpa [small] using h1
    | succ k ih =>
      cases k with
      | zero => simp [small, h1]
      | succ m =>
        rw [small, ite_eq_left ih]
        exact h (m + 1) (by omega)
  simp [needsAudit, key]

/-- A company that fails in years 1 and 2 and never passes two years running always needs one. -/
theorem always_audited (pass : Nat → Bool) (h1 : pass 1 = false) (h2 : pass 2 = false)
    (h : ∀ n, 1 ≤ n → (pass n && pass (n + 1)) = false) :
    ∀ n, needsAudit pass (n + 1) = true := by
  intro n
  have key : small pass (n + 1) = false := by
    induction n with
    | zero => simpa [small] using h1
    | succ k ih =>
      cases k with
      | zero => simp [small, h1, h2]
      | succ m =>
        rw [small, ite_eq_right (by simp [ih])]
        exact h (m + 1) (by omega)
  simp [needsAudit, key]

/-- Company A passes in every odd year: pass, fail, pass, fail, ... -/
def companyA (n : Nat) : Bool := n % 2 == 1

/-- Company B is the same except that it fails in year 1. -/
def companyB (n : Nat) : Bool := n % 2 == 1 && n != 1

/-- Same result in every year from year 2, yet A never needs an audit and B always does. -/
theorem same_results_opposite_duty :
    (∀ n, 2 ≤ n → companyA n = companyB n) ∧
    (∀ n, needsAudit companyA (n + 1) = false) ∧
    (∀ n, needsAudit companyB (n + 1) = true) := by
  refine ⟨?_, ?_, ?_⟩
  · intro n hn
    have : n ≠ 1 := by omega
    simp [companyA, companyB, this]
  · refine never_audited companyA (by decide) ?_
    intro n _
    simp only [companyA, Bool.or_eq_true, beq_iff_eq]
    omega
  · refine always_audited companyB (by decide) (by decide) ?_
    intro n _
    simp only [companyB, Bool.and_eq_false_iff, beq_eq_false_iff_ne, bne_eq_false_iff_eq]
    omega

/-- The other reading of para 5(b): one failing year in the last two is enough to end the status. -/
def smallStrict (pass : Nat → Bool) : Nat → Bool
  | 0 => false
  | 1 => pass 1
  | 2 => smallStrict pass 1 || pass 2
  | n + 3 => pass (n + 1) && pass (n + 2)

/-- On that other reading, company A loses its status in year 3. -/
theorem other_reading_ends_it : smallStrict companyA 3 = false := by
  simp [smallStrict, companyA]

#print axioms never_audited
#print axioms always_audited
#print axioms same_results_opposite_duty
#print axioms other_reading_ends_it

end B11_02
