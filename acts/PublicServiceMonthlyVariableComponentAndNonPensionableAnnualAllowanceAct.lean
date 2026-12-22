import Law
import Tables.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct
/-! Public Service (Monthly Variable Component and Non-Pensionable Annual Allowance) Act 1988. 2020 Revised Edition. 1 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨13, 1, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct
