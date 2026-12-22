import Law
import Tables.InheritanceFamilyProvisionAct
import Tables.ProbateAndAdministrationAct
/-! Inheritance (Family Provision) Act 1966. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InheritanceFamilyProvisionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (4) | 3(4)
3(3) | (2) | 3(2)
3(8) | (1) | 3(1)
4(1) | 6 | 6
6(1) | 4(1) | 4(1)
6(1) | 4(2) | 4(2)
6(2) | (1)(a) | 6(1)(a)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Probate and Administration Act 1934. -/
noncomputable def toProbateAndAdministrationAct : Tree Ref := refs% "
4(5) | 18(2) | 18(2)
4(5) | 39 | 39"

theorem toProbateAndAdministrationAct_checked : Checked provisions ProbateAndAdministrationAct.provisions toProbateAndAdministrationAct .nil :=
  checked ProbateAndAdministrationAct.sorted (by decide +kernel)

def counts : Counts := ⟨39, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toProbateAndAdministrationAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toProbateAndAdministrationAct_checked

end Law.InheritanceFamilyProvisionAct
