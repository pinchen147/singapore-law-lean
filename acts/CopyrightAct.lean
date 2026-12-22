import Law
import Tables.CopyrightAct
import Tables.BroadcastingAct
import Tables.EmploymentAct
import Tables.NationalLibraryBoardAct
import Tables.PublicSectorGovernanceAct
import Tables.LayoutDesignsOfIntegratedCircuitsAct
import Tables.NewspaperAndPrintingPressesAct
import Tables.PatentsAct
import Tables.RegisteredDesignsAct
import Tables.UnfairContractTermsAct
import Tables.CustomsAct
import Tables.RegulationOfImportsAndExportsAct
import Tables.PoliceForceAct
import Tables.LegalProfessionAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.GovernmentProceedingsAct
import Tables.ElectronicTransactionsAct
import Tables.InterpretationAct
import Tables.IntellectualPropertyOfficeOfSingaporeAct
/-! Copyright Act 2021. 2020 Revised Edition. 1086 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CopyrightAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | 2 | Part9Div2
1(2) | 9 | Part9
1(2) | 501(2) | 501(2)
1(2) | (3) | 501(3)
1(2) | 507(4)(c) | 507(4)(c)
1(2) | (10) | 507(10)
3(1) | (2) | 3(2)
3(3) | 4 | 4
4(1) | (2) | 4(2)
4(3) | (2) | 4(2)
4(4) | (1)(b) | 4(1)(b)
4(4) | (2) | 4(2)
4(5) | (1) | 4(1)
7(1)(a) | 17 | 17
7(1)(b) | 18 | 18
7(1)(b) | 92 | 92
7(1)(b) | 20(1) | 20(1)
7(1)(b) | 9 | 9
7(1)(b) | 94 | 94
7(1)(b) | 84 | 84
7(1)(b) | 90 | 90
7(1)(b) | 87 | 87
7(1)(b) | 27 | 27
7(1)(b) | 28 | 28
7(1)(b) | 20(2) | 20(2)
7(1)(b) | 34 | 34
7(1)(b) | 35(1) | 35(1)
7(1)(b) | 74 | 74
7(1)(b) | 73(2) | 73(2)
7(1)(b) | 75 | 75
7(1)(b) | 61 | 61
7(1)(b) | 13(2) | 13(2)
7(1)(b) | 13(3) | 13(3)
7(1)(b) | (2) | Part2Div3Sub2
7(1)(b) | 3 | Part2Div3
7(1)(b) | 2 | Part2
7(1)(b) | 93 | 93
7(1)(b) | 73(1) | 73(1)
7(1)(b) | 15 | 15
7(1)(b) | 20(2) | 20(2)
7(1)(b) | 83 | 83
7(1)(b) | 20(2) | 20(2)
7(1)(b) | 103 | 103
7(1)(a) | 24(1) | 24(1)
7(1)(b) | 46(2) | 46(2)
7(1)(b) | 99 | 99
7(1)(b) | 88 | 88
7(1)(b) | 140(3) | 140(3)
7(1)(b) | 98 | 98
7(1)(b) | 89 | 89
7(1)(b) | 86 | 86
7(1)(b) | 13(1) | 13(1)
7(1)(b) | 62 | 62
7(1)(b) | 76(1) | 76(1)
7(1)(b) | 67 | 67
7(1)(b) | 85 | 85
7(1)(b) | 20(2) | 20(2)
7(1)(b) | 81(2) | 81(2)
7(1)(b) | 4 | Part4
7(1)(b) | 174 | 174
7(1)(b) | 91 | 91
7(1)(b) | 77 | 77
7(1)(b) | 78 | 78
7(1)(b) | 37(1) | 37(1)
7(1)(b) | 65 | 65
7(1)(b) | 38(1) | 38(1)
7(1)(b) | 97 | 97
7(1)(b) | 96 | 96
7(1)(b) | 20(2) | 20(2)
7(1)(b) | 79 | 79
7(1)(b) | 30 | 30
7(1)(b) | 21 | 21
7(1)(b) | 24(2)(c) | 24(2)(c)
7(1)(b) | 24(2)(b) | 24(2)(b)
7(1)(b) | 29 | 29
7(1)(b) | 24(2)(a) | 24(2)(a)
7(1)(b) | 8 | 8
7(1)(b) | 10 | 10
12(2) | (1) | 12(1)
13(2)(a)(ii) | (i) | 13(2)(a)(i)
14(b) | 4 | Part4
15(1) | (2) | 15(2)
20(1)(a)(iii) | (i) | 20(1)(a)(i)
24(2)(a) | (1)(a) | 24(1)(a)
24(2)(b) | (1)(b) | 24(1)(b)
24(2)(c)(i) | (1)(b)(i) | 24(1)(b)(i)
24(2)(c)(ii) | (1)(b)(ii) | 24(1)(b)(ii)
35(1)(b) | (a) | 35(1)(a)
35(2) | (1) | 35(1)
35(2)(b)(i) | (a) | 35(2)(a)
35(2)(b)(ii)(A) | (a) | 35(2)(a)
35(2)(b)(ii)(B) | (a) | 35(2)(a)
35(3) | (1) | 35(1)
35(3) | (b) | 35(2)(b)
35(3) | (2) | 35(2)
37(2) | (1) | 37(1)
38(2) | (6) | Part2Div3Sub6
39(2) | 110 | 110
39(2) | 145 | 145
41(2) | (1) | 41(1)
46(2) | (1) | 46(1)
48(2) | (1) | 48(1)
53(1) | (2) | 53(2)
53(1) | 58 | 58
53(1) | 59 | 59
53(1) | 60 | 60
53(2)(a) | 39 | 39
54(1) | 58 | 58
54(1) | 59 | 59
54(1) | 60 | 60
54(2) | 39 | 39
54(2) | (1) | 54(1)
55 | 58 | 58
55 | 59 | 59
55 | 60 | 60
56 | 58 | 58
56 | 59 | 59
56 | 60 | 60
57 | 58 | 58
57 | 59 | 59
57 | 60 | 60
58(2)(b) | 1 | Part7Div1
58(2)(b) | 2 | Part7Div2
58(2)(b) | 7 | Part7
58(5) | 230(3) | 230(3)
58(5) | (4) | 58(4)
58(6) | (4) | 58(4)
58(6) | (5) | 58(5)
58(6)(b) | 1 | Part7Div1
58(6)(b) | 2 | Part7Div2
58(6)(b) | 7 | Part7
59(1) | 53 | 53
59(1) | 54 | 54
59(1) | 55 | 55
59(1) | 56 | 56
59(1) | 57 | 57
59(1) | 58 | 58
60(1)(a) | 223(4) | 223(4)
60(1)(b) | 225(3) | 225(3)
60(1)(c) | 226(3) | 226(3)
60(1)(d) | 227(3) | 227(3)
60(1)(e) | 228(3) | 228(3)
60(1)(f) | 229(3) | 229(3)
60(1)(g) | 233(3) | 233(3)
60(1)(h) | 244(5) | 244(5)
60(1)(i) | 278(3) | 278(3)
60(1)(j) | 281(3) | 281(3)
60(1)(k) | 283(3) | 283(3)
60(1)(l) | 287 | 287
60(2) | (1) | 60(1)
60(2) | 53(2) | 53(2)
61(2) | (1) | 61(1)
64(2) | (1) | 64(1)
64(3) | (2) | 64(2)
65(2) | (1) | 65(1)
75(1) | (2) | 75(2)
76(1)(a) | (2) | 76(2)
76(2) | (1)(a) | 76(1)(a)
76(2)(b)(ii) | (1) | Part2Div4Sub1
81(2) | (1) | 81(1)
83(j) | (a) | 83(a)
83(j) | (i) | 83(i)
83(j) | (a) | 83(a)
83(j) | (i) | 83(i)
83(k) | (a) | 83(a)
83(k) | (j) | 83(j)
83(k) | (a) | 83(a)
83(k) | (j) | 83(j)
98(2) | (1)(a) | 98(1)(a)
102(1) | 139 | 139
102(3) | (2) | 102(2)
102(4)(a)(ii) | (i) | 102(4)(a)(i)
106 | 5(1) | 5(1)
107(2) | (1) | 107(1)
110(1) | 109 | 109
110(1)(b) | (a) | 110(1)(a)
112(1)(f) | (a) | 112(1)(a)
112(1)(f) | (e) | 112(1)(e)
112(2) | (1)(g) | 112(1)(g)
112(3) | (2) | 112(2)
114(4) | 110(1)(b) | 110(1)(b)
115(1) | 114 | 114
115(2) | 114 | 114
115(3) | 114 | 114
115(4) | 110(1)(b) | 110(1)(b)
116(1) | 114 | 114
116(1) | 115 | 115
116(2) | (3) | 116(3)
116(3) | 58(5) | 58(5)
116(4)(b) | 114(3)(a) | 114(3)(a)
116(4)(b) | 116(4) | 116(4)
117(2) | (1) | 117(1)
122(1) | (2) | 122(2)
122(1) | (3) | 122(3)
122(3)(b) | 522 | 522
125(1) | (2) | 125(2)
125(3)(a) | (b) | 125(3)(b)
125(3)(b) | 58(5) | 58(5)
128 | 129 | 129
130(2) | (1) | 130(1)
131(2) | (1) | 131(1)
133(1)(a) | (2) | 133(2)
133(2) | (1)(a) | 133(1)(a)
133(3) | (1) | 133(1)
133(3) | (2) | 133(2)
134(2) | 133 | 133
134(3) | (4) | 134(4)
134(5) | (3) | 134(3)
134(5) | (4) | 134(4)
134(6) | (1) | 134(1)
135(1)(c) | (b) | 135(1)(b)
135(2) | 133 | 133
135(3) | (4) | 135(4)
135(3) | (5) | 135(5)
135(3) | (6) | 135(6)
135(6) | (3) | 135(3)
135(6) | (4) | 135(4)
135(6) | (5) | 135(5)
135(7)(a) | (1)(a) | 135(1)(a)
135(7)(b) | (1)(b) | 135(1)(b)
136(1) | (3) | 136(3)
136(1) | (4) | 136(4)
136(1) | 133 | 133
136(1) | 134 | 134
136(1) | 135 | 135
136(1)(b) | 110 | 110
136(1)(c)(ii) | 117(1)(b)(ii) | 117(1)(b)(ii)
136(2) | (1) | 136(1)
136(3) | 133 | 133
136(3) | 134 | 134
136(3) | 135 | 135
136(4) | (3) | 136(3)
139(d) | 121(b) | 121(b)
140(2)(b) | 133 | 133
140(2)(b) | 134 | 134
140(2)(b) | 135 | 135
140(2)(b) | 136 | 136
140(3) | 141 | 141
141(2) | 143 | 143
144(3) | 133 | 133
144(3) | 134 | 134
144(3) | 135 | 135
144(3) | 136 | 136
145(3) | (1) | Part3Div9Sub1
146(2) | (1) | 146(1)
147(2) | (1) | 147(1)
147(3) | 146 | 146
148(2) | (1) | 148(1)
148(3) | 146 | 146
149(2) | 147 | 147
149(3) | 148 | 148
151(1) | 121(b) | 121(b)
151(2) | 146 | 146
152(1) | 5 | Part5
153(2) | (1)(b) | 153(1)(b)
153(2) | (1)(a) | 153(1)(a)
155 | 6 | Part6
155 | (3) | Part6Sub3
159(3) | 1 | Part6Div1
159(3) | 6 | Part6
160(2)(c) | 305 | 305
161(3) | (2) | 161(2)
164(2) | (1)(c) | 164(1)(c)
164(2) | (1)(c)(ii) | 164(1)(c)(ii)
164(3) | (1)(c) | 164(1)(c)
164(3) | (2) | 164(2)
165(1) | 164 | 164
165(3) | (2)(c) | 165(2)(c)
165(3) | (2)(c)(ii) | 165(2)(c)(ii)
165(4) | (2)(c) | 165(2)(c)
165(4) | (3) | 165(3)
166(2)(b) | 134 | 134
166(2)(b) | 135 | 135
167(1)(b) | 166 | 166
171(2)(b) | 135 | 135
175 | 5 | Part5
176 | 5 | Part5
176(c)(ii)(A) | 175 | 175
178 | 177 | 177
179 | 6 | Part6
180(1) | 177 | 177
180(2) | (1) | 180(1)
180(3) | (2)(b) | 180(2)(b)
181(1) | 177 | 177
186(1) | 187 | 187
186(2) | (1) | 186(1)
186(3) | (2)(b) | 186(2)(b)
187(1)(a) | 6 | Part5Div6
187(1)(a) | 234 | 234
187(1)(b) | 7 | Part5Div7
187(1)(c) | 8 | Part5Div8
187(1)(d) | 17 | Part5Div17
187(2) | (1) | 187(1)
187(2) | (1) | 187(1)
188(2) | (1)(b) | 188(1)(b)
189(1)(b) | (2) | 189(2)
191 | 192 | 192
191 | 193 | 193
191 | 194 | 194
193(2) | (1)(a) | 193(1)(a)
193(2) | 191 | 191
194(1) | 191 | 191
194(2) | (1) | 194(1)
195(2) | (1) | 195(1)
196(1) | (2) | 196(2)
197(1) | (2) | 197(2)
198(1) | (2) | 198(2)
198(1) | 199 | 199
198(2)(d) | (1)(a) | 198(1)(a)
198(2)(d) | 301 | 301
198(3) | (2)(e) | 198(2)(e)
198(4)(b)(ii) | (2)(e) | 198(2)(e)
198(6)(a) | 195 | 195
199(1) | 198 | 198
199(6)(a) | 198(2)(e) | 198(2)(e)
199(6)(b) | (1) | 199(1)
200(1) | (2) | 200(2)
201(1) | (2) | 201(2)
203(1) | (2) | 203(2)
203(3)(b)(i) | (1) | 203(1)
203(3)(b)(ii) | (1) | 203(1)
203(3)(b)(iv) | (1) | 203(1)
204(1) | (2) | 204(2)
204(2)(b) | 4 | Part7Div4
204(2)(b) | 7 | Part7
204(2)(f) | (1)(b) | 204(1)(b)
204(2)(g)(i) | (1) | 204(1)
204(2)(g)(ii)(A) | (1) | 204(1)
205(1) | (2) | 205(2)
205(3) | (4) | 205(4)
205(5) | (6) | 205(6)
207(2) | (1)(b)(ii) | 207(1)(b)(ii)
211(1) | (2) | 211(2)
211(2)(j) | (1)(a) | 211(1)(a)
211(2)(j) | 301 | 301
211(3) | (1)(b) | 211(1)(b)
211(3) | (1)(c) | 211(1)(c)
212(1) | (2) | 212(2)
212(2)(e) | (1)(a) | 212(1)(a)
212(2)(e)(ii) | 301 | 301
212(3) | (1)(b) | 212(1)(b)
213(1) | (2) | 213(2)
213(3) | (1)(b) | 213(1)(b)
213(3) | (c) | 213(1)(c)
214(1) | (2) | 214(2)
217(1) | (2) | 217(2)
217(2)(e) | 301 | 301
218(1) | (2) | 218(2)
222(1) | (2) | 222(2)
223(1) | (2) | 223(2)
223(3) | (2)(e) | 223(2)(e)
224(1) | (2) | 224(2)
225(1) | (2) | 225(2)
225(1)(g) | (d) | 225(1)(d)
225(1)(g) | (e) | 225(1)(e)
225(1)(g) | (f) | 225(1)(f)
226(1) | (2) | 226(2)
226(2)(h) | (1)(a) | 226(1)(a)
226(2)(h) | 301 | 301
227(1) | (2) | 227(2)
227(2)(f) | (1)(a) | 227(1)(a)
227(2)(f) | 301 | 301
228(1) | (2) | 228(2)
229(1) | (2) | 229(2)
229(4) | 230 | 230
230(2)(c) | (1) | 230(1)
230(2)(d) | (1) | 230(1)
230(3) | (1) | 230(1)
231(1) | 230 | 230
232(1) | (2) | 232(2)
232(2)(d) | (c)(i) | 232(2)(c)(i)
232(2)(e) | (c)(i) | 232(2)(c)(i)
232(2)(e) | (ii) | 232(2)(c)(ii)
232(2)(e)(ii) | (c)(ii) | 232(2)(c)(ii)
232(2)(f) | (c)(iv) | 232(2)(c)(iv)
232(2)(g) | 301 | 301
233(1) | (2) | 233(2)
233(2)(d)(i) | (c) | 233(2)(c)
234(1)(c)(ii) | 226 | 226
234(1)(d) | 301 | 301
234(2)(c) | (b) | 234(2)(b)
234(2)(c) | (1)(b)(ii) | 234(1)(b)(ii)
236(1) | (2) | 236(2)
237(1) | (2) | 237(2)
238(1) | (2) | 238(2)
239(1) | (2) | 239(2)
239(3)(b) | (a) | 239(3)(a)
240(1) | (2) | 240(2)
241(1) | (2) | 241(2)
241(2)(c) | 237 | 237
241(2)(c) | 238 | 238
241(2)(c) | 239 | 239
243(b) | (b) | 243(b)
244(1) | (2) | 244(2)
244(2)(b) | 187 | 187
244(2)(e)(ii)(B) | 325 | 325
244(3) | (1) | 244(1)
244(4)(a) | (1) | 244(1)
245(c) | (b)(i) | 245(b)(i)
245(c) | (b)(ii) | 245(b)(ii)
246(1) | (2) | 246(2)
247(1) | (2) | 247(2)
247(3) | (4) | 247(4)
248(1) | (2) | 248(2)
251(1) | (2) | 251(2)
252(1) | (2) | 252(2)
253(1) | (2) | 253(2)
255(1) | (2) | 255(2)
255(3) | 256 | 256
256(1) | (2) | 256(2)
258(4) | (1)(b) | 258(1)(b)
258(4) | (2)(b) | 258(2)(b)
258(4) | (3) | 258(3)
258(5) | (1) | 258(1)
258(5) | (2) | 258(2)
258(5) | (3) | 258(3)
259(3) | 260(4) | 260(4)
260(1) | (3) | 260(3)
260(1) | (4) | 260(4)
260(1)(f) | (e)(i) | 260(1)(e)(i)
260(1)(f) | (ii) | 260(1)(e)(ii)
260(2) | (1)(b) | 260(1)(b)
260(2) | (c) | 260(1)(c)
260(3) | (1) | 260(1)
260(4) | (1) | 260(1)
260(4)(a) | (1)(b) | 260(1)(b)
260(4)(b) | (1)(b) | 260(1)(b)
261(2)(b)(i) | 260 | 260
261(2)(e) | (1) | 261(1)
261(3) | (2)(c) | 261(2)(c)
261(3) | (d) | 261(2)(d)
262(2) | (1) | 262(1)
262(3) | (2) | 262(2)
262(4) | (1) | 262(1)
262(4) | (2) | 262(2)
262(4) | (3) | 262(3)
263 | 262 | 262
265(1)(c) | (a)(iii) | 20(1)(a)(iii)
265(1)(c) | 20(1) | 20(1)
265(2)(b)(ii) | (a) | 265(2)(a)
265(2)(d)(ii) | (c) | 265(2)(c)
266(1) | (2) | 266(2)
267(1) | (2) | 267(2)
268(2) | (1) | 268(1)
272(2) | 273 | 273
273(1) | (2) | 273(2)
273(1) | 272 | 272
273(2) | (1) | 273(1)
273(2) | 272 | 272
273(3) | 272 | 272
274(1) | (3) | 274(3)
274(2) | (3) | 274(3)
274(3) | (1) | 274(1)
274(3) | (2) | 274(2)
274(4) | (3) | 274(3)
275(1) | (2) | 275(2)
276 | 275 | 275
277(1)(a) | (b) | 277(1)(b)
277(1)(a) | (c) | 277(1)(c)
277(2) | (1)(a)(ii) | 277(1)(a)(ii)
278(1) | (2) | 278(2)
278(2)(d)(ii) | (i) | 278(2)(d)(i)
279(1) | (2) | 279(2)
280(2) | (1)(b) | 280(1)(b)
281(1) | (2) | 281(2)
281(2)(d)(ii) | 280(1)(c) | 280(1)(c)
282(1) | (2) | 282(2)
283(1) | (2) | 283(2)
284(2) | (1)(b) | 284(1)(b)
285(3) | (2) | 285(2)
286(3) | (2) | 286(2)
288(1) | 285 | 285
289 | 288 | 288
292(1) | (2) | 292(2)
293(1) | (2) | 293(2)
294(4) | (2) | 294(2)
294(4) | (3) | 294(3)
294(5) | (2) | 294(2)
294(5) | (3) | 294(3)
294(5) | (4) | 294(4)
294(5) | (2) | 294(2)
294(5) | (3) | 294(3)
295(1) | (2) | 295(2)
296(1) | (2) | 296(2)
297(1) | (2) | 297(2)
297(2) | (1) | 297(1)
297(2)(b) | 295 | 295
299(1) | (2) | 299(2)
299(3) | (1)(a) | 299(1)(a)
299(4) | (1)(b) | 299(1)(b)
300(1) | (2) | 300(2)
301(1)(a) | 4 | Part5Div4
301(1)(b) | 227 | 227
301(1)(b) | 232 | 232
301(2) | (1) | 301(1)
302(1) | 301 | 301
302(2) | (1) | 302(1)
302(2) | 301 | 301
303(1)(a) | 301 | 301
303(2) | (1) | 303(1)
304 | 309(2) | 309(2)
304 | 310(1) | 310(1)
305(1)(b) | 307 | 307
305(1)(d) | 308 | 308
305(2) | (3) | 305(3)
305(2) | (1)(b) | 305(1)(b)
305(2) | (c) | 305(1)(c)
305(2) | (d) | 305(1)(d)
305(3) | (1)(b) | 305(1)(b)
306(2) | (1) | 306(1)
308(3) | (2)(b) | 308(2)(b)
308(3) | (c) | 308(2)(c)
308(4) | (2) | 308(2)
309(1) | 310 | 310
309(1) | 311 | 311
309(1)(b) | 310 | 310
309(1)(b) | 311 | 311
309(3) | (2) | 309(2)
310(2) | (1)(c) | 310(1)(c)
312 | 151 | 151
313(b) | 323 | 323
313(b) | 323 | 323
315(2) | 316 | 316
315(3) | 317 | 317
315(3) | 318 | 318
315(3) | 319 | 319
315(4) | (2)(a) | 315(2)(a)
315(4) | (3)(a) | 315(3)(a)
316(1)(b) | (a) | 316(1)(a)
318(2)(c)(i) | (b)(iii) | 318(2)(b)(iii)
318(3) | (2)(a) | 318(2)(a)
318(4) | (2)(b)(i) | 318(2)(b)(i)
318(4) | (ii) | 318(2)(b)(ii)
318(4)(a) | (2)(b)(iii) | 318(2)(b)(iii)
318(4)(b) | 326(2)(b) | 326(2)(b)
319(2)(c)(i) | (b)(iii) | 319(2)(b)(iii)
319(3) | (2)(a) | 319(2)(a)
319(4) | (2)(b)(i) | 319(2)(b)(i)
319(4) | (ii) | 319(2)(b)(ii)
319(4)(a) | (2)(b)(iii) | 319(2)(b)(iii)
319(4)(b) | 326(2)(b) | 326(2)(b)
320(1) | 315 | 315
320(1) | 316 | 316
320(1) | 317 | 317
320(1) | 318 | 318
320(1) | 319 | 319
321(1)(b) | 316 | 316
321(1)(b) | 317 | 317
321(1)(b) | 318 | 318
321(1)(b) | 319 | 319
321(2) | (1) | 321(1)
322(1) | (2) | 322(2)
322(1) | (3) | 322(3)
322(1) | (4) | 322(4)
322(2)(a)(ii) | 317(2)(b) | 317(2)(b)
322(3)(a)(ii)(X) | 318(2)(b)(iii) | 318(2)(b)(iii)
322(3)(a)(ii)(X) | 319(2)(b)(iii) | 319(2)(b)(iii)
322(3)(d) | (c)(ii) | 322(3)(c)(ii)
322(3)(e) | (d) | 322(3)(d)
322(3)(e) | (c)(ii) | 322(3)(c)(ii)
322(4)(a)(ii) | 318(2)(b)(i) | 318(2)(b)(i)
322(4)(a)(ii) | (ii) | 318(2)(b)(ii)
322(4)(a)(ii) | 319(2)(b)(i) | 319(2)(b)(i)
322(4)(d) | (c) | 322(4)(c)
322(5) | (1) | 322(1)
322(5) | (2) | 322(2)
322(5) | (3) | 322(3)
322(5) | (4) | 322(4)
322(5) | 317(1) | 317(1)
322(5) | 318(1) | 318(1)
322(5) | 319(1) | 319(1)
322(6)(b) | (3)(c) | 322(3)(c)
322(6)(b) | (4)(c)(i) | 322(4)(c)(i)
322(7)(b) | 317(2)(b) | 317(2)(b)
322(7)(b) | 318(2)(b)(iii) | 318(2)(b)(iii)
322(7)(b) | 319(2)(b)(iii) | 319(2)(b)(iii)
322(7)(b) | 326(2)(b) | 326(2)(b)
322(7)(c) | 318(2)(b)(i) | 318(2)(b)(i)
322(7)(c) | (ii) | 318(2)(b)(ii)
322(7)(c) | 319(2)(b)(i) | 319(2)(b)(i)
323 | 317(2)(b) | 317(2)(b)
323 | 318(2)(b)(iii) | 318(2)(b)(iii)
323 | 319(2)(b)(iii) | 319(2)(b)(iii)
323 | 322(3)(c) | 322(3)(c)
323 | (4)(c)(i) | 322(4)(c)(i)
324(1) | 317(2)(b) | 317(2)(b)
324(1) | 318(2)(b)(iii) | 318(2)(b)(iii)
324(1) | 319(2)(b)(iii) | 319(2)(b)(iii)
324(1) | 322(3)(c) | 322(3)(c)
324(1) | (4)(c)(i) | 322(4)(c)(i)
324(2) | (1) | 324(1)
324(3) | (1) | 324(1)
324(3) | (2)(a) | 324(2)(a)
324(4) | (1) | 324(1)
326(2) | (5) | 326(5)
326(2)(b)(i) | (a)(ii) | 326(2)(a)(ii)
326(2)(b)(ii) | (a) | 326(2)(a)
326(4) | (5) | 326(5)
326(5) | (2)(a) | 326(2)(a)
326(5) | (4) | 326(4)
326(7)(a) | (2)(a) | 326(2)(a)
326(7)(b) | (2)(b)(ii) | 326(2)(b)(ii)
328 | (4) | Part3Div9Sub4
328 | 9 | Part3Div9
328 | 3 | Part3
328 | 181 | 181
329(b)(i) | 366(1) | 366(1)
329(b) | 336 | 336
329(b) | 331 | 331
329(b) | 330 | 330
329(b) | 338 | 338
329(b) | 332 | 332
329(b) | (2) | Part6Div3Sub2
329(b) | (3) | Part6Div3Sub3
329(b) | 366(2) | 366(2)
332(2)(h) | 349 | 349
334(c) | 332 | 332
334(e) | 349 | 349
335(1) | 334 | 334
335(2)(c) | 351 | 351
335(3) | (2)(d) | 335(2)(d)
336(2) | (3) | 336(3)
336(3) | (2) | 336(2)
337(1) | 336 | 336
337(2)(c) | 351 | 351
337(2)(d) | 338 | 338
338(1) | 336 | 336
338(2)(a) | 337 | 337
338(2)(g) | 349 | 349
339 | 336 | 336
339 | 338 | 338
340(1) | 336 | 336
340(1) | 338 | 338
340(3) | (2)(a) | 340(2)(a)
341 | 342 | 342
341(a) | (2) | Part6Div3Sub2
341(a) | 335 | 335
341(b) | (3) | Part6Div3Sub3
341(b) | 340 | 340
341(a) | (2) | Part6Div3Sub2
341(b) | (3) | Part6Div3Sub3
342(1) | (2) | Part6Div3Sub2
342(1) | (3) | Part6Div3Sub3
343(2)(b) | 355 | 355
345(1)(b) | 355 | 355
345(2)(a) | (3) | 345(3)
345(3) | (2)(a) | 345(2)(a)
345(4) | (2) | 345(2)
345(5) | (2)(c) | 345(2)(c)
345(6) | (2) | 345(2)
346(1)(b) | 355 | 355
349(1)(a) | (2) | 349(2)
349(1)(b) | (2) | 349(2)
349(2)(b) | 344 | 344
349(2)(b) | 347 | 347
351(1)(a) | (2) | Part6Div3Sub2
351(1)(b) | (3) | Part6Div3Sub3
351(2)(b) | (3) | 351(3)
352(1)(a) | (2) | Part6Div3Sub2
352(1)(b) | (3) | Part6Div3Sub3
352(2)(a)(i) | 353 | 353
352(2)(a)(ii) | (2) | Part6Div3Sub2
352(2)(a)(ii) | (3) | Part6Div3Sub3
352(3)(a) | (2) | 352(2)
352(3)(b) | (2) | 352(2)
352(4) | (3) | 352(3)
352(5) | (2) | 352(2)
352(6) | (2) | 352(2)
352(6)(b) | (3) | 352(3)
352(7) | (2) | 352(2)
352(7) | (2)(a)(i) | 352(2)(a)(i)
352(7) | (ii) | 352(2)(a)(ii)
352(7) | (iii) | 352(2)(a)(iii)
352(8) | (7) | 352(7)
353(1)(a) | (2) | Part6Div3Sub2
353(1)(b) | (3) | Part6Div3Sub3
353(4) | (3) | 353(3)
355(2)(a)(ii) | 356 | 356
355(3) | (1) | 355(1)
355(3) | (2) | 355(2)
356(2)(b) | 345 | 345
357(2) | (1) | 357(1)
358(1)(b) | 349 | 349
360(2) | (1) | 360(1)
360(3)(a) | (1) | 360(1)
360(3)(b) | (2) | 360(2)
360(3)(b)(i) | (d) | 360(2)(d)
360(3)(b)(i) | (j) | 360(2)(j)
360(5) | (2) | 360(2)
361(1) | (2) | 361(2)
361(1) | (3) | 361(3)
361(4) | (3) | 361(3)
361(5) | (2)(e) | 361(2)(e)
361(6) | (5) | 361(5)
361(7) | 362 | 362
362(1) | 361 | 361
362(2) | (1)(b) | 362(1)(b)
362(3) | (1)(b) | 362(1)(b)
362(3)(a) | (1)(a) | 362(1)(a)
364(1) | 360 | 360
364(1) | 361 | 361
364(1) | 362 | 362
364(1) | 363 | 363
365(2) | (1) | 365(1)
367(2) | (1) | 367(1)
367(3) | (1) | 367(1)
371(1)(a) | 372 | 372
371(1)(b) | 373 | 373
371(2) | (1) | 371(1)
371(2)(b) | 372 | 372
371(2)(b) | 373 | 373
372(1) | (2) | 372(2)
372(1)(g) | (a) | 372(1)(a)
372(1)(g) | (f) | 372(1)(f)
372(2)(e) | (a) | 372(2)(a)
372(2)(e) | (d) | 372(2)(d)
372(4) | (3) | 372(3)
374(1) | 371 | 371
374(2) | (1) | 374(1)
374(2)(a) | 372(1) | 372(1)
374(2)(a) | (2) | 372(2)
374(2)(a) | (3) | 372(3)
374(2)(b) | 372(4) | 372(4)
375 | 371 | 371
376 | 371 | 371
376(a)(i) | 202 | 202
376(a)(ii) | 265 | 265
376(a)(iii) | 266 | 266
376(a)(iv) | 290 | 290
376(a)(v) | 14 | Part5Div14
376(a)(v) | 5 | Part5
376(b) | 2 | Part5Div2
376(b) | 5 | Part5
377(1) | 371 | 371
377(1)(b) | 523 | 523
377(2) | 371 | 371
378(1) | (2) | 378(2)
378(1) | (3) | 378(3)
378(1) | (4) | 378(4)
378(2) | (1) | 378(1)
378(3) | (1) | 378(1)
378(3)(c) | (b)(i) | 378(3)(b)(i)
378(4) | (1) | 378(1)
378(4)(c) | (b)(i) | 378(4)(b)(i)
378(5) | (4) | 378(4)
378(7) | (1) | 378(1)
378(7) | (1) | 378(1)
378(7) | (2) | 378(2)
379(2) | (1) | 379(1)
380(2) | (1) | 380(1)
380(3)(a) | (1) | 380(1)
380(3)(b) | (2)(b) | 380(2)(b)
385(2)(d) | 371 | 371
387(1)(b) | 383 | 383
388(2) | 383 | 383
391(1)(a) | 392 | 392
391(1)(b) | 393 | 393
391(2) | (1) | 391(1)
391(2)(b) | 392 | 392
391(2)(b) | 393 | 393
394(1) | 391 | 391
394(2) | (1) | 394(1)
394(2) | 392 | 392
395 | 391 | 391
396 | 391 | 391
396(a)(i) | 202 | 202
396(a)(ii) | 290 | 290
396(b) | 2 | Part5Div2
396(b) | 5 | Part5
397 | 391 | 391
398(2) | (1) | 398(1)
398(3) | (1) | 398(1)
398(4) | (1) | 398(1)
398(6) | (1) | 398(1)
398(6) | (1) | 398(1)
398(6) | (2) | 398(2)
399(2) | (1) | 399(1)
399(3) | (1) | 399(1)
404(2)(d) | 391 | 391
406(1)(b) | 402 | 402
407(2) | 402 | 402
409(a)(iv) | (i) | 409(a)(i)
409(a)(iv) | (ii) | 409(a)(ii)
409(a)(iv) | (iii) | 409(a)(iii)
416(2) | (3) | 416(3)
416(2) | (1)(b) | 416(1)(b)
416(2) | (c) | 416(1)(c)
416(2) | (d) | 416(1)(d)
416(3) | (1)(b) | 416(1)(b)
416(4) | (1)(d) | 416(1)(d)
417(2) | (1) | 417(1)
417(3) | (1) | 417(1)
417(3)(a) | 411 | 411
417(3)(b) | 412 | 412
417(3)(b) | 413 | 413
418(1)(a) | 417 | 417
419(1)(b) | 417 | 417
419(2) | (1) | 419(1)
419(3) | 420 | 420
420(1)(a) | 419 | 419
420(1)(b)(i) | 417 | 417
420(1)(b)(ii) | 417 | 417
420(1)(b)(ii) | 418 | 418
421(c) | (a) | 421(a)
421(c) | (b) | 421(b)
422 | 423 | 423
422 | 435(2) | 435(2)
422(b) | 423 | 423
422(b) | 423 | 423
426(3)(a) | (2)(b)(i) | 426(2)(b)(i)
426(3)(b) | (2)(b)(ii) | 426(2)(b)(ii)
426(3)(c) | (2)(b)(iii) | 426(2)(b)(iii)
427(3)(a) | (2)(b)(i) | 427(2)(b)(i)
427(3)(b) | (2)(b)(ii) | 427(2)(b)(ii)
427(3)(c) | (2)(b)(iii) | 427(2)(b)(iii)
430(2)(a) | (1) | 430(1)
430(3)(a) | (1) | 430(1)
431(2)(a) | (1) | 431(1)
431(3)(a) | (1) | 431(1)
432(2) | (1) | 432(1)
433(2)(a) | (1) | 433(1)
433(3)(a) | (1) | 433(1)
437 | 436 | 436
438(2) | (1)(b) | 438(1)(b)
438(3) | (1)(b)(i) | 438(1)(b)(i)
438(4) | (1)(b)(ii) | 438(1)(b)(ii)
439(2) | (1) | 439(1)
439(3) | (1) | 439(1)
439(3)(a) | (1)(a)(i) | 439(1)(a)(i)
439(3)(b) | (1)(a)(ii) | 439(1)(a)(ii)
440(1)(a) | 439 | 439
441(1)(b) | 439 | 439
441(2) | (1) | 441(1)
441(3) | 442 | 442
442(1)(a) | 441 | 441
442(1)(b)(i) | 439 | 439
442(1)(b)(ii) | 439 | 439
442(1)(b)(ii) | 440 | 440
443(c) | (a) | 443(a)
443(c) | (b) | 443(b)
445(b) | 150 | 150
447(1) | 444 | 444
447(2) | 445 | 445
447(2) | 446 | 446
449(2) | (1) | 449(1)
451(1) | (2) | 451(2)
451(3) | (1) | 451(1)
452(1) | 448 | 448
452(2) | 449 | 449
452(2) | 450 | 450
452(2) | 451 | 451
453(1) | 445(a) | 445(a)
453(1) | 449 | 449
454(3) | (4) | 454(4)
454(3) | (5) | 454(5)
454(3) | (2) | 454(2)
454(4) | (3) | 454(3)
454(5) | (3) | 454(3)
456(2) | (1) | 456(1)
456(3) | 457 | 457
457(1)(a) | 456 | 456
457(1)(b)(ii) | 455 | 455
458 | 465 | 465
458(a) | 462 | 462
458(b) | 459 | 459
458(b) | 459(3) | 459(3)
458(b) | 464 | 464
458(b) | 459(3) | 459(3)
459(1)(e) | (d) | 459(1)(d)
459(2) | (1) | 459(1)
459(2)(a) | (1)(b)(ii) | 459(1)(b)(ii)
459(2)(b) | (1)(a) | 459(1)(a)
459(2)(c) | (1)(d) | 459(1)(d)
459(3) | (1)(c)(ii) | 459(1)(c)(ii)
459(3) | (1)(d) | 459(1)(d)
461(2) | (1) | 461(1)
462(2) | (1)(b) | 462(1)(b)
463(2) | (1) | 463(1)
463(3) | (1) | 463(1)
463(4) | (1) | 463(1)
464(1) | (3) | 464(3)
464(2) | (1) | 464(1)
464(6) | (5) | 464(5)
464(7) | (2)(c) | 464(2)(c)
467(1) | 466 | 466
469(a) | (b) | 469(b)
470(3) | (2) | 470(2)
470(4) | (2) | 470(2)
470(5) | (2) | 470(2)
471(4) | (3) | 471(3)
471(5) | (4) | 471(4)
471(6) | (4) | 471(4)
471(8) | (4) | 471(4)
472(1) | 470 | 470
472(1) | 471 | 471
472(1) | (6)(b) | 472(6)(b)
472(2) | (3) | 472(3)
472(2) | (4) | 472(4)
472(3)(a) | (2)(b) | 472(2)(b)
472(3)(b) | (2)(c) | 472(2)(c)
472(6) | (5) | 472(5)
472(7) | (6)(b) | 472(6)(b)
472(8) | (6) | 472(6)
472(10) | (6)(b) | 472(6)(b)
472(11) | 470 | 470
472(11) | 471 | 471
473(1)(a) | 471(7) | 471(7)
473(1)(a) | 472(9) | 472(9)
473(1)(b) | 470(2) | 470(2)
473(1)(b) | 471(4) | 471(4)
473(1)(b) | 472(6) | 472(6)
473(3) | (2) | 473(2)
473(5) | (4) | 473(4)
473(5) | (2) | 473(2)
474(1)(c) | (b) | 474(1)(b)
474(2) | (1) | 474(1)
474(4) | (3) | 474(3)
474(5) | (4) | 474(4)
474(6) | (5) | 474(5)
474(7)(a)(ii) | (5) | 474(5)
474(8) | (7) | 474(7)
474(8) | (5) | 474(5)
475(2) | 494 | 494
476(2) | (1) | 476(1)
477 | 262(2) | 262(2)
477 | 486 | 486
477 | 487 | 487
477 | 480 | 480
477 | 480(1)(a) | 480(1)(a)
477 | 486 | 486
477 | 487 | 487
477 | 481(a) | 481(a)
480(4) | (1) | 480(1)
480(5) | (1) | 480(1)
482(2) | (1) | 482(1)
485(b) | 199 | 199
485(c) | 262 | 262
485(d) | 286 | 286
485(e) | 3 | Part9Div3
485(e) | 9 | Part9
487(5) | (2) | 487(2)
487(5) | (3) | 487(3)
489(1) | (2) | 489(2)
489(3) | (2) | 489(2)
490(2) | (1) | 490(1)
493(4) | (3) | 493(3)
494(3)(c)(i) | (b) | 494(3)(b)
494(4) | (1) | 494(1)
494(4) | (3)(c) | 494(3)(c)
497(j) | 494 | 494
499(3) | (2) | 499(2)
499(4) | (3) | 499(3)
499(5) | (2) | 499(2)
500(2) | (1) | 500(1)
501(2) | (1) | 501(1)
501(3) | (2) | 501(2)
505(2) | (1) | 505(1)
508(2) | (1) | 508(1)
509(1) | 3 | Part12Div3
509(2) | 3 | Part12Div3
511 | 516 | 516
511 | 517 | 517
511 | 109 | 109
511 | 110 | 110
513(2) | (1)(b) | 513(1)(b)
514(5) | 524 | 524
515(2) | 2 | Part3Div2
515(2) | 3 | Part3
516(1) | 109 | 109
516(2) | 515 | 515
517(1)(a) | 110 | 110
517(1)(b) | 110(1)(a)(i) | 110(1)(a)(i)
517(1)(b) | (2)(b)(i) | 110(2)(b)(i)
517(2) | 515 | 515
519(2) | 114 | 114
519(2) | 115 | 115
519(3) | 110(1) | 110(1)
519(3) | 516 | 516
519(3) | 517 | 517
519(3) | 2 | Part3Div2
519(3) | 3 | Part3
521 | 120(a) | 120(a)
521(a) | 120(a) | 120(a)
521(b) | 120(b)(i) | 120(b)(i)
521(c) | 120(b)(i) | 120(b)(i)
522(1)(b) | 120 | 120
522(1)(b) | 521 | 521
522(2) | 122 | 122
523(2) | 509(1) | 509(1)
524(1)(c)(iii) | (i) | 524(1)(c)(i)
524(1)(c)(iii) | (ii) | 524(1)(c)(ii)
524(2) | (3) | 524(3)
524(2) | (4) | 524(4)
524(2) | 525 | 525
524(4) | 525 | 525
524(4)(b) | 140 | 140
525(1) | (5) | 525(5)
525(2)(b)(iii) | 524 | 524
525(4) | (3) | 525(3)
525(6) | 524 | 524
526(1) | (2) | 526(2)
526(3) | 509 | 509
526(3) | 2 | Part2
527(2) | (1)(b) | 527(1)(b)
527(4)(a) | (1)(d) | 527(1)(d)
527(5) | 509 | 509
527(5) | 2 | Part2
528 | 112(1)(g) | 112(1)(g)
529 | 121(a)(ii) | 121(a)(ii)
530(2) | 3 | Part3
530(2) | 519 | 519
530(2) | 522 | 522
531(2) | 4 | Part4
533(2) | 3 | Part3
534(1)(c)(iii) | (i) | 534(1)(c)(i)
534(1)(c)(iii) | (ii) | 534(1)(c)(ii)
534(2) | (3) | 534(3)
534(2) | (4) | 534(4)
535(2) | (3) | 535(3)
535(2) | (4) | 535(4)
537(1)(b) | 325 | 325
537(5) | (2) | 537(2)
537(5) | (3) | 537(3)
537(5) | (4) | 537(4)
538(1) | 117(1)(b)(ii) | 117(1)(b)(ii)
540 | 10 | Part10"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Broadcasting Act 1994. -/
noncomputable def toBroadcastingAct : Tree Ref := refs% "
7(1)(b) | 2(1) | 2(1)"

