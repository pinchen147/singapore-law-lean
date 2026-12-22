import Law
import Tables.PreventionOfCorruptionAct
import Tables.HomeAffairsUniformedServicesSuperannuationAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.CriminalProcedureCode
import Tables.PenalCode
/-! Prevention of Corruption Act 1960. 2020 Revised Edition. 85 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PreventionOfCorruptionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 8 | 8
2 | 3 | 3
2(e) | (a) | 2(a)
2(e) | (b) | 2(b)
2(e) | (c) | 2(c)
2(e) | (d) | 2(d)
2(e) | 4A | 4A
4(2) | (1) | 4(1)
4A(2) | (1) | 4A(1)
4A(3) | (1) | 4A(1)
4A(4) | (1) | 4A(1)
4A(5) | (4) | 4A(4)
4A(5)(a) | (4)(a) | 4A(4)(a)
4A(5)(b) | (4)(b) | 4A(4)(b)
4A(6) | (1) | 4A(1)
4A(6) | (4) | 4A(4)
4C(2) | 4A | 4A
4E(5) | (4)(a) | 4E(4)(a)
4E(6) | (5) | 4E(5)
4E(8) | (5) | 4E(5)
4E(9) | (4) | 4E(4)
4E(9) | (4)(b) | 4E(4)(b)
4E(10) | (4)(b) | 4E(4)(b)
4E(10) | (5) | 4E(5)
4F(1)(b) | 4A(4)(a) | 4A(4)(a)
4F(1)(b) | 4A | 4A
4F(2) | (1) | 4F(1)
4F(3) | (1) | 4F(1)
7 | 5 | 5
7 | 6 | 6
8 | 5 | 5
8 | 6 | 6
9(1) | 6(a) | 6(a)
9(2) | 6(b) | 6(b)
12(b) | (a)(i) | 12(a)(i)
12(b) | (ii) | 12(a)(ii)
12(b) | (iii) | 12(a)(iii)
13(2) | (1) | 13(1)
15(2) | (1) | 15(1)
15A(2) | (1) | 15A(1)
21(2) | (1) | 21(1)
22(2)(b) | (1) | 22(1)
24(2) | (1) | 24(1)
25 | 24 | 24"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Home Affairs Uniformed Services Superannuation Act 2001. -/
noncomputable def toHomeAffairsUniformedServicesSuperannuationAct : Tree Ref := refs% "
2(e) | 3 | Part3"

theorem toHomeAffairsUniformedServicesSuperannuationAct_checked : Checked provisions HomeAffairsUniformedServicesSuperannuationAct.provisions toHomeAffairsUniformedServicesSuperannuationAct .nil :=
  checked HomeAffairsUniformedServicesSuperannuationAct.sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
4B(3) | 113 | 113"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
13(2) | 148 | 148
16(2) | 5 | Part6Div5
16(2) | 6 | Part6
16(2)(b) | 92 | 92
17(1)(c) | 23 | 23
17(1)(c) | 258 | 258
17(2) | 20(1) | 20(1)
17(2) | 258(2) | 258(2)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
17(1)(a) | 165 | 165
17(1)(a) | 213 | 213
17(1)(a) | 215 | 215
20(1) | 161 | 161
20(1) | 165 | 165
20(1) | 213 | 213
20(1) | 215 | 215
21(1) | 161 | 161
21(1) | 165 | 165
21(1) | 213 | 213
21(1) | 215 | 215
22(1)(a) | 161 | 161
22(1)(a) | 165 | 165
22(1)(a) | 213 | 213
22(1)(a) | 215 | 215
22(2)(a) | 161 | 161
22(2)(a) | 165 | 165
22(2)(a) | 213 | 213
22(2)(a) | 215 | 215
24(1) | 161 | 161
24(1) | 165 | 165
24(1) | 213 | 213
24(1) | 215 | 215
28(a) | 165 | 165
28(a) | 213 | 213
28(a) | 214 | 214
28(a) | 215 | 215
35(1) | 161 | 161
35(1) | 165 | 165
35(1) | 213 | 213
35(1) | 215 | 215"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

def counts : Counts := ⟨186, 85, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHomeAffairsUniformedServicesSuperannuationAct.size + toConstitutionOfTheRepublicOfSingapore.size + toCriminalProcedureCode.size + toPenalCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHomeAffairsUniformedServicesSuperannuationAct_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toPenalCode_checked

end Law.PreventionOfCorruptionAct
