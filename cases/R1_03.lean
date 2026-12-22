/-!
# Variable capital companies: funds wound up under company law repealed in 2020

Provisions: Variable Capital Companies Act 2018, ss 2(3A), 129(1)(a), (2), (6)(a), 130(1); Act 28 of 2019, s 47 (no
start notice found as of December 2026).

Assumptions: only the qualification test in s 129(1)(a) is modelled; the other bars in s 129(1) are taken not to
apply. Dates are written as year, month, day in one number, so later dates are larger.
-/
namespace R1_03

inductive Body | company | vcc
  deriving DecidableEq

/-- The day Part 10 of the Companies Act was repealed. -/
def repealDay : Nat := 20200730

/-- The last day whose version of the winding-up law governs a winding up begun on `day`. An ordinary company
follows the law of the day; s 2(3A) fixes a variable capital company to the law just before the repeal. -/
def versionUsed (b : Body) (day : Nat) : Nat :=
  match b with
  | .company => day
  | .vcc => if day < repealDay then day else repealDay - 1

structure Person where
  /-- within s 9(1) or approved under s 9(2) of the Companies Act, as s 129(6)(a) asks -/
  approvedLiquidator : Bool
  /-- licensed under the Insolvency, Restructuring and Dissolution Act 2018 -/
  licensedPractitioner : Bool

/-- s 129(1)(a) and (2): approval is needed unless the Court gives leave or a s 129(2) exception applies. -/
def mayActPrinted (p : Person) (leave exception129 : Bool) : Bool :=
  p.approvedLiquidator || leave || exception129

/-- The same rule after s 47 of Act 28 of 2019, once started. -/
def mayActAfterFix (p : Person) (leave exception129 : Bool) : Bool :=
  p.licensedPractitioner || leave || exception129

/-- However late the winding up begins, a fund is always governed by a version from before the repeal. -/
theorem fund_always_uses_repealed_law (day : Nat) : versionUsed .vcc day < repealDay := by
  have hr : repealDay = 20200730 := rfl
  simp only [versionUsed]
  split <;> omega

/-- From the repeal day on, a company and a fund wound up on the same day never use the same version. -/
theorem company_and_fund_differ (day : Nat) (h : repealDay ≤ day) :
    versionUsed .vcc day ≠ versionUsed .company day := by
  have hf := fund_always_uses_repealed_law day
  have hc : versionUsed .company day = day := rfl
  omega

/-- Someone with the modern licence but not the old approval needs leave or an exception as printed, and would
need neither after the unstarted fix. -/
theorem licensed_only_needs_leave (leave ex : Bool) :
    (mayActPrinted ⟨false, true⟩ leave ex = true ↔ leave = true ∨ ex = true) ∧
    mayActAfterFix ⟨false, true⟩ leave ex = true := by
  cases leave <;> cases ex <;> decide

#print axioms fund_always_uses_repealed_law
#print axioms company_and_fund_differ
#print axioms licensed_only_needs_leave
end R1_03
