import Law
import Tables.MedicinesAdvertisementAndSaleAct
import Tables.PoisonsAct
/-! Medicines (Advertisement and Sale) Act 1955. 2020 Revised Edition. 29 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MedicinesAdvertisementAndSaleAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 3 | 3
Sch | 6(2) | 6(2)
3(1) | the Schedule | Sch
3(2) | (1) | 3(1)
3(3) | the Schedule | Sch
6(1) | 3 | 3
6(1) | 4 | 4
6(1) | 5 | 5
6(2) | 3 | 3
6(2) | 5 | 5
6(2)(a)(i) | 3 | 3
6(2)(a)(i) | the Schedule | Sch
6(2)(a)(ii) | 5 | 5
6(3) | 3 | 3
6(3) | 4 | 4
6(3) | 5 | 5
6(4) | 4 | 4
7(2) | (1) | 7(1)
7(2)(a)(iii) | (ii) | 7(2)(a)(ii)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
9 | 4 | 4
9 | 5 | 5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Poisons Act 1938. -/
noncomputable def toPoisonsAct : Tree Ref := refs% "
2 | the Schedule | Sch
3(2)(f) | the Schedule | Sch
6(3)(b)(iv) | the Schedule | Sch
7(2)(a)(i) | 6(2) | 6(2)"

theorem toPoisonsAct_checked : Checked provisions PoisonsAct.provisions toPoisonsAct .nil :=
  checked PoisonsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
7(2)(a)(i) | rules 22 | subsidiary"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨61, 28, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoisonsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoisonsAct_checked

end Law.MedicinesAdvertisementAndSaleAct
