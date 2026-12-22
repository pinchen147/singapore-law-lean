import Law
import Tables.PenalCode
import Tables.ConstitutionOfTheRepublicOfSingapore
import Tables.EmploymentAgenciesAct
import Tables.VulnerableAdultsAct
import Tables.CriminalProcedureCode
import Tables.OrganisedCrimeAct
import Tables.TerminationOfPregnancyAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.WomensCharter
import Tables.LimitedLiabilityPartnershipsAct
/-! Penal Code 1871. 2020 Revised Edition. 735 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PenalCode

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 4B(2) | 4B(2)
Sch | (3) | 4B(3)
Sch:1 | 268A | 268A
Sch:2 | 268B | 268B
Sch:2 | 268C | 268C
Sch:3 | 379 | 379
Sch:3 | 382 | 382
Sch:4 | 384 | 384
Sch:4 | 389 | 389
Sch:5 | 392 | 392
Sch:5 | 402 | 402
Sch:6 | 403 | 403
Sch:6 | 404 | 404
Sch:7 | 406 | 406
Sch:7 | 409 | 409
Sch:8 | 411 | 411
Sch:8 | 414 | 414
Sch:9 | 417 | 417
Sch:9 | 420 | 420
Sch:10 | 420A | 420A
Sch:11 | 421 | 421
Sch:11 | 424 | 424
Sch:12 | 424A | 424A
Sch:13 | 465 | 465
Sch:13 | 477A | 477A
Sch:14 | 489A | 489A
Sch:14 | 489I | 489I
4A | 6 | Chap6
4B(2) | the Schedule | Sch
4B(3) | the Schedule | Sch
6A | 22A | 22A
6A | 26H | 26H
6A | 24 | 24
6A | 25 | 25
21(1)(j) | (g) | 21(1)(g)
21(1)(j) | (g)(i) | 21(1)(g)(i)
21(1)(j) | (vii) | 21(1)(g)(vii)
21(2) | (1) | 21(1)
21(2) | 175 | 175
21(2) | 178 | 178
21(2) | 179 | 179
21(2) | 180 | 180
21(2) | 228 | 228
26G(1) | 301(1) | 301(1)
26G(2)(b) | (a) | 26G(2)(a)
26G(3) | (2) | 26G(2)
26G(3) | (2)(a) | 26G(2)(a)
26G(4)(c) | 323A | 323A
26G(5) | (2)(a) | 26G(2)(a)
26G(5) | (2)(a) | 26G(2)(a)
30(2) | (1) | 30(1)
31A | 12 | Chap12
31A | 18 | Chap18
40(1) | (2) | 40(2)
40(1) | (3) | 40(3)
40(2) | 4 | Chap4
40(2) | 4A | Chap4A
40(2) | 5 | Chap5
40(2) | 5A | Chap5A
40(2) | 4 | 4
40(2) | 187 | 187
40(2) | 194 | 194
40(2) | 195 | 195
40(2) | 203 | 203
40(2) | 204B | 204B
40(2) | 211 | 211
40(2) | 213 | 213
40(2) | 214 | 214
40(2) | 221 | 221
40(2) | 222 | 222
40(2) | 223 | 223
40(2) | 224 | 224
40(2) | 225 | 225
40(2) | 327 | 327
40(2) | 328 | 328
40(2) | 329 | 329
40(2) | 330 | 330
40(2) | 331 | 331
40(2) | 347 | 347
40(2) | 348 | 348
40(2) | 388 | 388
40(2) | 389 | 389
40(3) | 141 | 141
40(3) | 176 | 176
40(3) | 177 | 177
40(3) | 201 | 201
40(3) | 202 | 202
40(3) | 212 | 212
40(3) | 216 | 216
40(3) | 441 | 441
73(3)(a) | (1) | 73(1)
73(3)(b) | (1) | 73(1)
73(4)(a) | 304B | 304B
73(4)(a) | 335A | 335A
74(1) | (2) | 74(2)
74(2) | (1) | 74(1)
74(2)(a) | 143 | 143
74(2)(a) | 144 | 144
74(2)(a) | 145 | 145
74(2)(a) | 147 | 147
74(2)(a) | 148 | 148
74(2)(a) | 151 | 151
74(2)(a) | 153 | 153
74(2)(a) | 158 | 158
74(2)(a) | 267B | 267B
74(2)(a) | 267C | 267C
74(2)(a) | 323 | 323
74(2)(a) | 324 | 324
74(2)(a) | 325 | 325
74(2)(a) | 341 | 341
74(2)(a) | 342 | 342
74(2)(a) | 346 | 346
74(2)(a) | 352 | 352
74(2)(a) | 354 | 354
74(2)(a) | 355 | 355
74(2)(a) | 357 | 357
74(2)(a) | 363A | 363A
74(2)(a) | 376ED | 376ED
74(2)(a) | 376EE | 376EE
74(2)(a) | 377BA | 377BA
74(2)(a) | 377BB | 377BB
74(2)(a) | 377BC | 377BC
74(2)(a) | 377BD | 377BD
74(2)(a) | 377BE | 377BE
74(2)(a) | 377BF | 377BF
74(2)(a) | 504 | 504
74(2)(a) | 505 | 505
74(2)(a) | 506 | 506
74(2)(a) | 507 | 507
74(2)(b) | (a) | 74(2)(a)
74(3)(a) | 143 | 143
74(3)(a) | 151 | 151
74(3)(a) | 153 | 153
74(3)(a) | 323 | 323
74(3)(a) | 346 | 346
74(3)(a) | 354(1) | 354(1)
74(3)(a) | 355 | 355
74(3)(a) | 504 | 504
74(3)(a) | 505 | 505
74(3)(a) | 507 | 507
74(3)(a) | (1) | 74(1)
74(3)(b) | 144 | 144
74(3)(b) | 145 | 145
74(3)(b) | 147 | 147
74(3)(b) | 148 | 148
74(3)(b) | 158 | 158
74(3)(b) | 267C | 267C
74(3)(b) | 324 | 324
74(3)(b) | 325 | 325
74(3)(b) | 354(2) | 354(2)
74(3)(b) | 363A | 363A
74(3)(b) | 506 | 506
74(3)(b) | (1) | 74(1)
74(5) | (a) | 74(4)(a)
74(5) | (b) | 74(4)(b)
74(5) | (4) | 74(4)
74A(1) | (3) | 74A(3)
74A(3)(a) | 304B | 304B
74A(3)(a) | 304C | 304C
74A(3)(a) | 335A | 335A
74A(3)(a) | 376F | 376F
74A(4)(a) | (3) | 74A(3)
74A(4)(a) | (2) | 74A(2)
74A(4)(b) | (3) | 74A(3)
74A(4)(b) | (2) | 74A(2)
74B(1) | (2) | 74B(2)
74B(1)(b) | 304B | 304B
74B(1)(b) | 304C | 304C
74B(1)(b) | 377BG | 377BG
74B(1)(b) | 377BH | 377BH
74B(1)(b) | 377BI | 377BI
74B(1)(b) | 377BJ | 377BJ
74B(1)(b) | 377BK | 377BK
74B(4)(a) | (2) | 74B(2)
74B(4)(a) | (2) | 74B(2)
74B(4)(b) | (2) | 74B(2)
74B(4)(b) | (2) | 74B(2)
74C(1) | (2) | 74C(2)
74C(1) | 16 | Chap16
74C(4)(a) | (2) | 74C(2)
74C(4)(a) | (2) | 74C(2)
74C(4)(b) | (2) | 74C(2)
74C(4)(b) | (2) | 74C(2)
74D(1) | (2) | 74D(2)
74D(1) | 16 | Chap16
74D(4)(a) | (2) | 74D(2)
74D(4)(a) | (2) | 74D(2)
74D(4)(b) | (2) | 74D(2)
74D(4)(b) | (2) | 74D(2)
74D(6) | (5) | 74D(5)
74E(1) | 73 | 73
74E(1) | 74D | 74D
74E(2)(a) | 73 | 73
74E(2)(a) | 74 | 74
74E(2)(a) | 74A | 74A
74E(2)(a) | 74B | 74B
74E(2)(a) | 74C | 74C
74E(2)(a) | 74D | 74D
74E(2)(b) | 73 | 73
74E(2)(b) | 74 | 74
74E(2)(b) | 74A | 74A
74E(2)(b) | 74B | 74B
74E(2)(b) | 74C | 74C
74E(2)(b) | 74D | 74D
79(2) | (1) | 79(1)
79(2) | (1) | 79(1)
79A(2) | (1) | 79A(1)
80(2) | (1) | 80(1)
80(2) | (1) | 80(1)
80(2)(b) | 304A | 304A
85(1) | 86 | 86
85(3) | 84 | 84
86(1) | 85 | 85
86(1) | 84 | 84
86(3) | 85 | 85
91 | 87 | 87
91 | 88 | 88
91 | 89 | 89
92(d) | 88 | 88
92(d) | 89 | 89
92(d) | 92 | 92
97 | 98 | 98
97 | 106A | 106A
101(2) | (1) | 101(1)
102 | 98 | 98
102 | 106A | 106A
102(c) | 375 | 375
102(d) | 376(1) | 376(1)
102(d) | (2) | 376(2)
103 | 102 | 102
103 | 98 | 98
103 | 106A | 106A
105(1) | 98 | 98
105(1) | 106A | 106A
105(1)(b)(i) | (2) | 105(2)
105(2) | (1)(b) | 105(1)(b)
106 | 105 | 105
106 | 98 | 98
106 | 106A | 106A
109(a) | 161 | 161
112 | 111 | 111
116(2) | (1) | 116(1)
116(3) | (2)(b) | 116(2)(b)
116(3) | (1) | 116(1)
116(3)(a) | 161 | 161
121C | 121A | 121A
121C | 121B | 121B
121D | 121 | 121
121D | 121A | 121A
121D | 121B | 121B
121D | 121C | 121C
127 | 125 | 125
127 | 126 | 126
130C(d) | (a) | 130C(a)
130C(d) | (b) | 130C(b)
130C(d) | (c) | 130C(c)
144 | 148 | 148
144 | 158 | 158
148 | 144 | 144
151 | 141 | 141
151 | 145 | 145
158 | 141 | 141
158 | 144 | 144
164 | 162 | 162
164 | 163 | 163
173(2) | (1) | 173(1)
174(2) | (1) | 174(1)
176(2) | (1) | 176(1)
177(2) | (1) | 177(1)
177(2)(b) | 176 | 176
187(2) | (1) | 187(1)
188(2) | (1) | 188(1)
200 | 199 | 199
200 | 200 | 200
203 | 201 | 201
203 | 202 | 202
214(c) | 213 | 213
214(c) | 214 | 214
216B | 212 | 212
216B | 216 | 216
216B | 216A | 216A
225A | 221 | 221
225A | 222 | 222
225A | 223 | 223
225B | 224 | 224
225B | 225 | 225
255(2) | 256 | 256
255(2) | 262 | 262
268B(2) | (1) | 268B(1)
268B(2) | (1) | 268B(1)
268C(2) | (1) | 268C(1)
284(2) | (1) | 284(1)
284(3) | (1) | 284(1)
284(3) | (2) | 284(2)
284(3)(a) | (1)(a) | 284(1)(a)
284(3)(a) | (b) | 284(1)(b)
284(3)(b) | (1)(c) | 284(1)(c)
284(3)(c) | (1)(d) | 284(1)(d)
284(3)(d) | (1)(e) | 284(1)(e)
285(2) | (1) | 285(1)
285(2)(a) | (1)(a) | 285(1)(a)
285(2)(a) | (b) | 285(1)(b)
285(2)(b) | (1)(c) | 285(1)(c)
285(2)(c) | (1)(d) | 285(1)(d)
285(2)(d) | (1)(e) | 285(1)(e)
285(2)(e) | (1)(f) | 285(1)(f)
286 | 285 | 285
287(2) | (1) | 287(1)
287(3) | (1) | 287(1)
287(3)(a) | (1)(a) | 287(1)(a)
287(3)(a) | (b) | 287(1)(b)
287(3)(b) | (1)(c) | 287(1)(c)
287(3)(c) | (1)(d) | 287(1)(d)
287(3)(d) | (1)(e) | 287(1)(e)
288(2) | (1) | 288(1)
288(2)(a) | (1)(a) | 288(1)(a)
288(2)(b) | (1)(b) | 288(1)(b)
289(2) | (1) | 289(1)
289(2)(a) | (1)(a) | 289(1)(a)
289(2)(a) | (b) | 289(1)(b)
289(2)(b) | (1)(c) | 289(1)(c)
289(2)(c) | (1)(d) | 289(1)(d)
292(1A) | (1) | 292(1)
292(3) | 293 | 293
292A(2) | (1) | 292A(1)
293 | 292 | 292
300(a) | 300(a) | 300(a)
300(a) | 300(b) | 300(b)
300(a) | (c) | 300(c)
300(b) | 300(d) | 300(d)
300(a) | 300(a) | 300(a)
300(a) | 300(b) | 300(b)
300(a) | (c) | 300(c)
300(b) | 300(d) | 300(d)
301(2) | (1) | 301(1)
302(1) | 300(a) | 300(a)
302(2) | 300(b) | 300(b)
302(2) | (c) | 300(c)
302(2) | (d) | 300(d)
304B(2) | 73(4) | 73(4)
304B(2)(b) | 74A(5) | 74A(5)
304C(1)(d)(i) | (c) | 304C(1)(c)
304C(2) | (1)(d) | 304C(1)(d)
304C(2) | (i) | 304C(1)(d)(i)
304C(2) | (ii) | 304C(1)(d)(ii)
304C(2) | (iii) | 304C(1)(d)(iii)
304C(2) | (1)(d) | 304C(1)(d)
304C(3) | (1)(d)(ii) | 304C(1)(d)(ii)
304C(5)(c)(i) | 82 | 82
304C(5)(c)(ii) | 83 | 83
304C(5)(d) | 73(4) | 73(4)
304C(5)(d) | 74A(5) | 74A(5)
304C(5)(e) | (3) | 304C(3)
305(2) | (1) | 305(1)
308A(2) | (1) | 308A(1)
308A(3) | (1) | 308A(1)
308B(2) | (1) | 308B(1)
313 | 312 | 312
323 | 323A | 323A
323 | 334 | 334
324 | 334 | 334
325 | 323A | 323A
325 | 334A | 334A
325 | 335 | 335
326 | 335 | 335
335 | 334 | 334
335 | 335 | 335
335 | 300 | 300
335A(1)(c) | (b) | 335A(1)(b)
335A(1)(d) | (b) | 335A(1)(b)
335A(2)(c) | (b) | 335A(2)(b)
335A(2)(d) | (b) | 335A(2)(b)
335A(3)(a) | 82 | 82
335A(3)(b) | 83 | 83
335A(4) | (1)(d) | 335A(1)(d)
335A(4) | (2)(d) | 335A(2)(d)
335A(5) | (1) | 335A(1)
335A(5) | (2) | 335A(2)
335A(6) | 73(4) | 73(4)
335A(6) | 304B(2) | 304B(2)
335A(6) | 74A(5) | 74A(5)
354(2) | (1) | 354(1)
354A(1) | 354 | 354
354A(2) | (1) | 354A(1)
358 | 352 | 352
375(2) | (3) | 375(3)
375(3)(a) | (1) | 375(1)
375(3)(b) | (1) | 375(1)
375(3)(b) | (1A) | 375(1A)
375(3)(c) | (1) | 375(1)
375(3)(c) | (1A) | 375(1A)
375(4) | (1)(b) | 375(1)(b)
375(4) | (1A)(b) | 375(1A)(b)
375(5) | 79 | 79
375(5) | (1)(a) | 375(1)(a)
375(5) | (1A)(a) | 375(1A)(a)
375(6) | (3)(b) | 375(3)(b)
376(3) | (4) | 376(4)
376(4)(a) | (1) | 376(1)
376(4)(b) | (1) | 376(1)
376(4)(b) | (2) | 376(2)
376(4)(c) | (1) | 376(1)
376(4)(c) | (2) | 376(2)
376(5) | (1) | 376(1)
376(5)(b) | 79 | 79
376(6) | (4)(b) | 376(4)(b)
376A(1A) | (1) | 376A(1)
376A(1A) | 375(1)(a) | 375(1)(a)
376A(1A) | 375(1)(b) | 375(1)(b)
376A(1A) | 375(3) | 375(3)
376A(1A) | 375(1A)(a) | 375(1A)(a)
376A(1A) | 375(1A)(b) | 375(1A)(b)
376A(1A) | 375(3) | 375(3)
376A(1A) | 376(1)(a) | 376(1)(a)
376A(1A) | 376(1)(b) | 376(1)(b)
376A(1A) | 376(4) | 376(4)
376A(1A) | 376(2) | 376(2)
376A(1A) | 376(4) | 376(4)
376A(1B)(a) | (1) | 376A(1)
376AA(2) | (1) | 376AA(1)
376C(1) | 376B | 376B
376C(1A) | 376B | 376B
376C(1B) | 376B | 376B
376C(2) | 376B | 376B
376D(1)(a) | 376C | 376C
376D(1)(b) | 376C | 376C
376D(1)(c) | 376C | 376C
376D(2) | (1)(c) | 376D(1)(c)
376E(1)(b) | (a) | 376E(1)(a)
376E(2) | (1) | 376E(1)
376E(2)(a) | 355 | 355
376E(2)(a) | 372 | 372
376E(2)(a) | 373 | 373
376E(2)(a) | 373A | 373A
376E(2)(a) | 375 | 375
376E(2)(a) | 376 | 376
376E(2)(a) | 376A | 376A
376E(2)(a) | 376B | 376B
376E(2)(a) | 376C | 376C
376E(2)(a) | 376EB | 376EB
376E(2)(a) | 376ED | 376ED
376E(2)(a) | 376F | 376F
376E(2)(a) | 376H | 376H
376E(2)(a) | 377(3) | 377(3)
376E(2)(a) | 377A | 377A
376E(2)(a) | 377B(3) | 377B(3)
376E(2)(a) | 377BA | 377BA
376E(2)(a) | 377BB | 377BB
376E(2)(a) | 377BF | 377BF
376E(2)(a) | 377BG | 377BG
376E(2)(a) | 377BH | 377BH
376E(3) | (1) | 376E(1)
376EA(1)(b) | (a) | 376EA(1)(a)
376EA(2) | (1) | 376EA(1)
376EA(2)(a) | 354 | 354
376EA(2)(a) | 354A | 354A
376EA(2)(a) | 355 | 355
376EA(2)(a) | 372 | 372
376EA(2)(a) | 373 | 373
376EA(2)(a) | 373A | 373A
376EA(2)(a) | 375 | 375
376EA(2)(a) | 376 | 376
376EA(2)(a) | 376AA | 376AA
376EA(2)(a) | 376B | 376B
376EA(2)(a) | 376C | 376C
376EA(2)(a) | 376EC | 376EC
376EA(2)(a) | 376EE | 376EE
376EA(2)(a) | 376F | 376F
376EA(2)(a) | 376G | 376G
376EA(2)(a) | 376H | 376H
376EA(2)(a) | 377(3) | 377(3)
376EA(2)(a) | 377A | 377A
376EA(2)(a) | 377B(3) | 377B(3)
376EA(2)(a) | 377BA | 377BA
376EA(2)(a) | 377BB | 377BB
376EA(2)(a) | 377BF | 377BF
376EA(2)(a) | 377BL | 377BL
376EA(3) | (1) | 376EA(1)
376EB(2)(a) | (1) | 376EB(1)
376EC(2)(a) | (1) | 376EC(1)
376F(2) | (3) | 376F(3)
376G(2) | (1) | 376G(1)
376G(4) | (1) | 376G(1)
376G(4) | 375(1)(a) | 375(1)(a)
376G(4) | 375(1A)(a) | 375(1A)(a)
376G(4) | 376(1)(a) | 376(1)(a)
376G(4) | (2) | 376(2)
376G(4) | 376AA(1) | 376AA(1)
376G(5)(a) | (1) | 376G(1)
376G(6) | 376AA | 376AA
376H(1)(d) | (c) | 376H(1)(c)
376H(2) | (1) | 376H(1)
376H(3) | (1) | 376H(1)
377(2) | (1) | 377(1)
377(4) | (3) | 377(3)
377B(2) | (1) | 377B(1)
377B(4) | (3) | 377B(3)
377BB(6) | (1) | 377BB(1)
377BB(6) | (2) | 377BB(2)
377BB(6) | (3) | 377BB(3)
377BB(6) | (4) | 377BB(4)
377BB(6) | (5) | 377BB(5)
377BB(7) | (8) | 377BB(8)
377BC(1)(b) | 377BB | 377BB
377BC(2)(b) | 377BB | 377BB
377BC(3) | (4) | 377BC(4)
377BC(3) | (1) | 377BC(1)
377BC(3) | (2) | 377BC(2)
377BC(4) | (1) | 377BC(1)
377BC(4) | (2) | 377BC(2)
377BC(4) | (1) | 377BC(1)
377BC(4) | (2) | 377BC(2)
377BD(1)(a) | 377BB | 377BB
377BD(1)(b)(i) | 377BE(5) | 377BE(5)
377BD(2) | (3) | 377BD(3)
377BD(3) | (1)(a) | 377BD(1)(a)
377BD(4) | (1) | 377BD(1)
377BE(3) | (4) | 377BE(4)
377BE(3) | (1) | 377BE(1)
377BE(3) | (2) | 377BE(2)
377BE(4) | (1) | 377BE(1)
377BE(4) | (2) | 377BE(2)
377BE(5)(b) | (a) | 377BE(5)(a)
377BF(3) | (4) | 377BF(4)
377BF(3) | (1) | 377BF(1)
377BF(3) | (2) | 377BF(2)
377BF(4) | (1) | 377BF(1)
377BF(4) | (2) | 377BF(2)
377BG(2) | (1) | 377BG(1)
377BG(3) | (1) | 377BG(1)
377BH(2) | (1) | 377BH(1)
377BH(3) | (1) | 377BH(1)
377BI(2) | (1) | 377BI(1)
377BJ(3) | (1) | 377BJ(1)
377BJ(3) | (2) | 377BJ(2)
377BJ(4) | (1) | 377BJ(1)
377BK(2) | (1) | 377BK(1)
377BK(3) | (1) | 377BK(1)
377BM(1) | 377BD | 377BD
377BM(1) | 377BB | 377BB
377BM(1) | 377BD(1)(b) | 377BD(1)(b)
377BM(2) | 377BB | 377BB
377BM(2) | 377BC | 377BC
377BM(2) | 377BD | 377BD
377BM(2) | 377BE(1) | 377BE(1)
377BM(2)(b) | 377BB | 377BB
377BM(2)(b) | 377BD(1)(b) | 377BD(1)(b)
377BM(2)(b) | 377BE(5) | 377BE(5)
377BM(2)(b) | (a) | 377BM(2)(a)
377BN(1) | 377BK | 377BK
377BN(2) | 377BH | 377BH
377BN(2) | 377BK | 377BK
377BN(2)(b) | (a) | 377BN(2)(a)
377BN(3) | 377BH | 377BH
377BN(3) | 377BK | 377BK
377BN(4) | 377BH | 377BH
377BN(4) | 377BK | 377BK
377BN(5) | 377BG | 377BG
377BN(5) | 377BL | 377BL
377BN(6)(a) | 377BG(1) | 377BG(1)
377BN(6)(a) | 377BH(1) | 377BH(1)
377BN(6)(b) | 377BI | 377BI
377BN(6)(c) | 377BJ(2) | 377BJ(2)
377BN(6)(d) | 377BK(1) | 377BK(1)
377BO(1) | 377BG | 377BG
377BO(1) | 377BH | 377BH
377BO(1) | 377BL(2) | 377BL(2)
377BO(1) | (3) | 377BL(3)
377BO(1) | 377BG | 377BG
377BO(1) | 377BH | 377BH
377BO(1) | 377BL(2) | 377BL(2)
377BO(1) | (3) | 377BL(3)
377BO(2) | 377BG | 377BG
377BO(2) | 377BH | 377BH
377BO(2) | 377BG | 377BG
377BO(2) | 377BH | 377BH
377BO(3) | 377BG | 377BG
377BO(3) | 377BH | 377BH
377BO(3) | 377BG | 377BG
377BO(3) | 377BH | 377BH
377BO(4) | (5) | 377BO(5)
377BO(4) | (6) | 377BO(6)
377BO(5)(B) | 377BL(2) | 377BL(2)
377BO(5)(B) | (3) | 377BL(3)
377BO(5)(B) | 377BL(2) | 377BL(2)
377BO(5)(B) | (3) | 377BL(3)
377BO(6) | 377BL(2) | 377BL(2)
377BO(6) | (3) | 377BL(3)
377BO(6) | 377BL(2) | 377BL(2)
377BO(6) | (3) | 377BL(3)
377BO(7) | 377BG | 377BG
377BO(7) | 377BH | 377BH
377BO(7) | 377BL(2) | 377BL(2)
377BO(7) | (3) | 377BL(3)
377BO(7) | 377BG | 377BG
377BO(7) | 377BH | 377BH
377BO(7) | 377BL(2) | 377BL(2)
377BO(7) | (3) | 377BL(3)
377BO(7)(a) | 377BG | 377BG
377BO(7)(a) | 377BH | 377BH
377BO(7)(a) | 377BO(1) | 377BO(1)
377BO(7)(b) | 377BG | 377BG
377BO(7)(b) | 377BH | 377BH
377BO(7)(b) | 377BO(2) | 377BO(2)
377BO(7)(c) | 377BG | 377BG
377BO(7)(c) | 377BH | 377BH
377BO(7)(c) | 377BO(3) | 377BO(3)
377BO(7)(d) | 377BH | 377BH
377BO(7)(d) | 377BO(7) | 377BO(7)
377C(1) | 375 | 375
377C(1) | 377BO | 377BO
377C(2) | (1) | 377C(1)
377C(3) | 375 | 375
377C(3) | 377BO | 377BO
377CA(1) | 375 | 375
377CA(1) | 376 | 376
377CA(1) | 376A | 376A
377CA(1) | 376AA | 376AA
377CA(1) | 376EA | 376EA
377CA(1) | 376EC | 376EC
377CA(1) | 376EE | 376EE
377CA(1) | 377BL | 377BL
377CA(1) | 377D | 377D
377CA(2) | (1) | 377CA(1)
377CA(2) | (3) | 377CA(3)
377CA(3) | (2) | 377CA(2)
377CA(3) | (2) | 377CA(2)
377CB(1) | 90(a)(ii) | 90(a)(ii)
377CB(2) | (1) | 377CB(1)
377CB(2) | 377C(3) | 377C(3)
377CB(2) | 375 | 375
377CB(2) | 377BN | 377BN
377D(1) | (2) | 377D(2)
377D(1) | (3) | 377D(3)
377D(1) | 79 | 79
377D(3) | (2) | 377D(2)
377D(3)(a) | 375(1)(b) | 375(1)(b)
377D(3)(a) | 375(1A)(b) | 375(1A)(b)
377D(3)(a) | 376(1) | 376(1)
377D(4) | 377CB | 377CB
408(2) | (1) | 408(1)
408(2)(b) | (a) | 408(2)(a)
409(1)(c) | (b) | 409(1)(b)
411(2) | 379A(3) | 379A(3)
411(3) | (1) | 411(1)
412(2) | (1) | 412(1)
414(2) | (1) | 414(1)
414(2) | 379A(3) | 379A(3)
416A(2) | (1)(a) | 416A(1)(a)
416A(3) | (1)(b) | 416A(1)(b)
416A(4) | (1)(b) | 416A(1)(b)
416A(5) | (1) | 416A(1)
416A(6) | (1) | 416A(1)
416A(7)(b) | (1) | 416A(1)
420A(1)(c)(i) | (a) | 420A(1)(a)
420A(2) | (1) | 420A(1)
424A(2) | (1) | 424A(1)
424A(2) | (1)(a) | 424A(1)(a)
424A(2) | (b) | 424A(1)(b)
424A(2) | (c) | 424A(1)(c)
424A(3) | (1) | 424A(1)
424A(4) | (1) | 424A(1)
424A(5) | 424B | 424B
427(2) | (1) | 427(1)
438 | 437 | 437
453(1)(c) | (a) | 453(1)(a)
453(1)(c) | (c) | 453(1)(c)
453(2) | (1)(a) | 453(1)(a)
453(2) | (a) | 453(2)(a)
458A | 449 | 449
458A | 450 | 450
458A | 451 | 451
458A | 452 | 452
458A | 449 | 449
458A | 450 | 450
458A | 451 | 451
458A | 452 | 452
472 | 467 | 467
473 | 467 | 467
473C(1) | 473B | 473B
473C(1) | (2) | 473C(2)
473C(1) | (4) | 473C(4)
473C(3) | 473B | 473B
473C(4) | (3) | 473C(3)
473C(5) | (1)(a) | 473C(1)(a)
474 | 466 | 466
474 | 467 | 467
475 | 467 | 467
476 | 467 | 467
489A(2) | 489B | 489B
489A(2) | 489I | 489I
489H | 489F | 489F
489H | 489G | 489G
489I | 489F | 489F
489I | 489G | 489G
505(a) | 140B | 140B
507 | 506 | 506
511(2) | (1) | 511(1)
511(2)(f) | (1) | 511(1)
512(2) | (3) | 512(3)
512(2) | (1) | 512(1)
512(3) | (2) | 512(2)
512(4) | (3)(b) | 512(3)(b)
512(4) | (2) | 512(2)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
424A(5) | 424B | 424B | not started
453(2) | (a) | 453(2)(a) | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Constitution of the Republic of Singapore. -/
noncomputable def toConstitutionOfTheRepublicOfSingapore : Tree Ref := refs% "
21(1)(i) | 9 | Part9"

