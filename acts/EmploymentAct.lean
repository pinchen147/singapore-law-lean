import Law
import Tables.EmploymentAct
import Tables.EmploymentClaimsAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.StateCourtsAct
import Tables.IndustrialRelationsAct
import Tables.IncomeTaxAct
import Tables.PropertyTaxAct
import Tables.GoodsAndServicesTaxAct
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.ChildDevelopmentCoSavingsAct
import Tables.WorkInjuryCompensationAct
import Tables.CriminalProcedureCode
import Tables.LiquorControlSupplyAndConsumptionAct
import Tables.PenalCode
/-! Employment Act 1968. 2020 Revised Edition. 441 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EmploymentAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch2 | 118(1) | 118(1)
Sch2 | 119(1) | 119(1)
Sch3 | 107A | 107A
Sch3:5(a) | 11(1) | 11(1)
Sch3:5(b) | 28(2) | 28(2)
Sch3:6 | (a) | Sch3:5(a)
Sch3:6 | (b) | Sch3:5(b)
Sch4 | 38(6) | 38(6)
Sch5 | 76(1) | 76(1)
Sch5 | 76(1)(c)(ii) | 76(1)(c)(ii)
Sch5:4 | 76(1)(c)(ii) | 76(1)(c)(ii)
2(1) | 3(2) | 3(2)
2(1)(e) | 126A | 126A
2(1)(d) | 3(2) | 3(2)
2(1)(b) | 4 | Part4
2(1)(c) | 3 | Part3
2(1)(d) | First | Sch1
10(2) | (3) | 10(3)
11(1) | 10 | 10
13(1) | 3 | Part3
14(2) | (1) | 14(1)
14(2A) | (2) | 14(2)
14(8) | (1) | 14(1)
16 | 11 | 11
18A(2) | (1) | 18A(1)
18A(3) | (1) | 18A(1)
18A(4) | (1) | 18A(1)
18A(4) | (2) | 18A(2)
18A(5) | (1) | 18A(1)
18A(5)(c) | (1) | 18A(1)
18A(6) | (5)(c) | 18A(5)(c)
18A(7)(a) | (5) | 18A(5)
18A(7)(b) | (6) | 18A(6)
18A(7)(b) | (5) | 18A(5)
18A(7)(b) | (6) | 18A(6)
18A(8) | (1) | 18A(1)
18A(9) | (1) | 18A(1)
18A(9) | 115 | 115
18A(10) | (9) | 18A(9)
18A(10) | 115 | 115
18A(10)(a) | (1) | 18A(1)
18A(10)(b) | (1) | 18A(1)
18A(11)(a) | (5) | 18A(5)
18A(11)(b) | (5) | 18A(5)
18A(11)(b) | (6) | 18A(6)
18A(11)(c) | (1) | 18A(1)
18A(12) | (1) | 18A(1)
18A(13) | (1) | 18A(1)
20A(2) | (1) | 20A(1)
23(1) | 11 | 11
23(1) | 10 | 10
23(2) | 10 | 10
23(3) | 11(1) | 11(1)
24(1) | 22 | 22
24(1) | 23 | 23
25(2) | (1) | 25(1)
27(1)(i) | (a) | 27(1)(a)
27(1)(i) | (h) | 27(1)(h)
27(1)(i) | (j) | 27(1)(j)
27(1)(i) | (k) | 27(1)(k)
27(1A) | (1)(d) | 27(1)(d)
27(1A) | (e) | 27(1)(e)
27(1A) | (i) | 27(1)(i)
27(1A) | (j) | 27(1)(j)
27(1B) | (1)(d) | 27(1)(d)
27(1B) | (e) | 27(1)(e)
27(1B) | (i) | 27(1)(i)
27(1B) | (j) | 27(1)(j)
27(2) | (1)(e) | 27(1)(e)
27(3) | (1)(f) | 27(1)(f)
27(3)(b)(i) | 88A | 88A
28(1) | 27(1)(a) | 27(1)(a)
28(2) | (1) | 28(1)
29(1) | 27(1)(b) | 27(1)(b)
30(2) | 27(1)(d) | 27(1)(d)
30(2) | (e) | 27(1)(e)
30(2) | 27(1)(d) | 27(1)(d)
30(3) | 27(1)(e) | 27(1)(e)
31(3) | (2) | 31(2)
31(5) | (4) | 31(4)
32(1) | 27(1)(a) | 27(1)(a)
32(1) | (f) | 27(1)(f)
32(1) | (j) | 27(1)(j)
32(2) | (1) | 32(1)
33(4) | (2) | 33(2)
34(2) | (1) | 34(1)
34(2) | 21 | 21
34(2) | 22 | 22
34(2) | 23 | 23
34(3) | (2) | 34(2)
34(3) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | 21 | 21
34(3) | 22 | 22
34(3) | 23 | 23
34(3) | 21 | 21
34(3) | 22 | 22
34(3) | 23 | 23
37(1) | 38(2) | 38(2)
37(1) | 40(2A) | 40(2A)
37(3A)(a) | 38 | 38
37(3A)(a) | 40 | 40
37(3A)(b) | 38 | 38
37(4) | (3) | 37(3)
38(2) | (1) | 38(1)
38(3) | (2)(f) | 38(2)(f)
38(4)(a) | (d) | 38(1)(d)
38(4)(a) | (e) | 38(1)(e)
38(4)(a) | (1) | 38(1)
38(4)(b) | (f) | 38(1)(f)
38(4)(b) | (1) | 38(1)
38(6) | (4) | 38(4)
38(6) | Fourth | Sch4
38(6) | Fourth | Sch4
38(8) | (2)(a) | 38(2)(a)
38(8) | (b) | 38(2)(b)
38(8) | (c) | 38(2)(c)
38(8) | (d) | 38(2)(d)
38(8) | (e) | 38(2)(e)
40(1) | 38(1) | 38(1)
40(2) | 38 | 38
40(2A) | (1) | 40(1)
40(3) | (2A)(a) | 40(2A)(a)
40(3) | (b) | 40(2A)(b)
40(3) | (c) | 40(2A)(c)
40(3) | (d) | 40(2A)(d)
40(3) | (e) | 40(2A)(e)
40(4) | 38(4) | 38(4)
40(4) | 38(4) | 38(4)
41 | 36 | 36
41 | 38 | 38
41 | 40 | 40
41A(1) | 38(1) | 38(1)
41A(1) | (5) | 38(5)
41A(1) | (8) | 38(8)
41A(1) | 40(3) | 40(3)
41A(2) | 37(2) | 37(2)
41A(2) | (3) | 37(3)
41A(2) | 38(4) | 38(4)
41A(2) | 40(4) | 40(4)
41A(2) | 88(4) | 88(4)
41A(3)(a) | 38(1) | 38(1)
41A(3)(a) | (5) | 38(5)
41A(3)(a) | (8) | 38(8)
41A(3)(a) | 40(3) | 40(3)
41A(3)(b) | 37(2) | 37(2)
41A(3)(b) | (3) | 37(3)
41A(3)(b) | 38(4) | 38(4)
41A(3)(b) | 40(4) | 40(4)
41A(3)(b) | 88(4) | 88(4)
47(3) | (2) | 47(2)
47(4) | (2) | 47(2)
47(4) | (1) | 47(1)
47(4) | (1)(a) | 47(1)(a)
47(4) | (b) | 47(1)(b)
48(4) | (3) | 48(3)
48(4) | (3) | 48(3)
48(5) | (1) | 48(1)
48(5) | (3) | 48(3)
50(1) | 48 | 48
50(1) | 49 | 49
50(2) | 48 | 48
50(2) | 49 | 49
57 | 115 | 115
60(2) | (1) | 60(1)
61 | 60(2) | 60(2)
63(1) | 54 | 54
63(2) | (1) | 63(1)
63(2) | 57 | 57
65(1) | 33 | 33
65(1A) | (1) | 65(1)
65(1B) | (1) | 65(1)
65(2A) | 3 | Part3
65(2B) | (2A) | 65(2A)
65(2C) | 119 | 119
65(2C)(a) | (2) | 65(2)
65(2C)(a) | (2A) | 65(2A)
65(2C)(a) | (2B) | 65(2B)
66A(2) | (1) | 66A(1)
68(1) | (2) | 68(2)
68(1) | (3) | 68(3)
68(4) | (3) | 68(3)
72(1) | 68 | 68
72(1) | 69 | 69
76(1)(c)(ii) | Fifth | Sch5
76(1A) | 77 | 77
76(1A)(a) | (1)(a) | 76(1)(a)
76(1A)(a) | (1)(a)(i) | 76(1)(a)(i)
76(1A)(a) | (1)(a)(ii) | 76(1)(a)(ii)
76(1A)(b) | (1)(b) | 76(1)(b)
76(1A)(b) | (1)(b) | 76(1)(b)
76(1A)(c) | (1)(c) | 76(1)(c)
76(1A)(c) | (1)(c)(i) | 76(1)(c)(i)
76(4) | (1A) | 76(1A)
76(5) | (4) | 76(4)
76(5A) | (1)(a) | 76(1)(a)
76(5A) | (b) | 76(1)(b)
76(5A) | (c) | 76(1)(c)
76(5A)(b) | (a) | 76(5A)(a)
76(6) | (1)(c)(ii) | 76(1)(c)(ii)
77(1) | 76 | 76
78(1) | 76 | 76
79(1) | 80(1) | 80(1)
79(1) | 80(4) | 80(4)
79(1) | 76 | 76
79(2) | 80(4) | 80(4)
80(1) | 76 | 76
80(3) | (1) | 80(1)
80(3) | (2) | 80(2)
81 | 84 | 84
81 | 84A | 84A
84(1) | 81 | 81
84(1) | 84A | 84A
84(1A) | (1) | 84(1)
84(2) | (1)(a) | 84(1)(a)
84(2) | (b) | 84(1)(b)
84A(1) | 81 | 81
84A(1) | 84 | 84
84A(2) | (1) | 84A(1)
84A(3) | (1) | 84A(1)
87(1)(b) | 87A | 87A
87(1)(c) | 81 | 81
87(2) | 82 | 82
87(3) | (1)(a) | 87(1)(a)
87(3) | (b) | 87(1)(b)
87(3) | (c) | 87(1)(c)
87(3) | 82 | 82
87(4) | (3) | 87(3)
87(4) | (1)(a) | 87(1)(a)
87(4) | (b) | 87(1)(b)
87(4) | (c) | 87(1)(c)
87(4) | 82 | 82
87(4) | (1)(a) | 87(1)(a)
87(4) | (b) | 87(1)(b)
87(4) | (c) | 87(1)(c)
87(4) | 82 | 82
87(4)(a) | (1)(a) | 87(1)(a)
87(4)(a) | (b) | 87(1)(b)
87(4)(a) | (c) | 87(1)(c)
87(4)(a) | 82 | 82
87A(1) | (2) | 87A(2)
87A(3) | 36 | 36
87A(3) | 88 | 88
87A(3) | 88A | 88A
87A(3) | 89 | 89
87A(5A) | (5) | 87A(5)
87A(7) | (5) | 87A(5)
87A(7B) | (7) | 87A(7)
87A(7B) | (7A) | 87A(7A)
87A(7C) | (7B) | 87A(7B)
87A(7C) | (7) | 87A(7)
87A(7C) | (7A) | 87A(7A)
87A(7C) | (7) | 87A(7)
87A(7C)(a) | (7) | 87A(7)
87A(7C)(a) | (7A) | 87A(7A)
87A(8)(b) | 56 | 56
88(2) | (1) | 88(1)
88(3) | (1) | 88(1)
88(4) | (1) | 88(1)
88(4A) | (1) | 88(1)
88(4A) | (4) | 88(4)
88(4A) | 4 | Part4
88(4A) | 35(b) | 35(b)
88(4A) | 35(a) | 35(a)
88(4A) | (1) | 88(1)
88(5) | (4) | 88(4)
88(6) | (4) | 88(4)
88(6)(a) | (1) | 88(1)
88A(1) | 36 | 36
88A(1) | 88 | 88
88A(1) | 89 | 89
88A(1)(b) | (c) | 88A(1)(c)
88A(3) | (2) | 88A(2)
88A(6) | 4 | Part4
88A(6) | 35(b) | 35(b)
88A(6) | 35(a) | 35(a)
89(3)(b) | (a) | 89(3)(a)
89(6) | (5) | 89(5)
89(6) | 36 | 36
89(6) | 88 | 88
89(8) | (7A) | 89(7A)
89(9) | (8)(a) | 89(8)(a)
89(10) | (1) | 89(1)
89(10) | (2) | 89(2)
90(2) | (1) | 90(1)
90(2)(a) | 88A | 88A
90(2)(a) | 89 | 89
90(2)(b) | 88A | 88A
90(2)(b) | 89 | 89
95(2) | (1) | 95(1)
95(3) | (1) | 95(1)
95A(3) | (2) | 95A(2)
95A(4) | (3) | 95A(3)
95A(5) | (2) | 95A(2)
96(1) | (2) | 96(2)
96(1)(b) | 22 | 22
96(1)(b) | 23 | 23
96(4) | (1) | 96(1)
101(3) | (1) | 101(1)
101(3) | (2) | 101(2)
101(3) | 96A | 96A
102(5) | (1) | 102(1)
102(5) | (4) | 102(4)
102(5) | 96A | 96A
103(1)(d) | (c) | 103(1)(c)
103(1)(e) | (d) | 103(1)(d)
103(2) | (1)(b) | 103(1)(b)
103(3) | (1)(b) | 103(1)(b)
104 | 103 | 103
105(1)(a) | 21 | 21
105(1)(a) | 22 | 22
105(1)(a) | 23 | 23
105(1)(a) | 34 | 34
105(1)(b) | (a) | 105(1)(a)
105(2) | (1)(a) | 105(1)(a)
105(3) | (5) | 105(5)
106A(2) | (1)(b) | 106A(1)(b)
107(a) | 103 | 103
107(b) | 103 | 103
107(c) | 103 | 103
107A(1) | Third | Sch3
107A(2) | Third | Sch3
113A(2) | (1) | 113A(1)
115(1A) | (1) | 115(1)
115(1A)(a) | 139 | 139
115(1A)(b) | 119 | 119
115(2) | 119 | 119
115(2) | 119 | 119
115(2A) | (1) | 115(1)
115(3) | (1) | 115(1)
115(3A) | (1) | 115(1)
115(3B) | (3C) | 115(3C)
115(3B) | (1) | 115(1)
115(3C) | (3B) | 115(3B)
115(4) | 18A | 18A
116(1) | 115 | 115
116(3) | 65 | 65
116(5) | (1) | 116(1)
118(1) | Second | Sch2
119(1)(b) | Second | Sch2
119(1)(g) | (h) | 119(1)(h)
124(3) | (2) | 124(2)
125(1) | 124 | 124
126A(a) | 95(1) | 95(1)
126A(a) | 95A(2) | 95A(2)
126A(a) | 96(1) | 96(1)
126A(aa) | 96A | 96A
126A(ab) | 139(2)(aa) | 139(2)(aa)
126A(ab) | 139(2B) | 139(2B)
126B(1)(a) | 95(1) | 95(1)
126B(1)(a) | 95A(2) | 95A(2)
126B(1)(a) | 96(1) | 96(1)
126B(1)(aa) | 96A | 96A
126B(1)(ab) | 139(2)(aa) | 139(2)(aa)
126B(1)(ab) | 139(2B) | 139(2B)
126B(1)(ab) | 126A | 126A
126B(4) | (1) | 126B(1)
126C(1) | 126B(1) | 126B(1)
126C(4) | (3)(a) | 126C(3)(a)
126C(6) | 126B | 126B
126C(6)(a) | (1)(a) | 126C(1)(a)
126C(6)(b) | (1)(b) | 126C(1)(b)
126C(6)(b) | (4) | 126C(4)
126C(7) | 126B(1) | 126B(1)
126C(7)(a) | (1)(b) | 126C(1)(b)
126C(7)(a) | (4) | 126C(4)
126C(7)(b) | (1)(a) | 126C(1)(a)
126C(7)(b) | (1)(b) | 126C(1)(b)
126C(7)(c) | (4) | 126C(4)
126C(8) | 126B | 126B
126D(1) | 126B | 126B
126D(2) | (1) | 126D(1)
127A | 3 | 3
130 | 125 | 125
131 | 15 | Part15
136 | 15A | Part15A
137(1) | 98 | 98
137(1) | 99 | 99
137(1) | 116 | 116
137(1) | 119 | 119
137(1) | 124 | 124
137(2) | (1) | 137(1)
139(2) | (1) | 139(1)
139(2)(ea) | 27(1)(k) | 27(1)(k)
139(2)(f) | 29 | 29
139(2)(f) | 115 | 115
139(2)(f) | 119 | 119
139(2)(g) | 119(1)(j) | 119(1)(j)
139(2)(ga) | 105(5) | 105(5)
139(2)(h) | 15A | Part15A
139(2B) | (2)(aa) | 139(2)(aa)
139(2B) | 126A | 126A
139(2B) | (2A) | 139(2A)
140(2) | (1) | 140(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Employment Claims Act 2016. -/
noncomputable def toEmploymentClaimsAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)
14(2) | 3 | 3
14(2) | 13 | 13
65(2) | 13 | 13
65(2) | 3(1) | 3(1)
65(2) | 2 | Part2
84(2) | 3 | 3
84(2) | 13 | 13
115(2A) | 2(1) | 2(1)"