theorem toBroadcastingAct_checked : Checked provisions BroadcastingAct.provisions toBroadcastingAct .nil :=
  checked BroadcastingAct.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
7(1)(b) | 2(1) | 2(1)"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- To National Library Board Act 1995. -/
noncomputable def toNationalLibraryBoardAct : Tree Ref := refs% "
7(1)(b) | 15(1) | 15(1)
7(1)(b) | 2 | 2
225(1)(g)(ii) | 6(d) | 6(d)
225(4) | 2 | 2
236(2)(c)(ii) | 6(d) | 6(d)
236(3) | 2 | 2"

theorem toNationalLibraryBoardAct_checked : Checked provisions NationalLibraryBoardAct.provisions toNationalLibraryBoardAct .nil :=
  checked NationalLibraryBoardAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
7(1)(b) | 2(1) | 2(1)
283(4) | 2(1) | 2(1)"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Layout-Designs of Integrated Circuits Act 1999. -/
noncomputable def toLayoutDesignsOfIntegratedCircuitsAct : Tree Ref := refs% "
20(1)(b) | 2(1) | 2(1)"

theorem toLayoutDesignsOfIntegratedCircuitsAct_checked : Checked provisions LayoutDesignsOfIntegratedCircuitsAct.provisions toLayoutDesignsOfIntegratedCircuitsAct .nil :=
  checked LayoutDesignsOfIntegratedCircuitsAct.sorted (by decide +kernel)

