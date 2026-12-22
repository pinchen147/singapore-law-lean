import Law
import Tables.ComputerMisuseAct
import Tables.CriminalProcedureCode
/-! Computer Misuse Act 1993. 2020 Revised Edition. 72 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ComputerMisuseAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(b) | 17 | 17
2(3) | (2)(c) | 2(2)(c)
2(4) | (2)(d) | 2(2)(d)
2(8) | (7) | 2(7)
3(1) | (2) | 3(2)
4(4)(a) | (1) | 4(1)
5(1) | (2) | 5(2)
6(1) | (2) | 6(2)
6(1)(c) | (a) | 6(1)(a)
6(1)(c) | (b) | 6(1)(b)
8(2) | (1) | 8(1)
9(1) | 3 | 3
9(1) | 4 | 4
9(1) | 5 | 5
9(1) | 6 | 6
9(2) | (1)(a) | 9(1)(a)
9(3) | (1)(b) | 9(1)(b)
9(3)(b) | (2)(a) | 9(2)(a)
9(3)(b) | (b) | 9(2)(b)
9(3)(b) | (1)(a) | 9(1)(a)
9(3)(b) | (2) | 9(2)
9(3)(b) | (1)(b) | 9(1)(b)
9(3)(b) | (3) | 9(3)
9(3)(b) | (1)(b) | 9(1)(b)
9(3)(b) | (3) | 9(3)
9(4) | (1)(b) | 9(1)(b)
9(5) | (1) | 9(1)
9(6) | (1) | 9(1)
9(6) | 3 | 3
9(6) | 4 | 4
9(6) | 5 | 5
9(6) | 6 | 6
9(7)(b) | (1) | 9(1)
10(1)(a)(i) | 3 | 3
10(1)(a)(i) | 4 | 4
10(1)(a)(i) | 5 | 5
10(1)(a)(i) | 6 | 6
10(1)(a)(i) | 7 | 7
10(1)(b) | 3 | 3
10(1)(b) | 4 | 4
10(1)(b) | 5 | 5
10(1)(b) | 6 | 6
10(1)(b) | 7 | 7
10(2)(a) | 3 | 3
10(2)(a) | 4 | 4
10(2)(a) | 5 | 5
10(2)(a) | 6 | 6
10(2)(a) | 7 | 7
10(3) | (1) | 10(1)
11(1) | 3 | 3
11(1) | 5 | 5
11(1) | 6 | 6
11(1) | 7 | 7
11(2) | (1) | 11(1)
11(3) | (2) | 11(2)
13(1) | (3) | 13(3)
13(3)(b) | 3 | 3
13(3)(b) | 4 | 4
13(3)(b) | 5 | 5
13(3)(b) | 6 | 6
13(3)(b) | 7 | 7
13(3)(b) | 8 | 8
13(4) | (3)(c) | 13(3)(c)
13(5) | (3)(c) | 13(3)(c)
13(6) | (4)(b) | 13(4)(b)
13(7) | (4)(c) | 13(4)(c)
14(1)(a) | 2 | Part2
14(3) | (2) | 14(2)
14(4) | (2)(a) | 14(2)(a)
14(4) | (b) | 14(2)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
14(2) | 124 | 124
18 | 39 | 39"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨164, 72, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.ComputerMisuseAct
