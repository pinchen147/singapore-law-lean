import Law
import Tables.MerchantShippingAct
import Tables.MerchantShippingWreckRemovalAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.PublicUtilitiesAct
/-! Merchant Shipping Act 1995. 2020 Revised Edition. 395 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MerchantShippingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 134 | 134
Sch1 | 143 | 143
Sch1:Art1(1) | 2 | Sch1:Art2
Sch1:Art1(3) | 2 | Sch1:Art2
Sch1:Art1(4) | 2 | Sch1:Art2
Sch1:Art2(1) | 3 | Sch1:Art3
Sch1:Art2(1) | 4 | Sch1:Art4
Sch1:Art2(2) | 1 | Sch1:Art2(1)
Sch1:Art2(2) | 1(d) | Sch1:Art2(1)(d)
Sch1:Art2(2) | (e) | Sch1:Art2(1)(e)
Sch1:Art2(2) | (f) | Sch1:Art2(1)(f)
Sch1:Art3(e) | 6 | Sch1:Art6
Sch1:Art6(1) | 7 | Sch1:Art7
Sch1:Art6(1)(a)(ii) | (i) | Sch1:Art6(1)(a)(i)
Sch1:Art6(1)(b)(ii) | (i) | Sch1:Art6(1)(b)(i)
Sch1:Art6(2) | 1(a) | Sch1:Art6(1)(a)
Sch1:Art6(2) | 1(b) | Sch1:Art6(1)(b)
Sch1:Art6(2) | 1(a) | Sch1:Art6(1)(a)
Sch1:Art6(2) | 1(b) | Sch1:Art6(1)(b)
Sch1:Art6(3) | 2 | Sch1:Art6(2)
Sch1:Art6(3) | 1(b) | Sch1:Art6(1)(b)
Sch1:Art8 | 6 | Sch1:Art6
Sch1:Art8 | 7 | Sch1:Art7
Sch1:Art8 | 6 | Sch1:Art6
Sch1:Art8 | 7 | Sch1:Art7
Sch1:Art9(1) | 6 | Sch1:Art6
Sch1:Art9(1)(a) | 2 | Sch1:Art1(2)
Sch1:Art9(1)(a) | 1 | Sch1:Art1
Sch1:Art9(2) | 7 | Sch1:Art7
Sch1:Art9(2) | 2 | Sch1:Art1(2)
Sch1:Art9(2) | 1 | Sch1:Art1
Sch1:Art9(2) | 7 | Sch1:Art7
Sch1:Art10(1) | 11 | Sch1:Art11
Sch1:Art10(2) | 12 | Sch1:Art12
Sch1:Art11(1) | 6 | Sch1:Art6
Sch1:Art11(1) | 7 | Sch1:Art7
Sch1:Art11(3) | 2 | Sch1:Art9(2)
Sch1:Art11(3) | 9 | Sch1:Art9
Sch1:Art11(3) | 2 | Sch1:Art11(2)
Sch1:Art12(1) | 1 | Sch1:Art6(1)
Sch1:Art12(1) | 2 | Sch1:Art6(2)
Sch1:Art12(1) | 6 | Sch1:Art6
Sch1:Art12(1) | 7 | Sch1:Art7
Sch1:Art12(3) | 2 | Sch1:Art12(2)
Sch1:Art12(4) | 2 | Sch1:Art12(2)
Sch1:Art12(4) | 3 | Sch1:Art12(3)
Sch1:Art13(1) | 11 | Sch1:Art11
Sch1:Art13(2) | 11 | Sch1:Art11
Sch1:Art13(3) | 1 | Sch1:Art13(1)
Sch1:Art13(3) | 2 | Sch1:Art13(2)
Sch1:Art15 | 1 | Sch1:Art1
Sch2 | 145 | 145
Sch2 | 145A(4) | 145A(4)
Sch2:Art4 | 5 | Sch2:Art5
Sch2:Art6(3) | 7 | Sch2:Art7
Sch2:Art8(1)(b) | (a) | Sch2:Art8(1)(a)
Sch2:Art10(2) | 1 | Sch2:Art10(1)
Sch2:Art10(3) | 1 | Sch2:Art10(1)
Sch2:Art13(2) | 1 | Sch2:Art13(1)
Sch2:Art14(1) | 13 | Sch2:Art13
Sch2:Art14(2) | 1 | Sch2:Art14(1)
Sch2:Art14(2) | 1 | Sch2:Art14(1)
Sch2:Art14(2) | 13 | Sch2:Art13
Sch2:Art14(2) | 1 | Sch2:Art14(1)
Sch2:Art14(3) | 1 | Sch2:Art14(1)
Sch2:Art14(3) | 2 | Sch2:Art14(2)
Sch2:Art14(3) | 13 | Sch2:Art13
Sch2:Art14(4) | 13 | Sch2:Art13
Sch2:Art15(1) | 13 | Sch2:Art13
Sch2:Art21(2) | 1 | Sch2:Art21(1)
Sch2:Art22(2) | 21 | Sch2:Art21
2(1) | 47 | 47
2(1) | 100(2)(h) | 100(2)(h)
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | 53 | 53
2(1)(b) | 4 | 4
2(1)(b) | 100 | 100
2(1)(c) | 2 | Part2
2(1)(c) | 100 | 100
3 | 8 | Part8
4(4) | 113 | 113
8(2) | (1) | 8(1)
11(1)(b) | 45 | 45
12(1) | 11 | 11
13(1) | 14 | 14
14(6) | (1) | 14(1)
15 | 11 | 11
16(2) | 12 | 12
16(2) | 14 | 14
16(4) | 12 | 12
17(3) | 43 | 43
18(5)(b) | 24 | 24
18(5)(c) | 213(4) | 213(4)
18(6) | (5) | 18(5)
19(1) | 18 | 18
19(1) | 42 | 42
20(1)(b) | 24 | 24
20(1)(c) | 213(4) | 213(4)
20(2) | 18 | 18
20(3) | (2) | 20(2)
21(1)(a) | 11(2)(b) | 11(2)(b)
21(1)(a) | (e) | 11(2)(e)
21(2) | (1) | 21(1)
21(3) | 42 | 42
21(3) | (2) | 21(2)
22(4) | (3) | 22(3)
33(2) | 8 | 8
33(2) | 30 | 30
35(2) | (1) | 35(1)
41(3) | (1) | 41(1)
41(3) | (2) | 41(2)
42(1)(b) | 24 | 24
42(1)(c) | 213(4) | 213(4)
42(3) | (1) | 42(1)
44(3) | (2) | 44(2)
45(2) | (1) | 45(1)
45(2)(a) | 11 | 11
46(2) | (1) | 46(1)
47(2) | (1) | 47(1)
47(3) | (b) | 47(1)(b)
47(3) | (1) | 47(1)
48 | 215 | 215
48 | 47 | 47
49(2) | 47 | 47
50 | 47 | 47
52(2) | 53 | 53
52(2) | 54 | 54
52(2) | 55 | 55
52(2) | 56 | 56
52(2) | 57 | 57
52(2) | 58 | 58
52(2) | 59 | 59
52(2) | 62 | 62
52(2) | 63 | 63
52(2) | 64 | 64
52(2) | 72 | 72
52(2) | 73 | 73
52(2) | 74 | 74
52(2) | 75(1) | 75(1)
52(2) | 80 | 80
52(2) | 81 | 81
52(2) | 82 | 82
52(2) | 83 | 83
52(2) | 85 | 85
52(2) | 86 | 86
52(2) | 95 | 95
52(2) | 96 | 96
52(3) | (1) | 52(1)
52(3) | 97 | 97
52(4) | 72 | 72
52(4) | 76 | 76
52(4) | 77 | 77
52(4) | 78 | 78
52(4) | 80 | 80
52(4) | 81 | 81
52(4) | 83 | 83
52(4) | 2 | 2
53(1) | (4) | 53(4)
54(2) | (1) | 54(1)
55 | 56 | 56
55 | 59 | 59
56(1) | 57 | 57
56(2) | 57(1) | 57(1)
56(2) | (1) | 56(1)
56(2) | 57(3) | 57(3)
56(3) | (2) | 56(2)
56(4) | (3) | 56(3)
56(6) | 55 | 55
56(6) | (1) | 56(1)
56(6) | (3) | 56(3)
56(6) | (5) | 56(5)
57(1) | (4) | 57(4)
57(1) | 58 | 58
57(1) | 85 | 85
58(e) | 57 | 57
62(2) | (3) | 62(3)
63(1) | 62 | 62
64(2) | (3) | 64(3)
64(3) | (1) | 64(1)
64(3) | (2) | 64(2)
67(2) | (1) | 67(1)
70(2) | (1) | 70(1)
71(1) | 70 | 70
71(3) | (2) | 71(2)
71(4) | (2) | 71(2)
71(4) | (3) | 71(3)
78 | 85(4)(a) | 85(4)(a)
78 | 77(1)(b) | 77(1)(b)
78 | (c) | 77(1)(c)
79 | 76 | 76
83(1) | (3) | 83(3)
83(2) | (3) | 83(3)
83(3) | (2) | 83(2)
83(3) | (1) | 83(1)
83(3) | (2) | 83(2)
83(3) | 80 | 80
85(3) | (1) | 85(1)
85(4) | (1) | 85(1)
85(4) | (2) | 85(2)
85(4) | (3) | 85(3)
85(5) | 55 | 55
86 | 85(1) | 85(1)
88(1) | 87 | 87
88(2) | (3) | 88(3)
88(3) | (2) | 88(2)
90(2) | (a) | 90(1)(a)
90(2) | (1) | 90(1)
91(4) | (1) | 91(1)
93(2) | 180 | 180
95(2) | (1) | 95(1)
100(2) | (1) | 100(1)
100(2)(k) | 99 | 99
100(4) | 99 | 99
100(5) | (4) | 100(4)
101(1) | (4) | 101(4)
101(2)(b) | (4) | 101(4)
101(3) | (4) | 101(4)
102(2) | (1) | 102(1)
104(1) | 107 | 107
104(3) | (1) | 104(1)
104(3) | (2) | 104(2)
105(2) | (1) | 105(1)
107(1) | (2) | 107(2)
110(1)(b) | (2) | 110(2)
110(1)(b) | (3) | 110(3)
110(2) | (1) | 110(1)
110(3)(a) | (2) | 110(2)
113(6) | (5) | 113(5)
114(3) | (1) | 114(1)
115(2)(b)(iii) | (3) | 115(3)
115(2)(b)(iii) | (5) | 115(5)
115(2)(b)(iii) | (6) | 115(6)
115(3) | (2) | 115(2)
115(4)(a) | (2)(a) | 115(2)(a)
115(4)(b) | (5) | 115(5)
115(4)(b) | (6) | 115(6)
115(5)(a) | (2) | 115(2)
115(5)(b) | (4) | 115(4)
115(6) | (1)(b) | 115(1)(b)
115(6) | (2) | 115(2)
115(6) | (4) | 115(4)
115(6) | (2)(a)(i) | 115(2)(a)(i)
115(6) | (b)(i) | 115(2)(b)(i)
116(2) | (1) | 116(1)
116(2)(c) | (b) | 116(2)(b)
117(1)(c) | 106 | 106
117(1)(c) | 47 | 47
117(2) | (1) | 117(1)
117(3) | 119(3) | 119(3)
117(4)(a) | (1)(a) | 117(1)(a)
117(4)(a) | (b) | 117(1)(b)
117(4)(a) | (c) | 117(1)(c)
117(4)(a) | 47 | 47
117(4)(c) | (1) | 117(1)
117(5) | (4)(b) | 117(4)(b)
118(2) | 206 | 206
119(1) | 118 | 118
119(1) | 121 | 121
119(3) | 117(1)(a) | 117(1)(a)
119(3) | (b) | 117(1)(b)
119(3) | (c) | 117(1)(c)
119(3) | (1)(a) | 117(1)(a)
119(3) | (b) | 117(1)(b)
119(3) | 47 | 47
119(5) | (4) | 119(4)
120(1) | 119 | 119
120(2) | (1) | 120(1)
120(3) | 121 | 121
120(3) | 119 | 119
120(4) | (1) | 120(1)
121(1) | 117 | 117
121(1) | 119 | 119
121(1) | 120 | 120
121(2) | (1) | 121(1)
122 | 117 | 117
122 | 119 | 119
124 | 117 | 117
124 | 119 | 119
126(2) | (1) | 126(1)
129(2) | (1) | 129(1)
134 | First | Sch1
135(1) | (3) | 135(3)
135(2) | (3) | 135(3)
135(2) | (1) | 135(1)
137(2) | (1)(b) | 137(1)(b)
138 | 5 | Part5
138 | 100 | 100
142(2) | (1) | 142(1)
143 | First | Sch1
145(b) | Second | Sch2
145A(1) | (2) | 145A(2)
145A(3) | (1) | 145A(1)
145A(4) | Second | Sch2
148(1) | 147 | 147
164(2) | (1) | 164(1)
164(4) | (3) | 164(3)
167(2) | (1) | 167(1)
167(2) | 2 | Sch1:Art12(2)
167(2) | 12 | Sch1:Art12
168(2) | (1) | 168(1)
172(2) | (3) | 172(3)
186(1)(a) | 2 | Part2
186(1)(b) | 2 | Part2
186(1)(d) | 2 | Part2
186(1)(e) | 47 | 47
186(1)(f) | 4 | Part4
186(1)(g) | 59 | 59
186(1)(h) | 89 | 89
186(1)(h) | (3) | 186(3)
186(1)(i) | 91 | 91
186(2) | (1) | 186(1)
187(2) | 113 | 113
191(2) | (1) | 191(1)
193(2)(a) | (1) | 193(1)
193(2)(b) | (1)(d) | 193(1)(d)
193(3) | (1)(d) | 193(1)(d)
193(4) | (1)(d) | 193(1)(d)
197(3) | (1) | 197(1)
202(1) | 113 | 113
202(2) | (1) | 202(1)
202(3)(a) | 113 | 113
202(3)(b) | 113 | 113
203(3) | 202 | 202
205(3) | (2) | 205(2)
206(a) | 205(1) | 205(1)
208(2) | (1) | 208(1)
210(2) | (1) | 210(1)
213(4)(a) | 14 | 14
213(4)(b) | 83 | 83
213(5) | 14(2) | 14(2)
216(2) | (1) | 216(1)
217(1) | 2 | Part2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping (Wreck Removal) Act 2017. -/
noncomputable def toMerchantShippingWreckRemovalAct : Tree Ref := refs% "
107(2) | 4 | 4"

