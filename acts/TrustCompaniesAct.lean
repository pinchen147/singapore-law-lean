import Law
import Tables.TrustCompaniesAct
import Tables.BusinessTrustsAct
import Tables.LegalProfessionAct
import Tables.SecuritiesAndFuturesAct
import Tables.CompaniesAct
import Tables.MonetaryAuthorityOfSingaporeAct
import Tables.TrusteesAct
/-! Trust Companies Act 2005. 2020 Revised Edition. 376 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TrustCompaniesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 81 | 81
Sch2 | 3(3) | 3(3)
Sch2 | 81 | 81
Sch2:1 | 3(3) | 3(3)
Sch3 | 49 | 49
Sch3 | 81 | 81
Sch3:3(a) | 49(3) | 49(3)
Sch3:3(a) | (4) | 49(4)
Sch3:4 | 49(3) | 49(3)
Sch3:4 | (4) | 49(4)
Sch4 | 73(2) | 73(2)
Sch4 | 81 | 81
Sch4:1 | 15(1)(e) | 15(1)(e)
Sch4:2 | 80(2) | 80(2)
2(b) | 16(3) | 16(3)
2(b) | 15 | 15
2(b) | First | Sch1
2(b) | 5 | 5
2(b) | First | Sch1
2(b) | 76 | 76
3(1) | (3) | 3(3)
3(3) | (1) | 3(1)
3(3) | Second | Sch2
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
6(3) | (2) | 6(2)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
10(2)(a) | 5(3) | 5(3)
10(2)(e) | 21C(2) | 21C(2)
10(3) | (2) | 10(2)
11(2) | (1) | 11(1)
12(4) | (3) | 12(3)
12(5) | (4) | 12(4)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
13(5) | (1) | 13(1)
13(6) | (1) | 13(1)
14(2) | (1)(c) | 14(1)(c)
14(3) | (1) | 14(1)
14(4) | (1) | 14(1)
14(6) | (1) | 14(1)
15(1) | (9) | 15(9)
15(1)(e) | (a) | 15(1)(a)
15(1)(e) | (d) | 15(1)(d)
15(2) | (1)(a)(i) | 15(1)(a)(i)
15(2) | (ii) | 15(1)(a)(ii)
15(3) | (1)(b)(i) | 15(1)(b)(i)
15(3) | (ii) | 15(1)(b)(ii)
15(4) | (1)(a) | 15(1)(a)
15(4) | (b) | 15(1)(b)
15(4) | (c) | 15(1)(c)
15(5) | (1)(d) | 15(1)(d)
15(5) | (e) | 15(1)(e)
15(7) | (5) | 15(5)
15(7) | (6) | 15(6)
15(8)(a) | (2) | 15(2)
15(8)(a) | (3) | 15(3)
15(8)(b) | (4) | 15(4)
15(8)(b) | (5) | 15(5)
15(8)(c) | (6) | 15(6)
15(8)(e) | (2) | 15(2)
15(8)(e) | (3) | 15(3)
15(8)(e) | (6) | 15(6)
15(9)(a) | (6) | 15(6)
15(11) | (9) | 15(9)
15(12) | (9) | 15(9)
16(1)(c) | 17 | 17
16(4) | (3) | 16(3)
16(4)(c)(v) | (ii) | 16(4)(c)(ii)
16(4)(c)(v) | (iii) | 16(4)(c)(iii)
16(4)(c)(v) | (iv) | 16(4)(c)(iv)
16(5) | (4)(c) | 16(4)(c)
17(1) | 16(1) | 16(1)
17(3) | (2) | 17(2)
18(1) | 16 | 16
18(1)(a) | 17(2) | 17(2)
18(1)(d) | 17 | 17
18(1)(e) | 17 | 17
20(1) | 16(1) | 16(1)
20(1) | 18(3) | 18(3)
20(1) | 19 | 19
20(1) | 17(2) | 17(2)
20(2) | 16(1) | 16(1)
20(3) | 16(1) | 16(1)
20(3)(a) | 16(4)(a) | 16(4)(a)
20(3)(a) | 16(4)(c)(i) | 16(4)(c)(i)
20(4) | (2) | 20(2)
20(4) | (3) | 20(3)
20(4) | 16(1) | 16(1)
21(2) | (1) | 21(1)
21A(a) | 21C | 21C
21A(b) | 21C | 21C
21A(b) | 21C | 21C
21A(b) | 21C | 21C
21B(2) | (1) | 21B(1)
21C(1) | (2) | 21C(2)
21C(2) | (1) | 21C(1)
21C(2) | (3) | 21C(3)
21C(3) | (2) | 21C(2)
21C(5) | (2) | 21C(2)
21C(5) | 10(2)(e) | 10(2)(e)
21C(5)(b) | (2) | 21C(2)
21C(7) | (2)(a) | 21C(2)(a)
21D(3)(a) | 21C(1)(c)(i) | 21C(1)(c)(i)
21D(6) | (4) | 21D(4)
21D(6) | (5) | 21D(5)
21D(7) | (4) | 21D(4)
21D(7) | (6) | 21D(6)
21D(8) | (5) | 21D(5)
21D(9)(a)(i) | (ii) | 21D(9)(a)(ii)
21D(9)(a)(ii) | (i) | 21D(9)(a)(i)
21D(9)(a)(ii) | (ii) | 21D(9)(a)(ii)
21D(10) | (7) | 21D(7)
21D(10) | (8) | 21D(8)
21E(1)(b) | 21C(1)(c)(i) | 21C(1)(c)(i)
21E(3)(a)(ii) | 21C(1)(c)(i) | 21C(1)(c)(i)
21F(2)(a) | (1)(b) | 21F(1)(b)
21F(2)(b) | (1)(b) | 21F(1)(b)
21G(1)(b) | 73 | 73
21I(2) | (1) | 21I(1)
21I(3) | (1)(a) | 21I(1)(a)
21I(5) | (4) | 21I(4)
21I(6) | (4) | 21I(4)
21I(8)(a) | (7) | 21I(7)
21I(8)(b) | (7) | 21I(7)
21I(9) | (7) | 21I(7)
21I(9) | (8) | 21I(8)
21J(2) | (1) | 21J(1)
21J(2)(b) | 21I(1)(a) | 21I(1)(a)
21J(2)(d) | (a) | 21J(2)(a)
21J(2)(e) | (a) | 21J(2)(a)
21J(2)(e) | (d) | 21J(2)(d)
21J(2)(f) | (a) | 21J(2)(a)
21J(2)(f) | (c) | 21J(2)(c)
21J(4) | 21I(1)(a) | 21I(1)(a)
21J(8) | (7) | 21J(7)
21J(9) | (10) | 21J(10)
21J(9) | (7) | 21J(7)
21J(10) | (7) | 21J(7)
21J(11) | (7) | 21J(7)
21J(13) | (12) | 21J(12)
23(1) | (3) | 23(3)
23(2) | (3) | 23(3)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(5) | (4) | 23(4)
24(2) | (3) | 24(3)
26(2) | (1) | 26(1)
27(2) | (1) | 27(1)
28(6) | 82(1) | 82(1)
28(7) | (1) | 28(1)
28(7) | (2) | 28(2)
28(7) | (4) | 28(4)
28(7) | (6) | 28(6)
28(8) | (5) | 28(5)
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(1)(b) | (2) | 30(2)
30(2) | (1) | 30(1)
30(4) | (1) | 30(1)
30(4) | (3) | 30(3)
30(5) | (2) | 30(2)
31(2) | (1) | 31(1)
32(1)(a) | 31 | 31
32(1)(b) | 31 | 31
32(1)(b) | 36 | 36
32(2) | (1) | 32(1)
32(3) | (2) | 32(2)
32(4) | (1) | 32(1)
32(5) | (4) | 32(4)
33(2) | (1) | 33(1)
33(2)(a) | (1)(a) | 33(1)(a)
33(2)(b) | (1)(b) | 33(1)(b)
34(2) | (1) | 34(1)
35(1) | 32 | 32
35(1) | 36 | 36
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
36(1)(d) | (b) | 36(1)(b)
36(1)(d) | (c) | 36(1)(c)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(4) | (2) | 36(2)
37(1)(b) | 31(1) | 31(1)
37(1)(b) | 32(4) | 32(4)
37(1)(b) | 36(1)(d) | 36(1)(d)
37(2) | (1) | 37(1)
39(2) | (1) | 39(1)
39(3) | (2) | 39(2)
40(2)(c)(iii)(A) | (4) | 40(4)
40(4) | 8 | Part8
40(6) | (2) | 40(2)
40(6) | (5) | 40(5)
41(5) | 46 | 46
43(1) | 42 | 42
43(2) | (1) | 43(1)
43(2) | 42 | 42
43(3) | (1) | 43(1)
43(3) | (2) | 43(2)
44(1)(a) | 42 | 42
44(1)(b) | 43 | 43
44(1)(c) | (6) | 44(6)
44(2) | (1)(a) | 44(1)(a)
44(3) | (1)(b) | 44(1)(b)
44(3)(c)(i) | (5) | 44(5)
44(4) | (1)(b) | 44(1)(b)
44(5) | 8 | Part8
44(5) | (1)(b) | 44(1)(b)
44(6) | (1)(b)(ii) | 44(1)(b)(ii)
44(6) | (1)(b) | 44(1)(b)
44(7) | (1)(a) | 44(1)(a)
44(7) | (b) | 44(1)(b)
44(7) | (1)(b) | 44(1)(b)
44(7) | (6) | 44(6)
44(7)(a) | (1)(a) | 44(1)(a)
45 | 42 | 42
46(1) | 42 | 42
46(1) | 44(7) | 44(7)
46(1) | 45 | 45
46(2) | 42 | 42
46(2) | 44(7) | 44(7)
46(2) | 45 | 45
46(3) | (2) | 46(2)
46(5) | 42 | 42
46(5) | 44 | 44
46(5) | 45 | 45
46(5) | 43 | 43
46(6) | 43 | 43
47(1)(c) | (2) | 47(2)
47(3) | (2) | 47(2)
47(4) | (1) | 47(1)
47(5) | 49(1) | 49(1)
47(6) | 48 | 48
48(1)(a) | 40 | 40
48(1)(a) | 41 | 41
48(1)(b) | 47 | 47
48(1)(b) | (2) | 48(2)
48(2) | (1) | 48(1)
48(3) | (2)(d) | 48(2)(d)
48(4) | (1) | 48(1)
48(5) | (1) | 48(1)
48(5) | (3) | 48(3)
48(6) | (1) | 48(1)
48(8) | (7) | 48(7)
49(2) | Third | Sch3
49(3) | 1 | Sch3:Part1
49(3) | Third | Sch3
49(4) | (3) | 49(3)
49(5) | 2 | Sch3:Part2
49(5) | Third | Sch3
49(6) | (1) | 49(1)
49(6) | (5) | 49(5)
49(7) | Third | Sch3
49(7)(a) | Third | Sch3
49(7)(b) | 2 | Sch3:Part2
49(7)(b) | Third | Sch3
49(8) | Third | Sch3
49(9) | 40 | 40
49(9) | 41 | 41
49(10) | (9) | 49(9)
49(10) | 30(3) | 30(3)
51(3) | (2) | 51(2)
51(4) | (3) | 51(3)
52(1) | 51 | 51
54(2) | (1) | 54(1)
56(1) | (2) | 56(2)
58(1) | (2) | 58(2)
59(3) | (1) | 59(1)
59(3) | (2) | 59(2)
60(2) | (1) | 60(1)
62(2) | (1) | 62(1)
62(4) | (1) | 62(1)
62(4) | (3) | 62(3)
64(2) | (1) | 64(1)
65(2) | (1) | 65(1)
65(3) | (1) | 65(1)
67(1) | (2) | 67(2)
67(1) | (3) | 67(3)
67(2) | (1) | 67(1)
67(2)(a) | 7(3) | 7(3)
67(2)(a) | 11(2) | 11(2)
67(2)(a) | 13(6) | 13(6)
67(2)(a) | 14(6) | 14(6)
67(2)(a) | 21(2) | 21(2)
67(2)(a) | 28(7) | 28(7)
67(2)(a) | (8) | 28(8)
67(2)(a) | 29(3) | 29(3)
67(2)(a) | 30(4) | 30(4)
67(2)(a) | (5) | 30(5)
67(2)(a) | 47(6) | 47(6)
67(2)(a) | 48(5)(b) | 48(5)(b)
67(2)(a) | 49(6)(b) | 49(6)(b)
67(2)(b) | (1) | 67(1)
67(3) | 64 | 64
67(3) | (1) | 67(1)
69(3) | (1) | 69(1)
69(3) | (2) | 69(2)
69(5) | (1) | 69(1)
69(5) | (2) | 69(2)
70(1) | 82(1) | 82(1)
70(2) | (1) | 70(1)
72(2)(a)(iv) | 74 | 74
72(2)(c) | 64 | 64
72(2)(c) | 65(1) | 65(1)
73(1) | (2) | 73(2)
73(2) | Fourth | Sch4
73(3) | (1) | 73(1)
74(4) | (3) | 74(3)
75(1)(a)(iii) | 80 | 80
75(2) | (1) | 75(1)
75(2)(a) | (1) | 75(1)
75(2)(b) | (1) | 75(1)
75(2)(c)(ii) | (1) | 75(1)
75(2)(d)(ii) | (1) | 75(1)
75(2)(e) | (1) | 75(1)
75(2)(f) | (1) | 75(1)
76(1)(d) | (a) | 76(1)(a)
76(1)(d) | (b) | 76(1)(b)
76(1)(d) | (c) | 76(1)(c)
76(2) | (1) | 76(1)
76(3) | (1) | 76(1)
76(4) | (1) | 76(1)
76(5) | (1) | 76(1)
77(2) | (1) | 77(1)
77(3) | (1) | 77(1)
77(4) | (3) | 77(3)
78(3) | (1) | 78(1)
78(3) | (2) | 78(2)
78(3) | (1) | 78(1)
78(7) | (1) | 78(1)
78(8) | (2) | 78(2)
78(10) | (6) | 78(6)
79(2) | (1) | 79(1)
80(3) | (2) | 80(2)
80(4) | (1) | 80(1)
80(4) | (3)(a) | 80(3)(a)
81(2) | (1) | 81(1)
81(3) | (1) | 81(1)
82(2) | (1) | 82(1)
82(2)(c) | 80 | 80"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
Sch2:2 | 2 | 2
Sch2:2 | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
2 | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
2 | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)
2(b) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4(1) | 4(1)
2(b) | 4 | Part4Div4
2(b) | 4 | Part4
5(1)(b) | 2 | Part11Div2
5(1)(b) | 11 | Part11
14(1)(g) | 152 | 152
16(4)(a)(i) | 7(6) | 7(6)
16(4)(a)(i) | (10) | 7(10)
16(4)(a)(ii) | 7(6) | 7(6)
16(4)(a)(ii) | (10) | 7(10)
16(5) | 5 | 5
21H | 4(1) | 4(1)
79(2)(b) | 366(1) | 366(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Monetary Authority of Singapore Act 1970. -/
noncomputable def toMonetaryAuthorityOfSingaporeAct : Tree Ref := refs% "
10(2)(e) | 2 | Part4BDiv2
10(2)(e) | 3 | Part4BDiv3
10(2)(e) | 4 | Part4BDiv4
10(2)(e) | 4A | Part4BDiv4A
10(2)(e) | 4B | Part4B
47(6)(a) | 152 | 152"

theorem toMonetaryAuthorityOfSingaporeAct_checked : Checked provisions MonetaryAuthorityOfSingaporeAct.provisions toMonetaryAuthorityOfSingaporeAct .nil :=
  checked MonetaryAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
60(1)(a) | 62 | 62"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

def counts : Counts := ⟨890, 376, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBusinessTrustsAct.size + toLegalProfessionAct.size + toSecuritiesAndFuturesAct.size + toCompaniesAct.size + toMonetaryAuthorityOfSingaporeAct.size + toTrusteesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toMonetaryAuthorityOfSingaporeAct_checked
#print axioms toTrusteesAct_checked

end Law.TrustCompaniesAct
