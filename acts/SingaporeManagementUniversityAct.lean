import Law
import Tables.SingaporeManagementUniversityAct
/-! Singapore Management University Act 2000. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeManagementUniversityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3B(2) | (1) | 3B(1)
5(2) | (1) | 5(1)
5(2) | (1)(a) | 5(1)(a)
5(2) | (e) | 5(1)(e)
5(3) | (1) | 5(1)
6(2) | (1) | 6(1)
7(2)(a) | 6 | 6
7(4) | (2) | 7(2)
8(2) | (1) | 8(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨38, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SingaporeManagementUniversityAct