theorem toMerchantShippingWreckRemovalAct_checked : Checked provisions MerchantShippingWreckRemovalAct.provisions toMerchantShippingWreckRemovalAct .nil :=
  checked MerchantShippingWreckRemovalAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
145(b) | 3(1) | 3(1)"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
145(b) | 3 | 3
145(b) | 72 | 72
145(b) | 2 | 2"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:Art3(a) | 14 | treaty
135(3) | 4 | treaty
136(1) | 1(d) | treaty
136(1) | (e) | treaty
136(1) | 2 | treaty
136(2) | 2 | treaty
136(2) | 2 | treaty
136(2)(a) | 1(a) | treaty
136(2)(a) | (b) | treaty
136(2)(a) | (c) | treaty
136(2)(a) | (f) | treaty
136(2)(b) | 1(f) | treaty
136(3) | 3 | treaty
136(3) | 6 | treaty
136(3) | 1(b) | treaty
136(4) | 2 | treaty
136(4) | 1 | treaty
137(1) | 6 | treaty
137(2) | 6 | treaty
138 | 1 | treaty
138 | 7 | treaty
139(1) | 1 | treaty
139(1) | 11 | treaty
139(2) | 11 | treaty
139(3) | 12 | treaty
140 | 2 | treaty
140 | 13 | treaty
142(1) | 6 | treaty
144(1) | 5(a) | amendingAct
144(1) | 16(b) | amendingAct
144(1) | (c) | amendingAct
144(2) | 16(a) | amendingAct
166(1)(b) | 2 | treaty
166(1)(b) | 16 | treaty
167(2) | 17 | treaty
167(2) | 18 | treaty
167(2) | 19 | treaty
174(4) | 15 | treaty
175(2) | 15 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:Art1(3) | 1(d) | treatyNumbering
Sch1:Art1(3) | (e) | treatyNumbering
Sch1:Art1(3) | (f) | treatyNumbering
Sch1:Art11(3) | 1(a) | treatyNumbering
Sch1:Art11(3) | (b) | treatyNumbering
Sch1:Art11(3) | (c) | treatyNumbering
Sch1:Art11(3) | 1(a) | treatyNumbering
Sch1:Art11(3) | (b) | treatyNumbering
Sch1:Art11(3) | (c) | treatyNumbering
Sch2:Art14(3) | 1(h) | treatyNumbering
Sch2:Art14(3) | (i) | treatyNumbering
Sch2:Art14(3) | (j) | treatyNumbering
136(2)(a) | 1 | noSchedule
136(2)(b) | 1(d) | noSchedule
136(2)(b) | (e) | noSchedule
136(2)(b) | (f) | noSchedule
137(1)(a) | 1(a)(i) | noSchedule
137(1)(b)(i) | 1(a)(i) | noSchedule
137(1)(b)(ii) | 1(b)(i) | noSchedule"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨1226, 337, 0, 39, 19⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingWreckRemovalAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toPublicUtilitiesAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingWreckRemovalAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toPublicUtilitiesAct_checked

end Law.MerchantShippingAct
