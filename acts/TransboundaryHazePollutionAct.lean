import Law
import Tables.TransboundaryHazePollutionAct
import Tables.NationalEnvironmentAgencyAct
import Tables.EnvironmentalProtectionAndManagementAct
import Tables.CriminalProcedureCode
/-! Transboundary Haze Pollution Act 2014. 2020 Revised Edition. 72 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TransboundaryHazePollutionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b)(ii) | (a) | 2(1)(a)
2(1)(b)(ii) | (b) | 2(1)(b)
2(1)(d) | (a) | 2(1)(a)
2(1)(d) | (b) | 2(1)(b)
2(1)(d) | (c) | 2(1)(c)
2(1)(b) | 9(1) | 9(1)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (c) | 2(1)(c)
5(2) | (1) | 5(1)
5(2)(a) | (1)(a)(i) | 5(1)(a)(i)
5(2)(a) | (5) | 5(5)
5(2)(b) | (a) | 5(2)(a)
5(2)(b) | (5) | 5(5)
5(4) | (3) | 5(3)
5(4)(a) | (3)(c)(i) | 5(3)(c)(i)
5(4)(a) | (5) | 5(5)
5(4)(b) | (a) | 5(4)(a)
5(4)(b) | (5) | 5(5)
5(5) | (1) | 5(1)
5(5) | (3) | 5(3)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(3) | 7 | 7
6(4) | (3) | 6(3)
7(1) | 5(1) | 5(1)
7(1) | (3) | 5(3)
7(1) | 6(1) | 6(1)
7(1) | (2) | 6(2)
7(2) | 5(1) | 5(1)
7(2) | 6(1) | 6(1)
7(3) | 5(1) | 5(1)
7(3) | 6(1) | 6(1)
7(4) | 5(3) | 5(3)
7(4) | 6(2) | 6(2)
7(4) | 5(3) | 5(3)
7(4) | 6(2) | 6(2)
7(4)(a) | 5(3) | 5(3)
7(4)(a) | 6(2) | 6(2)
7(4)(b) | 5(3) | 5(3)
7(4)(b) | 6(2) | 6(2)
8(1)(c) | (b) | 8(1)(b)
8(2)(a) | (4) | 8(4)
8(2)(b) | (1) | 8(1)
8(3)(b) | (2) | 8(2)
8(4)(a) | 10 | 10
9(2) | (1) | 9(1)
9(2)(b) | (a) | 9(2)(a)
9(2)(c) | (a) | 9(2)(a)
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10(4) | (1) | 10(1)
10(5) | (1) | 10(1)
10(6) | (1) | 10(1)
10(7) | (1) | 10(1)
10(8) | (1) | 10(1)
10(9) | (1) | 10(1)
10(10) | (1) | 10(1)
10(10) | (9) | 10(9)
11(1) | 5 | 5
11(4) | (1)(b) | 11(1)(b)
15(1) | (3) | 15(3)
15(1) | 10(3) | 10(3)
15(2)(a) | (1) | 15(1)
16(2) | 10(11) | 10(11)
17(2) | (1) | 17(1)
17(5) | (4) | 17(4)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Environmental Protection and Management Act 1999. -/
noncomputable def toEnvironmentalProtectionAndManagementAct : Tree Ref := refs% "
2(1) | 2 | 2
2(1) | 3(1) | 3(1)"

theorem toEnvironmentalProtectionAndManagementAct_checked : Checked provisions EnvironmentalProtectionAndManagementAct.provisions toEnvironmentalProtectionAndManagementAct .nil :=
  checked EnvironmentalProtectionAndManagementAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
17(3) | 153 | 153
17(5)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨204, 72, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalEnvironmentAgencyAct.size + toEnvironmentalProtectionAndManagementAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toEnvironmentalProtectionAndManagementAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.TransboundaryHazePollutionAct