theorem toConstitutionOfTheRepublicOfSingapore_checked : Checked provisions ConstitutionOfTheRepublicOfSingapore.provisions toConstitutionOfTheRepublicOfSingapore .nil :=
  checked ConstitutionOfTheRepublicOfSingapore.sorted (by decide +kernel)

/-- To Employment Agencies Act 1958. -/
noncomputable def toEmploymentAgenciesAct : Tree Ref := refs% "
73(4) | 2 | 2"

theorem toEmploymentAgenciesAct_checked : Checked provisions EmploymentAgenciesAct.provisions toEmploymentAgenciesAct .nil :=
  checked EmploymentAgenciesAct.sorted (by decide +kernel)

/-- To Vulnerable Adults Act 2018. -/
noncomputable def toVulnerableAdultsAct : Tree Ref := refs% "
74A(5) | 2(1) | 2(1)
74A(5) | 2(1) | 2(1)"

theorem toVulnerableAdultsAct_checked : Checked provisions VulnerableAdultsAct.provisions toVulnerableAdultsAct .nil :=
  checked VulnerableAdultsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
86(1) | 251 | 251
86(1) | 252 | 252
335A(6) | 2(1) | 2(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Organised Crime Act 2015. -/
noncomputable def toOrganisedCrimeAct : Tree Ref := refs% "
308A(3) | 2(1) | 2(1)"

theorem toOrganisedCrimeAct_checked : Checked provisions OrganisedCrimeAct.provisions toOrganisedCrimeAct .nil :=
  checked OrganisedCrimeAct.sorted (by decide +kernel)

/-- To Termination of Pregnancy Act 1974. -/
noncomputable def toTerminationOfPregnancyAct : Tree Ref := refs% "
312 | 4 | 4"

theorem toTerminationOfPregnancyAct_checked : Checked provisions TerminationOfPregnancyAct.provisions toTerminationOfPregnancyAct .nil :=
  checked TerminationOfPregnancyAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
376E(2)(b) | 8 | 8
377D(3)(a) | 8 | 8"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
376E(2)(c) | 140(1) | 140(1)
376EA(2)(b) | 140(1) | 140(1)
377D(3)(a) | 140(1)(i) | 140(1)(i)
377D(3)(a) | 145(1) | 145(1)"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
409(2)(c) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
12 | 13 | unusedNumber
12 | 16 | unusedNumber
17 | 18 | unusedNumber
54 | 55 | unusedNumber
54 | 56 | unusedNumber
57 | 58 | unusedNumber
57 | 70 | unusedNumber
243A | 244 | unusedNumber
243A | 245 | unusedNumber
302(2) | 303 | unusedNumber
397 | 398 | unusedNumber
477A | 478 | unusedNumber
477A | 489 | unusedNumber
489I | 19 | unusedNumber
496 | 497 | unusedNumber"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1881, 720, 2, 15, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toConstitutionOfTheRepublicOfSingapore.size + toEmploymentAgenciesAct.size + toVulnerableAdultsAct.size + toCriminalProcedureCode.size + toOrganisedCrimeAct.size + toTerminationOfPregnancyAct.size + toChildrenAndYoungPersonsAct.size + toWomensCharter.size + toLimitedLiabilityPartnershipsAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toConstitutionOfTheRepublicOfSingapore_checked
#print axioms toEmploymentAgenciesAct_checked
#print axioms toVulnerableAdultsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toOrganisedCrimeAct_checked
#print axioms toTerminationOfPregnancyAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toWomensCharter_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.PenalCode
