import Law
import Tables.WillsAct
import Tables.ProbateAndAdministrationAct
import Tables.FamilyJusticeAct
/-! Wills Act 1838. 2020 Revised Edition. 23 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WillsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
3(2) | (1) | 3(1)
5(2)(c) | (b) | 5(2)(b)
5(2)(d) | (b) | 5(2)(b)
5(3) | (2) | 5(2)
6(1) | (2) | 6(2)
6(3) | (2) | 6(2)
6(4) | (3) | 6(3)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (3) | 10(3)
13(2) | (1) | 13(1)
15(a) | 13 | 13
16(2) | (1) | 16(1)
23(2) | (1) | 23(1)
28(2) | (1) | 28(1)
28(3) | (2) | 28(2)
28(3)(a) | (1) | 28(1)
28(3)(b) | (1) | 28(1)
28(6)(a) | (1) | 28(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Probate and Administration Act 1934. -/
noncomputable def toProbateAndAdministrationAct : Tree Ref := refs% "
28(5) | 47(1) | 47(1)
28(7)(c) | 47(1) | 47(1)
28(7)(c) | 2 | 2"

theorem toProbateAndAdministrationAct_checked : Checked provisions ProbateAndAdministrationAct.provisions toProbateAndAdministrationAct .nil :=
  checked ProbateAndAdministrationAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
28(6) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨108, 23, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toProbateAndAdministrationAct.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toProbateAndAdministrationAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.WillsAct
