import Law
import Tables.EvidenceAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.PenalCode
import Tables.WomensCharter
import Tables.CriminalProcedureCode
import Tables.ApostilleAct
import Tables.OfficialSecretsAct
import Tables.CompaniesAct
/-! Evidence Act 1893. 2020 Revised Edition. 261 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EvidenceAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3(1) | 3(1)
Sch1 | 177 | 177
Sch2 | 80A | 80A
Sch2 | 177 | 177
2(1) | 1 | Part1
2(1) | 2 | Part2
2(1) | 3 | Part3
3(1) | 1 | Sch1:Part1
3(1) | 2 | Sch1:Part2
3(1) | 3 | Part3
3(1) | 1 | Sch1:Part1
3(1) | First | Sch1
3(1)(a) | (d) | 3(1)(d)
3(1)(a) | (e) | 3(1)(e)
3(1)(b) | (e) | 3(1)(e)
3(1)(b) | (d) | 3(1)(d)
3(1)(c) | (d) | 3(1)(d)
3(1)(c) | (e) | 3(1)(e)
3(1)(d) | (e) | 3(1)(e)
3(1)(d) | 2 | Sch1:Part2
3(1)(d) | First | Sch1
3(6) | 23 | 23
3(6) | 128 | 128
3(6) | 130 | 130
3(6) | 131 | 131
3(7) | 23 | 23
3(7) | 128A | 128A
3(7) | 130 | 130
3(7) | 131 | 131
8(2)(j) | 32(1)(a) | 32(1)(a)
8(2)(j) | 159 | 159
8(2)(k) | 32(1)(a) | 32(1)(a)
8(2)(k) | 159 | 159
9(c) | 8 | 8
21(a) | 32 | 32
21(b) | 32(1)(b) | 32(1)(b)
21(c) | 32(1)(b) | 32(1)(b)
23(2) | (1) | 23(1)
23(2)(a) | 128 | 128
23(2)(b) | 128A | 128A
32(1) | (2) | 32(2)
32(1) | (3) | 32(3)
32(1)(f) | 13(a) | 13(a)
32(1)(g) | 13(a) | 13(a)
32(2) | (a) | 32(1)(a)
32(2) | (c) | 32(1)(c)
32(2) | (d) | 32(1)(d)
32(2) | (e) | 32(1)(e)
32(2) | (f) | 32(1)(f)
32(2) | (g) | 32(1)(g)
32(2) | (h) | 32(1)(h)
32(2) | (i) | 32(1)(i)
32(2) | (j) | 32(1)(j)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(4) | (1)(k) | 32(1)(k)
32(4) | (1) | 32(1)
32(5) | (1) | 32(1)
32(6) | (k) | 32(1)(k)
32(6) | (1) | 32(1)
32(7) | (k) | 32(1)(k)
32(7) | (1) | 32(1)
32A | 32(1) | 32(1)
32B(1) | 32 | 32
32B(2) | 32(1) | 32(1)
32C(1) | 32(1) | 32(1)
32C(2) | 32(1) | 32(1)
32C(3) | 32(1)(b) | 32(1)(b)
32C(3) | (1) | 32C(1)
32C(3) | (2) | 32C(2)
32C(4) | 32(2) | 32(2)
32C(4) | 32(1) | 32(1)
36A(2) | (1) | 36A(1)
44 | 43 | 43
45 | 42 | 42
45 | 43 | 43
45 | 44 | 44
45(e) | 8 | 8
45A(1) | 42 | 42
45A(1) | 43 | 43
45A(1) | 44 | 44
45A(1) | 45 | 45
45A(2) | (1) | 45A(1)
46 | 42 | 42
46 | 43 | 43
46 | 44 | 44
47(1) | (4) | 47(4)
47(4) | (1) | 47(1)
56(2) | (1) | 56(1)
56(4) | 122(4) | 122(4)
57 | 54 | 54
57 | 55 | 55
57 | 56 | 56
57 | 57 | 57
57 | 56 | 56
62A(3) | (1) | 62A(1)
65(b) | 64 | 64
66 | 67 | 67
67(1)(a)(iii) | 68 | 68
67(1)(e) | 76 | 76
67(2) | (1) | 67(1)
67(3) | (1) | 67(1)
67(4) | (1) | 67(1)
67(5) | (1) | 67(1)
67A | 32(1) | 32(1)
68(1) | 67(1)(a) | 67(1)(a)
68(2) | (1) | 68(1)
68A(2) | (1) | 68A(1)
68A(3) | (1) | 68A(1)
78(2) | (1) | 78(1)
80A(2)(b) | (1) | 80A(1)
80A(3) | (2) | 80A(2)
80A(4) | (3) | 80A(3)
80A(4)(a) | (1) | 80A(1)
80A(5) | Second | Sch2
80B | 76 | 76
80B | 80A | 80A
91 | 68 | 68
92 | 83 | 83
94 | 93 | 93
102 | 93 | 93
102 | 101 | 101
114(2) | (1) | 114(1)
116A(4) | (2) | 116A(2)
116A(5) | (6) | 116A(6)
122(4) | 56 | 56
122(5) | (4) | 122(4)
122(5) | (a) | 122(4)(a)
122(5) | (b) | 122(4)(b)
122(5) | 14 | 14
122(5) | 15 | 15
122(6) | (4) | 122(4)
122(6) | (4)(a) | 122(4)(a)
122(6) | (b) | 122(4)(b)
122(7) | (4) | 122(4)
122(7)(b) | (4) | 122(4)
122(8) | (4) | 122(4)
124(3)(e) | (a) | 124(3)(a)
124(3)(e) | (d) | 124(3)(d)
128A(2) | (1) | 128A(1)
128A(3) | (2)(b) | 128A(2)(b)
128A(4) | (1) | 128A(1)
128A(5) | (1) | 128A(1)
128A(6) | (5) | 128A(5)
129 | 128 | 128
129 | 128A | 128A
130(1) | 128 | 128
130(1) | 128A | 128A
130(2) | 128 | 128
130(3) | 128A | 128A
131(2) | (1) | 131(1)
131(2) | 129 | 129
131(2)(b) | 128A(4) | 128A(4)
131(2)(b) | (5) | 128A(5)
132(3) | 174 | 174
134(3) | (2) | 134(2)
134(4)(b) | 56 | 56
134(5)(b) | (4)(b)(i) | 134(4)(b)(i)
134(6) | (4)(b) | 134(4)(b)
134(6) | (5)(b) | 134(5)(b)
138(3)(a) | 32 | 32
147(5) | (4) | 147(4)
148 | 154A | 154A
149 | 134 | 134
151 | 150 | 150
154A(1) | (2) | 154A(2)
154A(2)(a) | (1) | 154A(1)
160 | 32 | 32
160 | 33 | 33
160A(a) | 32(1) | 32(1)
160A(b) | 32(1)(b) | 32(1)(b)
161(2) | (1) | 161(1)
162 | 161 | 161
163 | 161 | 161
163 | 162 | 162
167(3) | 123 | 123
167(3) | 133 | 133
167(4)(a) | 150 | 150
167(4)(a) | 151 | 151
177 | First | Sch1
177 | Second | Sch2"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch1:1 | 6(1) | 6(1)
Sch1:1 | 7 | 7
Sch1:1 | 8 | 8
Sch1:1 | 14(2) | 14(2)
Sch1:1 | 16 | 16
Sch1:1 | 17 | 17"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch1:2 | 377BG | 377BG
Sch1:2 | 377BH | 377BH
Sch1:2 | 377BI | 377BI
Sch1:2 | 377BJ | 377BJ
Sch1:2 | 377BK | 377BK
Sch1:2 | 377BL | 377BL
Sch1:1 | 354 | 354
Sch1:1 | 354A | 354A
Sch1:1 | 355 | 355
Sch1:1 | 372 | 372
Sch1:1 | 373 | 373
Sch1:1 | 373A | 373A
Sch1:1 | 375 | 375
Sch1:1 | 376 | 376
Sch1:1 | 376A | 376A
Sch1:1 | 376AA | 376AA
Sch1:1 | 376B | 376B
Sch1:1 | 376C | 376C
Sch1:1 | 376D | 376D
Sch1:1 | 376E | 376E
Sch1:1 | 376EA | 376EA
Sch1:1 | 376EB | 376EB
Sch1:1 | 376EC | 376EC
Sch1:1 | 376ED | 376ED
Sch1:1 | 376EE | 376EE
Sch1:1 | 376F | 376F
Sch1:1 | 376G | 376G
Sch1:1 | 376H | 376H
Sch1:1 | 377(3) | 377(3)
Sch1:1 | 377A | 377A
Sch1:1 | 377B(3) | 377B(3)
Sch1:1 | 377BA | 377BA
Sch1:1 | 377BB | 377BB
Sch1:1 | 377BC | 377BC
Sch1:1 | 377BD | 377BD
Sch1:1 | 377BE | 377BE
Sch1:1 | 377BF | 377BF
62A(7) | 193 | 193
62A(7) | 194 | 194
62A(7) | 195 | 195
62A(7) | 196 | 196
62A(7) | 205 | 205
107(c) | 325 | 325
107(c) | 335 | 335
107(c) | 325 | 325
107(c) | 335 | 335
124(3) | 73(4) | 73(4)
124(3) | 73(4) | 73(4)
124(3) | 73(4) | 73(4)
124(3) | 73(4) | 73(4)
124(3)(b) | 16 | Chap16
124(3)(c) | 16 | Chap16
124(3)(d) | 16 | Chap16
124(3)(e) | 74A(5) | 74A(5)
164(4) | 166 | 166"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Women’s Charter 1961. -/
noncomputable def toWomensCharter : Tree Ref := refs% "
Sch1:2 | 140 | 140
Sch1:2 | 141 | 141
Sch1:2 | 142 | 142
Sch1:2 | 143 | 143
Sch1:2 | 144 | 144
Sch1:2 | 145 | 145
Sch1:2 | 146 | 146
Sch1:2 | 146A | 146A
Sch1:2 | 147 | 147
Sch1:2 | 148 | 148
52(2) | 6A | 6A"

