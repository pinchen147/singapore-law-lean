import Law
import Tables.TokyoConventionAct
import Tables.PoliceForceAct
/-! Tokyo Convention Act 1971. 2020 Revised Edition. 22 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TokyoConventionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(3) | (1) | 3(1)
3(3) | (2) | 3(2)
3(5) | (4) | 3(4)
4(2) | (1) | 4(1)
5(1) | (2) | 5(2)
5(1) | (3) | 5(3)
5(1) | (7) | 5(7)
5(1) | (8) | 5(8)
5(2)(b) | (7) | 5(7)
5(2)(e) | (8) | 5(8)
5(3)(b) | (2) | 5(2)
5(4) | (2) | 5(2)
5(5) | (2) | 5(2)
5(6) | (5)(b) | 5(5)(b)
5(7)(a) | (8) | 5(8)
5(8)(a)(i) | (2)(a) | 5(2)(a)
5(8)(b) | (2)(b) | 5(2)(b)
5(9)(a) | (8)(a) | 5(8)(a)
5(9)(b) | (8)(b) | 5(8)(b)
5(10) | 6A | 6A"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
5(10)(a) | 61 | 61"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(4) | 18 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨93, 21, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoliceForceAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoliceForceAct_checked

end Law.TokyoConventionAct
