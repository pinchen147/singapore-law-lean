import Law
import Tables.ProbateAndAdministrationAct
import Tables.EstateDutyAct
/-! Probate and Administration Act 1934. 2020 Revised Edition. 72 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ProbateAndAdministrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 57(1) | 57(1)
Sch1:2 | 1 | Sch1:1
Sch2 | 57(4) | 57(4)
Sch3 | 59 | 59
Sch3 | 60 | 60
5(1) | 3 | 3
5(1) | 4 | 4
5(2) | (1) | 5(1)
8(3) | 6 | 6
13(2) | (1) | 13(1)
15 | 13 | 13
15 | 14 | 14
16 | 12 | 12
18(4) | (2) | 18(2)
21(2) | 6(1) | 6(1)
21(3) | (2) | 21(2)
25(1) | 6 | 6
26(2) | (1) | 26(1)
28(2) | (1) | 28(1)
29(7) | (8) | 29(8)
35(3) | (2) | 35(2)
37(2)(b) | (a) | 37(2)(a)
37(2)(b) | (b) | 37(2)(b)
37(4) | (1) | 37(1)
37(4) | (2) | 37(2)
38(1) | 37 | 37
38(2) | (3) | 38(3)
38(3) | 37 | 37
38(3) | 37(2) | 37(2)
40 | 39 | 39
41 | 39 | 39
42 | 39 | 39
43(1) | 39 | 39
44 | 39 | 39
47(1) | (3) | 47(3)
47(1) | (4) | 47(4)
47(1)(b) | (5) | 47(5)
47(2) | (1) | 47(1)
47(5) | (1)(b) | 47(1)(b)
47(5)(a) | (1) | 47(1)
49(2) | 29 | 29
55(1)(d) | 39 | 39
57(1) | First | Sch1
57(3) | (2) | 57(2)
57(4) | 58 | 58
57(4) | Second | Sch2
58(2) | (1) | 58(1)
59(1) | Third | Sch3
59(2) | (1) | 59(1)
60 | Third | Sch3
61(1) | 59 | 59
61(2) | (1) | 61(1)
62(2) | (1) | 62(1)
62(3) | (1) | 62(1)
62(4) | (1) | 62(1)
62(5) | (1) | 62(1)
64(2) | (1) | 64(1)
66(2) | (1) | 66(1)
67(2) | (1) | 67(1)
68(1)(c) | 63 | 63
69 | 2 | Part2
69 | 3 | Part3
69 | 10 | Part10
69 | 55 | 55"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Estate Duty Act 1929. -/
noncomputable def toEstateDutyAct : Tree Ref := refs% "
48 | 41 | 41"

theorem toEstateDutyAct_checked : Checked provisions EstateDutyAct.provisions toEstateDutyAct .nil :=
  checked EstateDutyAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch3 | 22 | treaty
Sch3 | 23 | treaty
Sch3 | 14 | treaty
Sch3 | 5 | treaty
Sch3 | 19 | treaty
Sch3 | 28 | treaty
Sch3 | 24 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨252, 65, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEstateDutyAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEstateDutyAct_checked

end Law.ProbateAndAdministrationAct
