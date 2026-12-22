import Law
import Tables.StatusOfChildrenAssistedReproductionTechnologyAct
import Tables.FamilyJusticeAct
/-! Status of Children (Assisted Reproduction Technology) Act 2013. 2020 Revised Edition. 47 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StatusOfChildrenAssistedReproductionTechnologyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(c) | 6 | 6
3(3)(d) | (c) | 3(3)(c)
6 | 9 | 9
7(1) | (7) | 7(7)
7(2) | (7) | 7(7)
7(3) | (7) | 7(7)
7(4) | (7) | 7(7)
7(5) | (7) | 7(7)
7(6) | (7) | 7(7)
7(8) | 9 | 9
8(1)(a) | 7 | 7
8(1)(b) | 9 | 9
8(2)(b) | 10 | 10
8(3)(c) | 10 | 10
8(4)(d) | 10 | 10
8(5) | 10(9) | 10(9)
9(2) | (3) | 9(3)
9(2) | (1) | 9(1)
9(2) | 6 | 6
9(2) | 7 | 7
9(3) | (4) | 9(4)
9(3) | 10 | 10
9(3) | (2) | 9(2)
9(4) | (3) | 9(3)
9(4) | 10 | 10
9(4) | (1) | 9(1)
10(2)(b) | 6 | 6
10(2)(b) | 7 | 7
10(2)(b) | 9(2) | 9(2)
10(2)(c) | 8 | 8
10(2)(c) | 9(3) | 9(3)
10(3) | (2)(d) | 10(2)(d)
10(7) | 8 | 8
10(7) | 9(3) | 9(3)
10(9) | 6 | 6
10(9) | 7 | 7
10(9) | 9(2) | 9(2)
15(1) | 3 | 3
15(1) | (2) | 15(2)
15(1) | (3) | 15(3)
15(2) | (1) | 15(1)
15(2)(a) | 10(7) | 10(7)
15(2)(b) | 6 | 6
15(2)(b) | 9 | 9
15(3) | 9(1) | 9(1)
15(4) | 10 | 10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
14(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨139, 47, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toFamilyJusticeAct_checked

end Law.StatusOfChildrenAssistedReproductionTechnologyAct
