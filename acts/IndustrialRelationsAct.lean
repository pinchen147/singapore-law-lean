import Law
import Tables.IndustrialRelationsAct
import Tables.EmploymentAct
import Tables.RetirementAndReEmploymentAct
import Tables.EmploymentClaimsAct
import Tables.PenalCode
/-! Industrial Relations Act 1960. 2020 Revised Edition. 203 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.IndustrialRelationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 28 | 28
2 | 3 | 3
2(e) | 5 | Part5
2(e) | 6 | Part6
2(e) | 7 | Part7
2(e) | 28 | 28
6(3)(a) | 7 | 7
6(3)(b) | 7 | 7
6(4) | (5) | 6(5)
6(4)(a) | (3) | 6(3)
6(4)(b) | (3) | 6(3)
6(6) | (5) | 6(5)
6(6) | 7 | 7
7(1) | (2) | 7(2)
7(4)(d) | 57 | 57
7(5) | (1) | 7(1)
7(5) | (3) | 7(3)
8(1) | 9 | 9
9(1)(a) | 7 | 7
11(3) | (2) | 11(2)
11(4) | 12 | 12
12(1) | 11 | 11
17(1) | 18 | 18
17(2) | 18 | 18
17(3) | 18 | 18
17(6) | (4) | 17(4)
17(7) | (1) | 17(1)
18(2) | (1) | 18(1)
18(2)(e) | 35(3) | 35(3)
19 | 18 | 18
20(1) | 18 | 18
20(1) | 19 | 19
20(2) | (1) | 20(1)
21(1) | 18 | 18
21(2) | (1) | 21(1)
22(a) | 21 | 21
22(b) | 21 | 21
23(4)(a) | (1) | 23(1)
24(1)(c) | 20 | 20
25(2)(a) | (1) | 25(1)
25(2)(a) | (5) | 25(5)
25(2)(b) | (1) | 25(1)
25(3) | (2)(b) | 25(2)(b)
25(4) | (3) | 25(3)
25(6) | (5)(a) | 25(5)(a)
25(7) | (5)(b) | 25(5)(b)
25(7) | 43(3) | 43(3)
26(d) | 41 | 41
27(b) | 64 | 64
29 | 4 | Part4
30(1) | 17 | 17
30A(1) | 17 | 17
30A(1)(a) | 35(3) | 35(3)
30A(1)(d) | 82 | 82
30A(1)(d) | (b) | 30A(1)(b)
30A(1)(d) | (c) | 30A(1)(c)
30A(2) | (1) | 30A(1)
30A(3) | (2) | 30A(2)
30A(4) | (1) | 30A(1)
30A(4) | (2) | 30A(2)
30A(5) | (3) | 30A(3)
30B | 30A | 30A
30C | 30B | 30B
30D(1) | 30B | 30B
30D(1) | 30C | 30C
30D(2) | (1) | 30D(1)
30E(2) | (1) | 30E(1)
30F | 30H(6) | 30H(6)
30F(a) | 17 | 17
30F(b) | 30H(3)(b) | 30H(3)(b)
30F(c) | 30G | 30G
30F(c) | 30K | 30K
30G(1) | (2) | 30G(2)
30G(2)(a) | 30H(2) | 30H(2)
30G(2)(b) | 30H(2) | 30H(2)
30G(2)(c) | (a) | 30G(2)(a)
30G(2)(c) | (b) | 30G(2)(b)
30G(2)(c)(ii) | 30H(2) | 30H(2)
30G(2)(d) | 30H(2) | 30H(2)
30G(3) | (1) | 30G(1)
30G(3)(a) | (2)(c)(ii) | 30G(2)(c)(ii)
30G(3)(b) | (2)(d) | 30G(2)(d)
30H(3) | (2) | 30H(2)
30H(3)(d)(ii) | (b) | 30H(3)(b)
30H(4) | (5) | 30H(5)
30H(6)(a) | (3)(c) | 30H(3)(c)
30H(7) | (6) | 30H(6)
30H(7) | (3)(c) | 30H(3)(c)
30H(8) | (6)(a) | 30H(6)(a)
30H(8) | 30J(2) | 30J(2)
30I(2) | (1) | 30I(1)
30I(2) | 30H(3)(c) | 30H(3)(c)
30I(4) | (3) | 30I(3)
30I(4) | 30H(3)(b) | 30H(3)(b)
30J(1) | 30H(3)(c) | 30H(3)(c)
30J(2) | 30H(3)(c) | 30H(3)(c)
30J(3) | (2) | 30J(2)
31(d)(i) | 30A | 30A
31(d)(ii) | 30A | 30A
32 | 33 | 33
34(2) | (1)(b) | 34(1)(b)
34(2) | 45 | 45
35(2) | 82 | 82
35(3) | (2) | 35(2)
35(3) | 82 | 82
35(6) | (4) | 35(4)
35(7) | (6) | 35(6)
35(9) | (6) | 35(6)
35(10) | (6) | 35(6)
35(11) | (6) | 35(6)
35(11) | (10) | 35(10)
36 | 35 | 35
39(3) | 25 | 25
39(5) | (4) | 39(4)
39(5) | 18 | 18
39(5)(a) | (4) | 39(4)
39(5)(a) | 18 | 18
39(5)(b) | 18 | 18
39(6) | (5)(b) | 39(5)(b)
39(6) | (4) | 39(4)
39(6) | 31(a) | 31(a)
40(1)(f) | 41 | 41
41(2) | (1) | 41(1)
41(6) | (7) | 41(7)
43(2) | (1) | 43(1)
43(2) | (3) | 43(3)
43(5) | (1) | 43(1)
43(7) | (6) | 43(6)
45(1) | (2) | 45(2)
45(1) | (3) | 45(3)
45(4) | (1) | 45(1)
50(2) | (1) | 50(1)
52(3) | (2) | 52(2)
54(6) | (1) | 54(1)
54(8) | (7) | 54(7)
54(10) | (7) | 54(7)
57(1) | 56 | 56
57(6) | (5) | 57(5)
59(1) | 25 | 25
59(1) | 35 | 35
59(1) | 39(4) | 39(4)
59(1) | 41 | 41
59(1) | 43 | 43
59(1) | 44 | 44
59(1) | 56 | 56
59(1) | 57 | 57
59(1) | 58 | 58
59(1) | 82 | 82
59(2) | 56 | 56
59(2) | 57 | 57
59(2) | 58 | 58
64(1)(b)(ii) | 57 | 57
64(2) | (1) | 64(1)
65(2) | (1) | 65(1)
65(3) | (2) | 65(2)
67(2)(a) | (1) | 67(1)
69(2) | (1) | 69(1)
69(2) | 66 | 66
70(2) | (1) | 70(1)
70(2) | 66 | 66
72(2) | (1) | 72(1)
72(4) | (1) | 72(1)
73 | 72 | 72
74(1) | 2 | 2
74(2) | (1) | 74(1)
78(2)(b) | (1) | 78(1)
79(2) | 17(3) | 17(3)
82(1)(e) | 18 | 18
82(1)(e) | 3 | Part3
82(1)(f) | 81 | 81
82(1)(g) | 6 | 6
82(2) | (1) | 82(1)
82(3) | (2) | 82(2)
82(4) | (3) | 82(3)
82(5) | (3) | 82(3)
84(1) | 82 | 82
84(1) | 83 | 83
84(2) | 79 | 79
84(2) | 82 | 82
84(5) | (4) | 84(4)
84(7) | (6) | 84(6)
87(2) | (1) | 87(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
2 | 3 | 3
2(e) | 18A | 18A
2(e) | 18A | 18A
2(e) | 18A | 18A
17(7) | 18A(8) | 18A(8)
25(6) | 18A(8)(b) | 18A(8)(b)
30G(2)(a) | 14(2) | 14(2)
30G(2)(b) | 84(2) | 84(2)
31(b) | 50(1) | 50(1)
34(1)(b) | 49 | 49
54(2) | 15 | Part15
54(10) | 15 | Part15"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To Retirement and Re-Employment Act 1993. -/
noncomputable def toRetirementAndReEmploymentAct : Tree Ref := refs% "
30A(1)(e) | 8A(4) | 8A(4)
30B(a) | 8A(4) | 8A(4)
30G(1)(d) | 8A(4) | 8A(4)
34(1)(c) | 11B | 11B"

theorem toRetirementAndReEmploymentAct_checked : Checked provisions RetirementAndReEmploymentAct.provisions toRetirementAndReEmploymentAct .nil :=
  checked RetirementAndReEmploymentAct.sorted (by decide +kernel)

/-- To Employment Claims Act 2016. -/
noncomputable def toEmploymentClaimsAct : Tree Ref := refs% "
30F | 2(1) | 2(1)
30F(b) | 2(1) | 2(1)
30F(c) | 2(1) | 2(1)"

theorem toEmploymentClaimsAct_checked : Checked provisions EmploymentClaimsAct.provisions toEmploymentClaimsAct .nil :=
  checked EmploymentClaimsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
54(9) | 10 | Chap10"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
25(6) | 18A(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨583, 202, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentAct.size + toRetirementAndReEmploymentAct.size + toEmploymentClaimsAct.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentAct_checked
#print axioms toRetirementAndReEmploymentAct_checked
#print axioms toEmploymentClaimsAct_checked
#print axioms toPenalCode_checked

end Law.IndustrialRelationsAct
