import Law
import Tables.ControlOfVectorsAndPesticidesAct
import Tables.NationalEnvironmentAgencyAct
import Tables.PlanningAct
import Tables.EnvironmentalPublicHealthAct
import Tables.PropertyTaxAct
import Tables.HousingAndDevelopmentAct
import Tables.CriminalProcedureCode
/-! Control of Vectors and Pesticides Act 1998. 2020 Revised Edition. 101 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ControlOfVectorsAndPesticidesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 4(2) | 4(2)
2(b) | 7 | 7
5(1)(c) | 7 | 7
5(2) | 7 | 7
5(3) | 7 | 7
7(1) | 6 | 6
7(1)(a) | (2) | 7(2)
7(3) | (1)(b) | 7(1)(b)
7(4) | (1)(a) | 7(1)(a)
7(5) | (1)(a) | 7(1)(a)
7(6)(c) | 9 | 9
7(7) | 10 | 10
8(1) | 7 | 7
9(1) | 7 | 7
10(3) | (2) | 10(2)
10(4) | (1) | 10(1)
10(5)(a) | (3) | 10(3)
10(5)(a) | (4)(a) | 10(4)(a)
10(5)(b) | (4)(b) | 10(4)(b)
12(1)(a) | 7(1)(a) | 7(1)(a)
12(1)(a) | (4) | 7(4)
12(1)(a) | 10(4)(b) | 10(4)(b)
12(1)(b) | 7(1)(b) | 7(1)(b)
12(1)(c) | 10(3) | 10(3)
12(1)(c) | (4)(a) | 10(4)(a)
12(2) | (1) | 12(1)
12(2)(a) | 7(1)(a) | 7(1)(a)
12(2)(a) | (4) | 7(4)
12(2)(a) | 10(4)(b) | 10(4)(b)
12(2)(b) | 10(3) | 10(3)
12(2)(b) | (4)(a) | 10(4)(a)
13(2) | (1)(b) | 13(1)(b)
13(3) | (1)(b) | 13(1)(b)
13(4)(a) | (1)(b) | 13(1)(b)
13(5) | (1)(a) | 13(1)(a)
13(6)(a) | (1)(a) | 13(1)(a)
13(6)(b) | (3) | 13(3)
13(7) | (1)(a) | 13(1)(a)
13(8) | (7) | 13(7)
13(8)(b) | 40 | 40
14 | 10 | 10
15(4) | (1) | 15(1)
17(2) | (1) | 17(1)
17(6) | (1) | 17(1)
17(6) | (4) | 17(4)
17(6) | (5) | 17(5)
17(7) | (1) | 17(1)
17(10) | (9) | 17(9)
17(11) | (9) | 17(9)
18 | 17 | 17
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(3) | (2) | 21(2)
23(a) | 17 | 17
29(2) | (1) | 29(1)
29(3) | (4) | 29(4)
29(3) | (5) | 29(5)
29(3) | (1) | 29(1)
29(5) | (4)(b) | 29(4)(b)
29(6) | (5) | 29(5)
29(7) | (3)(a) | 29(3)(a)
29(7) | (6) | 29(6)
29(8) | (3)(b) | 29(3)(b)
30(1) | 31 | 31
30(1)(c) | 29(3)(a) | 29(3)(a)
30(2) | 31 | 31
30(2)(b) | 29(6) | 29(6)
30(3) | 29(2) | 29(2)
30(3) | (9) | 29(9)
31(1)(d) | 29(6) | 29(6)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
32(1)(a) | 29 | 29
32(1)(a) | 30 | 30
32(1)(b) | 29 | 29
32(1)(b) | 30 | 30
32(1)(c) | 31 | 31
32(2) | (1) | 32(1)
32(2) | 29 | 29
32(3) | (1) | 32(1)
37(2)(a) | (4) | 37(4)
37(4) | (1) | 37(1)
37(4) | (2) | 37(2)
41(2) | (1) | 41(1)
41(2)(b) | 40 | 40
46(2) | (1) | 46(1)
46(5) | (4) | 46(4)
56(2) | (1) | 56(1)
58(1) | (3) | 58(3)
58(1) | 4(3) | 4(3)
58(2) | (1) | 58(1)
58(3) | (1) | 58(1)
58(4) | (1) | 58(1)
60(2) | (1) | 60(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
2 | 16A(1) | 16A(1)"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2 | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Environmental Public Health Act 1987. -/
noncomputable def toEnvironmentalPublicHealthAct : Tree Ref := refs% "
2 | 3(1) | 3(1)"

theorem toEnvironmentalPublicHealthAct_checked : Checked provisions EnvironmentalPublicHealthAct.provisions toEnvironmentalPublicHealthAct .nil :=
  checked EnvironmentalPublicHealthAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(e) | 4 | Part4"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
46(3) | 153 | 153
46(5)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨370, 101, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalEnvironmentAgencyAct.size + toPlanningAct.size + toEnvironmentalPublicHealthAct.size + toPropertyTaxAct.size + toHousingAndDevelopmentAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toPlanningAct_checked
#print axioms toEnvironmentalPublicHealthAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.ControlOfVectorsAndPesticidesAct
