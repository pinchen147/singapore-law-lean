import Law
import Tables.CivilDefenceShelterAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.CivilDefenceAct
import Tables.PlanningAct
import Tables.PropertyTaxAct
import Tables.HousingAndDevelopmentAct
/-! Civil Defence Shelter Act 1997. 2020 Revised Edition. 50 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CivilDefenceShelterAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(3) | 2(3)
1(2) | 4 | Part4
1(2) | 5 | Part5
1(2) | (3) | 1(3)
1(2) | (4) | 1(4)
1(3)(b) | 4 | Part4
1(3)(b) | 5 | Part5
1(4) | (3) | 1(3)
2(1)(b) | 7 | 7
2(1)(d) | 28 | 28
2(1)(a) | 14 | 14
2(3) | the Schedule | Sch
7(2) | (1) | 7(1)
8(1) | 7 | 7
9(1)(b)(ii) | 7 | 7
9(2) | (1) | 9(1)
10(1) | 9 | 9
10(1)(b) | (a) | 10(1)(a)
10(2) | (1) | 10(1)
11(2) | (3) | 11(3)
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
12(1) | 1(3) | 1(3)
13(2) | (1) | 13(1)
15(2) | (1)(a) | 15(1)(a)
15(3) | (1)(a) | 15(1)(a)
16(1) | 15 | 15
17(2) | (1) | 17(1)
19(2) | (1) | 19(1)
19(2) | 1(3) | 1(3)
19(3)(a) | (1)(b) | 19(1)(b)
19(3)(b) | (1)(c) | 19(1)(c)
19(3)(c) | (1)(d) | 19(1)(d)
19(3)(d) | (2)(a) | 19(2)(a)
19(3)(e) | (2)(b) | 19(2)(b)
19(3)(e) | (c) | 19(2)(c)
19(3)(f) | (2)(e) | 19(2)(e)
19(3)(g) | (2)(f) | 19(2)(f)
24(3) | (2) | 24(2)
26(2) | (1) | 26(1)
28(1)(g) | 26 | 26
28(2) | (1) | 28(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
1(3)(a) | 150 | 150
2(1)(a) | 150 | 150"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Civil Defence Act 1986. -/
noncomputable def toCivilDefenceAct : Tree Ref := refs% "
1(3)(a) | 12 | Part12
2(1)(b) | 6 | 6
2(1)(b) | 12 | Part12"

theorem toCivilDefenceAct_checked : Checked provisions CivilDefenceAct.provisions toCivilDefenceAct .nil :=
  checked CivilDefenceAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(1)(b) | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(1)(d) | 4 | Part4"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

def counts : Counts := ⟨170, 50, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toCivilDefenceAct.size + toPlanningAct.size + toPropertyTaxAct.size + toHousingAndDevelopmentAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toCivilDefenceAct_checked
#print axioms toPlanningAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toHousingAndDevelopmentAct_checked

end Law.CivilDefenceShelterAct