theorem toEmploymentClaimsAct_checked : Checked provisions EmploymentClaimsAct.provisions toEmploymentClaimsAct .nil :=
  checked EmploymentClaimsAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(d) | 41 | 41
2(1)(d) | 3 | 3"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To State Courts Act 1970. -/
noncomputable def toStateCourtsAct : Tree Ref := refs% "
2(1)(d) | 4 | 4"

theorem toStateCourtsAct_checked : Checked provisions StateCourtsAct.provisions toStateCourtsAct .nil :=
  checked StateCourtsAct.sorted (by decide +kernel)

/-- To Industrial Relations Act 1960. -/
noncomputable def toIndustrialRelationsAct : Tree Ref := refs% "
18A(13)(b) | 17(1) | 17(1)
50(1) | 18 | 18
115(2A) | 2 | 2
120(a) | 3 | Part3"

theorem toIndustrialRelationsAct_checked : Checked provisions IndustrialRelationsAct.provisions toIndustrialRelationsAct .nil :=
  checked IndustrialRelationsAct.sorted (by decide +kernel)

/-- To Income Tax Act 1947. -/
noncomputable def toIncomeTaxAct : Tree Ref := refs% "
24(1) | 68(7) | 68(7)
26(b) | 57 | 57
26(c) | 91 | 91"

