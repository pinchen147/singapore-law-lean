import Law
import Tables.RegistrationOfBirthsAndDeathsAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CriminalProcedureCode
import Tables.InfectiousDiseasesAct
/-! Registration of Births and Deaths Act 1937. 2020 Revised Edition. 53 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RegistrationOfBirthsAndDeathsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 5 | 5
9(1) | (2) | 9(2)
9(2) | (1) | 9(1)
9A(2) | (1)(b) | 9A(1)(b)
10(3)(b) | (4) | 10(4)
11(1) | (2) | 11(2)
11(1) | (3) | 11(3)
11(2) | (1) | 11(1)
11(3) | (1) | 11(1)
11(5) | 12 | 12
12(1) | 11 | 11
12(2) | (1) | 12(1)
13(2) | (1) | 13(1)
13(3) | (2) | 13(2)
13(4) | (2) | 13(2)
14 | 9 | 9
14(b) | (a) | 14(a)
16(1) | 9 | 9
16(1) | 11 | 11
16(1) | 14 | 14
16(1) | 15 | 15
18 | 17 | 17
19(3) | (1) | 19(1)
21(1)(b) | (a) | 21(1)(a)
21(1)(b) | (b) | 21(1)(b)
21(2) | (1) | 21(1)
21(3) | 3(3) | 3(3)
21(3) | 8 | 8
23(2) | (3) | 23(3)
23(2) | (4) | 23(4)
23(2) | 25 | 25
23(3) | 25 | 25
23(3) | 25 | 25
23(5) | (1) | 23(1)
23(5) | (3) | 23(3)
23(5) | 18 | 18
24(2) | (4) | 24(4)
24(6) | (1) | 24(1)
24(6) | (5) | 24(5)
25(1) | 23 | 23
25(5) | 23(3) | 23(3)
25(6) | (1) | 25(1)
25(6) | (5) | 25(5)
27(3) | 19 | 19
27(3) | 20 | 20
29(2) | (1) | 29(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
9(2)(c) | 54(1)(b) | 54(1)(b)
9(2)(c) | 56(2) | 56(2)
9(2)(c) | 57 | 57
9(2)(c) | 56 | 56
9(3) | 2(1) | 2(1)"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
13(4) | 319(1)(b)(iii) | 319(1)(b)(iii)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
26 | 6 | Part6"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

def counts : Counts := ⟨147, 53, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildrenAndYoungPersonsAct.size + toCriminalProcedureCode.size + toInfectiousDiseasesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toInfectiousDiseasesAct_checked

end Law.RegistrationOfBirthsAndDeathsAct
