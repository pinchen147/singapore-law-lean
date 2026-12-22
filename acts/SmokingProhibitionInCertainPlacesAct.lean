import Law
import Tables.SmokingProhibitionInCertainPlacesAct
import Tables.EnvironmentalPublicHealthAct
import Tables.BuildingMaintenanceAndStrataManagementAct
/-! Smoking (Prohibition in Certain Places) Act 1992. 2020 Revised Edition. 66 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SmokingProhibitionInCertainPlacesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(b) | 3C(3) | 3C(3)
2(b) | 3A(3) | 3A(3)
2(b) | 3A(1) | 3A(1)
2(b) | 3A(4) | 3A(4)
3(1) | 3B | 3B
3(2) | (1) | 3(1)
3A(3)(a) | (2) | 3A(2)
3A(3)(b) | (1) | 3A(1)
3C(2) | (1) | 3C(1)
3C(3) | (4) | 3C(4)
3C(6) | (5) | 3C(5)
3C(7) | (6) | 3C(6)
3C(7)(a) | (5) | 3C(5)
3C(7)(b) | (5) | 3C(5)
3D(1) | 3C(3) | 3C(3)
3D(2)(c) | 3C(4) | 3C(4)
3D(3) | (2) | 3D(2)
3D(6) | (4) | 3D(4)
3D(8) | (1) | 3D(1)
3D(9) | (1) | 3D(1)
3D(9) | (7) | 3D(7)
3D(9) | (8) | 3D(8)
4(2) | (1) | 4(1)
4(2) | 9 | 9
4(4) | (2) | 4(2)
4(5) | (2) | 4(2)
4(5) | (1) | 4(1)
4(6) | (2) | 4(2)
4(7) | (6) | 4(6)
4(7)(a) | (1) | 4(1)
4(7)(b) | (2) | 4(2)
4A(1)(a) | (2) | 4A(2)
4A(2) | (1)(a) | 4A(1)(a)
4A(2)(a) | (3) | 4A(3)
4A(2)(b)(ii) | (3) | 4A(3)
4A(3) | (2) | 4A(2)
4A(4) | (1)(e) | 4A(1)(e)
4B(1)(a) | 4 | 4
4B(1)(a) | 4A | 4A
4B(1)(b) | 4A | 4A
4B(1)(c) | 4A | 4A
4B(1)(d) | 4A | 4A
4B(2) | (1)(a) | 4B(1)(a)
4B(2) | (b) | 4B(1)(b)
5(2) | (1)(b) | 5(1)(b)
5(3) | (1) | 5(1)
6(1)(a) | 3(1) | 3(1)
6(1)(a) | 3(2) | 3(2)
6(2) | (1) | 6(1)
6(2)(b) | 4 | 4
6(3) | 3(1) | 3(1)
6(3)(b) | (1) | 6(1)
6(3)(b) | (2) | 6(2)
6(4)(a) | (1) | 6(1)
6(4)(a) | (2) | 6(2)
6(4)(a) | 3(1) | 3(1)
6(4)(b) | (3) | 6(3)
6(4)(b) | 3(1) | 3(1)
6(5) | (4) | 6(4)
6(5) | 3(1) | 3(1)
6(7) | (1) | 6(1)
6(8) | 3(2) | 3(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2 | 3(2) | 3(2)
2 | 3(1) | 3(1)
2(b) | 2 | 2"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

def counts : Counts := ⟨138, 66, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnvironmentalPublicHealthAct.size + toBuildingMaintenanceAndStrataManagementAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked

end Law.SmokingProhibitionInCertainPlacesAct
