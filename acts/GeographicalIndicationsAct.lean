import Law
import Tables.GeographicalIndicationsAct
import Tables.SupremeCourtOfJudicatureAct
import Tables.RegulationOfImportsAndExportsAct
import Tables.CustomsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Geographical Indications Act 2014. 2020 Revised Edition. 249 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.GeographicalIndicationsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4(6) | 4(6)
Sch | 32(2)(b) | 32(2)(b)
Sch | 40(1) | 40(1)
Sch | (2) | 40(2)
Sch | (3) | 40(3)
Sch | 41(1)(b) | 41(1)(b)
1(2) | 6 | Part6
2(1) | 39 | 39
2(1)(a) | 48 | 48
2(1)(b) | 39 | 39
2(1)(c) | 41(5)(b) | 41(5)(b)
2(1)(c) | 83 | 83
2(1)(a) | 21 | 21
2(1)(b) | 48 | 48
2(1)(b) | 17 | 17
2(1)(b) | 19 | 19
3(1) | (2) | 3(2)
3(1) | 48 | 48
3(2) | 4(6) | 4(6)
3(2) | (9) | 4(9)
3(2) | 75 | 75
3(2) | 76 | 76
3(2) | 79 | 79
3(2) | 2 | Part3Div2
3(2) | 3 | Part3
3(2) | 2 | Part5Div2
3(2) | 5 | Part5
3(2) | 6 | Part6
4(3) | (2) | 4(2)
4(4) | (2) | 4(2)
4(5) | (2)(c) | 4(2)(c)
4(5) | (d) | 4(2)(d)
4(6) | the Schedule | Sch
4(7) | (6) | 4(6)
4(8) | (6) | 4(6)
4(9) | (6) | 4(6)
5 | 4 | 4
6(1) | 4 | 4
6(1) | 5 | 5
6(1)(a) | 4 | 4
6(1)(b)(iii) | 4 | 4
6(1)(c)(i) | (b) | 6(1)(b)
6(1)(c)(ii) | (b) | 6(1)(b)
6(2) | 7 | 7
6(3) | 7 | 7
7(1) | 6 | 6
7(2)(a) | 4 | 4
7(4)(a) | (3) | 7(3)
8(1) | 4 | 4
8(3) | (2) | 8(2)
8(3) | 4 | 4
8(4) | 4 | 4
9 | 4 | 4
10(1) | 4 | 4
10(2) | 42(2) | 42(2)
10(3) | (2) | 10(2)
11 | 4 | 4
12(1) | 4 | 4
12(2) | 4 | 4
12(3) | (1) | 12(1)
13 | 4 | 4
14(1) | 4 | 4
14(2) | (1) | 14(1)
15 | 4 | 4
16(1) | 4 | 4
16(2) | 4 | 4
16(3) | 4 | 4
16(3)(b) | 4 | 4
16(4) | (1) | 16(1)
17(2) | 18 | 18
18(3) | (1) | 18(1)
23(2) | (1) | 23(1)
24(c) | (b) | 24(b)
27(a) | 45 | 45
27(b) | 46 | 46
27(c) | 52 | 52
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(2) | (1) | 30(1)
32(1) | (2) | 32(2)
32(2)(a) | 22 | 22
32(2)(b) | 40(2) | 40(2)
32(2)(b) | the Schedule | Sch
32(2)(d) | 42(2) | 42(2)
32(2)(e) | 46(6) | 46(6)
32(2)(f) | 52 | 52
32(4) | (3) | 32(3)
35(3) | (1) | 35(1)
35(3) | (2) | 35(2)
38(b) | (a) | 38(a)
39(4)(a) | (1) | 39(1)
39(4)(b) | (3) | 39(3)
39(4)(c) | 38 | 38
40(1) | the Schedule | Sch
40(2) | the Schedule | Sch
40(3) | the Schedule | Sch
41(1)(a) | 2 | 2
41(1)(b) | the Schedule | Sch
41(2) | (1)(e) | 41(1)(e)
41(3) | 42 | 42
41(4) | (7) | 41(7)
41(4)(b) | (5) | 41(5)
41(5) | (4)(b) | 41(4)(b)
41(6) | (7) | 41(7)
41(7) | (4) | 41(4)
41(7) | (6) | 41(6)
41(7) | (4) | 41(4)
41(7) | (6) | 41(6)
41(7)(b) | 45(2) | 45(2)
42(2) | (1) | 42(1)
42(3) | (2) | 42(2)
42(4) | (3)(c) | 42(3)(c)
42(5) | (2) | 42(2)
43(2) | (1) | 43(1)
43(4) | (3) | 43(3)
43(5) | (3) | 43(3)
43(7)(b) | (a) | 43(7)(a)
44(2) | (1) | 44(1)
46(1) | (4) | 46(4)
46(1) | 45 | 45
46(1) | 48 | 48
46(2) | (1) | 46(1)
46(2)(a) | 3 | Part3
46(2)(b) | (1)(b) | 46(1)(b)
46(4) | (1) | 46(1)
46(4)(b) | 11(a) | 11(a)
46(4)(b) | (b) | 11(b)
46(4)(b) | (c) | 11(c)
46(4)(b) | 15 | 15
46(6) | (7) | 46(7)
46(6) | (2) | 46(2)
46(7) | 48 | 48
46(8) | (6) | 46(6)
46(9) | (6) | 46(6)
48(1)(a) | 45(2) | 45(2)
48(2) | (1) | 48(1)
48(4) | 4 | 4
48A(1) | (4) | 48A(4)
48A(1) | 48 | 48
48A(2) | (1) | 48A(1)
48A(2)(a) | 3 | Part3
48A(2)(b) | (1)(b) | 48A(1)(b)
48A(4) | (1) | 48A(1)
48A(4)(b) | 11(a) | 11(a)
48A(4)(b) | (b) | 11(b)
48A(4)(b) | (c) | 11(c)
48A(4)(b) | 15 | 15
48A(5) | (2) | 48A(2)
48A(6) | (5) | 48A(5)
48A(7) | (5) | 48A(5)
49(1) | 48(1) | 48(1)
49(2)(b) | 43 | 43
50(2) | 51 | 51
51(5) | (2) | 51(2)
52(1)(b) | (2) | 52(2)
52(2) | (1)(b) | 52(1)(b)
52(2)(a) | 41 | 41
52(3) | (1)(b) | 52(1)(b)
52(4)(a) | (1)(a) | 52(1)(a)
52(5) | (1)(a) | 52(1)(a)
52(6) | (2)(a) | 52(2)(a)
52(6) | (b) | 52(2)(b)
52(7) | (2)(c) | 52(2)(c)
52(7) | (d) | 52(2)(d)
52(7) | (e) | 52(2)(e)
53(2)(a) | 38 | 38
55(b) | 56 | 56
55(b) | 67 | 67
55(b) | 4 | 4
55(b) | 56(1) | 56(1)
55(a) | 59 | 59
55(b) | 59 | 59
56(2) | (1) | 56(1)
56(3) | (1) | 56(1)
56(4)(a) | (1) | 56(1)
57 | 56 | 56
57(b) | 62(2) | 62(2)
57(b) | 63(6) | 63(6)
59(1) | 56 | 56
59(2) | (1) | 59(1)
59(3) | (2)(a) | 59(2)(a)
59(4) | (2)(a) | 59(2)(a)
59(5) | (2)(a) | 59(2)(a)
59(6) | (7) | 59(7)
59(6)(a) | (5) | 59(5)
59(7) | (5) | 59(5)
61(4) | 64 | 64
62(1) | 56(1) | 56(1)
63(4) | (3)(a) | 63(3)(a)
63(5) | (3) | 63(3)
63(6)(a) | 4 | 4
64 | 61 | 61
64 | 63(3) | 63(3)
66(1) | 57 | 57
66(2) | (1) | 66(1)
67(1) | 56(4) | 56(4)
67(2) | (1) | 67(1)
67(2)(b) | (5) | 67(5)
67(4) | (3) | 67(3)
67(5)(a) | 56(1) | 56(1)
67(5)(b) | 56(2) | 56(2)
67(5)(c) | 57 | 57
68(1) | 56 | 56
68(1) | 67 | 67
69(1) | 56 | 56
69(1) | 67 | 67
69(2) | (1) | 69(1)
69(3) | (1) | 69(1)
69(3) | (2) | 69(2)
69(4) | (1)(c) | 69(1)(c)
70(1) | 69 | 69
70(3) | (1) | 70(1)
71(1)(a) | 56 | 56
71(1)(a) | 67 | 67
71(1)(a) | 56 | 56
71(1)(a) | 67 | 67
71(1)(b) | 56 | 56
71(1)(b) | 67 | 67
71(1)(c) | 56 | 56
71(1)(c) | 67 | 67
72(1) | 68 | 68
72(1) | 71 | 71
75(b) | 41 | 41
76(2) | (1) | 76(1)
76(3) | (2) | 76(2)
79 | 52(1)(b) | 52(1)(b)
80(2) | (1) | 80(1)
84(2) | (1) | 84(1)
84(2)(j) | 43(5) | 43(5)
88(1) | 87 | 87
88(2) | 4(6) | 4(6)
88(2) | (9) | 4(9)
88(2) | 15 | 15
88(2) | 16 | 16
88(3) | 6 | Part6
88(4) | 75 | 75
88(4) | 76 | 76"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
88(1) | 87 | 87 | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
32(4) | 29C | 29C
85 | 80(3) | 80(3)"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- To Regulation of Imports and Exports Act 1995. -/
noncomputable def toRegulationOfImportsAndExportsAct : Tree Ref := refs% "
55 | 2 | 2
55(b) | 2 | 2
55(b) | 2 | 2
55(b) | 2 | 2"

theorem toRegulationOfImportsAndExportsAct_checked : Checked provisions RegulationOfImportsAndExportsAct.provisions toRegulationOfImportsAndExportsAct .nil :=
  checked RegulationOfImportsAndExportsAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
55(a) | 3(1) | 3(1)
55(b) | 4(1) | 4(1)
55(a) | 3(1) | 3(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
80(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(2)(b) | 10 | treaty
88(1)(b) | 3 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨632, 247, 1, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toSupremeCourtOfJudicatureAct.size + toRegulationOfImportsAndExportsAct.size + toCustomsAct.size + toLimitedLiabilityPartnershipsAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toSupremeCourtOfJudicatureAct_checked
#print axioms toRegulationOfImportsAndExportsAct_checked
#print axioms toCustomsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.GeographicalIndicationsAct
