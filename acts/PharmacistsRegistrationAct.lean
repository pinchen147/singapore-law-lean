import Law
import Tables.PharmacistsRegistrationAct
import Tables.HealthProductsAct
import Tables.NationalRegistrationAct
import Tables.PenalCode
/-! Pharmacists Registration Act 2007. 2020 Revised Edition. 275 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PharmacistsRegistrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 73 | 73
Sch:2 | 1(g) | Sch:1(g)
2 | 15(1) | 15(1)
2 | 36 | 36
2 | 3 | 3
2 | the Schedule | Sch
2 | 23 | 23
2(b) | 70 | 70
2(b) | 71 | 71
4(1) | 7 | 7
4(2) | 7 | 7
4(2) | (1)(a) | 4(1)(a)
4(3) | (1)(a) | 4(1)(a)
8(1)(c) | 7 | 7
9(4) | (2) | 9(2)
15(1)(a)(i) | 16(1) | 16(1)
15(1)(a)(i) | (2) | 16(2)
15(1)(a)(ii) | 17(1) | 17(1)
15(1)(b) | 18 | 18
15(1)(c) | 19 | 19
15(2) | (1) | 15(1)
15(5) | (4)(a) | 15(4)(a)
15(6) | (4) | 15(4)
15(8) | (7) | 15(7)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
16(3) | 17(3) | 17(3)
16(3) | (8) | 17(8)
17(3) | (1) | 17(1)
17(7) | (5)(a) | 17(5)(a)
17(8) | (3) | 17(3)
17(8) | 16 | 16
17(9) | (6) | 17(6)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
21(3) | (2) | 21(2)
21(4) | (5) | 21(5)
21(4) | (1) | 21(1)
21(4) | (2) | 21(2)
21(7) | (5) | 21(5)
21(7) | (6) | 21(6)
21(8) | (1) | 21(1)
23(6) | 6 | Part6
23(6)(b) | 6 | Part6
23(7) | (6) | 23(6)
23(8) | (4) | 23(4)
24(c)(iv) | 6 | Part6
25(1)(a) | 16(1) | 16(1)
25(1)(a) | 17 | 17
25(1)(a) | 19 | 19
25(1)(b)(ii) | 18 | 18
25(2) | (1) | 25(1)
25(4) | (1) | 25(1)
26(1) | (4) | 26(4)
26(1) | 24(c)(iii) | 24(c)(iii)
26(1) | 25(1)(a) | 25(1)(a)
26(1) | (b) | 25(1)(b)
26(1)(b) | 19(2) | 19(2)
26(1)(b) | (3) | 19(3)
26(1)(b) | (4) | 19(4)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
26(3) | 25(1) | 25(1)
26(4)(b) | (1)(b) | 26(1)(b)
28(1) | 70 | 70
28(1) | 71 | 71
28(2) | (1)(a) | 28(1)(a)
29(1) | 28 | 28
29(2) | (1) | 29(1)
30(1) | 28 | 28
30(2) | 28 | 28
30(3) | (1) | 30(1)
30(3) | (2) | 30(2)
30(4) | 28 | 28
30(4) | 28 | 28
31(1) | 6 | Part6
31(2) | (1) | 31(1)
32(1) | 18 | 18
32(1)(b) | 37 | 37
32(2) | (1) | 32(1)
32(3) | 18 | 18
32(4) | (3) | 32(3)
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
35 | 28(1) | 28(1)
35 | 29(1) | 29(1)
35 | 30(1) | 30(1)
35 | (2) | 30(2)
35 | (4) | 30(4)
35 | 31(2) | 31(2)
35 | 32(2) | 32(2)
35 | 33(2) | 33(2)
37(3) | (2) | 37(2)
38(2) | (1)(a) | 38(1)(a)
38(2) | (1)(b) | 38(1)(b)
38(2) | (c) | 38(1)(c)
39(2) | (1) | 39(1)
39(2) | 25 | 25
39(4) | 32(3) | 32(3)
39(4) | 34(1) | 34(1)
39(4) | (1) | 39(1)
39(4) | (2) | 39(2)
39(4) | 42 | 42
39(5)(c) | (2) | 39(2)
39(5)(c) | (3) | 39(3)
39(7) | (1)(a) | 39(1)(a)
39(7) | (b) | 39(1)(b)
39(7) | (c) | 39(1)(c)
39(7) | (3) | 39(3)
39(8) | (1)(d) | 39(1)(d)
40(1) | (9) | 40(9)
40(1)(b) | (9) | 40(9)
40(2) | (1) | 40(1)
40(3)(b) | (a) | 40(3)(a)
40(4)(a) | (3) | 40(3)
40(11) | (10)(d) | 40(10)(d)
41(1) | 40(9) | 40(9)
41(5) | 39(1) | 39(1)
41(5) | (1) | 41(1)
41(5) | (1)(a) | 41(1)(a)
41(6) | (1)(a) | 41(1)(a)
41(7) | (1)(a) | 41(1)(a)
42(1)(c) | 41 | 41
42(1)(d) | 39(4) | 39(4)
42(7) | (3) | 42(3)
43(6) | (5) | 43(5)
43(10) | (9) | 43(9)
45(1) | (2) | 45(2)
45(1)(a) | 39(1)(b) | 39(1)(b)
45(1)(e) | 32(3) | 32(3)
45(1)(e) | 34(1) | 34(1)
45(2) | (1) | 45(1)
45(4) | (1) | 45(1)
45(6) | (2) | 45(2)
45(7) | (6) | 45(6)
45(9) | (6) | 45(6)
46(1) | 45(2)(c) | 45(2)(c)
46(1) | 54(1)(b) | 54(1)(b)
46(1) | 56(1)(d) | 56(1)(d)
46(1) | 45(2)(c) | 45(2)(c)
46(2) | (1)(b) | 46(1)(b)
46(2) | 45(2)(b) | 45(2)(b)
46(3) | (1)(b) | 46(1)(b)
46(3) | 45(2)(b) | 45(2)(b)
46(4) | 45(2)(c) | 45(2)(c)
46(5) | (1) | 46(1)
46(5) | (2) | 46(2)
46(5) | (3) | 46(3)
46(5) | 45(2)(c) | 45(2)(c)
46(5) | (4) | 46(4)
46(7) | (8) | 46(8)
46(7) | (1) | 46(1)
46(7) | (3) | 46(3)
46(7) | 45(2) | 45(2)
46(8) | (1) | 46(1)
46(8) | (3) | 46(3)
46(8) | 45(2) | 45(2)
46(9) | (8) | 46(8)
46(10) | (8) | 46(8)
46(11) | (1) | 46(1)
46(11) | (3) | 46(3)
46(11) | 45(2) | 45(2)
47(1) | 45(2) | 45(2)
47(1) | (4) | 45(4)
47(1) | 46 | 46
47(3) | 45(2) | 45(2)
47(3) | (4) | 45(4)
47(3) | 46 | 46
47(4) | 45 | 45
47(4) | 46 | 46
47(4) | 45(2) | 45(2)
47(4) | 46 | 46
48(1) | 45 | 45
48(1) | 46 | 46
51(2) | (1)(a) | 51(1)(a)
51(3) | (1)(c) | 51(1)(c)
51(3) | 54(1)(b) | 54(1)(b)
51(3) | 56(1)(d) | 56(1)(d)
51(4) | (1)(d) | 51(1)(d)
51(5) | (1) | 51(1)
51(5) | (3) | 51(3)
51(6) | (1) | 51(1)
51(6) | (3) | 51(3)
51(6)(a) | (1)(d) | 51(1)(d)
51(6)(a) | (4) | 51(4)
51(8) | (3) | 51(3)
51(8) | (5) | 51(5)
51(8) | (6) | 51(6)
51(8) | (1)(c) | 51(1)(c)
51(8) | (7) | 51(7)
51(11) | 42(5) | 42(5)
51(11) | (6) | 42(6)
51(11) | (7) | 42(7)
51(11) | 43 | 43
52(1) | 51 | 51
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
53(1) | (3) | 53(3)
53(3) | 54 | 54
53(5) | 51(4) | 51(4)
53(9) | 42(5) | 42(5)
53(9) | (6) | 42(6)
53(9) | (7) | 42(7)
53(9) | 43(1) | 43(1)
53(9) | (4) | 43(4)
53(9) | (8) | 43(8)
53(9) | (11) | 43(11)
54(2) | (1) | 54(1)
55(1) | (2) | 55(2)
55(1) | 54 | 54
55(2) | 58(2) | 58(2)
55(2) | 56(1)(c) | 56(1)(c)
55(2) | (d) | 56(1)(d)
55(2)(a) | (1) | 55(1)
55(2)(b) | (1) | 55(1)
56(1) | 54 | 54
56(1) | 55 | 55
56(2) | (1) | 56(1)
57(1) | 54 | 54
57(1) | 56(1)(b) | 56(1)(b)
57(1) | (c) | 56(1)(c)
57(1) | (d) | 56(1)(d)
57(2) | (1) | 57(1)
58(1) | 54 | 54
58(1) | 56(1)(c) | 56(1)(c)
58(1) | (d) | 56(1)(d)
59(1)(a) | 58(2) | 58(2)
59(2) | (1)(b) | 59(1)(b)
59(2)(a) | 41(1)(a) | 41(1)(a)
59(2)(a)(i) | 41(6) | 41(6)
59(2)(a)(i) | (7) | 41(7)
59(2)(a)(ii) | 41(8)(a) | 41(8)(a)
59(2)(a)(ii) | (c) | 41(8)(c)
59(2)(b) | 45(2) | 45(2)
59(2)(b) | 45(4) | 45(4)
59(2)(c) | 51(1) | 51(1)
59(2)(c) | 51(4) | 51(4)
65(3) | (2)(b) | 65(2)(b)
65(5) | (4) | 65(4)
65(6)(a) | (2) | 65(2)
65(6)(a) | (4) | 65(4)
65(6)(b) | (2) | 65(2)
70(b) | 16(1) | 16(1)
70(c) | 16(1)(b) | 16(1)(b)
70(c) | 17(3)(a) | 17(3)(a)
72(2) | (1) | 72(1)
73 | the Schedule | Sch
74(2) | (1) | 74(1)
74(2)(k) | 66 | 66
75(1) | 26 | 26
75(1) | 48 | 48
75(1) | 52 | 52
75(2) | 22 | 22"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Health Products Act 2007. -/
noncomputable def toHealthProductsAct : Tree Ref := refs% "
Sch:2 | First | Sch1"

theorem toHealthProductsAct_checked : Checked provisions HealthProductsAct.provisions toHealthProductsAct .nil :=
  checked HealthProductsAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
15(6) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
43(11) | 172 | 172
43(11) | 173 | 173
43(11) | 174 | 174
43(11) | 175 | 175
43(11) | 177 | 177
43(11) | 179 | 179
43(11) | 182 | 182
43(11) | 228 | 228
43(11) | 193 | 193
43(11) | 228 | 228"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
15(1)(a)(i) | I | otherDocument
15(1)(a)(ii) | II | otherDocument
16(3) | II | otherDocument
17(9) | II | otherDocument
75(2) | 8(7) | earlierLaw
75(7) | 3 | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨616, 269, 0, 6, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toHealthProductsAct.size + toNationalRegistrationAct.size + toPenalCode.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toHealthProductsAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toPenalCode_checked

end Law.PharmacistsRegistrationAct
