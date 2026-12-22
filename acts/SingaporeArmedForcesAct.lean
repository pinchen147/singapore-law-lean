import Law
import Tables.SingaporeArmedForcesAct
import Tables.PrisonsAct
import Tables.EnlistmentAct
import Tables.PenalCode
import Tables.CriminalProcedureCode
import Tables.MisuseOfDrugsAct
import Tables.HealthSciencesAuthorityAct
import Tables.FinancialProcedureAct
import Tables.PublicOrderAndSafetySpecialPowersAct
/-! Singapore Armed Forces Act 1972. 2020 Revised Edition. 477 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SingaporeArmedForcesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4 | 4
Sch | 61 | 61
Sch | 178 | 178
1(2) | 199 | 199
1(2) | 200 | 200
2(1) | 8 | 8
2(1)(b) | 83(1) | 83(1)
2(1)(b) | 82(5)(a) | 82(5)(a)
2(1)(b) | 4 | Part4
2(1)(b) | 80A | 80A
2(1)(b) | 7 | Part7
2(1)(b) | 82(5)(c) | 82(5)(c)
2(1)(b) | 7 | 7
2(1)(b) | 4 | Part4
2(4) | (3) | 2(3)
2(4) | (3) | 2(3)
2(5) | (4) | 2(4)
4 | 3 | 3
4 | the Schedule | Sch
7(3) | (2) | 7(2)
8(3) | (1)(g) | 8(1)(g)
8B(1) | (2) | 8B(2)
8B(1) | (3) | 8B(3)
8C(3) | (1) | 8C(1)
8C(4) | 113 | 113
8C(4) | 185 | 185
8C(4) | 187 | 187
8C(4) | 188 | 188
8C(4) | 189 | 189
8C(4) | 190 | 190
8C(4) | 191 | 191
8C(4) | (1) | 8C(1)
10(1) | 10A | 10A
10(2) | (1) | 10(1)
10(3) | (1) | 10(1)
10A(2) | (1) | 10A(1)
10B(2) | (1) | 10B(1)
10B(3) | (1) | 10B(1)
10B(6) | (1) | 10B(1)
10C(2) | (1) | 10C(1)
10C(3) | (1) | 10C(1)
15(2) | (1) | 15(1)
16(c) | (b) | 16(b)
18(b) | (a) | 18(a)
24 | 22 | 22
24 | 23 | 23
27 | 11 | 11
27 | 12 | 12
27 | 15 | 15
27 | 22 | 22
27 | 23 | 23
37(c) | (b) | 37(b)
48(2) | (1) | 48(1)
49 | 8C | 8C
53(2) | (1) | 53(1)
57(c) | 4 | Part4
60(b) | 72 | 72
61(1) | the Schedule | Sch
61(2) | the Schedule | Sch
64(2) | (1) | 64(1)
65 | 64(1) | 64(1)
65A(1) | 62(3) | 62(3)
65A(2) | 67(b)(ii) | 67(b)(ii)
65A(2) | 75(4)(a)(i) | 75(4)(a)(i)
65B(1) | 62(2) | 62(2)
65B(2) | 67(b)(iii) | 67(b)(iii)
65B(2) | 75(4)(a)(i) | 75(4)(a)(i)
65B(2) | (ii) | 75(4)(a)(ii)
71(1) | (2) | 71(2)
71(2) | (1) | 71(1)
72(2) | (1) | 72(1)
72(2) | 75(4)(a)(ii) | 75(4)(a)(ii)
73(1) | (2) | 73(2)
74 | 73 | 73
75(2) | (1) | 75(1)
75(3) | (1) | 75(1)
75(4) | (1)(a) | 75(1)(a)
77(3) | (1) | 77(1)
78(1) | (2) | 78(2)
78(2) | (1) | 78(1)
78(2) | (1) | 78(1)
78(3) | 111 | 111
81(2)(b) | (7) | 81(7)
81(3) | (6)(a) | 81(6)(a)
81(4)(a) | (6)(b) | 81(6)(b)
81(4)(a) | (7) | 81(7)
81(4)(b) | (5) | 81(5)
81(4)(b) | (6)(c) | 81(6)(c)
81(5) | (4)(b) | 81(4)(b)
81(6)(b) | (7) | 81(7)
81(6)(c) | (4)(b) | 81(4)(b)
81(8) | 93 | 93
81(9) | (7) | 81(7)
81(11) | (7) | 81(7)
81(12) | (13) | 81(13)
81(14) | (2) | 81(2)
81(14) | (8) | 81(8)
81(14) | (11) | 81(11)
82(2) | (1) | 82(1)
86(2) | (1) | 86(1)
87(1) | (2) | 87(2)
88(3) | (2)(a) | 88(2)(a)
88(5)(c)(i) | (3) | 88(3)
88(5)(c)(i) | 89(1)(b) | 89(1)(b)
88(5)(c)(i) | (c) | 89(1)(c)
88(5)(c)(i) | (2) | 89(2)
88(5)(c)(i) | (3) | 89(3)
88(5)(c)(ii) | (4)(a)(ii) | 88(4)(a)(ii)
88(5)(c)(ii) | 89(1)(a) | 89(1)(a)
88(6) | (4)(a)(i) | 88(4)(a)(i)
88(7) | (3)(a) | 88(3)(a)
88(7) | (4)(a)(ii) | 88(4)(a)(ii)
89(5) | (l)(a) | 89(l)(a)
89(5) | (4) | 89(4)
89(8) | (1)(a) | 89(1)(a)
89(8) | (b) | 89(1)(b)
89(8) | (2) | 89(2)
93(2) | (1) | 93(1)
94(1) | 93 | 93
96 | 112(3) | 112(3)
98(3) | (1) | 98(1)
98(3) | (2) | 98(2)
99(1)(b) | 34 | 34
102(2) | (1) | 102(1)
107(3) | (2) | 107(2)
109(1) | 111 | 111
109(2) | (1) | 109(1)
109(2) | 111 | 111
109(3) | (2) | 109(2)
109(3)(a) | 17(2) | 17(2)
109(3)(b) | 17(2) | 17(2)
111(1) | (2) | 111(2)
112(1) | (2) | 112(2)
112(1)(l)(ii) | 118(1)(c) | 118(1)(c)
112(1)(l)(ii) | (d) | 118(1)(d)
112(1)(l)(ii) | (e) | 118(1)(e)
112(1)(l)(ii) | (f) | 118(1)(f)
112(1)(l)(ii) | (g) | 118(1)(g)
112(1)(l)(ii) | (h) | 118(1)(h)
112(1)(l)(ii) | (j) | 118(1)(j)
112(1)(l)(ii) | (k) | 118(1)(k)
112(1)(l)(ii) | (l) | 118(1)(l)
112(1)(l)(ii) | 118(10) | 118(10)
112(1)(l)(ii) | (11) | 118(11)
112(1)(l)(ii) | (13) | 118(13)
112(1)(l)(ii) | (14) | 118(14)
112(4) | (3) | 112(3)
116(4)(b) | (3) | 116(3)
116(5) | (4) | 116(4)
116(5) | 129 | 129
116(6)(d)(i) | 90 | 90
116(8) | 156(4) | 156(4)
116(9) | (3) | 116(3)
117(1) | 149 | 149
117(1) | 150 | 150
118(1) | 112(1) | 112(1)
118(2) | (1) | 118(1)
118(7) | 112(1) | 112(1)
118(12) | (10) | 118(10)
118(14) | (1) | 118(1)
118(15) | (14) | 118(14)
118(16) | 17 | 17
118(16) | 19 | 19
118(16) | 21 | 21
118(16) | 22 | 22
118(16) | 23 | 23
118(16) | 47 | 47
118(17) | 17 | 17
118(17) | 19 | 19
118(17) | 25 | 25
118(17) | 26 | 26
118(18) | (17) | 118(17)
118(19) | (17) | 118(17)
118(19) | (1)(e) | 118(1)(e)
119(1) | (2) | 119(2)
119(3)(a) | 15 | 15
120(1) | (2) | 120(2)
120(1) | (3) | 120(3)
121(2) | 120 | 120
125(1) | 118(16) | 118(16)
125(1) | 119 | 119
127(3) | (1) | 127(1)
127(3) | (2) | 127(2)
127(4) | (2) | 127(2)
129(6) | (5) | 129(5)
129(10) | (9) | 129(9)
129(10) | (2) | 129(2)
129(10) | (6) | 129(6)
130 | 129 | 129
131 | 132(1) | 132(1)
138(4) | (1) | 138(1)
138(4) | (2) | 138(2)
138(4) | (3) | 138(3)
140(3) | (2) | 140(2)
142(4) | 149 | 149
142(5)(a)(i) | 149 | 149
144(2) | (1) | 144(1)
145(3) | (1) | 145(1)
145(3) | (2) | 145(2)
147 | 142 | 142
147 | 143 | 143
147 | 144 | 144
149(2) | (1) | 149(1)
149(2) | 152 | 152
149(3)(a) | (2) | 149(2)
150(1) | 142(4) | 142(4)
150(1) | 149 | 149
150(3) | (2) | 150(2)
152(2) | (1) | 152(1)
152(3) | (1)(c) | 152(1)(c)
152(4) | (1)(b) | 152(1)(b)
153(1) | 152 | 152
156(1) | (4) | 156(4)
156(4)(a) | 129 | 129
157(2) | (1) | 157(1)
157(3) | (1) | 157(1)
157(4) | (3) | 157(3)
158(2) | (1) | 158(1)
163(1) | 169 | 169
163(1) | 164 | 164
163(1) | 165 | 165
163(1) | 166 | 166
163(2) | (1) | 163(1)
166(2) | (1) | 166(1)
167(1) | 109(2) | 109(2)
167(3) | (1) | 167(1)
167(3) | (2) | 167(2)
168(1) | 109(2) | 109(2)
168(1) | (2) | 168(2)
168(1) | (3) | 168(3)
168(1) | (4) | 168(4)
168(2) | 109(2) | 109(2)
168(3) | 109(2) | 109(2)
168(3) | (2) | 168(2)
168(3)(b) | 109(2) | 109(2)
168(4) | (3) | 168(3)
171(3) | (2) | 171(2)
171(4) | (2) | 171(2)
171(4) | (3) | 171(3)
177 | 178 | 178
178(1) | 177(a) | 177(a)
178(1) | the Schedule | Sch
178(2) | 177(a) | 177(a)
178(2) | the Schedule | Sch
179(2)(a) | 177(a) | 177(a)
179(2)(a) | (1) | 179(1)
179(2)(a) | 4 | Part4
179(2)(b) | (1) | 179(1)
179(2)(b) | 4 | Part4
181(5) | (4) | 181(4)
181(7) | (6) | 181(6)
181(8) | (6) | 181(6)
181(8) | (5) | 181(5)
181(9) | (6) | 181(6)
181(9) | (7) | 181(7)
181(9) | 177 | 177
181(9) | 178 | 178
181(9) | (6) | 181(6)
182(2) | (1) | 182(1)
182(3) | (1) | 182(1)
182(3) | 177 | 177
182(3) | 178 | 178
182(3) | (1) | 182(1)
182B(2) | (1) | 182B(1)
182B(3) | (1) | 182B(1)
182D(2) | (1) | 182D(1)
182I(2) | (1) | 182I(1)
186 | 113 | 113
188 | 49 | 49
190(2) | (1) | 190(1)
193(1)(a)(i) | 12(d) | 12(d)
193(1)(a)(i) | 14 | 14
193(1)(h) | 9 | Part9
193(2) | (1) | 193(1)
193(2)(a) | (1) | 193(1)
193(2)(b) | (1) | 193(1)
193(3) | 9 | Part9
193(4) | (3) | 193(3)
197(1)(a)(i) | 69(2) | 69(2)
197(1)(a)(i) | 70(2) | 70(2)
197(1)(a)(i) | 70A(2) | 70A(2)
197(1)(a)(i) | 70B(2) | 70B(2)
197(1)(a)(i) | 72(7) | 72(7)
197(1)(a)(i) | 118(1)(j) | 118(1)(j)
197(1)(a)(ii) | 73 | 73
197(1)(a)(ii) | 118(14) | 118(14)
197(1)(b) | 72 | 72
197(1)(c)(i) | 142 | 142
197(1)(c)(ii) | 143 | 143
197(1)(c)(ii) | 144 | 144
197(1)(c)(iii) | 142 | 142
197(1)(c)(iv) | 142 | 142
197(1)(c)(v) | 142 | 142
197(1)(d) | 75(1) | 75(1)
197(1)(d) | 116(6) | 116(6)
197(1)(e) | 10 | Part10
197(1)(e) | 193(3) | 193(3)
197(2) | (1) | 197(1)
197(3) | (1) | 197(1)
197(3) | (2) | 197(2)
197(4) | (1) | 197(1)
197(5) | 8C(1) | 8C(1)
197(5)(a) | 75(1) | 75(1)
197(5)(a) | (1)(d) | 197(1)(d)
197(5)(b) | 193(3) | 193(3)
197(5)(b) | (1)(e) | 197(1)(e)
197(6)(a) | 75(3) | 75(3)
197(6)(a) | 75(1) | 75(1)
197(6)(b) | 116(2) | 116(2)
197(6)(b) | (1)(d) | 197(1)(d)
198 | 199 | 199
198 | 200 | 200
200(1) | 199(a) | 199(a)
200(2) | 199(b) | 199(b)
201 | 199(a) | 199(a)
201 | 199(b) | 199(b)
201A | 201C(2) | 201C(2)
201B(2) | (1) | 201B(1)
201B(3) | 201E | 201E
201B(3) | 201F | 201F
201B(3) | (1) | 201B(1)
201B(3)(f) | (a) | 201B(3)(a)
201B(3)(f) | (e) | 201B(3)(e)
201B(4) | 201E | 201E
201B(4) | 201F | 201F
201B(4) | (1) | 201B(1)
201B(4)(g) | (a) | 201B(4)(a)
201B(4)(g) | (f) | 201B(4)(f)
201B(5) | (3) | 201B(3)
201B(5) | (4) | 201B(4)
201C(3) | (1) | 201C(1)
201C(4) | (1) | 201C(1)
201C(4)(d) | (9) | 201C(9)
201C(5) | (1) | 201C(1)
201C(5) | (4) | 201C(4)
201C(6) | (1) | 201C(1)
201C(7) | (1) | 201C(1)
201C(8) | (1) | 201C(1)
201C(8) | (7) | 201C(7)
201C(9) | 201E | 201E
201C(9) | 201F | 201F
201C(9) | (1) | 201C(1)
201C(9)(b) | (f) | 201C(9)(f)
201C(9)(c) | (f) | 201C(9)(f)
201C(9)(d) | (c) | 201C(9)(c)
201C(9)(d) | (f) | 201C(9)(f)
201C(9)(e) | (f) | 201C(9)(f)
201C(9)(f) | 4 | Part4
201C(9)(f) | 17 | 17
201C(9)(f) | 24 | 24
201C(10)(b) | (1) | 201C(1)
201C(10)(c) | (1) | 201C(1)
201C(11) | (9) | 201C(9)
201C(11) | (f) | 201C(9)(f)
201C(11)(a) | (9)(b) | 201C(9)(b)
201C(11)(a) | (c) | 201C(9)(c)
201C(11)(b) | (9)(e) | 201C(9)(e)
201D | 201C(9) | 201C(9)
201E(1) | 201B(3) | 201B(3)
201E(1) | (4) | 201B(4)
201E(1) | 201C(9) | 201C(9)
201E(2) | (1)(a) | 201E(1)(a)
201E(4) | (1)(b) | 201E(1)(b)
201F(1) | 201B(3) | 201B(3)
201F(1) | (4) | 201B(4)
201F(1) | 201C(9) | 201C(9)
201F(1)(a)(ii) | 201C(1) | 201C(1)
201F(1)(b) | 201C(9)(f) | 201C(9)(f)
201G(1) | 201B(3) | 201B(3)
201G(1) | (4) | 201B(4)
201G(1) | 201C(9) | 201C(9)
201G(2) | 201B(3) | 201B(3)
201G(2) | (4) | 201B(4)
201G(2) | 201C(9) | 201C(9)
201G(2)(c) | (b) | 201G(2)(b)
201G(4) | 201B(3) | 201B(3)
201G(4) | (4) | 201B(4)
205(l) | 8C | 8C
205A(3)(a) | 205 | 205
205A(3)(b) | 205 | 205
205A(3)(c) | 205 | 205
205A(4) | (3) | 205A(3)
205B(2) | 206(1) | 206(1)
205B(4) | 205A | 205A
205B(5) | (3)(a) | 205B(3)(a)
205B(5) | (b) | 205B(3)(b)
205B(5) | (4) | 205B(4)
205C(6) | (5) | 205C(5)
205D(1) | 205 | 205
205D(3) | 205 | 205
205D(3) | 205A | 205A
206(1)(a) | 205 | 205
206(1)(b) | 205A | 205A
206(2) | 205 | 205
206A(1) | 205 | 205
206A(1) | 205A | 205A
206A(2) | 205 | 205
206A(2) | 205A | 205A
208(2) | (1) | 208(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
89(5) | (l)(a) | 89(l)(a) | text lost by the parser"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
2(1) | 3 | 3
123 | 20 | 20"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
3(b) | 14 | 14
3(b) | 16 | 16
3(b) | 17 | 17
118(17) | 14(1)(b) | 14(1)(b)
118(17)(b) | 14 | 14"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
81(7)(b) | 121 | 121
81(7)(b) | 121A | 121A
112(1)(a) | 121 | 121
112(1)(a) | 121A | 121A
112(1)(g) | 121 | 121
112(1)(g) | 121A | 121A
127(3) | 121 | 121
127(3) | 121A | 121A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
94(2) | (1)(e) | 319(1)(e)
201C(9)(a) | 63 | 63
201C(9)(a) | 68 | 68
201C(9)(a) | 75 | 75
201C(9)(a) | 85 | 85
201G(1) | 66(3) | 66(3)
201G(1) | (4) | 66(4)
201G(1) | (5) | 66(5)
201G(1) | 66(1) | 66(1)
201G(1) | (2) | 66(2)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
99(1)(a)(ii) | 16(a)(ii) | 16(a)(ii)
99(2) | 2 | 2"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
99(2) | 3 | 3"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
197(1) | 19 | 19
205C(2)(a) | 7 | 7"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- To Public Order and Safety (Special Powers) Act 2018. -/
noncomputable def toPublicOrderAndSafetySpecialPowersAct : Tree Ref := refs% "
201C(9)(f) | 31 | 31
201C(9)(f) | 48 | 48
201C(9)(f)(iii) | 19(1) | 19(1)
201C(9)(f)(iii) | 21(1) | 21(1)
201C(9)(f)(iv) | 28 | 28
201C(9)(f)(iv) | 31 | 31
201C(11)(a) | 16 | 16
201C(11)(a) | 18 | 18
201C(11)(a) | 19 | 19
201C(11)(a) | 20 | 20
201C(11)(b) | 16 | 16
201C(11)(b) | 22 | 22
201C(11)(b) | 23 | 23
201C(11)(b) | 25 | 25
201C(11)(b) | 26 | 26"

theorem toPublicOrderAndSafetySpecialPowersAct_checked : Checked provisions PublicOrderAndSafetySpecialPowersAct.provisions toPublicOrderAndSafetySpecialPowersAct .nil :=
  checked PublicOrderAndSafetySpecialPowersAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
10(5) | 78 | notHeld
94(1) | 123 | earlierVersion
94(1) | 148 | earlierVersion
94(1) | 244 | earlierVersion
94(1) | 256 | earlierVersion
94(1) | 262 | earlierVersion
94(1) | 268 | earlierVersion
94(1) | 282 | earlierVersion
94(1) | 283 | earlierVersion
94(1) | 284 | earlierVersion
94(1) | 290 | earlierVersion
94(1) | 293 | earlierVersion
94(1) | 294 | earlierVersion
94(1) | 296 | earlierVersion
94(1) | 297 | earlierVersion
94(1) | 319 | earlierVersion
94(1) | 320 | earlierVersion
94(1) | 326 | earlierVersion
94(1) | 332 | earlierVersion
94(1) | 359 | earlierVersion
94(1) | 360 | earlierVersion
94(1) | 364 | earlierVersion
94(1) | 365 | earlierVersion
94(1) | 366 | earlierVersion
94(1) | 368 | earlierVersion
94(1) | 372 | earlierVersion
94(1) | 391 | earlierVersion
94(1) | 423 | earlierVersion
94(1) | 426 | earlierVersion
94(1) | (1)(e) | earlierVersion
94(2) | 319 | earlierVersion
94(3) | 328 | earlierVersion
94(4) | 332 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1438, 444, 1, 33, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPrisonsAct.size + toEnlistmentAct.size + toPenalCode.size + toCriminalProcedureCode.size + toMisuseOfDrugsAct.size + toHealthSciencesAuthorityAct.size + toFinancialProcedureAct.size + toPublicOrderAndSafetySpecialPowersAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPrisonsAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toPenalCode_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toFinancialProcedureAct_checked
#print axioms toPublicOrderAndSafetySpecialPowersAct_checked

end Law.SingaporeArmedForcesAct
