import Law
import Tables.NationalRegistrationAct
import Tables.ImmigrationAct
import Tables.PoliceForceAct
import Tables.RegistrationOfCriminalsAct
import Tables.FinancialProcedureAct
import Tables.RegistrationOfBirthsAndDeathsAct
import Tables.HousingAndDevelopmentAct
import Tables.PenalCode
import Tables.CriminalProcedureCode
import Tables.NationalLibraryBoardAct
/-! National Registration Act 1965. 2020 Revised Edition. 68 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.NationalRegistrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | (3) | 2(3)
2(1) | 3 | 3
2(1)(b) | the Schedule | Sch
2(1)(b) | 5 | 5
2(1)(d) | 3(4) | 3(4)
2(3) | the Schedule | Sch
3(4) | (5) | 3(5)
3(5) | (4) | 3(4)
3(5) | 21 | 21
3(5) | 22 | 22
3(5) | 24 | 24
3(5) | 25 | 25
3(6) | (4)(a) | 3(4)(a)
3(6) | (b) | 3(4)(b)
3(8) | (3) | 3(3)
3(8) | (6) | 3(6)
6 | 7 | 7
6 | 33 | 33
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(3) | (1)(b) | 8(1)(b)
11(1)(b) | 10 | 10
11(1)(b) | 10 | 10
11(2) | (1) | 11(1)
12(3) | (1) | 12(1)
15(1) | (3) | 15(3)
15(3)(c) | (1) | 15(1)
16(1)(b) | 10 | 10
16(1)(c) | 10(2)(a) | 10(2)(a)
16(1)(c) | (b) | 10(2)(b)
16(1)(d) | 12 | 12
16(1)(g) | 13(2) | 13(2)
17(2) | (1) | 17(1)
17(3) | (2) | 17(2)
17(4) | (3) | 17(3)
17(4) | (a) | 17(3)(a)
17(4) | (b) | 17(3)(b)
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
22(3) | (2) | 22(2)
22(4) | (2) | 22(2)
23(1) | 22(1) | 22(1)
23(2) | (1) | 23(1)
25(5)(b) | (7) | 25(7)
25(6) | (5) | 25(5)
25(7) | (1) | 25(1)
26(2) | (1) | 26(1)
27(1) | (2) | 27(2)
33(2) | (1) | 33(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
2(1)(b) | 3 | 3"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
2(3)(b) | 13A | 13A
18(2) | First | Sch1"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
4(b) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Registration of Births and Deaths Act 1937. -/
noncomputable def toRegistrationOfBirthsAndDeathsAct : Tree Ref := refs% "
8(3) | 9A(2) | 9A(2)"

theorem toRegistrationOfBirthsAndDeathsAct_checked : Checked provisions RegistrationOfBirthsAndDeathsAct.provisions toRegistrationOfBirthsAndDeathsAct .nil :=
  checked RegistrationOfBirthsAndDeathsAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
17(5) | 3 | 3"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
19(1) | 5 | Chap5
19(1) | 23 | Chap23"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
23(1) | 67 | 67
23(1) | 68 | 68
23(2) | 67 | 67
23(2) | 68 | 68
25(3) | 116 | 116
25(4) | 153 | 153
25(6)(a) | 153 | 153
33(2)(q) | 19 | Part19"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To National Library Board Act 1995. -/
noncomputable def toNationalLibraryBoardAct : Tree Ref := refs% "
33(2)(q) | 17 | 17"

theorem toNationalLibraryBoardAct_checked : Checked provisions NationalLibraryBoardAct.provisions toNationalLibraryBoardAct .nil :=
  checked NationalLibraryBoardAct.sorted (by decide +kernel)

def counts : Counts := ⟨221, 68, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toImmigrationAct.size + toPoliceForceAct.size + toRegistrationOfCriminalsAct.size + toFinancialProcedureAct.size + toRegistrationOfBirthsAndDeathsAct.size + toHousingAndDevelopmentAct.size + toPenalCode.size + toCriminalProcedureCode.size + toNationalLibraryBoardAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toImmigrationAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toRegistrationOfBirthsAndDeathsAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toPenalCode_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toNationalLibraryBoardAct_checked

end Law.NationalRegistrationAct
