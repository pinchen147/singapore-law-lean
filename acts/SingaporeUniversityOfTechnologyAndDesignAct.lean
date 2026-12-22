import Law
import Tables.SingaporeUniversityOfTechnologyAndDesignAct
/-! Singapore University of Technology and Design Act 2011. 2020 Revised Edition. 9 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeUniversityOfTechnologyAndDesignAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
5(2) | (1) | 5(1)
7(2) | (1) | 7(1)
7(2) | (1)(a) | 7(1)(a)
7(2) | (e) | 7(1)(e)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
9(2)(a) | 8 | 8
9(4) | (2) | 9(2)
10(2) | (1) | 10(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨38, 9, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SingaporeUniversityOfTechnologyAndDesignAct
