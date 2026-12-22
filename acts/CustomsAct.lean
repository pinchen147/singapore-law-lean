import Law
import Tables.CustomsAct
import Tables.RoadTrafficAct
import Tables.FreeTradeZonesAct
import Tables.GoodsAndServicesTaxAct
import Tables.CopyrightAct
import Tables.TradeMarksAct
import Tables.CriminalProcedureCode
/-! Customs Act 1960. 2020 Revised Edition. 335 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CustomsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 29 | 29
Sch:1(1) | (3) | Sch:1(3)
Sch:1(2) | (3) | Sch:1(3)
Sch:1(3) | (1) | Sch:1(1)
Sch:1(3) | (2) | Sch:1(2)
Sch:1(4)(b) | 4 | Sch:4
Sch:4(3) | (2) | Sch:4(2)
Sch:6(1)(a) | 29 | 29
Sch:6(4) | 1 | Sch:1
Sch:7(2) | (3) | Sch:7(3)
Sch:7(2) | (4) | Sch:7(4)
Sch:7(4) | (3) | Sch:7(3)
Sch:7(6)(a) | 1 | Sch:1
Sch:7(8)(a) | 1 | Sch:1
3(1) | 86 | 86
3(1) | 66(1) | 66(1)
3(1) | 83(4) | 83(4)
3(1) | 86 | 86
3(1)(b) | 4(1) | 4(1)
3(1)(b) | 86(1) | 86(1)
3(1)(b) | 49 | 49
3(1)(b) | 51(1) | 51(1)
3(1)(b) | 63(1) | 63(1)
3(1)(b) | 83(4) | 83(4)
3(1)(b) | 83(3) | 83(3)
3(1)(b) | 51(1) | 51(1)
3(1)(b) | 63(1) | 63(1)
3(1)(b) | 66(1) | 66(1)
3(1)(b) | 4(2) | 4(2)
3(1)(c) | 4(4) | 4(4)
3(1)(d) | 5(2) | 5(2)
3(1)(e) | 38 | 38
3(1)(e) | 86 | 86
3(1)(b) | 4(2) | 4(2)
3(1)(c) | 4(4) | 4(4)
3(1)(d) | 5(3) | 5(3)
3(1)(e) | 7(a) | 7(a)
5(1) | 4(4) | 4(4)
5(3) | (2) | 5(2)
13(2A) | (2)(a) | 13(2)(a)
13(4) | (1) | 13(1)
13(4) | (2) | 13(2)
14(1)(a) | 13 | 13
14(1A) | (1) | 14(1)
14(3) | (1) | 14(1)
17(2) | (1) | 17(1)
17(5) | (5A) | 17(5A)
17(5A) | (5) | 17(5)
17(5B) | (5A) | 17(5A)
17(7) | (6) | 17(6)
17A(1)(a) | 17 | 17
17A(1)(a) | 17 | 17
17A(1)(b) | 17 | 17
17A(2) | (1) | 17A(1)
17A(3) | (1)(b) | 17A(1)(b)
17A(4) | 17(2) | 17(2)
17A(4) | 17(2) | 17(2)
17A(4)(b) | (a) | 17A(4)(a)
17A(5) | (4)(b) | 17A(4)(b)
17A(5)(a) | (6) | 17A(6)
17A(5)(b) | (6) | 17A(6)
17A(6) | (5) | 17A(5)
17A(7) | 17 | 17
17A(7)(b) | 17(5B) | 17(5B)
17A(7)(c) | 17 | 17
17A(8) | (1) | 17A(1)
17A(8) | (2) | 17A(2)
17A(8) | (4) | 17A(4)
17A(8) | (7) | 17A(7)
17A(9) | (7)(a)(ii) | 17A(7)(a)(ii)
17A(9) | (b)(ii) | 17A(7)(b)(ii)
17A(10) | (7)(b) | 17A(7)(b)
17A(10) | 18 | 18
17A(11) | 19 | 19
17A(11) | 17 | 17
17A(12) | 13 | 13
17A(12) | 17 | 17
17A(13) | 17(9) | 17(9)
17B(1) | 17(5) | 17(5)
17B(1)(c) | (b) | 17B(1)(b)
17B(2) | 17(5B) | 17(5B)
18(1) | 17 | 17
18(1) | 17A | 17A
18(1)(a) | 17(2) | 17(2)
18(1)(b) | 17A(7)(b)(i) | 17A(7)(b)(i)
19(2) | (1) | 19(1)
19(3) | (2) | 19(2)
20(1A) | (1) | 20(1)
20(1B) | (1A)(b) | 20(1A)(b)
22(2) | (1) | 22(1)
22A(2) | (1) | 22A(1)
22B(1) | 22 | 22
22B(1) | 22A | 22A
22B(2) | 22 | 22
22B(2) | 22A | 22A
22B(5) | (1) | 22B(1)
22B(6) | (5) | 22B(5)
22B(6) | (3) | 22B(3)
22B(7) | (5) | 22B(5)
24 | 23 | 23
25 | 23 | 23
25 | 24 | 24
28 | 10(1) | 10(1)
28 | 38 | 38
29(1) | the Schedule | Sch
29(1) | the Schedule | Sch
29(1) | the Schedule | Sch
29(2) | The Schedule | Sch
29(2) | (1) | 29(1)
29(3) | the Schedule | Sch
30(2)(b) | (a) | 30(2)(a)
30(2)(b) | (b) | 30(2)(b)
31(1A) | (1)(a) | 31(1)(a)
32 | 10(1) | 10(1)
34(1) | (2) | 34(2)
34(1) | (3) | 34(3)
34(2)(a) | 39 | 39
36(a) | 59 | 59
37(e) | 96 | 96
38(2) | (1) | 38(1)
39(2) | (1) | 39(1)
39(2) | (1) | 39(1)
40(1) | 39(2) | 39(2)
40(1) | 39 | 39
40(3)(b) | 39(2) | 39(2)
40(4) | (3) | 40(3)
41(2) | (1) | 41(1)
42(1)(b) | 39(2) | 39(2)
42(2) | 39(2) | 39(2)
42(3A)(a) | (b) | 42(3A)(b)
42(3A)(a) | (3B) | 42(3B)
42(3A)(a) | (1) | 42(1)
42(3B) | (3A) | 42(3A)
42(3B)(a) | 39(2) | 39(2)
42(3B)(b) | 39(2) | 39(2)
42(3C) | (3) | 42(3)
42(3C) | (3A) | 42(3A)
42(4) | (1) | 42(1)
42(4) | 45 | 45
42(4)(b) | 23 | 23
45 | 39(2) | 39(2)
45 | 41(2) | 41(2)
47(4) | (3) | 47(3)
47(7) | (6) | 47(6)
52(3) | (1) | 52(1)
53(3) | (2) | 53(2)
58(3) | (1) | 58(1)
59(1) | 51 | 51
59(1) | 52 | 52
59(1) | 60 | 60
59(1) | 83 | 83
59(1) | 96 | 96
62(2) | (1) | 62(1)
63(4)(a) | 51(1) | 51(1)
63(4)(b) | 66(1) | 66(1)
63(5) | 143(1) | 143(1)
63(5) | (4) | 63(4)
64(1) | 63(1) | 63(1)
64(1) | 83(3) | 83(3)
64(3) | (1) | 64(1)
66(2A) | 51(1) | 51(1)
67(1) | 66(1) | 66(1)
67(1) | 83(3) | 83(3)
67(3) | (1) | 67(1)
78(a) | 63(1) | 63(1)
78(a) | 83(3) | 83(3)
79(1) | 80 | 80
79(1) | 81 | 81
79(1) | 134 | 134
79(1) | 10(1) | 10(1)
79(2)(a) | 13 | 13
79(2)(b) | 15 | 15
79(2)(b) | 28 | 28
79(3) | (1) | 79(1)
79(3) | (4) | 79(4)
80 | 96 | 96
82(3) | 51 | 51
82(6) | (1) | 82(1)
82(9) | (8) | 82(8)
83(2)(b) | (b) | 83(2)(b)
83(2)(b) | (9) | 83(9)
83(3) | (2) | 83(2)
83(4) | (3) | 83(3)
83(5) | (3) | 83(3)
83(6) | (3) | 83(3)
83(6) | (a) | 83(8)(a)
83(6) | (9) | 83(9)
83(7) | (3) | 83(3)
83(7) | (b) | 83(2)(b)
83(7) | (9) | 83(9)
83(8) | (3) | 83(3)
83(9)(a)(i) | 51 | 51
83(9)(a)(ii) | 63 | 63
83(9)(a)(iii) | 66 | 66
83(9)(a)(iv) | 82 | 82
86(2) | (13) | 86(13)
86(3) | (13) | 86(13)
86(5) | (4) | 86(4)
86(7)(b) | (8) | 86(8)
86(7)(b) | (13) | 86(13)
86(9) | (7) | 86(7)
87(2) | (1) | 87(1)
87(2) | (3) | 87(3)
87(2) | (4) | 87(4)
87(3) | (1) | 87(1)
87(4) | (2) | 87(2)
89(1A) | (1)(k) | 89(1)(k)
89(1B) | (1) | 89(1)
89(1B) | (1) | 89(1)
89(2) | (1) | 89(1)
90(2) | (1) | 90(1)
90(2A) | 87 | 87
90(2B) | (2A) | 90(2A)
91(3) | (1) | 91(1)
92(1)(d) | 86 | 86
92(2) | (1) | 92(1)
93(1) | (2) | 93(2)
93(3) | (1) | 93(1)
93(3) | (2) | 93(2)
96(1) | 37 | 37
96(1) | 59 | 59
96(1) | 80 | 80
96(1) | (2) | 96(2)
96(1) | 86 | 86
96(2) | 37 | 37
96(2) | 59 | 59
96(2) | 80 | 80
97(2) | (1)(b) | 97(1)(b)
98(1)(a) | 31(1)(a)(ii) | 31(1)(a)(ii)
98(1)(b) | 143 | 143
98(1)(c) | 143 | 143
98(2) | (1) | 98(1)
98(3) | 143 | 143
98B(2) | (1) | 98B(1)
98B(2) | 10(3) | 10(3)
98B(4) | (2) | 98B(2)
98B(4)(a) | (1) | 98B(1)
98B(4)(a)(i) | (1) | 98B(1)
98B(4)(a)(ii) | (b) | 98B(4)(b)
98B(4)(a)(ii) | (c) | 98B(4)(c)
98B(4)(a)(ii) | (1) | 98B(1)
98B(4)(b) | (1) | 98B(1)
98B(4)(c) | (b) | 98B(4)(b)
98B(4)(c) | (1) | 98B(1)
98B(4)(c) | (a)(i) | 98B(4)(a)(i)
98B(4)(d) | (c) | 98B(4)(c)
98B(4)(d)(i) | (a)(ii) | 98B(4)(a)(ii)
98B(4)(d)(i) | (e) | 98B(4)(e)
98B(4)(e) | (f) | 98B(4)(f)
98B(4)(e) | (b) | 98B(4)(b)
98B(4)(f) | (e) | 98B(4)(e)
98B(4)(f) | 100 | 100
98B(6)(b) | (c) | 98B(6)(c)
98B(6)(c) | (b) | 98B(6)(b)
98B(6)(c) | (b) | 98B(6)(b)
98B(6)(c) | (a) | 98B(6)(a)
98B(6)(d) | (a) | 98B(6)(a)
98B(6)(e) | (b) | 98B(6)(b)
98C | 98B | 98B
101(1)(g) | (e) | 101(1)(e)
102 | 101 | 101
103(d) | 101 | 101
103A | 102 | 102
103A | 103 | 103
103A(a) | 102 | 102
103A(a) | 103 | 103
103A(b)(ii) | (a) | 103A(a)
105(1) | 101 | 101
105(2) | (1) | 105(1)
106(3) | (1) | 106(1)
107(1)(b) | (a) | 107(1)(a)
107(2) | (1) | 107(1)
107(3) | (2) | 107(2)
107(4) | (1) | 107(1)
110(4) | (3) | 110(3)
110(9) | (8) | 110(8)
115(c) | 13 | 13
122(2) | 123 | 123
122(2) | 124 | 124
122(2) | 127 | 127
124(6) | (5) | 124(5)
124(6) | 115 | 115
125A(3) | 92(1) | 92(1)
125A(6) | (5) | 125A(5)
125A(7) | (6)(b) | 125A(6)(b)
125A(7) | (5) | 125A(5)
126(2) | 38 | 38
128C | 85 | 85
128I(2) | (a) | 128I(1)(a)
128I(2) | (1) | 128I(1)
128I(2) | 27(3) | 27(3)
128K(b)(i) | 63 | 63
128K(b)(ii) | 83 | 83
128K(c)(i) | 66 | 66
128K(c)(ii) | 83 | 83
128L(1) | 128(1) | 128(1)
128L(1) | 128A(1) | 128A(1)
128L(1) | 128B(1) | 128B(1)
128L(1) | 128C | 128C
128L(2) | (3) | 128L(3)
128L(3)(b) | (2) | 128L(2)
128L(5A) | (5) | 128L(5)
128L(6) | 128D | 128D
128L(6) | 128K | 128K
128L(7)(b) | 128D | 128D
128L(7)(b) | 128E | 128E
128L(7)(b) | 128F | 128F
128L(7)(b) | 128G | 128G
128L(7)(b) | 128H | 128H
128L(7)(b) | 128I | 128I
128L(7)(b) | 128J | 128J
128L(7)(b) | 128K | 128K
131(1)(e) | (d) | 131(1)(d)
131(2) | (1) | 131(1)
131(2) | 86 | 86
135(a) | 63(1) | 63(1)
135(a) | 83(3) | 83(3)
135(b) | 66(1) | 66(1)
135(b) | 83(3) | 83(3)
136(2) | (1) | 136(1)
136(3) | (1) | 136(1)
138(3) | (1)(b) | 138(1)(b)
138(4) | (1)(b) | 138(1)(b)
143(1)(y) | 139 | 139"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
17B(1)(a) | 10 | 10"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Free Trade Zones Act 1966. -/
noncomputable def toFreeTradeZonesAct : Tree Ref := refs% "
52(3) | 5(4) | 5(4)"