/-- To Newspaper and Printing Presses Act 1974. -/
noncomputable def toNewspaperAndPrintingPressesAct : Tree Ref := refs% "
152(2)(a) | 25(5) | 25(5)"

theorem toNewspaperAndPrintingPressesAct_checked : Checked provisions NewspaperAndPrintingPressesAct.provisions toNewspaperAndPrintingPressesAct .nil :=
  checked NewspaperAndPrintingPressesAct.sorted (by decide +kernel)

/-- To Patents Act 1994. -/
noncomputable def toPatentsAct : Tree Ref := refs% "
152(2)(b) | 57(2) | 57(2)
152(2)(c) | 108(6) | 108(6)"

theorem toPatentsAct_checked : Checked provisions PatentsAct.provisions toPatentsAct .nil :=
  checked PatentsAct.sorted (by decide +kernel)

/-- To Registered Designs Act 2000. -/
noncomputable def toRegisteredDesignsAct : Tree Ref := refs% "
152(2)(d) | 45(6) | 45(6)
270 | 2(1) | 2(1)
270 | 2(3) | 2(3)
270 | 2(1) | 2(1)"

theorem toRegisteredDesignsAct_checked : Checked provisions RegisteredDesignsAct.provisions toRegisteredDesignsAct .nil :=
  checked RegisteredDesignsAct.sorted (by decide +kernel)

