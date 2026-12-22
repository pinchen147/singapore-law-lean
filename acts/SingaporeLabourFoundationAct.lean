import Law
import Tables.SingaporeLabourFoundationAct
/-! Singapore Labour Foundation Act 1977. 2020 Revised Edition. 16 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeLabourFoundationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 7(1) | 7(1)
2 | 7(3) | 7(3)
2 | 7(1) | 7(1)
2 | 3 | 3
6(2) | (1) | 6(1)
7(4) | (1)(a) | 7(1)(a)
7(4) | (b) | 7(1)(b)
7(4) | (1)(c) | 7(1)(c)
10(5) | (2) | 10(2)
12(2)(c) | 21 | 21
12(2)(d) | 7(1)(c) | 7(1)(c)
13(3) | (1) | 13(1)
19(1) | (2) | 19(2)
19(1) | 4 | 4
19(2) | (1) | 19(1)
19(2)(b) | 9 | 9"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨110, 16, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.SingaporeLabourFoundationAct
