import Law
import Tables.DistrictCoolingAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CompaniesAct
/-! District Cooling Act 2001. 2020 Revised Edition. 64 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DistrictCoolingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(2) | 3(2)
2 | 10(4)(c) | 10(4)(c)
2 | 10 | 10
2 | 7 | 7
5(2) | (1) | 5(1)
5(3)(a) | (1) | 5(1)
5(3)(b) | (1) | 5(1)
7(2) | (1) | 7(1)
7(4) | (3) | 7(3)
7(6) | (3) | 7(3)
7(6) | (5) | 7(5)
8(1) | 7(1) | 7(1)
8(2) | 7 | 7
9(1) | 8 | 8
9(1)(a) | 7(1) | 7(1)
9(1)(b) | 7(1) | 7(1)
9(1)(c) | (a) | 9(1)(a)
9(1)(c) | (b) | 9(1)(b)
9(2) | (1)(c) | 9(1)(c)
9(3) | (1)(c) | 9(1)(c)
9(3) | (1) | 9(1)
10(3) | (2) | 10(2)
10(5) | (4)(a) | 10(4)(a)
10(6) | (3)(b) | 10(3)(b)
12(3) | (2)(b) | 12(2)(b)
12(4) | (3) | 12(3)
12(5) | (3) | 12(3)
12(5)(a) | (4) | 12(4)
12(6) | (2) | 12(2)
13(2) | (1) | 13(1)
15 | 14(1) | 14(1)
18(1)(a) | 14(1) | 14(1)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(3) | 13 | 13
19(1) | 18 | 18
19(3) | (1) | 19(1)
21(1) | 22 | 22
21(2) | (1) | 21(1)
22(1) | (2) | 22(2)
22(2) | (1) | 22(1)
22(2)(b) | 13 | 13
22(3) | (1) | 22(1)
22(6) | (1) | 22(1)
23 | 21(1) | 21(1)
24(2) | (1) | 24(1)
25(2) | (1) | 25(1)
25(5) | (1) | 25(1)
25(6) | (5) | 25(5)
25(7) | (5) | 25(5)
25(9) | (10) | 25(10)
25(9) | (5) | 25(5)
26 | 25 | 25
27(1) | 10 | 10
27(2) | (1) | 27(1)
28(5) | (4) | 28(4)
28(6) | (4) | 28(4)
44(2) | (1) | 44(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
21(3) | 7 | Part7
22(4)(b) | 7 | Part7
22(4)(d) | 71 | 71
22(5)(b) | 71 | 71"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
22(4)(d) | 210 | 210
22(5)(b) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

def counts : Counts := ⟨256, 64, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInsolvencyRestructuringAndDissolutionAct.size + toCompaniesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCompaniesAct_checked

end Law.DistrictCoolingAct
