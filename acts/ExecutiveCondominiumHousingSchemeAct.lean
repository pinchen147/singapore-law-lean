import Law
import Tables.ExecutiveCondominiumHousingSchemeAct
import Tables.HousingAndDevelopmentAct
import Tables.BuildingControlAct
import Tables.ResidentialPropertyAct
/-! Executive Condominium Housing Scheme Act 1996. 2020 Revised Edition. 46 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ExecutiveCondominiumHousingSchemeAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 4 | 4
2(1) | 3(1) | 3(1)
2(3) | 4 | 4
2(3) | 7 | 7
2(3) | 8 | 8
2(3) | 9 | 9
3(2)(c) | 5 | 5
3(2)(c) | 9 | 9
5(1)(d) | 3(2) | 3(2)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(3) | 7(1)(a) | 7(1)(a)
5(3)(a) | (5) | 5(5)
5(4) | (3) | 5(3)
5(5) | (4) | 5(4)
5(6) | (5) | 5(5)
5(7) | (5) | 5(5)
5(8) | (7)(b) | 5(7)(b)
5(8) | 9(5) | 9(5)
5(9) | (1) | 5(1)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
8(4) | (2) | 8(2)
8(4) | (3) | 8(3)
8(4)(b) | (2) | 8(2)
8(4)(b) | (3) | 8(3)
8(5) | (2) | 8(2)
8(5) | (3) | 8(3)
8(6) | (4) | 8(4)
8(9) | (4)(a) | 8(4)(a)
8(9) | (b) | 8(4)(b)
8(10) | 9 | 9
9(1)(b) | (10) | 9(10)
9(1)(h) | 7(1)(b) | 7(1)(b)
9(1)(j) | 10 | 10
9(2) | (1) | 9(1)
9(3)(a) | (2) | 9(2)
9(4) | (3) | 9(3)
9(9) | (1) | 9(1)
9(10) | (1)(b) | 9(1)(b)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(1) | 12 | 12"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Residential Property Act 1976. -/
noncomputable def toResidentialPropertyAct : Tree Ref := refs% "
13(1) | 4 | 4"

theorem toResidentialPropertyAct_checked : Checked provisions ResidentialPropertyAct.provisions toResidentialPropertyAct .nil :=
  checked ResidentialPropertyAct.sorted (by decide +kernel)

def counts : Counts := ⟨118, 46, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHousingAndDevelopmentAct.size + toBuildingControlAct.size + toResidentialPropertyAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toResidentialPropertyAct_checked

end Law.ExecutiveCondominiumHousingSchemeAct