theorem toIncomeTaxAct_checked : Checked provisions IncomeTaxAct.provisions toIncomeTaxAct .nil :=
  checked IncomeTaxAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
26(b) | 38 | 38"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
26(b) | 79 | 79"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
37(4) | 3 | Part3
38(2)(f) | 3 | Part3
40(2A)(f) | 3 | Part3
88(6) | 3 | Part3"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
47(1)(a) | 203 | 203
47(1)(b) | 352 | 352"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
75 | 54 | 54
87A(8)(b) | 15 | 15
87A(8)(b) | 54(1)(b) | 54(1)(b)
87A(8)(b) | 56(2) | 56(2)
87A(8)(b) | 57 | 57"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Child Development Co-Savings Act 2001. -/
noncomputable def toChildDevelopmentCoSavingsAct : Tree Ref := refs% "
87A(7C)(c) | 12B(13) | 12B(13)"

theorem toChildDevelopmentCoSavingsAct_checked : Checked provisions ChildDevelopmentCoSavingsAct.provisions toChildDevelopmentCoSavingsAct .nil :=
  checked ChildDevelopmentCoSavingsAct.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
89(7) | 4 | Sch1:4
89(7) | First | Sch1"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct .nil :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
106A(1)(a) | 364 | 364"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Liquor Control (Supply and Consumption) Act 2015. -/
noncomputable def toLiquorControlSupplyAndConsumptionAct : Tree Ref := refs% "
128 | 14(1) | 14(1)"

