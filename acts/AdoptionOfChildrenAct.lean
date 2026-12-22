import Law
import Tables.AdoptionOfChildrenAct
import Tables.CivilLawAct
import Tables.FamilyJusticeAct
/-! Adoption of Children Act 1939. 2020 Revised Edition. 17 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AdoptionOfChildrenAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 12(1) | 12(1)
4(2) | (1) | 4(1)
4(7) | (6) | 4(6)
7(1)(c) | (a) | 7(1)(a)
7(1)(c) | (c) | 7(1)(c)
12(1) | the Schedule | Sch
12(3) | (1) | 12(1)
12(4) | (3) | 12(3)
12(5) | (3) | 12(3)
12(7) | (3) | 12(3)
12(7) | (5) | 12(5)
12(8) | (5) | 12(5)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
7(5) | 20 | 20
7(5) | 21 | 21"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
10(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
12(10) | 11 | earlierVersion
12(11) | 11 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨92, 15, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCivilLawAct.size + toFamilyJusticeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCivilLawAct_checked
#print axioms toFamilyJusticeAct_checked

end Law.AdoptionOfChildrenAct
