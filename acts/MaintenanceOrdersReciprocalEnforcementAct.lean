import Law
import Tables.MaintenanceOrdersReciprocalEnforcementAct
import Tables.WomensCharter
import Tables.FamilyJusticeAct
/-! Maintenance Orders (Reciprocal Enforcement) Act 1975. 2020 Revised Edition. 31 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MaintenanceOrdersReciprocalEnforcementAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 17 | 17
4(1)(b) | (2) | 4(2)
4(3) | (1) | 4(1)
4(5) | 5 | 5
5(1) | 3 | 3
5(1) | 4 | 4
5(6) | (5) | 5(5)
5(9) | 4 | 4
6(3) | (4) | 6(4)
8(7) | (8) | 8(8)
8(8) | 7 | 7
9(2)(c) | 7 | 7
9(7) | (6) | 9(6)
12(3) | (1) | 12(1)
12(4) | (1) | 12(1)
13(2) | (1)(a) | 13(1)(a)
13(2) | (1)(b) | 13(1)(b)
13(3) | (1)(c) | 13(1)(c)
17(1) | (2) | 17(2)
17(2) | (1) | 17(1)
18(2) | (1) | 18(1)
18A(2) | 18 | 18
19 | 17 | 17
19(b) | 7 | 7"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
8(2) | 8 | Part8
8(3) | 121 | 121
8(3)(a) | 121(3) | 121(3)
8(3)(a) | 71 | 71
8(3)(b) | 121(3) | 121(3)"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
18(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
19(b) | 6 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨155, 30, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toWomensCharter.size + toFamilyJusticeAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toWomensCharter_checked
#print axioms toFamilyJusticeAct_checked

end Law.MaintenanceOrdersReciprocalEnforcementAct
