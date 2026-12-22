import Law
import Tables.ExtraditionAct
/-! Extradition Act 1968. 2020 Revised Edition. 147 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ExtraditionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 14 | 14
Sch1 | 18 | 18
Sch1 | 43 | 43
Sch1 | 1 | Sch1:Part1
Sch2 | 9 | 9
Sch2 | 23 | 23
Sch2 | 43 | 43
Sch2 | 9 | 9
Sch2 | 23 | 23
Sch2 | 43 | 43
Sch2 | 10 | 10
Sch2 | 24 | 24
Sch2 | 43 | 43
Sch2 | 10 | 10
Sch2 | 24 | 24
Sch2 | 43 | 43
Sch2 | 11 | 11
Sch2 | 25 | 25
Sch2 | 43 | 43
Sch2:(b) | 12 | 12
Sch2:(b) | 27 | 27
Sch2:(b) | 43 | 43
Sch2:(b) | 33 | 33
Sch2:(b) | 43 | 43
Sch2:(b) | 34 | 34
Sch2:(b) | 43 | 43
Sch2:(b) | 35 | 35
Sch2:(b) | 43 | 43
Sch2:(b) | 33 | 33
Sch2:(b) | 34 | 34
Sch2:(b) | 33 | 33
Sch3 | 2(1) | 2(1)
Sch3 | 43 | 43
2(1) | 4 | Part4
2(1)(b)(i) | First | Sch1
2(1)(a) | First | Sch1
2(1)(b) | Third | Sch3
3(2) | 4 | 4
3(2) | 5 | 5
3(3) | (1) | 3(1)
3(4) | (3) | 3(3)
3(4) | 4 | 4
4(2) | (1) | 4(1)
5(1) | (2) | 5(2)
6(2) | (1) | 6(1)
7(2)(b) | (a) | 7(2)(a)
8 | 9(1) | 9(1)
8 | 12(2) | 12(2)
9(1) | (2) | 9(2)
9(1)(a) | 10 | 10
9(1)(a) | Second | Sch2
9(1)(b) | 10 | 10
9(1)(b) | Second | Sch2
9(2) | (1) | 9(1)
10(1)(a) | 9(1)(a) | 9(1)(a)
10(1)(d) | Second | Sch2
10(2) | 9(1)(a) | 9(1)(a)
10(3) | (2) | 10(2)
10(4)(a) | (2) | 10(2)
10(4)(a) | (3) | 10(3)
11(1) | 10 | 10
11(4) | (5) | 11(5)
11(4) | (10) | 11(10)
11(4) | 10 | 10
11(5) | 9(1)(a) | 9(1)(a)
11(5) | (2) | 11(2)
11(5) | (3) | 11(3)
11(5) | 9(1)(b) | 9(1)(b)
11(7) | 9(1)(a) | 9(1)(a)
11(7) | 9(1)(b) | 9(1)(b)
11(7)(c) | Second | Sch2
11(9) | (8) | 11(8)
11(9) | Second | Sch2
12(2)(a) | (1) | 12(1)
12(2)(b) | Second | Sch2
12(3) | (2) | 12(2)
14(a) | First | Sch1
17(b) | (a) | 17(a)
18(a) | First | Sch1
19(1) | (2) | 19(2)
20(2) | (1) | 20(1)
22(1) | 23(1) | 23(1)
22(1) | 27(2) | 27(2)
22(2)(c) | 27(2) | 27(2)
22(3) | 27(2) | 27(2)
22(3)(b)(i) | (a) | 22(3)(a)
23(1) | (2) | 23(2)
23(1)(a) | 24 | 24
23(1)(a) | Second | Sch2
23(1)(b) | 24 | 24
23(1)(b) | Second | Sch2
23(2) | (1) | 23(1)
24(1)(a) | 23(1)(a) | 23(1)(a)
24(1)(d) | Second | Sch2
24(2) | 23(1)(a) | 23(1)(a)
24(3) | (2) | 24(2)
24(4)(a) | (2) | 24(2)
24(4)(a) | (3) | 24(3)
25(1) | 24 | 24
25(4) | (5) | 25(5)
25(4) | (10) | 25(10)
25(4) | 24 | 24
25(5) | 23(1)(a) | 23(1)(a)
25(5) | (2) | 25(2)
25(5) | (3) | 25(3)
25(5) | 23(1)(b) | 23(1)(b)
25(7) | 23(1)(a) | 23(1)(a)
25(7) | 23(1)(b) | 23(1)(b)
25(7)(c) | Second | Sch2
25(9) | (8) | 25(8)
25(9) | Second | Sch2
26 | 25 | 25
27(2)(a) | (1) | 27(1)
27(2)(b) | Second | Sch2
27(3) | (2) | 27(2)
31(b)(i) | (a) | 31(a)
33(1) | Second | Sch2
34 | 33 | 33
34 | Second | Sch2
35(1) | 33 | 33
35(1) | 34 | 34
35(4) | (5) | 35(5)
35(4) | (11) | 35(11)
35(4) | 33 | 33
35(4) | 34 | 34
35(5) | 34 | 34
35(5) | 33 | 33
35(6)(a) | 33 | 33
35(6)(b) | 34 | 34
35(6)(b) | 33 | 33
35(6)(b) | 36 | 36
35(6)(b) | Second | Sch2
35(7) | (6) | 35(6)
35(8) | (7) | 35(7)
35(8) | Second | Sch2
35(9) | (6) | 35(6)
35(9) | (7) | 35(7)
37(1)(a) | 35(6) | 35(6)
37(1)(a) | (7) | 35(7)
37(1)(a) | 36 | 36
37(1)(b) | 35(7) | 35(7)
37(1)(b) | 36 | 36
43(a) | First | Sch1
43(a) | Second | Sch2
43(b) | Third | Sch3
44(2) | (1) | 44(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

def counts : Counts := ⟨325, 147, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked

end Law.ExtraditionAct
