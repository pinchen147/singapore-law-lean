import Law
import Tables.EndangeredSpeciesImportAndExportAct
import Tables.NationalParksBoardAct
import Tables.CriminalProcedureCode
/-! Endangered Species (Import and Export) Act 2006. 2020 Revised Edition. 98 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EndangeredSpeciesImportAndExportAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 28 | 28
Sch:2(b) | (a) | Sch:2(a)
Sch:11 | (b) | 2(1)(b)
Sch:11 | (ii) | Sch:11(ii)
Sch:11 | (iii) | Sch:11(iii)
Sch:3(b)(ii) | (b)(i) | Sch:3(b)(i)
Sch:3(b)(ii) | (b)(i) | Sch:3(b)(i)
Sch:3(d) | (b)(i) | Sch:3(b)(i)
Sch:3(d) | (ii) | Sch:3(b)(ii)
Sch:3(g)(v) | (g)(iv) | Sch:3(g)(iv)
Sch:3(g)(vii) | (g)(v) | Sch:3(g)(v)
Sch:3(h) | (g)(i) | Sch:3(g)(i)
Sch:3(h) | (g)(ii) | Sch:3(g)(ii)
Sch:3(h) | (g)(iii) | Sch:3(g)(iii)
Sch:3(h) | (g)(vi) | Sch:3(g)(vi)
Sch:3(h) | (g)(vii) | Sch:3(g)(vii)
2(1)(c) | 3(2) | 3(2)
2(1)(c) | 3(1) | 3(1)
2(1)(c) | 7(2) | 7(2)
2(1)(c) | 30 | 30
2(1)(b) | the Schedule | Sch
3(4) | (3) | 3(3)
3(6) | (2)(d) | 3(2)(d)
4(2) | (1) | 4(1)
5(2) | (1) | 5(1)
6(1) | (2) | 6(2)
6(1) | 4 | 4
6(1) | 5 | 5
6(2) | (1) | 6(1)
8(2) | (1) | 8(1)
8(3) | (2) | 8(2)
8(4) | (3) | 8(3)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (1)(e) | 10(1)(e)
10(5) | (1)(e) | 10(1)(e)
10(6) | (1)(e) | 10(1)(e)
11(1)(c) | (3)(b) | 11(3)(b)
11(1)(c) | (c) | 11(3)(c)
11(3)(c) | 4 | 4
11(3)(c) | 5 | 5
11(4)(a) | 4(1) | 4(1)
11(4)(b) | 4(2) | 4(2)
11(4)(c) | 4(3) | 4(3)
11(4)(d) | 5(1) | 5(1)
12(1) | 9 | 9
12(1) | 11 | 11
12(2) | 9 | 9
12(2) | 11(1)(c) | 11(1)(c)
12(2) | (3) | 11(3)
12(3) | (2) | 12(2)
12(4) | (3) | 12(3)
12(5) | (2) | 12(2)
12(6)(a) | (2) | 12(2)
12(6)(b) | (5) | 12(5)
12(6)(c) | (5) | 12(5)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(4) | (2) | 13(2)
14(2) | (3) | 14(3)
15(1) | 4 | 4
15(1) | 5 | 5
15(1) | 11(3)(b) | 11(3)(b)
15(1) | (c) | 11(3)(c)
15(1) | (d) | 11(3)(d)
15(2) | 4 | 4
15(2) | 5 | 5
15(2) | 11(3)(b) | 11(3)(b)
15(2) | (c) | 11(3)(c)
15(4) | (3) | 15(3)
15(5) | (4) | 15(4)
15(6) | (10) | 15(10)
15(7) | (8) | 15(8)
15(8) | (10) | 15(10)
15(9) | (7) | 15(7)
15(9) | (8) | 15(8)
15(11) | (10) | 15(10)
15(12) | (10) | 15(10)
20(2) | (1) | 20(1)
25(2) | 11(3)(b) | 11(3)(b)
25(2) | (c) | 11(3)(c)
25(2) | (d) | 11(3)(d)
25(3) | (2) | 25(2)
26(3) | (2) | 26(2)
27(2) | (1) | 27(1)
28 | the Schedule | Sch"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch:11 | (ii) | Sch:11(ii) | misread by the checker
Sch:11 | (iii) | Sch:11(iii) | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
2(1)(c) | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
24(2) | 151 | 151
24(2) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:4 | XII | treaty
Sch:9 | III | treaty
Sch:11 | I | treaty
Sch:12(b) | 92 | treaty
Sch:12(c) | 92 | treaty
Sch:12(d) | 92 | treaty
Sch:1 | III | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨351, 91, 2, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalParksBoardAct.size + toCriminalProcedureCode.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalParksBoardAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.EndangeredSpeciesImportAndExportAct
