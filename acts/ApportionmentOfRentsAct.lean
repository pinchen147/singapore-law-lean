import Law
import Tables.ApportionmentOfRentsAct
import Tables.PlanningAct
/-! Apportionment of Rents Act 1909. 2020 Revised Edition. 7 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ApportionmentOfRentsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(4) | (2) | 3(2)
3(5) | (1) | 3(1)
4 | 3 | 3
4 | 3(2) | 3(2)
7(2) | 6 | 6
7(4) | 3(4) | 3(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2 | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

def counts : Counts := ⟨29, 7, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPlanningAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPlanningAct_checked

end Law.ApportionmentOfRentsAct
