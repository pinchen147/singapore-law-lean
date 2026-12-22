import Law
import Tables.WorkplaceSafetyAndHealthAct
import Tables.CriminalProcedureCode
/-! Workplace Safety and Health Act 2006. 2020 Revised Edition. 168 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.WorkplaceSafetyAndHealthAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 4(1) | 4(1)
Sch1 | 64(1) | 64(1)
Sch2 | 4(1) | 4(1)
Sch2 | 64(1) | 64(1)
Sch3 | 4(1) | 4(1)
Sch3 | 64(1) | 64(1)
Sch4 | 5(2) | 5(2)
Sch4 | 64(1) | 64(1)
Sch5 | 16(9) | 16(9)
Sch5 | 17(7) | 17(7)
Sch5 | 64(1) | 64(1)
Sch6 | 27(2) | 27(2)
Sch6 | 62(1) | 62(1)
Sch6 | 64(1) | 64(1)
3(1) | (2) | 3(2)
4(1) | 31 | 31
4(1)(d) | 40B | 40B
4(1)(c) | 33 | 33
4(1)(b) | (a) | 4(1)(a)
4(1)(c) | 7 | 7
4(1)(b) | 39 | 39
4(1)(b) | First | Sch1
4(1)(b) | 7 | 7
4(1)(b) | 7(3) | 7(3)
4(1)(b) | 27A | 27A
4(1)(d) | Second | Sch2
4(1)(c) | (a) | 4(1)(a)
4(1)(c) | (b) | 4(1)(b)
4(1)(b) | Third | Sch3
4(1)(b) | 30 | 30
4(1)(b) | 29 | 29
4(1)(b) | 28 | 28
4(1)(b) | 28 | 28
5(2)(b) | Fourth | Sch4
5(3) | (2) | 5(2)
5(4) | (2) | 5(2)
6(1) | (2) | 6(2)
6(1) | (3) | 6(3)
6(1) | (4) | 6(4)
6(1) | (5) | 6(5)
8 | 7 | 7
12(3) | (1) | 12(1)
14(1) | (2) | 14(2)
14(2) | (1) | 14(1)
14(3) | (1)(a) | 14(1)(a)
14(3) | (b) | 14(1)(b)
14(4) | (1) | 14(1)
14(5) | (1)(a) | 14(1)(a)
14(5) | (b) | 14(1)(b)
14A(2) | (1)(a) | 14A(1)(a)
14A(3) | (1)(b) | 14A(1)(b)
14A(4) | (a) | 14A(1)(a)
14A(4) | (b) | 14A(1)(b)
14A(4) | (1) | 14A(1)
14A(6) | 14 | 14
15(5) | (1) | 15(1)
15(5) | (2) | 15(2)
16(1)(a)(iii) | (c) | 16(1)(c)
16(1)(c) | (b) | 16(1)(b)
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(4)(b) | (1) | 16(1)
16(5) | (1)(b) | 16(1)(b)
16(6) | (1)(c) | 16(1)(c)
16(6) | (1)(b) | 16(1)(b)
16(6) | (1)(c) | 16(1)(c)
16(9) | Fifth | Sch5
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
17(5) | (4) | 17(4)
17(6) | (4)(a) | 17(4)(a)
17(7) | (1) | 17(1)
17(7) | (2) | 17(2)
17(7) | (3) | 17(3)
17(7) | 1 | Sch5:Part1
17(7) | Fifth | Sch5
18(2)(d) | 21 | 21
18(4)(a) | (3) | 18(3)
18(5) | (1) | 18(1)
18(5) | (2) | 18(2)
18(6) | (3) | 18(3)
18(6) | (4) | 18(4)
19(1) | (2) | 19(2)
21(3)(a)(iii) | (1)(c) | 21(1)(c)
21(9) | (8) | 21(8)
21(10) | (8)(b) | 21(8)(b)
22(1) | 21 | 21
23(2) | (1) | 23(1)
23(3) | (2) | 23(2)
25(3) | (1) | 25(1)
25(4) | (1) | 25(1)
25(5) | (1) | 25(1)
25(5) | (2) | 25(2)
26(2) | (1) | 26(1)
26(8) | (7)(a) | 26(7)(a)
27(2) | (1) | 27(1)
27(2) | Sixth | Sch6
27A(1) | 24 | 24
27A(3) | 24 | 24
27A(5)(f) | (2) | 27A(2)
27B(1) | (3) | 27B(3)
27B(2) | (1) | 27B(1)
27B(3) | (1) | 27B(1)
27B(3) | (2) | 27B(2)
27B(3)(a) | 26 | 26
31(2) | (1) | 31(1)
31(3) | (1) | 31(1)
31(5) | (2) | 31(2)
33(2) | (1) | 33(1)
33(4) | (2) | 33(2)
34(1) | 35 | 35
35(2) | (1) | 35(1)
35(3) | (2) | 35(2)
35(4) | (3) | 35(3)
36 | 35 | 35
36 | 33(5) | 33(5)
37 | 33 | 33
38 | 32 | 32
38 | 36 | 36
38 | 37 | 37
40B(2) | (1)(a) | 40B(1)(a)
40B(2) | (b) | 40B(1)(b)
40B(3) | (1) | 40B(1)
40B(3)(b) | (a) | 40B(3)(a)
40B(4) | (3) | 40B(3)
40C(3)(a) | 40B(3)(a) | 40B(3)(a)
40C(3)(b) | 40B(3)(a) | 40B(3)(a)
41(1)(c) | (a) | 41(1)(a)
41(1)(c) | (b) | 41(1)(b)
42(3) | (2)(c) | 42(2)(c)
42(5)(a) | (4) | 42(4)
43(2) | (1)(a) | 43(1)(a)
43(4) | (1)(b) | 43(1)(b)
45(2) | (1) | 45(1)
46(2) | (1) | 46(1)
48(2) | (1) | 48(1)
49(1) | 15(3) | 15(3)
49(1) | 21(7) | 21(7)
49(2) | (1) | 49(1)
49(4) | (2) | 49(2)
49(5) | (2) | 49(2)
49(5) | (1) | 49(1)
49(6) | (2) | 49(2)
49(7) | (6) | 49(6)
49(7) | (1) | 49(1)
49(7) | (2) | 49(2)
49(8) | (7) | 49(7)
50(b) | 52 | 52
52(2) | (3) | 52(3)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
53(g) | (a) | 53(a)
53(g) | (f) | 53(f)
53(j) | (h) | 53(h)
53(j) | (i) | 53(i)
60(2) | (1) | 60(1)
61(1)(d) | 7(3) | 7(3)
62(1) | Sixth | Sch6
63(3) | (1) | 63(1)
63(3) | (2) | 63(2)
64(2) | (1) | 64(1)
64(3) | (1) | 64(1)
65(2) | (1) | 65(1)
65(5) | (2)(r) | 65(2)(r)
65(6) | (2)(t) | 65(2)(t)
65(7) | (2)(u) | 65(2)(u)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
55 | 151 | 151
55 | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨752, 168, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCriminalProcedureCode_checked

end Law.WorkplaceSafetyAndHealthAct
