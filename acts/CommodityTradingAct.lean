import Law
import Tables.CommodityTradingAct
import Tables.EnterpriseSingaporeBoardAct
import Tables.SecuritiesAndFuturesAct
/-! Commodity Trading Act 1992. 2020 Revised Edition. 141 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CommodityTradingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 14A | 14A
Sch:1(a) | 12(1) | 12(1)
Sch:1(b) | 12(1) | 12(1)
Sch:1(c) | 12(1) | 12(1)
Sch:1(c) | 13(1)(a) | 13(1)(a)
Sch:1(c) | (e) | 13(1)(e)
Sch:1(d) | 12(1) | 12(1)
Sch:1(d) | 13(1)(a) | 13(1)(a)
Sch:1(d) | (e) | 13(1)(e)
Sch:1(e) | 12(1) | 12(1)
Sch:1(f) | 13A | 13A
Sch:1(g) | 13A | 13A
2(b) | (a) | 2(a)
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
4(1) | 5(2) | 5(2)
4(2) | (1) | 4(1)
4(2)(b) | (1) | 4(1)
4(3) | (1) | 4(1)
5(2)(a) | 6 | 6
6(1) | 5 | 5
7(1) | 5 | 5
7(1)(d) | 5(1) | 5(1)
7(2) | (1)(a) | 7(1)(a)
7(2) | 34(1)(a) | 34(1)(a)
8(1) | 9 | 9
8(2) | (1) | 8(1)
8(2)(b) | (1) | 8(1)
8(3) | (1) | 8(1)
10 | 5 | 5
10 | 7 | 7
10 | 9 | 9
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
13(1) | 14A | 14A
13(2) | (1) | 13(1)
13(2)(a) | (1)(a) | 13(1)(a)
13(2)(a) | 12(2) | 12(2)
13(2)(b) | (1)(b) | 13(1)(b)
13(2)(c) | (1)(c) | 13(1)(c)
13(2)(c) | (b) | 13(2)(b)
13(2)(d) | (1)(d) | 13(1)(d)
13(2)(e) | (1)(e) | 13(1)(e)
13(2)(e) | (d) | 13(2)(d)
13(4) | (1) | 13(1)
13(4)(a) | (1)(b) | 13(1)(b)
13(4)(a) | (d) | 13(1)(d)
13(4)(b) | (1)(a) | 13(1)(a)
13(4)(b) | (c) | 13(1)(c)
13(4)(b) | (e) | 13(1)(e)
13(5) | 66 | 66
13A(1) | 14A | 14A
13A(3) | (1) | 13A(1)
13A(3)(a) | (1)(a) | 13A(1)(a)
13A(3)(a) | (c) | 13A(1)(c)
13A(3)(b) | (1)(b) | 13A(1)(b)
13A(3)(b) | (d) | 13A(1)(d)
14A(1) | the Schedule | Sch
14A(1) | the Schedule | Sch
14A(2) | the Schedule | Sch
15(4) | (2) | 15(2)
18(2)(a) | 15(1) | 15(1)
18(2)(a) | (3) | 15(3)
18(3)(a) | 15(2) | 15(2)
18(3)(a) | (3) | 15(3)
18(5) | (2) | 18(2)
18(5) | (3) | 18(3)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
20(1) | 18 | 18
20(1) | 19 | 19
21(a) | 15 | 15
21(b) | 18 | 18
21(c) | 19 | 19
22(2) | (1) | 22(1)
23(1)(a) | 22(2)(h) | 22(2)(h)
23(1)(b) | 22(2)(e) | 22(2)(e)
23(1)(b) | 28 | 28
23(2) | (1) | 23(1)
23(3) | (2) | 23(2)
24(1) | 23 | 23
24(2) | 23 | 23
24(2) | (1)(g) | 24(1)(g)
24(3) | 28 | 28
24(3) | (1)(g) | 24(1)(g)
25(2) | (1) | 25(1)
25(2)(a) | (1)(a) | 25(1)(a)
25(2)(b) | (1)(b) | 25(1)(b)
26 | 23 | 23
26 | 22 | 22
27(5) | (1) | 27(1)
27(5) | (2) | 27(2)
27(5) | (3) | 27(3)
28(1)(b)(iv) | (ii) | 28(1)(b)(ii)
28(1)(b)(iv) | (iii) | 28(1)(b)(iii)
28(3) | (1)(a) | 28(1)(a)
28(3) | 24 | 24
28(4) | (1)(a) | 28(1)(a)
29(1)(b) | 22 | 22
29(1)(b) | 28 | 28
30(2) | (1) | 30(1)
30(3) | (1) | 30(1)
30(4) | (1) | 30(1)
34(2) | (1) | 34(1)
34(2) | (1) | 34(1)
34(4) | (1) | 34(1)
34(6) | (5) | 34(5)
35(4) | 63 | 63
35(6) | (5) | 35(5)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(3) | (1) | 36(1)
40(2) | (1) | 40(1)
40(5) | (2) | 40(2)
40(5) | (3) | 40(3)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
41(5) | (3) | 41(3)
42(2) | (1) | 42(1)
42(3) | (1) | 42(1)
42(4) | (3) | 42(3)
45 | 43 | 43
51(2) | (1) | 51(1)
51(3) | (1) | 51(1)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
57(1)(b) | (a) | 57(1)(a)
57(2)(b) | (a) | 57(2)(a)
58(1)(a) | 7 | Part7
58(3) | (2) | 58(2)
63(2) | (1) | 63(1)
63(4)(b) | (a) | 63(4)(a)
63(4)(c) | (a) | 63(4)(a)
63(4)(c) | (b) | 63(4)(b)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
13(5) | 66 | 66 | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Enterprise Singapore Board Act 2018. -/
noncomputable def toEnterpriseSingaporeBoardAct : Tree Ref := refs% "
2 | 3 | 3"

theorem toEnterpriseSingaporeBoardAct_checked : Checked provisions EnterpriseSingaporeBoardAct.provisions toEnterpriseSingaporeBoardAct .nil :=
  checked EnterpriseSingaporeBoardAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
2(b) | 2 | 2
2(c) | 2 | 2
3(b)(i) | 49 | 49
3(b)(ii) | 53 | 53"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

def counts : Counts := ⟨462, 141, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEnterpriseSingaporeBoardAct.size + toSecuritiesAndFuturesAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEnterpriseSingaporeBoardAct_checked
#print axioms toSecuritiesAndFuturesAct_checked

end Law.CommodityTradingAct