theorem toLiquorControlSupplyAndConsumptionAct_checked : Checked provisions LiquorControlSupplyAndConsumptionAct.provisions toLiquorControlSupplyAndConsumptionAct .nil :=
  checked LiquorControlSupplyAndConsumptionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
130 | 16 | Chap16"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
18A(8A) | (8)(b) | earlierVersion
65(2C)(b) | 65(1C) | earlierVersion
65(2C)(b) | (2) | earlierVersion
87(4)(b) | 17(1) | earlierVersion
87A(7C)(b) | 12B(12) | earlierVersion
87A(7C)(b) | (14) | earlierVersion
89(7) | 4 | earlierVersion
89(7) | Third | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨934, 433, 0, 8, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentClaimsAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toStateCourtsAct.size + toIndustrialRelationsAct.size + toIncomeTaxAct.size + toPropertyTaxAct.size + toGoodsAndServicesTaxAct.size + toCriminalLawTemporaryProvisionsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toChildrenAndYoungPersonsAct.size + toChildDevelopmentCoSavingsAct.size + toWorkInjuryCompensationAct.size + toCriminalProcedureCode.size + toLiquorControlSupplyAndConsumptionAct.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentClaimsAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toStateCourtsAct_checked
#print axioms toIndustrialRelationsAct_checked
#print axioms toIncomeTaxAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toChildDevelopmentCoSavingsAct_checked
#print axioms toWorkInjuryCompensationAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toLiquorControlSupplyAndConsumptionAct_checked
#print axioms toPenalCode_checked

end Law.EmploymentAct
