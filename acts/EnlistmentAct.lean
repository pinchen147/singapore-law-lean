import Law
import Tables.EnlistmentAct
import Tables.SingaporeArmedForcesAct
import Tables.PoliceForceAct
import Tables.CivilDefenceAct
import Tables.CentralProvidentFundAct
import Tables.IncomeTaxAct
import Tables.CriminalProcedureCode
/-! Enlistment Act 1970. 2020 Revised Edition. 104 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnlistmentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 12 | 12
2 | 18 | 18
2 | 3 | Part3
2 | 4 | Part4
2 | 14 | 14
2(b) | 19 | 19
3(2) | (1) | 3(1)
4(2) | 3(1) | 3(1)
4(3) | (2) | 4(2)
11 | 10 | 10
12(1)(d) | (c) | 12(1)(c)
12(2) | (1) | 12(1)
14(2) | (1) | 14(1)
14(2) | (1)(b)(i) | 14(1)(b)(i)
14(2) | (ii) | 14(1)(b)(ii)
15(1) | 14(1)(b)(ii) | 14(1)(b)(ii)
15(1) | (2) | 14(2)
15(2) | (1)(c) | 15(1)(c)
17 | 16 | 16
18 | 16 | 16
20(1) | 19 | 19
20(4) | (5) | 20(5)
20(5) | (4) | 20(4)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4) | (1) | 21(1)
21(4) | (2) | 21(2)
21(5) | (1) | 21(1)
22(2) | (1)(d) | 22(1)(d)
22(2) | (e) | 22(1)(e)
22(4) | (1) | 22(1)
24(1)(a) | 14(1)(b)(ii) | 14(1)(b)(ii)
24(1)(b) | 14(1)(b)(ii) | 14(1)(b)(ii)
24(1)(b) | (2) | 14(2)
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (5) | 24(5)
24(5) | (4) | 24(4)
24(6)(a) | 14 | 14
24(6)(a) | 22 | 22
24(7) | 25 | 25
24(7)(a) | 14 | 14
24(7)(a) | 18 | 18
25(1) | 24(1) | 24(1)
25(2) | 24(1) | 24(1)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
30(3)(a) | (2)(b) | 30(2)(b)
30(3)(b) | (2)(c) | 30(2)(c)
30(3)(b) | (d) | 30(2)(d)
30(3)(c) | (2)(e) | 30(2)(e)
30(3)(d) | (2)(f) | 30(2)(f)
30(3)(d) | (g) | 30(2)(g)
30(3)(e) | (2)(h) | 30(2)(h)
30(3)(e) | (i) | 30(2)(i)
30(3)(f) | (2)(j) | 30(2)(j)
30(3)(f) | (k) | 30(2)(k)
30(6) | (3) | 30(3)
30(6) | (2) | 30(2)
32(1) | 3 | 3
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(3) | (2) | 32(2)
32(4) | (1) | 32(1)
32(4) | (2) | 32(2)
33 | 32(3) | 32(3)
33 | (4) | 32(4)
33(f) | (a) | 33(a)
33(f) | (b) | 33(b)
33(f) | (c) | 33(c)
33(f) | (d) | 33(d)
33(f) | (e) | 33(e)
36(4)(b) | (3)(a) | 36(3)(a)
36(5) | (1) | 36(1)
36(5) | (3) | 36(3)
37(2) | (1) | 37(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
2(b) | 8 | 8
20(6) | 7 | Part7
20(6) | 116(1) | 116(1)
21(2) | 118(17) | 118(17)
22(1)(d) | 118(17) | 118(17)
24(4) | 118(17) | 118(17)
24(6)(a) | 118(17) | 118(17)
24(6)(a) | 118(17) | 118(17)
24(7)(a) | 118(17) | 118(17)
27(3) | 72 | 72"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(b) | 8 | Part8
21(1)(b) | 73 | 73
21(1)(b) | 97 | 97
22(1)(b) | 73 | 73
23(1)(b) | 73 | 73
24(7)(b)(iv) | 73 | 73
24(7)(b)(iv) | 97 | 97"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Civil Defence Act 1986. -/
noncomputable def toCivilDefenceAct : Tree Ref := refs% "
21(1)(b) | 113(1)(a) | 113(1)(a)
22(1)(b) | 113(1)(a) | 113(1)(a)
23(1)(b) | 113(1)(a) | 113(1)(a)
24(7)(b)(iv) | 113(1)(a) | 113(1)(a)"

theorem toCivilDefenceAct_checked : Checked provisions CivilDefenceAct.provisions toCivilDefenceAct .nil :=
  checked CivilDefenceAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
24(7)(b)(iii) | 7 | 7"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
24(7)(b)(iv) | 10(2) | 10(2)"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
36(2) | 67 | 67
36(2) | 68 | 68"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨230, 104, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSingaporeArmedForcesAct.size + toPoliceForceAct.size + toCivilDefenceAct.size + toCentralProvidentFundAct.size + toIncomeTaxAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toCivilDefenceAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.EnlistmentAct
