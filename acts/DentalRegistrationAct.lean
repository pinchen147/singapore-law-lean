import Law
import Tables.DentalRegistrationAct
import Tables.NationalRegistrationAct
import Tables.PenalCode
import Tables.InterpretationAct
/-! Dental Registration Act 1999. 2022 Revised Edition. 314 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.DentalRegistrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 14A(1) | 14A(1)
Sch | (2) | 14A(2)
Sch | 78 | 78
2 | 13(1) | 13(1)
2 | 16 | 16
2 | 24 | 24
2 | 3(1) | 3(1)
2 | 47 | 47
2 | 54 | 54
2(e) | 17 | 17
2(e) | 25 | 25
2(e) | 80(1) | 80(1)
2(e) | 21 | 21
3(5) | (2)(c) | 3(2)(c)
3(5) | (d) | 3(2)(d)
3(5) | (e) | 3(2)(e)
5(1)(b) | 3(2)(f) | 3(2)(f)
5(2) | (1) | 5(1)
8(1)(d) | 7 | 7
8(1)(f) | 3(2)(c) | 3(2)(c)
8(1)(f) | (d) | 3(2)(d)
8(1)(f) | (e) | 3(2)(e)
9(2) | (1) | 9(1)
13(1)(a)(i)(A) | 14(1) | 14(1)
13(1)(a)(i)(A) | (2) | 14(2)
13(1)(a)(i)(B) | 14A(1) | 14A(1)
13(1)(b)(i) | 14B(1) | 14B(1)
13(1)(c) | 14C(1) | 14C(1)
13(1)(d)(i) | 21(1) | 21(1)
13(1)(d)(ii) | 21(2) | 21(2)
13(6) | (5) | 13(5)
13(7) | (4) | 13(4)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(3) | (2) | 14(2)
14(3) | 14A(3) | 14A(3)
14(3) | (7) | 14A(7)
14A(1)(a) | the Schedule | Sch
14A(2) | the Schedule | Sch
14A(2) | the Schedule | Sch
14A(6) | (4)(a) | 14A(4)(a)
14A(7) | 14(1) | 14(1)
14A(8) | (5) | 14A(5)
14B(2) | (1) | 14B(1)
14B(3) | (1) | 14B(1)
14C(2) | (1) | 14C(1)
14C(3) | (1) | 14C(1)
14C(3) | 42 | 42
15(4) | (5) | 15(5)
15(4) | (1) | 15(1)
15(4) | (2) | 15(2)
15(5)(a) | 14 | 14
15(5)(a) | 14A | 14A
15(5)(a) | 14B | 14B
15(7) | (5) | 15(5)
15(7) | (6) | 15(6)
15(8) | (1) | 15(1)
17(8) | (7) | 17(7)
17(9) | (5) | 17(5)
19(1)(e) | 5 | Part5
20(1)(a) | 14A | 14A
20(1)(b) | 14B | 14B
20(1)(c)(ii) | 14C | 14C
20(1)(d) | 40 | 40
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
21(3) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4) | (2) | 21(2)
21(5) | (2) | 21(2)
21(6) | (4) | 21(4)
22(4) | (5) | 22(5)
22(4) | (1) | 22(1)
22(4) | (2) | 22(2)
22(5)(b)(i) | 21 | 21
22(7) | (5) | 22(5)
22(7) | (6) | 22(6)
22(8) | (1) | 22(1)
23(1)(b) | 21(1) | 21(1)
23(1)(b) | (2) | 21(2)
23(3) | (2)(c) | 23(2)(c)
23(3) | (d) | 23(2)(d)
25(8) | (7) | 25(7)
25(9) | (5) | 25(5)
27(1)(e) | 5 | Part5
28(1) | 5 | Part5
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
29(1) | 73 | 73
29(1) | 74 | 74
29(2) | (1) | 29(1)
29(2) | 79 | 79
29(3) | (1) | 29(1)
30(1) | 29 | 29
30(2) | (1) | 30(1)
31(1) | 29 | 29
31(2) | 29 | 29
31(3) | (1) | 31(1)
31(3) | (2) | 31(2)
31(4) | 29 | 29
31(4) | 29 | 29
32(1) | 50 | 50
32(1) | 55 | 55
32(2) | (1) | 32(1)
33(1)(b) | 38(5) | 38(5)
33(3) | (1) | 33(1)
33(3) | (2) | 33(2)
35 | 29 | 29
35 | 30 | 30
35 | 31 | 31
35 | 32 | 32
35 | 33 | 33
35 | 34 | 34
38(2)(b) | (6) | 38(6)
38(2)(b) | (5) | 38(5)
38(3) | (6) | 38(6)
38(3) | (5) | 38(5)
38(4) | (1) | 38(1)
38(4) | (2) | 38(2)
38(4) | (3) | 38(3)
38(4) | 5 | Part5
39(1) | 14C | 14C
39(2) | (1) | 39(1)
40(2) | 80(1) | 80(1)
43(2) | (1)(a) | 43(1)(a)
43(2) | (1)(b) | 43(1)(b)
43(2) | (c) | 43(1)(c)
43(2) | (d) | 43(1)(d)
44(1)(c) | 20 | 20
44(1)(c) | 28 | 28
44(3) | 38 | 38
44(3) | 39 | 39
44(3) | (1) | 44(1)
44(3) | (2) | 44(2)
44(3) | 47 | 47
44(5)(c) | (1) | 44(1)
44(5)(c) | (2) | 44(2)
44(7) | (1)(a) | 44(1)(a)
44(7) | (b) | 44(1)(b)
44(7) | (2) | 44(2)
44(8) | (1)(c) | 44(1)(c)
45(1) | (9) | 45(9)
45(1)(b) | (9) | 45(9)
45(2) | (1) | 45(1)
45(3)(b) | (a) | 45(3)(a)
45(4)(a) | (3) | 45(3)
46(1) | 45(9) | 45(9)
46(5) | 44(1) | 44(1)
46(5) | (1) | 46(1)
46(5) | (1)(a) | 46(1)(a)
46(6) | (1)(a) | 46(1)(a)
46(7) | (1)(a) | 46(1)(a)
47(1)(e) | 46 | 46
47(1)(f) | 44(3) | 44(3)
47(7) | (3) | 47(3)
48(6) | (5) | 48(5)
48(10) | (9) | 48(9)
50(1)(e) | 38 | 38
50(1)(e) | 39 | 39
50(1)(e) | (2) | 50(2)
50(2) | (1) | 50(1)
50(4) | (2) | 50(2)
50(5) | (4) | 50(4)
50(7) | (4) | 50(4)
51(1) | 50(2)(c) | 50(2)(c)
51(1) | 58(1)(b) | 58(1)(b)
51(1) | 60(1)(d) | 60(1)(d)
51(1) | 50(2)(c) | 50(2)(c)
51(2) | (1)(b) | 51(1)(b)
51(2) | 50(2)(b) | 50(2)(b)
51(3) | (1)(b) | 51(1)(b)
51(3) | 50(2)(b) | 50(2)(b)
51(4) | 50(2)(c) | 50(2)(c)
51(5) | (1) | 51(1)
51(5) | (2) | 51(2)
51(5) | (3) | 51(3)
51(5) | 50(2)(c) | 50(2)(c)
51(5) | (4) | 51(4)
51(7) | (6) | 51(6)
51(8) | (6) | 51(6)
51(9) | (10) | 51(10)
51(9) | (1) | 51(1)
51(9) | (3) | 51(3)
51(9) | 50(2) | 50(2)
51(10) | (1) | 51(1)
51(10) | (3) | 51(3)
51(10) | 50(2) | 50(2)
51(11) | (10) | 51(10)
51(12) | (10) | 51(10)
51(13) | (1) | 51(1)
51(13) | (3) | 51(3)
51(13) | 50(2) | 50(2)
51(14) | (7) | 51(7)
51(16) | 50(1) | 50(1)
52(1) | 50 | 50
52(1) | 51 | 51
52(1)(b) | 14A(3) | 14A(3)
52(1)(b) | (8) | 14A(8)
52(2) | (1) | 52(1)
55(2) | (1)(c) | 55(1)(c)
55(2) | 58(1)(b) | 58(1)(b)
55(2) | 60(1)(d) | 60(1)(d)
55(3) | (1)(b) | 55(1)(b)
55(3) | (2) | 55(2)
55(4) | (1)(b) | 55(1)(b)
55(4) | (2) | 55(2)
55(4)(a) | (1)(d) | 55(1)(d)
55(4)(a) | (9) | 55(9)
55(6) | (2) | 55(2)
55(6) | (3) | 55(3)
55(6) | (4) | 55(4)
55(6) | (1)(c) | 55(1)(c)
55(6) | (5) | 55(5)
55(9) | (1)(d) | 55(1)(d)
55(10) | 47(5) | 47(5)
55(10) | (6) | 47(6)
55(10) | (7) | 47(7)
55(10) | 48 | 48
56(1) | 55 | 55
56(1)(b) | 14A(3) | 14A(3)
56(1)(b) | (8) | 14A(8)
56(2) | (1) | 56(1)
56(3) | (1) | 56(1)
57(1) | (4) | 57(4)
57(4) | 58 | 58
57(6) | 55(9) | 55(9)
57(10) | 47(5) | 47(5)
57(10) | (6) | 47(6)
57(10) | (7) | 47(7)
57(10) | 48(1) | 48(1)
57(10) | (4) | 48(4)
57(10) | (11) | 48(11)
58(2) | (1) | 58(1)
59(1) | (2) | 59(2)
59(1) | 58 | 58
59(2) | 62(2) | 62(2)
59(2) | 60(1)(c) | 60(1)(c)
59(2) | (d) | 60(1)(d)
59(2)(a) | (1) | 59(1)
59(2)(b) | (1) | 59(1)
60(1) | 58 | 58
60(1) | 59 | 59
60(2) | (1) | 60(1)
61(1) | 58 | 58
61(1) | 60(1)(b) | 60(1)(b)
61(1) | (c) | 60(1)(c)
61(1) | (d) | 60(1)(d)
61(2) | (1) | 61(1)
62(1) | 58 | 58
62(1) | 60(1)(c) | 60(1)(c)
62(1) | (d) | 60(1)(d)
62(2) | (1) | 62(1)
63(1)(a) | 62(2) | 62(2)
63(2) | (1)(b) | 63(1)(b)
63(2)(a) | 46(1)(a) | 46(1)(a)
63(2)(a)(i) | 46(6) | 46(6)
63(2)(a)(i) | (7) | 46(7)
63(2)(a)(ii) | 46(8)(a) | 46(8)(a)
63(2)(a)(ii) | (c) | 46(8)(c)
63(2)(b) | 50(2) | 50(2)
63(2)(b) | 51(16) | 51(16)
63(2)(c) | 55(1) | 55(1)
63(2)(c) | 55(9) | 55(9)
64(3) | 43 | 43
64(3) | 50 | 50
64(3) | 54 | 54
64(3) | 55 | 55
67 | 5 | 5
67 | 50 | 50
68(2) | (3) | 68(3)
70(4) | (3) | 70(3)
70(5)(a) | (2) | 70(2)
70(5)(a) | (3) | 70(3)
70(5)(b) | (2) | 70(2)
72(b)(ii) | 41(10) | 41(10)
78(1) | the Schedule | Sch
78(2) | (1) | 78(1)
79(2) | (1) | 79(1)
79(2)(k) | 54 | 54
79(2)(k) | 71 | 71
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(4) | 66 | 66
82(3) | (1) | 82(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
13(4) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
48(11) | 172 | 172
48(11) | 173 | 173
48(11) | 174 | 174
48(11) | 175 | 175
48(11) | 177 | 177
48(11) | 179 | 179
48(11) | 182 | 182
48(11) | 228 | 228
48(11) | 193 | 193
48(11) | 228 | 228"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
82(2) | 16 | 16"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
13(1)(a)(i)(A) | I | otherDocument
13(1)(a)(i)(B) | II | otherDocument
13(1)(a)(i)(C) | 40(6)(a) | amendingAct
13(1)(a)(ii) | 40(6)(b) | amendingAct
13(1)(b)(ii) | 40(6)(c) | amendingAct
13(1)(d)(i) | I | otherDocument
13(1)(d)(ii) | II | otherDocument
14A(8) | II | otherDocument
21(1) | I | otherDocument
21(1)(a)(ii) | II | otherDocument
21(1)(b)(iii) | II | otherDocument
21(2) | II | otherDocument
40(2) | 6(1)(e) | earlierLaw
52(1)(b) | II | otherDocument
56(1)(b) | II | otherDocument
80(2) | 6(1)(c) | earlierLaw
80(3) | 6(1)(d) | earlierLaw
82(3) | 3 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨793, 296, 0, 18, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalRegistrationAct.size + toPenalCode.size + toInterpretationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toPenalCode_checked
#print axioms toInterpretationAct_checked

end Law.DentalRegistrationAct
