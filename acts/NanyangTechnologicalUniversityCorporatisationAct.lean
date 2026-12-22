import Law
import Tables.NanyangTechnologicalUniversityCorporatisationAct
/-! Nanyang Technological University (Corporatisation) Act 2005. 2020 Revised Edition. 22 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NanyangTechnologicalUniversityCorporatisationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 19 | 19
Sch:2(a) | 1(a) | Sch:1(a)
Sch:2(b) | 1(b) | Sch:1(b)
5(2) | (1) | 5(1)
7(2) | (1) | 7(1)
7(2) | (1)(a) | 7(1)(a)
7(2) | (e) | 7(1)(e)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
9(2)(a) | 8 | 8
9(4) | (2) | 9(2)
10(2) | (1) | 10(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
12(5) | (1) | 12(1)
13(2) | (1) | 13(1)
14(1) | 13 | 13
16(1)(a) | 13 | 13
16(3) | (2) | 16(2)
19 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:1(a) | 18(2) | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨83, 21, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.NanyangTechnologicalUniversityCorporatisationAct
