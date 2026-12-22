import Law
import Tables.WeightsAndMeasuresAct
import Tables.EnterpriseSingaporeBoardAct
import Tables.AgencyForScienceTechnologyAndResearchAct
import Tables.VisitingForcesAct
/-! Weights and Measures Act 1975. 2020 Revised Edition. 166 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WeightsAndMeasuresAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(2) | 3(2)
Sch1 | 6 | 6
Sch2 | 4 | 4
Sch3 | 40 | 40
2(1) | 7(2)(d)(ii) | 7(2)(d)(ii)
2(1) | 29A | 29A
2(1)(c) | 29 | 29
2(1)(c) | 29 | 29
2(1)(c) | 28(3) | 28(3)
2(1)(c) | 7(2)(d)(i) | 7(2)(d)(i)
3(2) | First | Sch1
3(2) | 5 | Part5
4(3) | 1 | Sch2:Part1
4(3) | 2 | Sch2:Part2
4(3) | 3 | Sch2:Part3
4(3) | Second | Sch2
4(3) | (1) | 4(1)
4(4) | Second | Sch2
4(4) | 1 | Part1
4(4) | 2 | Part2
4(4) | 3 | Part3
4(5) | Second | Sch2
5(1) | (2) | 5(2)
5(2) | (1) | 5(1)
6(1) | 40 | 40
6(1) | First | Sch1
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | First | Sch1
6(5) | (1) | 6(1)
6(5) | (4) | 6(4)
6(5)(a) | First | Sch1
6(5)(b) | (a) | 6(5)(a)
6(6) | First | Sch1
6(6) | 1 | Part1
6(6) | 5 | Part5
7(2)(c) | 7A | 7A
7(2)(c) | 7B | 7B
7(2)(d) | 10 | 10
7(3) | (2) | 7(2)
7(4)(a) | 10 | 10
7(5)(a) | (4) | 7(4)
7(5)(c) | (4) | 7(4)
7A(1) | 7 | 7
7A(2) | (1) | 7A(1)
7A(3)(b) | 10 | 10
7A(4) | (3)(a) | 7A(3)(a)
7A(5) | (1) | 7A(1)
7A(5) | 8 | 8
7A(6) | (1) | 7A(1)
7A(6) | 8 | 8
7A(7) | (6) | 7A(6)
7A(9) | (8)(a) | 7A(8)(a)
7A(10)(a)(i) | (3) | 7A(3)
7A(10)(b)(i) | (3) | 7A(3)
7A(11) | (10)(a) | 7A(10)(a)
7B(1) | 7 | 7
7B(2) | (1) | 7B(1)
7B(2)(b) | 10 | 10
7B(3) | (2)(a) | 7B(2)(a)
7B(4) | (1) | 7B(1)
7B(4) | 8 | 8
7B(5) | (1) | 7B(1)
7B(5) | 8 | 8
7B(6) | (5) | 7B(5)
7B(7) | (2) | 7B(2)
7B(8) | 7 | 7
7B(8) | 7 | 7
8(1) | 7 | 7
8(3) | (1) | 8(1)
8(4) | (3) | 8(3)
8(4) | 9(2) | 9(2)
8(5) | (4) | 8(4)
8(5) | (6) | 8(6)
8(6) | (4) | 8(4)
8(7) | (6) | 8(6)
8(9) | (8) | 8(8)
9(1) | 7 | 7
9(2) | (4) | 9(4)
9(2) | (1) | 9(1)
9(2) | 8 | 8
10(2) | (1) | 10(1)
11(2) | (1)(a)(iii) | 11(1)(a)(iii)
11(2) | (b) | 11(1)(b)
12(2) | (1) | 12(1)
14(2) | (1) | 14(1)
16(2) | (1) | 16(1)
16(2)(a) | (1) | 16(1)
16(2)(a) | (1) | 16(1)
16(2)(c) | 35 | 35
16(3)(a) | (1) | 16(1)
16(3)(g) | (f) | 16(3)(f)
16(3)(g) | (g) | 16(3)(g)
18(2) | (1)(d) | 18(1)(d)
19(4) | (3) | 19(3)
19(5) | (3) | 19(3)
19(5)(a) | 37 | 37
19(5)(b) | 37 | 37
19(6)(a)(i) | 37 | 37
19(6)(a)(ii) | 37 | 37
19(6)(b) | (a) | 19(6)(a)
19(8)(a) | 16(4)(a) | 16(4)(a)
19(8)(a) | (b) | 16(4)(b)
20(3) | (1) | 20(1)
20(3) | (a) | 20(1)(a)
20(3) | (d) | 20(1)(d)
20(3) | (c) | 20(1)(c)
21(2)(d) | (a) | 21(2)(a)
21(2)(e) | (b) | 21(2)(b)
21(2)(f) | (c) | 21(2)(c)
21(4) | (2) | 21(2)
21(4) | (3) | 21(3)
21(4) | (2) | 21(2)
21(4) | (1)(a) | 21(1)(a)
22(2) | (1) | 22(1)
22(3) | (1) | 22(1)
22(4) | (3) | 22(3)
22(4) | 21(7) | 21(7)
23(1)(b) | (2) | 23(2)
24(1) | (3) | 24(3)
24(1)(c) | 30 | 30
24(1)(f) | (d) | 24(1)(d)
24(1)(f) | (e) | 24(1)(e)
24(2) | (1) | 24(1)
24(3) | (1)(a) | 24(1)(a)
24(3) | (b) | 24(1)(b)
24(3) | (c) | 24(1)(c)
24(3) | 19(8)(b)(i) | 19(8)(b)(i)
24(3) | (ii) | 19(8)(b)(ii)
24(3) | (iii) | 19(8)(b)(iii)
25(2) | (1) | 25(1)
25(2)(b) | (a) | 25(2)(a)
25(3) | (1) | 25(1)
25(3) | 24(1) | 24(1)
28(1)(b) | 17(1) | 17(1)
29A(3)(b) | (1) | 29A(1)
29A(4) | 7A(3)(a) | 7A(3)(a)
29A(5) | (3) | 29A(3)
29A(5) | (4) | 29A(4)
29A(6) | 30 | 30
29A(6)(a)(i) | 7A(3)(a) | 7A(3)(a)
29A(7) | (6) | 29A(6)
31A(2) | (1) | 31A(1)
32(1)(b) | 24 | 24
32(1)(b) | 25 | 25
32(2) | (1) | 32(1)
35(1) | 11(1) | 11(1)
35(1) | 11(3) | 11(3)
35(1) | 14(1) | 14(1)
35(1) | 14(3) | 14(3)
35(1) | 19(1) | 19(1)
35(1) | 19(2) | 19(2)
35(1) | 32(1) | 32(1)
35(2) | (1) | 35(1)
36(2) | (1) | 36(1)
37(g) | 19 | 19
39(2) | (1) | 39(1)
40(1) | Third | Sch3
40(2) | Third | Sch3
40(3)(a) | 7 | 7
40(3)(b) | (4) | 40(4)
40(3)(b) | 7A | 7A
40(4) | (3)(b) | 40(3)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Enterprise Singapore Board Act 2018. -/
noncomputable def toEnterpriseSingaporeBoardAct : Tree Ref := refs% "
2(1) | 3 | 3"

