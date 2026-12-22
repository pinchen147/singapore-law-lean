import Law
import Tables.NationalServicemenEmploymentAct
/-! National Servicemen (Employment) Act 1970. 2020 Revised Edition. 13 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalServicemenEmploymentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4 | 4
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(4) | (1) | 5(1)
5(5) | (1) | 5(1)
5(6) | (1) | 5(1)
6(1) | 5(1) | 5(1)
6(2) | (1) | 6(1)
6(2) | (3) | 6(3)
6(3) | (2) | 6(2)
7(2) | (1) | 7(1)
8(2)(a) | (1) | 8(1)
8(2)(b) | (1) | 8(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨44, 13, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.NationalServicemenEmploymentAct