theorem toFreeTradeZonesAct_checked : Checked provisions FreeTradeZonesAct.provisions toFreeTradeZonesAct .nil :=
  checked FreeTradeZonesAct.sorted (by decide +kernel)

/-- To Goods and Services Tax Act 1993. -/
noncomputable def toGoodsAndServicesTaxAct : Tree Ref := refs% "
83(9)(b) | 37(5)(b) | 37(5)(b)"

theorem toGoodsAndServicesTaxAct_checked : Checked provisions GoodsAndServicesTaxAct.provisions toGoodsAndServicesTaxAct .nil :=
  checked GoodsAndServicesTaxAct.sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
89(1)(l) | 353 | 353"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Trade Marks Act 1998. -/
noncomputable def toTradeMarksAct : Tree Ref := refs% "
89(1)(l) | 85B | 85B
89(1)(l) | 93E | 93E"

theorem toTradeMarksAct_checked : Checked provisions TradeMarksAct.provisions toTradeMarksAct .nil :=
  checked TradeMarksAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
125A(4) | 153 | 153
125A(6)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
128L(3)(b) | 130(1) | earlierVersion
128L(5)(b) | 130(1) | earlierVersion
128L(5A)(b) | 130(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1062, 332, 0, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRoadTrafficAct.size + toFreeTradeZonesAct.size + toGoodsAndServicesTaxAct.size + toCopyrightAct.size + toTradeMarksAct.size + toCriminalProcedureCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRoadTrafficAct_checked
#print axioms toFreeTradeZonesAct_checked
#print axioms toGoodsAndServicesTaxAct_checked
#print axioms toCopyrightAct_checked
#print axioms toTradeMarksAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.CustomsAct