/-- To Unfair Contract Terms Act 1977. -/
noncomputable def toUnfairContractTermsAct : Tree Ref := refs% "
188(2)(a) | 27(2)(b) | 27(2)(b)"

theorem toUnfairContractTermsAct_checked : Checked provisions UnfairContractTermsAct.provisions toUnfairContractTermsAct .nil :=
  checked UnfairContractTermsAct.sorted (by decide +kernel)

/-- To Customs Act 1960. -/
noncomputable def toCustomsAct : Tree Ref := refs% "
329(a) | 3(1) | 3(1)
329(b) | 4(1) | 4(1)
329(a) | 3(1) | 3(1)
367(1) | 3(1) | 3(1)"

theorem toCustomsAct_checked : Checked provisions CustomsAct.provisions toCustomsAct .nil :=
  checked CustomsAct.sorted (by decide +kernel)

/-- To Regulation of Imports and Exports Act 1995. -/
noncomputable def toRegulationOfImportsAndExportsAct : Tree Ref := refs% "
359 | 2 | 2"

theorem toRegulationOfImportsAndExportsAct_checked : Checked provisions RegulationOfImportsAndExportsAct.provisions toRegulationOfImportsAndExportsAct .nil :=
  checked RegulationOfImportsAndExportsAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
420(2)(b) | 108 | 108
442(2)(b) | 108 | 108
457(2)(b) | 108 | 108"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
480(3) | 2(1) | 2(1)"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct .nil :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
500(5) | 4(1) | 4(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
502 | 12 | 12"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
503 | 26(1) | 26(1)"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
506(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Intellectual Property Office of Singapore Act 2001. -/
noncomputable def toIntellectualPropertyOfficeOfSingaporeAct : Tree Ref := refs% "
507(4)(c) | Third | Sch3
507(10)(a) | 7(1) | 7(1)
507(10)(b) | 325(1) | 325(1)
507(10)(b) | (2) | 325(2)
507(10)(b) | 326(5) | 326(5)
507(10)(b) | 327(1) | 327(1)
507(10)(b) | (2) | 327(2)
507(10)(b) | 494(1) | 494(1)
507(10)(b) | (3)(c) | 494(3)(c)
507(10)(b) | (5)(a) | 494(5)(a)
507(10)(b) | (b) | 494(5)(b)
507(10)(b) | (6) | 494(6)
507(10)(c) | 494 | 494"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toIntellectualPropertyOfficeOfSingaporeActMissing : Tree Ref := refs% "
507(10)(b) | 325(1) | 325(1) | text being amended
507(10)(b) | (2) | 325(2) | text being amended
507(10)(b) | 326(5) | 326(5) | text being amended
507(10)(b) | 327(1) | 327(1) | text being amended
507(10)(b) | (2) | 327(2) | text being amended
507(10)(b) | 494(1) | 494(1) | text being amended
507(10)(b) | (3)(c) | 494(3)(c) | text being amended
507(10)(b) | (5)(a) | 494(5)(a) | text being amended
507(10)(b) | (b) | 494(5)(b) | text being amended
507(10)(b) | (6) | 494(6) | text being amended
507(10)(c) | 494 | 494 | text being amended"

theorem toIntellectualPropertyOfficeOfSingaporeAct_checked : Checked provisions IntellectualPropertyOfficeOfSingaporeAct.provisions toIntellectualPropertyOfficeOfSingaporeAct toIntellectualPropertyOfficeOfSingaporeActMissing :=
  checked IntellectualPropertyOfficeOfSingaporeAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
59(2) | 24 | earlierLaw
59(2) | 209 | earlierLaw
199(6)(b) | 166(1) | earlierLaw
264(3)(a) | 19(2) | earlierLaw
264(3)(a) | (7) | earlierLaw
510 | 24 | earlierLaw
513(1)(b) | First | earlierLaw
514(1)(b) | (a) | earlierLaw
514(1)(b) | 24(1) | earlierLaw
527(1)(c) | 3 | earlierLaw
527(1)(d)(iii) | 3 | earlierLaw
531(1)(b) | 246(1) | earlierLaw
539(3) | 54(15)(b) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
507(4)(c) | 9 | quotedText
507(4)(c) | 2 | severalDivisions"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨4780, 1071, 11, 13, 2⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBroadcastingAct.size + toEmploymentAct.size + toNationalLibraryBoardAct.size + toPublicSectorGovernanceAct.size + toLayoutDesignsOfIntegratedCircuitsAct.size + toNewspaperAndPrintingPressesAct.size + toPatentsAct.size + toRegisteredDesignsAct.size + toUnfairContractTermsAct.size + toCustomsAct.size + toRegulationOfImportsAndExportsAct.size + toPoliceForceAct.size + toLegalProfessionAct.size + toLimitedLiabilityPartnershipsAct.size + toGovernmentProceedingsAct.size + toElectronicTransactionsAct.size + toInterpretationAct.size + toIntellectualPropertyOfficeOfSingaporeAct.size, toIntellectualPropertyOfficeOfSingaporeActMissing.size, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBroadcastingAct_checked
#print axioms toEmploymentAct_checked
#print axioms toNationalLibraryBoardAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toLayoutDesignsOfIntegratedCircuitsAct_checked
#print axioms toNewspaperAndPrintingPressesAct_checked
#print axioms toPatentsAct_checked
#print axioms toRegisteredDesignsAct_checked
#print axioms toUnfairContractTermsAct_checked
#print axioms toCustomsAct_checked
#print axioms toRegulationOfImportsAndExportsAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toLegalProfessionAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toInterpretationAct_checked
#print axioms toIntellectualPropertyOfficeOfSingaporeAct_checked

end Law.CopyrightAct
