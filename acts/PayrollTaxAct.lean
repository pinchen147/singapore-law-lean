import Law
import Tables.PayrollTaxAct
import Tables.IncomeTaxAct
import Tables.EnlistmentAct
/-! Payroll Tax Act 1965. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PayrollTaxAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
2 | the Schedule | Sch
3(2) | (1) | 3(1)
3(3) | (1) | 3(1)
8(2) | (1) | 8(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
4 | 3(1) | 3(1)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
4 | 24 | 24"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

def counts : Counts := ⟨62, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toIncomeTaxAct.size + toEnlistmentAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toIncomeTaxAct_checked
#print axioms toEnlistmentAct_checked

end Law.PayrollTaxAct
