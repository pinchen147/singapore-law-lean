import Law
import Tables.RubberIndustryAct
import Tables.EnterpriseSingaporeBoardAct
/-! Rubber Industry Act 1992. 2020 Revised Edition. 30 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RubberIndustryAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4 | 4
3(3) | (1) | 3(1)
3(4) | (1) | 3(1)
3(5) | (4) | 3(4)
4(2) | (1) | 4(1)
5(1) | 4 | 4
5(2) | (1) | 5(1)
7 | 4 | 4
7 | 5 | 5
7 | 6 | 6
8 | 4 | 4
8 | 6 | 6
11(1) | 4 | 4
11(1)(c) | (b) | 11(1)(b)
11(2) | (1) | 11(1)
11(3) | (1)(d) | 11(1)(d)
11(4) | (1) | 11(1)
11(4) | 12 | 12
12(1) | 11(1) | 11(1)
12(1) | 13 | 13
12(2) | 11(1) | 11(1)
12(3) | (2) | 12(2)
12(5) | 11(1) | 11(1)
13(1) | 12 | 12
13(2) | 12 | 12
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Enterprise Singapore Board Act 2018. -/
noncomputable def toEnterpriseSingaporeBoardAct : Tree Ref := refs% "
2 | 3 | 3
2(e) | 39 | 39"

theorem toEnterpriseSingaporeBoardAct_checked : Checked provisions EnterpriseSingaporeBoardAct.provisions toEnterpriseSingaporeBoardAct .nil :=
  checked EnterpriseSingaporeBoardAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(e) | 14 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨109, 29, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnterpriseSingaporeBoardAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnterpriseSingaporeBoardAct_checked

end Law.RubberIndustryAct
