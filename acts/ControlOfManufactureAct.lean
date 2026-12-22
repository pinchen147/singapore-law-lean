import Law
import Tables.ControlOfManufactureAct
import Tables.HealthProductsAct
/-! Control of Manufacture Act 1959. 2020 Revised Edition. 30 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ControlOfManufactureAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 5(3) | 5(3)
Sch1 | 8(1) | 8(1)
Sch1 | 13 | 13
Sch2 | 2 | 2
Sch2 | 8(1) | 8(1)
2 | First | Sch1
2 | Second | Sch2
2(c) | 3 | 3
2(c) | 4 | 4
5(1) | 3 | 3
5(3) | First | Sch1
5(6) | (3) | 5(3)
6(3) | (1) | 6(1)
6(4) | (1) | 6(1)
6(4) | (3) | 6(3)
6(5) | (1)(c) | 6(1)(c)
6(6) | (5) | 6(5)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | First | Sch1
8(1) | Second | Sch2
8(3)(a) | 7 | 7
12(2) | (1) | 12(1)
13 | First | Sch1
14(3) | (2) | 14(2)
17 | 12 | 12
17 | 13 | 13
17 | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Products Act 2007. -/
noncomputable def toHealthProductsAct : Tree Ref := refs% "
Sch1:1 | First | Sch1"

theorem toHealthProductsAct_checked : Checked provisions HealthProductsAct.provisions toHealthProductsAct .nil :=
  checked HealthProductsAct.sorted (by decide +kernel)

def counts : Counts := ⟨62, 30, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthProductsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthProductsAct_checked

end Law.ControlOfManufactureAct