theorem toWomensCharter_checked : Checked provisions WomensCharter.provisions toWomensCharter .nil :=
  checked WomensCharter.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
32(4)(a) | 428 | 428
122(5) | 265 | 265
122(5) | 266 | 266"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Apostille Act 2020. -/
noncomputable def toApostilleAct : Tree Ref := refs% "
80B | 2 | Part2"

theorem toApostilleAct_checked : Checked provisions ApostilleAct.provisions toApostilleAct .nil :=
  checked ApostilleAct.sorted (by decide +kernel)

/-- To Official Secrets Act 1935. -/
noncomputable def toOfficialSecretsAct : Tree Ref := refs% "
126(2) | the Schedule | Sch"

theorem toOfficialSecretsAct_checked : Checked provisions OfficialSecretsAct.provisions toOfficialSecretsAct .nil :=
  checked OfficialSecretsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
128A(4) | 6 | 6"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
32(7) | 2 | earlierVersion
32(7) | 10 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨781, 259, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toChildrenAndYoungPersonsAct.size + toPenalCode.size + toWomensCharter.size + toCriminalProcedureCode.size + toApostilleAct.size + toOfficialSecretsAct.size + toCompaniesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toPenalCode_checked
#print axioms toWomensCharter_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toApostilleAct_checked
#print axioms toOfficialSecretsAct_checked
#print axioms toCompaniesAct_checked

end Law.EvidenceAct
