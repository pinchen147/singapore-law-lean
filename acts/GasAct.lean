import Law
import Tables.GasAct
import Tables.CompaniesAct
import Tables.ElectricityAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.BusinessTrustsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Gas Act 2001. 2020 Revised Edition. 433 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GasAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 84 | 84
2 | 3(2) | 3(2)
2 | 62 | 62
2(d) | 6(1)(a) | 6(1)(a)
2(d) | 8 | 8
2(d) | 7(3)(h) | 7(3)(h)
2(d) | 7(3) | 7(3)
2(d) | 61B | 61B
2(d) | 7(3)(d) | 7(3)(d)
2(d) | 11(1) | 11(1)
2(d) | 7(3)(c) | 7(3)(c)
2(d) | 7(3)(b) | 7(3)(b)
2(d) | 7(3)(a) | 7(3)(a)
2(d) | 12(3) | 12(3)
2(d) | 7(3)(f) | 7(3)(f)
2(d) | 7(3)(e) | 7(3)(e)
2(d) | 62 | 62
2(d) | 7(3)(g) | 7(3)(g)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(4)(a) | (1) | 4(1)
4(4)(b) | (1) | 4(1)
4(5) | (1) | 4(1)
4(6) | (5) | 4(5)
4(7) | (1) | 4(1)
4(8) | (1) | 4(1)
4(8) | (7) | 4(7)
4(10) | (9) | 4(9)
5(1)(a) | 9 | Part9
5(2)(b)(ii) | (i) | 5(2)(b)(i)
5(2)(c) | (3) | 5(3)
5(3) | (2)(b) | 5(2)(b)
5(3) | 93(1)(a) | 93(1)(a)
5(4) | (2) | 5(2)
5(5) | (2)(a) | 5(2)(a)
6(1) | (2) | 6(2)
6(1) | (3) | 6(3)
6(1) | (4) | 6(4)
6(1)(i) | 8 | 8
6(3)(b) | (1)(e)(ii) | 6(1)(e)(ii)
6(4)(b) | (1)(e)(ii) | 6(1)(e)(ii)
6(5) | (1)(i) | 6(1)(i)
6(6) | (1) | 6(1)
7(2)(e) | 8 | 8
7(2)(f) | 3 | 3
7(3)(a) | 6(1)(a) | 6(1)(a)
7(3)(b) | 6(1)(b) | 6(1)(b)
7(3)(c) | 6(1)(c) | 6(1)(c)
7(3)(d) | 6(1)(d) | 6(1)(d)
7(3)(e) | 6(1)(e) | 6(1)(e)
7(3)(f) | 6(1)(f) | 6(1)(f)
7(3)(g) | 6(1)(g) | 6(1)(g)
7(3)(h) | 6(1)(h) | 6(1)(h)
7(3)(i) | (i) | 6(1)(i)
7(3)(i) | 6(1) | 6(1)
7(4) | 6(1)(a)(i) | 6(1)(a)(i)
7(10) | 6(3) | 6(3)
7(10) | (4) | 6(4)
8(1) | 6(1) | 6(1)
8(2) | (1)(b) | 8(1)(b)
9(1) | 3 | 3
9(2) | (1) | 9(1)
9(3) | (1) | 9(1)
9(4) | (1) | 9(1)
9(5) | (1) | 9(1)
9(6) | (1) | 9(1)
9(7) | (1) | 9(1)
11(2) | (1) | 11(1)
12(2) | (1) | 12(1)
14(2) | 3 | 3
15(2) | (1) | 15(1)
16(1) | (d) | 15(1)(d)
16(1) | 15(1) | 15(1)
16(1) | (2) | 16(2)
16(2)(a) | 15(1)(d) | 15(1)(d)
16(2)(b) | 17 | 17
16(2)(b) | 85(8) | 85(8)
17 | 16(1) | 16(1)
17 | 10 | Part10
18(1)(d) | 19 | 19
18(2) | (1)(c) | 18(1)(c)
18(2) | (d) | 18(1)(d)
18(2) | 19 | 19
19 | (a) | 19(a)
21(1)(b) | (a) | 21(1)(a)
22(2) | (1) | 22(1)
22(4) | (1) | 22(1)
23(1) | 22(1) | 22(1)
24 | 22 | 22
25(1) | 38 | 38
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3) | (4) | 26(4)
26(3) | (5) | 26(5)
26(4) | (3) | 26(3)
26(5) | (3) | 26(3)
26(7) | (6) | 26(6)
27(1)(b) | (1)(a) | 27(1)(a)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(5) | (1) | 27(1)
27(6) | (5) | 27(5)
27(7) | (6) | 27(6)
27(7) | (5) | 27(5)
27(8) | (6) | 27(6)
27(9) | (10) | 27(10)
27(9) | (5) | 27(5)
27(11) | (1) | 27(1)
27(12) | (1) | 27(1)
27(13) | (1) | 27(1)
27(14) | (1) | 27(1)
27(15) | (1) | 27(1)
28(1) | 27 | 27
28(2) | (1) | 28(1)
29(2) | (1) | 29(1)
29(4)(a) | (3) | 29(3)
29(4)(b) | (3) | 29(3)
30(2) | (1) | 30(1)
30(4) | (3) | 30(3)
31(3)(a) | (1) | 31(1)
31(4) | (1) | 31(1)
32(2) | (1)(a) | 32(1)(a)
32(3) | (1) | 32(1)
32(4) | (1)(a) | 32(1)(a)
32(5) | (1) | 32(1)
32(5A) | (1) | 32(1)
32(6) | (5) | 32(5)
32(7) | (1) | 32(1)
32(7) | (3) | 32(3)
32(7) | (6) | 32(6)
32(8) | (9) | 32(9)
32(8) | (7) | 32(7)
32(8)(a) | (1) | 32(1)
32(8)(a) | (3) | 32(3)
32(9) | (7) | 32(7)
32A(1)(c) | (a) | 32A(1)(a)
32A(1)(c) | (b) | 32A(1)(b)
32A(4) | (1)(a) | 32A(1)(a)
32A(4) | (b) | 32A(1)(b)
32A(5) | (1)(a) | 32A(1)(a)
32A(5) | (b) | 32A(1)(b)
33(1) | 34(1) | 34(1)
33(1)(a) | (2) | 33(2)
33(2) | (1)(a) | 33(1)(a)
33(3) | 34 | 34
33(3) | (2)(c) | 33(2)(c)
34(1) | (2) | 34(2)
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
34(5) | (1) | 34(1)
35(1) | 34(1)(a) | 34(1)(a)
35(2) | 34(1)(c) | 34(1)(c)
38(1) | (8) | 38(8)
38(3) | (2) | 38(2)
38(4) | (2) | 38(2)
38(5) | (4) | 38(4)
38(12) | (11) | 38(11)
38A(1)(b) | (a) | 38A(1)(a)
38A(1)(b) | (b) | 38A(1)(b)
38A(2) | (1) | 38A(1)
38A(2) | (a) | 38A(1)(a)
38A(2) | (b) | 38A(1)(b)
38A(2)(b) | (a) | 38A(1)(a)
38A(2)(b) | (b) | 38A(1)(b)
38A(2)(b) | (1) | 38A(1)
38A(6) | (5) | 38A(5)
39(2) | (1) | 39(1)
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
46(1)(b) | (3) | 46(3)
46(1)(b) | (4) | 46(4)
46(2)(b) | (3) | 46(3)
46(4)(b) | (3) | 46(3)
46(5) | (3) | 46(3)
46(5) | (4) | 46(4)
47(1)(e) | (b) | 47(1)(b)
47(1)(e) | (c) | 47(1)(c)
47(1)(e) | (d) | 47(1)(d)
47(2) | (1)(a) | 47(1)(a)
47(2) | (b) | 47(1)(b)
47(2) | (c) | 47(1)(c)
47(2) | (d) | 47(1)(d)
47(2) | (e) | 47(1)(e)
47(2)(a)(ii)(A) | (1)(a) | 47(1)(a)
47(2)(a)(ii)(A) | (b) | 47(1)(b)
47(2)(a)(ii)(A) | (1)(e) | 47(1)(e)
47(2)(a)(ii)(B) | (1)(c) | 47(1)(c)
47(2)(a)(ii)(B) | (d) | 47(1)(d)
47(2)(a)(ii)(B) | (e) | 47(1)(e)
47(3) | (2)(a)(ii) | 47(2)(a)(ii)
47(4) | (1)(c) | 47(1)(c)
47(4) | (e) | 47(1)(e)
47(4) | (1)(c) | 47(1)(c)
47(5) | (1) | 47(1)
48(1) | 47 | 47
48(2)(a) | 49(1) | 49(1)
48(3) | (1) | 48(1)
48(3) | (2) | 48(2)
48(6) | (1) | 48(1)
48(6) | (2) | 48(2)
50(2) | (3) | 50(3)
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
50(3) | (2)(b) | 50(2)(b)
50(3) | (2)(b) | 50(2)(b)
50(5) | (1) | 50(1)
54(1) | 60 | 60
54(1)(a) | 29 | 29
54(2) | 60 | 60
55(2) | 60 | 60
56(1) | 53 | 53
56(1) | 65 | 65
56(2) | 60 | 60
58(1) | 60 | 60
58(2) | (1) | 58(1)
59 | 60 | 60
60(1)(a) | (3) | 60(3)
60(3) | (1)(a) | 60(1)(a)
60(4) | (1)(a) | 60(1)(a)
61(1)(b) | 53 | 53
61(3) | (2) | 61(2)
61(5) | 96 | 96
61(5)(b) | (a) | 61(5)(a)
61B(3) | (2) | 61B(2)
61B(3)(a) | (2)(a) | 61B(2)(a)
61B(3)(b) | 3(3) | 3(3)
61C(1) | 61B | 61B
61C(2) | (1) | 61C(1)
61F(2) | (1) | 61F(1)
61F(3) | (1) | 61F(1)
62(2) | (1) | 62(1)
62(3) | (1) | 62(1)
62(3) | (2) | 62(2)
62(6) | (7) | 62(7)
63(1)(c) | 3(3) | 3(3)
63(2) | (1) | 63(1)
63A(b) | 63CA | 63CA
63A(d) | 63CA | 63CA
63A(c) | 63H | 63H
63B(2) | (1) | 63B(1)
63C(1) | 63B(3) | 63B(3)
63C(2) | 63B(4) | 63B(4)
63C(3) | 9 | Part9
63CA(1) | 96 | 96
63CA(1) | 63B | 63B
63CA(1) | 63C | 63C
63CA(2) | (1) | 63CA(1)
63CA(2)(c) | 63B(4) | 63B(4)
63CA(2)(d) | 63A | 63A
63CA(2)(d) | 63E | 63E
63CA(2)(d) | 63G | 63G
63CA(2)(e) | 63B | 63B
63D(b) | 63B(1) | 63B(1)
63D(b) | (3) | 63B(3)
63D(b) | (4) | 63B(4)
63E(1) | (2) | 63E(2)
63E(1)(a) | 63B(3) | 63B(3)
63E(1)(a) | (4) | 63B(4)
63E(1)(b) | 63B(3) | 63B(3)
63E(1)(b) | 63B(3) | 63B(3)
63E(1)(b) | 63D | 63D
63E(1)(c) | 63B(4) | 63B(4)
63E(1)(c) | 63B(4) | 63B(4)
63E(1)(c) | 63D | 63D
63E(1)(c) | 63B(4) | 63B(4)
63E(1)(d) | 63B(3) | 63B(3)
63E(1)(d) | (4) | 63B(4)
63E(1)(e) | 63B(3) | 63B(3)
63E(1)(e) | (4) | 63B(4)
63E(1)(f) | 63C | 63C
63E(1)(f) | 63D | 63D
63E(2)(b) | 63F | 63F
63E(3) | 63B(4) | 63B(4)
63E(4) | (2) | 63E(2)
63E(4) | (3) | 63E(3)
63E(5) | (4) | 63E(4)
63F(1) | 63E | 63E
63F(2) | 63E(2)(b) | 63E(2)(b)
63F(2) | (c) | 63E(2)(c)
63G(1) | 63B(1) | 63B(1)
63G(1) | (3) | 63B(3)
63G(1) | (4) | 63B(4)
63G(1) | 63E(6) | 63E(6)
63G(2) | 63B(3) | 63B(3)
63G(2)(a) | 63B(3) | 63B(3)
63G(2)(b) | 63B(3) | 63B(3)
63G(3) | 63B(3) | 63B(3)
63G(4) | (2) | 63G(2)
63G(4) | (3) | 63G(3)
63G(4) | 63B(1) | 63B(1)
63G(4) | (3) | 63B(3)
63G(4) | 63B(1) | 63B(1)
63G(4) | (3) | 63B(3)
63H(2) | (1) | 63H(1)
65(2)(b) | (1)(b) | 65(1)(b)
65(3) | (2)(a) | 65(2)(a)
65(4) | (2)(b) | 65(2)(b)
65(5) | (1) | 65(1)
65(6) | (5)(b) | 65(5)(b)
65(7) | (5) | 65(5)
65(7) | (6) | 65(6)
66(2) | (1) | 66(1)
66(3) | (2) | 66(2)
68B(1) | (2) | 68B(2)
68B(2) | (1) | 68B(1)
68B(3) | (2) | 68B(2)
68B(3)(d) | 68D | 68D
68B(5)(b) | 19 | 19
68C(2) | (1) | 68C(1)
68C(3) | 5 | 5
68C(3) | 4 | 4
68D(1)(a) | 68B | 68B
68D(1)(b) | 68B | 68B
68D(1)(b)(vi)(A) | 68B | 68B
68D(1)(b)(vi)(B) | (A) | 68D(1)(b)(vi)(A)
68E(1) | 68D | 68D
68F | 68D | 68D
69(1) | 71 | 71
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
69(4) | 71 | 71
69(4) | (1) | 69(1)
69(6) | (1) | 69(1)
70(1) | 71 | 71
71(1) | 69(1) | 69(1)
71(1) | 70(1) | 70(1)
71(2) | (1) | 71(1)
71(3) | (1) | 71(1)
71(5)(a) | (1) | 71(1)
72(a) | 69(1) | 69(1)
72(a) | 70(1) | 70(1)
72(b) | (a) | 72(a)
72A(2) | (1) | 72A(1)
72A(3) | (1) | 72A(1)
73 | 69(1) | 69(1)
73 | 70(1) | 70(1)
74(1) | 73 | 73
74(2) | (1) | 74(1)
74(2)(b) | 80 | 80
74(2)(b) | 81 | 81
74(2)(b) | 82 | 82
74(5) | (1) | 74(1)
75(1)(a) | 74 | 74
75(1)(b)(i) | 74 | 74
75(2)(b) | (1) | 75(1)
75(2)(d) | (c)(i) | 75(2)(c)(i)
75(3) | (1)(b) | 75(1)(b)
75(3) | (2) | 75(2)
75(8) | (2)(c) | 75(2)(c)
77 | 73 | 73
77 | 69(1) | 69(1)
77 | 70(1) | 70(1)
77 | 78 | 78
78(1) | 69(1) | 69(1)
78(1) | 70(1) | 70(1)
78(2) | (1) | 78(1)
78(2)(a) | 69(1) | 69(1)
78(2)(a)(ii) | 69(2)(f) | 69(2)(f)
78(2)(b) | 70(1) | 70(1)
78(3) | (2)(a)(ii) | 78(2)(a)(ii)
78(4) | (3) | 78(3)
78(5) | 79 | 79
78(5) | 10 | Part10
78(6) | (5) | 78(5)
80(1) | 74 | 74
80(1) | 75 | 75
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(4) | 74 | 74
80(5) | 75 | 75
81 | 74 | 74
81 | 75 | 75
83(1)(a) | 16 | 16
83(1)(b) | 9 | Part9
83(2)(a) | 16 | 16
83(2)(b) | 9 | Part9
85(9) | 9 | Part9
85(10) | 93(3) | 93(3)
86(2) | (3) | 86(3)
86(2)(a) | 3 | Part3
86(2)(b) | 38(8) | 38(8)
86(2)(d) | 71 | 71
86(2)(e) | 94 | 94
87(2) | (1) | 87(1)
87(3) | (2) | 87(2)
87(4) | (2) | 87(2)
92A | 92 | 92
93(1)(a) | 27(12) | 27(12)
93(2) | (1) | 93(1)
94 | 6 | 6
94 | 10 | 10
94 | 63B | 63B
95(2) | (1) | 95(1)
96(2) | (1) | 96(1)
96(2)(u) | 24 | 24
96(5) | (2)(v) | 96(2)(v)
98(2) | (1) | 98(1)
98(4) | (1) | 98(1)
98(4) | 99 | 99
98(5) | (1) | 98(1)
99(1) | 98(1) | 98(1)
99(2) | (1) | 99(1)
99(2) | (1) | 99(1)
99(2) | 98(1) | 98(1)
99(3) | (2) | 99(2)
99(3) | 98 | 98
99(3) | 98(1) | 98(1)
101(5) | (4) | 101(4)
101(6) | (2) | 101(2)
101(6) | (4) | 101(4)
101(7) | 98(1) | 98(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(b) | 4(1) | 4(1)
34(7)(e) | 210 | 210
34(8)(b) | 210 | 210
63A(b) | 4(1) | 4(1)
78(7) | 76D(14) | 76D(14)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Electricity Act 2001. -/
noncomputable def toElectricityAct : Tree Ref := refs% "
7(6)(b) | 9(1)(a) | 9(1)(a)
7(6)(b) | (d) | 9(1)(d)
7(6)(b) | (e) | 9(1)(e)
7(6)(b) | (g) | 9(1)(g)"

theorem toElectricityAct_checked : Checked provisions ElectricityAct.provisions toElectricityAct .nil :=
  checked ElectricityAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
33(3) | 7 | Part7
34(6) | 125(2) | 125(2)
34(7)(b) | 7 | Part7
34(7)(e) | 71 | 71
34(8)(b) | 71 | 71"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
63A(b) | 2 | 2
63A(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
63A(d) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
12(6) | 100 | earlierVersion
38A(2)(a) | (1)(b) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1203, 431, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCompaniesAct.size + toElectricityAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toBusinessTrustsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCompaniesAct_checked
#print axioms toElectricityAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.GasAct