theorem toEnterpriseSingaporeBoardAct_checked : Checked provisions EnterpriseSingaporeBoardAct.provisions toEnterpriseSingaporeBoardAct .nil :=
  checked EnterpriseSingaporeBoardAct.sorted (by decide +kernel)

/-- To Agency for Science, Technology and Research Act 1990. -/
noncomputable def toAgencyForScienceTechnologyAndResearchAct : Tree Ref := refs% "
4(1) | 3 | 3"

theorem toAgencyForScienceTechnologyAndResearchAct_checked : Checked provisions AgencyForScienceTechnologyAndResearchAct.provisions toAgencyForScienceTechnologyAndResearchAct .nil :=
  checked AgencyForScienceTechnologyAndResearchAct.sorted (by decide +kernel)

/-- To Visiting Forces Act 1960. -/
noncomputable def toVisitingForcesAct : Tree Ref := refs% "
16(4)(a) | 2 | Part2"

theorem toVisitingForcesAct_checked : Checked provisions VisitingForcesAct.provisions toVisitingForcesAct .nil :=
  checked VisitingForcesAct.sorted (by decide +kernel)

def counts : Counts := ⟨441, 166, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnterpriseSingaporeBoardAct.size + toAgencyForScienceTechnologyAndResearchAct.size + toVisitingForcesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnterpriseSingaporeBoardAct_checked
#print axioms toAgencyForScienceTechnologyAndResearchAct_checked
#print axioms toVisitingForcesAct_checked

end Law.WeightsAndMeasuresAct
