import Law
import Tables.InternalSecurityAct
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.ArmsAndExplosivesAct
import Tables.VisitingForcesAct
import Tables.PenalCode
/-! Internal Security Act 1960. 2020 Revised Edition. 154 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.InternalSecurityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 75(1) | 75(1)
Sch2 | 76(1) | 76(1)
Sch2 | 77 | 77
Sch3 | 8(3) | 8(3)
2 | 50 | 50
2 | 49 | 49
2(d) | 72 | 72
2(d) | 51 | 51
2(d) | 48 | 48
4 | 3 | 3
5(6) | (5) | 5(5)
8(1)(b)(v) | (b) | 8(1)(b)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(3) | Third | Sch3
8(4) | (1)(a) | 8(1)(a)
8(4) | (2) | 8(2)
8(4) | (5) | 8(5)
8B(1) | (2) | 8B(2)
8D | 8A | 8A
8D | 8B | 8B
9 | 8(1)(a) | 8(1)(a)
10 | 8(1)(a) | 8(1)(a)
11(1) | 8(1)(a) | 8(1)(a)
11(2) | (1) | 11(1)
11(2)(a) | (1) | 11(1)
12(1) | 11(1) | 11(1)
12(2) | 13 | 13
13(1) | 8 | 8
13(1) | 10 | 10
13(1) | 8(2) | 8(2)
13(1)(a) | 12(1) | 12(1)
13(1)(b) | 8(1) | 8(1)
13(1)(c) | 10 | 10
13(2) | (1) | 13(1)
13A | 12 | 12
13A | 13 | 13
14 | 16 | 16
17(2) | (1) | 17(1)
18(2) | (1) | 18(1)
20(2) | (1) | 20(1)
21 | 20 | 20
22 | 20 | 20
23(1) | 20 | 20
24 | 20 | 20
28(2) | (1) | 28(1)
28(3) | (2) | 28(2)
28(4) | (2) | 28(2)
28(4) | (3) | 28(3)
28(5) | (2) | 28(2)
29(1) | 28(2) | 28(2)
30(2) | (1) | 30(1)
30(2) | 39 | 39
30(3) | (1) | 30(1)
30(3) | 39 | 39
31(1) | 33 | 33
31(2) | (1) | 31(1)
31(2) | 39 | 39
31(3) | (1) | 31(1)
32(1) | 31 | 31
32(2) | (1) | 32(1)
33(1)(b) | 30 | 30
33(1)(c) | 31 | 31
33(2) | (1) | 33(1)
33(2) | 39 | 39
34(2)(a) | (1) | 34(1)
34(2)(c) | 36 | 36
34(2)(c) | 37 | 37
34(2)(c) | 39 | 39
35(1) | 34 | 34
36 | 34 | 34
37 | 34 | 34
37 | 31 | 31
37 | 33 | 33
40(3) | (2) | 40(2)
41(2) | (1) | 41(1)
42(1) | (2) | 42(2)
42(3)(a) | (2) | 42(2)
42(4) | (3) | 42(3)
43(2) | (1) | 43(1)
43(2) | (1) | 43(1)
43(3)(a)(i) | (1) | 43(1)
43(3)(b) | (1) | 43(1)
43(3)(b) | (2) | 43(2)
43(4) | (2) | 43(2)
47(1) | 8(1) | 8(1)
47(1) | 10 | 10
47(1) | 31(3) | 31(3)
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
48(4) | (1) | 48(1)
49(5) | (3) | 49(3)
49(5) | 72 | 72
49(6) | 72 | 72
54(2) | (1) | 54(1)
54(6) | (5) | 54(5)
55(2)(b) | 72 | 72
55(2)(b) | 72 | 72
55(3) | 72 | 72
59(1) | 58 | 58
59(2) | 58 | 58
59(3) | 58 | 58
61 | 48 | 48
62 | 5 | Part3Chap5
62 | 48 | 48
64 | 72 | 72
65(2) | (1) | 65(1)
69(1) | 54 | 54
69(1) | 72 | 72
69(1) | 72 | 72
69(2) | 72 | 72
69(2) | 72 | 72
72(1) | 48 | 48
72(2) | (1) | 72(1)
72(2) | (1) | 72(1)
72(2)(a) | 48 | 48
72(4)(a) | 48 | 48
72(5) | 48 | 48
74(1)(a) | 8 | 8
74(4) | (3) | 74(3)
74(5) | (4) | 74(4)
74(6) | (1) | 74(1)
74(6) | (2) | 74(2)
75(1)(a) | 8 | 8
75(1)(b) | 74(1) | 74(1)
75(1)(b) | (2) | 74(2)
75(1)(c) | First | Sch1
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
76(1) | Second | Sch2
76(2) | (1) | 76(1)
77 | Second | Sch2
78(1) | (2) | 78(2)
78(2) | 66 | 66"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
2 | 151(2) | 151(2)
9 | 151 | 151
13A | 151(4) | 151(4)"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Arms and Explosives Act 1913. -/
noncomputable def toArmsAndExplosivesAct : Tree Ref := refs% "
2(c) | 5 | 5"

theorem toArmsAndExplosivesAct_checked : Checked provisions ArmsAndExplosivesAct.provisions toArmsAndExplosivesAct .nil :=
  checked ArmsAndExplosivesAct.sorted (by decide +kernel)

/-- To Visiting Forces Act 1960. -/
noncomputable def toVisitingForcesAct : Tree Ref := refs% "
2(d) | 1 | Part1
6(1) | 1 | Part1"

theorem toVisitingForcesAct_checked : Checked provisions VisitingForcesAct.provisions toVisitingForcesAct .nil :=
  checked VisitingForcesAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
44(1) | 5 | Chap5
44(1) | 23 | Chap23
62 | 23 | Chap23
70 | 94 | 94
70 | 6 | Chap6
71 | 105 | 105
75(4) | 96 | 96
75(4) | 106A | 106A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
9(b) | (3) | otherDocument"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:1 | 3 | unclearAct
Sch1:1 | 4 | unclearAct
Sch1:1 | 5 | unclearAct
Sch1:1 | 435 | unclearAct
Sch1:1 | 436 | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨451, 148, 0, 1, 5⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toArmsAndExplosivesAct.size + toVisitingForcesAct.size + toPenalCode.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toArmsAndExplosivesAct_checked
#print axioms toVisitingForcesAct_checked
#print axioms toPenalCode_checked

end Law.InternalSecurityAct
