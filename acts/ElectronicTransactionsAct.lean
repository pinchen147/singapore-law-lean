import Law
import Tables.ElectronicTransactionsAct
import Tables.InterpretationAct
import Tables.CopyrightAct
/-! Electronic Transactions Act 2010. 2020 Revised Edition. 148 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ElectronicTransactionsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4 | 4
Sch1:1 | 2 | Part2
Sch1:2 | 2 | Part2
Sch1:3 | 2 | Part2
Sch1:4 | 2 | Part2
Sch2 | 2(1) | 2(1)
Sch2 | 20(2) | 20(2)
Sch2 | 21(1) | 21(1)
Sch2:1 | Third | Sch3
Sch3 | 20(2) | 20(2)
Sch3 | 21(2) | 21(2)
Sch3 | (3) | 21(3)
Sch3 | 1 | Sch2:1
Sch3 | Second | Sch2
Sch3 | 1 | Sch4:1
Sch3 | Fourth | Sch4
Sch3:1(1) | 22 | 22
Sch3:1(1)(c) | 22(3) | 22(3)
Sch3:1(1)(c) | 22(3) | 22(3)
Sch3:2 | 3 | Sch3:3
Sch3:3(b)(i) | 22 | 22
Sch3:11(b)(ii) | 14 | Sch3:14
Sch3:11(b)(ii) | 15 | Sch3:15
Sch3:14(1)(b)(ii) | (2) | Sch3:14(2)
Sch3:15(2)(e) | (a) | Sch3:15(2)(a)
Sch3:15(2)(e) | (d) | Sch3:15(2)(d)
Sch3:15(3) | (2) | Sch3:15(2)
Sch3:18(2) | (1)(d) | Sch3:18(1)(d)
Sch3:18(2) | (e) | Sch3:18(1)(e)
Sch4 | 20 | 20
Sch4 | 21(4) | 21(4)
Sch4:1 | 1 | Sch3:1
Sch4:1 | Third | Sch3
2(1) | 27 | 27
2(1) | 27(1) | 27(1)
2(1) | 27(3) | 27(3)
2(1) | 16A | 16A
2(1) | 17(1) | 17(1)
2(1) | 18 | 18
2(1)(b) | Second | Sch2
2(3) | (2) | 2(2)
2(4) | (3) | 2(3)
4(1) | First | Sch1
4(2) | First | Sch1
5(1) | 2 | Part2
5(2) | 2 | Part2
5(3)(a) | 6 | 6
5(3)(a) | 11 | 11
5(3)(a) | 12 | 12
5(3)(a) | 13 | 13
5(3)(a) | 14 | 14
5(3)(a) | 15 | 15
5(3)(a) | 16 | 16
8(b)(ii) | (a) | 8(a)
9(2) | (1)(c) | 9(1)(c)
9(3) | (1) | 9(1)
9(3) | (a) | 9(1)(a)
9(3) | (d) | 9(1)(d)
10(2) | (1)(a) | 10(1)(a)
10(3) | (1) | 10(1)
10(3) | (a) | 10(1)(a)
10(3) | (b) | 10(1)(b)
10(3) | (c) | 10(1)(c)
13(4) | (2) | 13(2)
13(4) | (3) | 13(3)
13(6) | (2) | 13(2)
13(6) | (3) | 13(3)
13(6) | (4) | 13(4)
13(6) | (5) | 13(5)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16A(1) | 16H | 16H
16D(3) | (1) | 16D(1)
16F | 7 | 7
16F | 2(1) | 2(1)
16H(2) | (1)(b)(iii) | 16H(1)(b)(iii)
16I(2) | (1) | 16I(1)
16K | 16F | 16F
16K | 16G | 16G
16M(2) | (1) | 16M(1)
16M(3) | (1) | 16M(1)
16M(3) | (2) | 16M(2)
16M(4) | (1) | 16M(1)
16M(4) | (2) | 16M(2)
16N(2) | (1) | 16N(1)
16N(3) | (2)(a) | 16N(2)(a)
16N(3) | 16C | 16C
16N(4) | (1) | 16N(1)
16N(4) | (2) | 16N(2)
16N(5) | (1) | 16N(1)
16N(5) | (2) | 16N(2)
16O(1) | 16G | 16G
16O(1) | 16H | 16H
16O(1) | 16I | 16I
16O(1) | 16J | 16J
16O(1) | 16L | 16L
16O(1) | 16M | 16M
16O(1) | 16N | 16N
16O(2) | 16Q | 16Q
16O(3) | (2) | 16O(2)
16Q(1)(b) | 16O | 16O
16Q(2) | (1) | 16Q(1)
16R(2) | (1) | 16R(1)
16S(2) | (1) | 16S(1)
17(2) | 18 | 18
18(2) | 17(2) | 17(2)
20(1) | Fourth | Sch4
20(2) | Second | Sch2
20(2) | Third | Sch3
20(2) | Fourth | Sch4
21(1) | Second | Sch2
21(2) | Third | Sch3
21(3) | Third | Sch3
21(4) | Fourth | Sch4
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
23(2) | (1) | 23(1)
23(3) | (1)(b) | 23(1)(b)
24(2) | (1) | 24(1)
25(2) | (1) | 25(1)
25(3) | (2) | 25(2)
25(3)(f) | (a) | 25(3)(a)
25(3)(f) | (c) | 25(3)(c)
25(3)(f) | (d) | 25(3)(d)
25(3)(g) | (b) | 25(3)(b)
25(3)(h) | (e) | 25(3)(e)
25(4) | 9 | 9
25(4) | 10 | 10
26(1) | (3) | 26(3)
26(2) | (3) | 26(3)
27(4) | (3) | 27(3)
27(6) | (3) | 27(3)
28(3) | (1) | 28(1)
29(2)(b) | (1) | 29(1)
29(3)(a) | (1) | 29(1)
29(3)(b) | (2) | 29(2)
32(2) | (1) | 32(1)
38 | 16Q | 16Q
38 | 22 | 22
38 | 16Q | 16Q
38 | 22 | 22
39(1) | (2) | 39(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16A(2)(b) | 9A(3)(f) | 9A(3)(f)"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
26(3)(d) | 97 | 97"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
39(2)(a) | 8 | earlierVersion
39(2)(b) | 9 | earlierLaw
39(2)(c) | 15 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨482, 145, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInterpretationAct.size + toCopyrightAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInterpretationAct_checked
#print axioms toCopyrightAct_checked

end Law.ElectronicTransactionsAct
