import Law
import Tables.EducationEndowmentAndSavingsSchemesAct
import Tables.SchoolBoardsIncorporationAct
import Tables.AdministrationOfMuslimLawAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.CharitiesAct
import Tables.CentralProvidentFundAct
import Tables.InsolvencyRestructuringAndDissolutionAct
/-! Education Endowment and Savings Schemes Act 1992. 2020 Revised Edition. 116 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EducationEndowmentAndSavingsSchemesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 11(4) | 11(4)
2(1) | 11 | 11
2(1) | 7(3) | 7(3)
2(1) | 7(1) | 7(1)
2(1) | 7(2) | 7(2)
2(1) | 3(1) | 3(1)
2(1)(b) | 19(3) | 19(3)
2(1)(b) | 19(1) | 19(1)
3(1)(c) | 7(5) | 7(5)
3(1)(d) | 15 | 15
7(1)(a) | 9 | 9
7(3) | 13 | 13
7(3) | 14 | 14
8(1)(c) | 14 | 14
8(3) | (2) | 8(2)
8(3)(c) | 14(6) | 14(6)
8(3)(c) | 14(1)(a) | 14(1)(a)
8(3)(c) | (b) | 14(1)(b)
8(3)(c) | (c) | 14(1)(c)
8(4) | 3A | Part3A
8(4) | 3B | Part3B
8(5) | (2) | 8(2)
9(2) | (6) | 9(6)
9(3) | (1) | 9(1)
9(3)(a) | 8(1) | 8(1)
9(4) | (1) | 9(1)
9(4)(a) | (1)(a) | 9(1)(a)
9(4)(b) | (1)(b) | 9(1)(b)
9(4)(c) | (a) | 9(4)(a)
9(4)(c) | (b) | 9(4)(b)
9(4)(c) | (3)(a) | 9(3)(a)
9(7)(b) | (3)(b) | 9(3)(b)
11(4) | The Schedule | Sch
13(1) | 14 | 14
14(1)(c) | (2) | 14(2)
14(1)(c) | (4) | 14(4)
14(3) | (2) | 14(2)
14(4) | (2) | 14(2)
14(4) | 22(2)(a) | 22(2)(a)
14(5)(a) | (1) | 14(1)
14(5)(b) | 18 | 18
15(2) | (1) | 15(1)
16(1) | 13(2) | 13(2)
16(1)(a) | 13(2)(a) | 13(2)(a)
16(1)(b) | 13(2)(b) | 13(2)(b)
17 | 13 | 13
17 | 14 | 14
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
19(1)(a) | 21 | 21
19(1)(d)(i) | 14(1) | 14(1)
19(3) | 22 | 22
19(3) | 23 | 23
19(3) | 24 | 24
21(1) | (2) | 21(2)
21(1) | 35 | 35
21(2) | (1) | 21(1)
21(3) | (4) | 21(4)
21(3) | (1) | 21(1)
21(4)(a) | (3) | 21(3)
21(5) | (2) | 21(2)
21(5) | (4) | 21(4)
21(6) | (2) | 21(2)
21(6)(a) | (1) | 21(1)
21(6)(a) | (3) | 21(3)
21(6)(b) | (9) | 21(9)
21(7) | (3) | 21(3)
21(7) | (1) | 21(1)
21(8) | (3) | 21(3)
21(8) | (7) | 21(7)
22(1) | 23 | 23
22(1) | 35 | 35
22(2) | 35 | 35
22(3) | 35 | 35
22(4) | (3) | 22(3)
22(5) | (2) | 22(2)
23(2) | (1) | 23(1)
24(1) | 35 | 35
24(2) | 35 | 35
24(4) | (3) | 24(3)
24(4) | 22(3) | 22(3)
24(4) | (1) | 24(1)
24(4) | (2) | 24(2)
24(6) | 8(3) | 8(3)
25(1) | 22(2) | 22(2)
25(1) | (3) | 22(3)
25(2) | 24(1) | 24(1)
25(2) | (2) | 24(2)
25(3) | 24(6) | 24(6)
25(3) | 14(1) | 14(1)
26(2) | 22 | 22
26(2) | 23 | 23
26(3) | 21(1) | 21(1)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (1) | 27(1)
28(1) | 31(1) | 31(1)
28(2) | 31(1) | 31(1)
31(2) | (1)(b) | 31(1)(b)
32(2) | (1) | 32(1)
35(2) | (1) | 35(1)
35(2)(c) | (b) | 35(2)(b)
35(2)(h) | (g) | 35(2)(g)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To School Boards (Incorporation) Act 1990. -/
noncomputable def toSchoolBoardsIncorporationAct : Tree Ref := refs% "
2(1)(a)(ii) | 3(1) | 3(1)"

theorem toSchoolBoardsIncorporationAct_checked : Checked provisions SchoolBoardsIncorporationAct.provisions toSchoolBoardsIncorporationAct .nil :=
  checked SchoolBoardsIncorporationAct.sorted (by decide +kernel)

/-- To Administration of Muslim Law Act 1966. -/
noncomputable def toAdministrationOfMuslimLawAct : Tree Ref := refs% "
18(1)(b) | 112 | 112
27(1)(b) | 112 | 112"

theorem toAdministrationOfMuslimLawAct_checked : Checked provisions AdministrationOfMuslimLawAct.provisions toAdministrationOfMuslimLawAct .nil :=
  checked AdministrationOfMuslimLawAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
21(4)(b) | 3 | 3
21(10) | 3(1)(a) | 3(1)(a)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Charities Act 1994. -/
noncomputable def toCharitiesAct : Tree Ref := refs% "
23(3) | 2(1) | 2(1)"

theorem toCharitiesAct_checked : Checked provisions CharitiesAct.provisions toCharitiesAct .nil :=
  checked CharitiesAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
24(1) | 13 | 13
24(2)(b) | 13 | 13
24(4) | 13 | 13"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
26(3) | 361 | 361
26(3) | 362 | 362"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
19(1)(d)(ii) | 13(2) | earlierVersion
19(1)(d)(ii) | (3) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨253, 114, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSchoolBoardsIncorporationAct.size + toAdministrationOfMuslimLawAct.size + toChildDevelopmentCoSavingsAct.size + toCharitiesAct.size + toCentralProvidentFundAct.size + toInsolvencyRestructuringAndDissolutionAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSchoolBoardsIncorporationAct_checked
#print axioms toAdministrationOfMuslimLawAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toCharitiesAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked

end Law.EducationEndowmentAndSavingsSchemesAct
