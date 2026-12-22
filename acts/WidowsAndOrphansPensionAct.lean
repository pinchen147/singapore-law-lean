import Law
import Tables.WidowsAndOrphansPensionAct
import Tables.PlanningAct
/-! Widows’ and Orphans’ Pension Act 1904. 2020 Revised Edition. 93 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WidowsAndOrphansPensionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 7 | 7
Sch1 | 8 | 8
Sch1 | 9 | 9
Sch1 | 10 | 10
Sch1 | 12 | 12
Sch1 | 14 | 14
Sch1 | 15 | 15
Sch1 | 24 | 24
Sch1 | 30 | 30
Sch1:1(3) | 7(1)(b) | 7(1)(b)
Sch1:1(3) | 7(1)(c) | 7(1)(c)
Sch1:1(3) | 8(1)(b)(i) | 8(1)(b)(i)
Sch1:1(3) | (iii) | 8(1)(b)(iii)
Sch1:1(3) | 8 | 8
Sch2 | 2 | 2
Sch2 | 3 | 3
Sch2 | 5 | 5
2 | Second | Sch2
4(2) | 9(1) | 9(1)
6(1) | 3 | 3
6(1) | 4 | 4
6(1) | 5 | 5
6(1) | 13 | 13
6(1) | 14 | 14
6(1) | 15(2)(b) | 15(2)(b)
7(1)(a) | First | Sch1
7(1)(b) | First | Sch1
7(1)(c) | First | Sch1
8(1)(a) | First | Sch1
8(1)(b)(i) | First | Sch1
8(1)(b)(ii) | 14(a) | 14(a)
8(1)(b)(iii) | First | Sch1
8(1)(b)(iii) | 14(b) | 14(b)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
9(2) | First | Sch1
9(3) | (1) | 9(1)
9(3) | First | Sch1
9(4) | (1) | 9(1)
9(4) | 7 | 7
9(5) | (1) | 9(1)
9(5) | (7) | 9(7)
10 | First | Sch1
12(2) | First | Sch1
13(1) | (2) | 13(2)
14(c) | First | Sch1
15(1)(a) | First | Sch1
15(1)(b) | 13 | 13
15(1)(b) | 14 | 14
15(2)(b) | (a) | 15(2)(a)
15(3) | First | Sch1
15(4)(a) | 13 | 13
15(4)(a) | 14 | 14
15(7) | (2) | 15(2)
15(7) | (6) | 15(6)
15(8)(a) | First | Sch1
15(8)(b) | 13 | 13
15(8)(b) | 14 | 14
16(2) | (1) | 16(1)
16(3) | 15(1) | 15(1)
16(3) | (1) | 16(1)
16(4) | (1) | 16(1)
17 | 18 | 18
17 | 19 | 19
18 | 5 | 5
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
20(4) | (1) | 20(1)
20(6) | 5 | 5
23(1) | 22 | 22
24(1) | First | Sch1
24(2) | (1) | 24(1)
24(3) | 4 | 4
25(2) | (1)(c) | 25(1)(c)
25(3) | (1) | 25(1)
30 | First | Sch1
39(2) | (1)(c) | 39(1)(c)
41(3) | (1) | 41(1)
44 | 9(1) | 9(1)
44 | (2) | 9(2)
44 | (3) | 9(3)
44 | (4) | 9(4)
44 | 10 | 10
44 | 11 | 11
44 | 12 | 12
44 | 13 | 13
44 | 14 | 14"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(c) | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch2 | I | otherDocument
2(c) | 9 | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch2 | Tenth | brokenTable
Sch2 | 3 | brokenTable
Sch2 | 5 | brokenTable"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨167, 88, 0, 2, 3⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPlanningAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPlanningAct_checked

end Law.WidowsAndOrphansPensionAct
