import Law
import Tables.RegisteredDesignsAct
import Tables.CopyrightAct
import Tables.SupremeCourtOfJudicatureAct
/-! Registered Designs Act 2000. 2020 Revised Edition. 227 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.RegisteredDesignsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 77(1) | 77(1)
Sch | (2) | 77(2)
Sch:1(1) | 2(3) | Sch:2(3)
Sch:1(1) | 2(1) | Sch:2(1)
Sch:2(2) | (1) | Sch:2(1)
Sch:2(3) | (1) | Sch:2(1)
Sch:3(2) | (3) | Sch:3(3)
Sch:3(3) | (2) | Sch:3(2)
Sch:3(4) | 21(5) | 21(5)
Sch:3(4) | (2) | Sch:3(2)
Sch:3(4) | 21(5) | 21(5)
Sch:3(5) | (2) | Sch:3(2)
Sch:3(6) | 21 | 21
Sch:4(a)(ii) | 3(2) | Sch:3(2)
Sch:5 | 5(2) | 5(2)
Sch:6(1) | 23 | 23
Sch:6(1) | 27 | 27
Sch:6(1) | 26 | 26
Sch:6(1) | 3(2) | Sch:3(2)
Sch:7(1) | 28 | 28
Sch:7(1) | 29 | 29
Sch:7(1) | 53(2) | 53(2)
Sch:7(2) | 3(2) | Sch:3(2)
Sch:8(1) | 34 | 34
Sch:8(1) | 3(2) | Sch:3(2)
Sch:8(2) | 34 | 34
Sch:8(3) | 34(2) | 34(2)
Sch:9(1) | 54 | 54
Sch:9(1) | 3(2) | Sch:3(2)
Sch:9(2) | 54(4) | 54(4)
Sch:9(2) | 54(3) | 54(3)
2(1) | 11 | 11
2(1)(a) | 11(2)(c) | 11(2)(c)
2(1)(a) | (4)(a) | 11(4)(a)
2(1)(b) | 11 | 11
2(1)(b) | 4 | 4
2(1)(b) | 53 | 53
2(1)(b) | 49 | 49
2(1)(b) | 51 | 51
2(3)(b) | (a) | 2(3)(a)
3 | 4 | Part4
4(3) | (2) | 4(2)
7(2) | (1) | 7(1)
8(1) | (3) | 8(3)
8(2) | (3) | 8(3)
8(2)(b) | (a) | 8(2)(a)
8(2)(c) | (a) | 8(2)(a)
8(3)(a) | (1)(a) | 8(1)(a)
8(3)(a) | (b) | 8(1)(b)
8(3)(b) | (1)(c) | 8(1)(c)
8(3)(c) | (1)(d) | 8(1)(d)
8(3)(d) | (2)(a) | 8(2)(a)
8(3)(d) | (b) | 8(2)(b)
8(3)(e) | (2)(c) | 8(2)(c)
8A(2) | (1)(a) | 8A(1)(a)
8A(2) | (b) | 8A(1)(b)
8A(2) | (c) | 8A(1)(c)
8A(2) | (d) | 8A(1)(d)
9(1) | (2) | 9(2)
9(2) | (1) | 9(1)
9(2)(a)(ii) | (i) | 9(2)(a)(i)
10(2) | (1) | 10(1)
10(3)(b) | (1) | 10(1)
11(3) | 16A | 16A
11(3)(a) | (1) | 11(1)
11(3)(b) | (2) | 11(2)
11(4) | (1) | 11(1)
11(4)(a) | 75(1)(c) | 75(1)(c)
11(5) | (1) | 11(1)
12(1) | (7) | 12(7)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
12(3) | 5(3) | 5(3)
12(6) | (5) | 12(5)
12(8) | (7) | 12(7)
12(8)(a) | (2) | 12(2)
12(10) | (1) | 12(1)
13(2) | 12 | 12
14(1) | 18 | 18
14(2) | (1) | 14(1)
15(3) | 75(1)(c) | 75(1)(c)
15(3)(a) | 11(5) | 11(5)
15(3)(a) | 11(1) | 11(1)
16(3) | (2) | 16(2)
16A(1) | 16(1) | 16(1)
16A(1) | 11(2)(c) | 11(2)(c)
16A(1) | 16(2) | 16(2)
16A(1) | 11 | 11
16A(2) | (1) | 16A(1)
16A(2)(a) | 14 | 14
16A(2)(b) | 16(3) | 16(3)
16A(2)(c) | 17 | 17
16A(2)(d) | 18 | 18
16A(3) | (2) | 16A(2)
16A(4) | (1) | 16A(1)
16A(4)(a) | 11 | 11
17(1)(a) | 16 | 16
18 | 17 | 17
18 | 18A(3) | 18A(3)
18A(1) | 18 | 18
18A(2) | (1) | 18A(1)
18A(3) | 18 | 18
18A(3) | (1) | 18A(1)
18A(4) | 18 | 18
21(5)(c) | 4 | Part4
22(1) | 21 | 21
22(1)(b) | 9(1) | 9(1)
22(2) | 21 | 21
22(2) | 10(1) | 10(1)
23(2) | (1) | 23(1)
23(3) | (2)(d) | 23(2)(d)
23(4) | 18(c) | 18(c)
23(4) | (1) | 23(1)
23(5) | (1) | 23(1)
24(1) | 23(1) | 23(1)
24(1) | (2) | 24(2)
24(1) | 34 | 34
24(2) | (3) | 24(3)
24(3) | (2) | 24(2)
24(4) | (3) | 24(3)
24(5) | (3) | 24(3)
24(6) | (5) | 24(5)
25 | 23(1) | 23(1)
25 | 24(6) | 24(6)
27(2)(b) | 22(1) | 22(1)
27(6)(a) | (1) | 27(1)
27(6)(b) | (2) | 27(2)
28(3) | 18 | 18
28(4) | (3) | 28(3)
28(5) | (1) | 28(1)
28(6) | (1) | 28(1)
29(4)(a) | 16 | 16
29(4)(b) | 18 | 18
29(4)(b) | (5)(d) | 29(5)(d)
29(5)(b) | (2)(b) | 29(2)(b)
30(1)(b)(ii) | (i) | 30(1)(b)(i)
30(2)(a) | (1) | 30(1)
30(2)(b) | (1) | 30(1)
30(2)(d) | (1) | 30(1)
30(3) | (2) | 30(2)
30(4) | (2) | 30(2)
30(4)(a) | 33 | 33
30(4)(b) | 33 | 33
30(6) | (b) | 2(1)(b)
30(6) | (c) | 2(1)(c)
30(6) | 2(1) | 2(1)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
31(3) | (1) | 31(1)
31(4) | (1) | 31(1)
32(5) | (1) | 32(1)
32(5) | (4) | 32(4)
32(7) | (6) | 32(6)
32(8) | (6) | 32(6)
32(8) | (7) | 32(7)
32(10) | 23 | 23
32(10) | 36 | 36
33(4) | (1) | 33(1)
34(2) | (1) | 34(1)
34(4)(b) | 46 | 46
35(1) | 32 | 32
35(1) | 33 | 33
35(1) | 34 | 34
35(2) | (1) | 35(1)
35(2) | 34 | 34
36(3) | 18 | 18
39(2) | (1) | 39(1)
40(1)(c) | 36 | 36
40(2) | 41 | 41
40(3) | 41 | 41
40(4) | 41 | 41
40(5) | 41 | 41
41(1) | 40 | 40
43(2) | (1) | 43(1)
43(3) | (2) | 43(2)
45(1) | 46 | 46
45(2) | (1) | 45(1)
45(3) | (1) | 45(1)
45(4) | (1) | 45(1)
45(5) | (1) | 45(1)
45(6) | (1) | 45(1)
46(1) | 45 | 45
46(2) | 45 | 45
46(2) | (1) | 46(1)
46(2)(b) | 48 | 48
47(a) | 45 | 45
48(1)(a) | 45 | 45
48(1)(c) | 46(2) | 46(2)
49(2) | 50 | 50
50(3) | (1) | 50(1)
55(2) | (1) | 55(1)
55(4) | (3) | 55(3)
57(3) | (2) | 57(2)
59(3) | (1) | 59(1)
59(3) | (2) | 59(2)
60(2) | (1) | 60(1)
62(4) | (3) | 62(3)
64(3) | (1) | 64(1)
64(3) | (2) | 64(2)
64A(2) | (1) | 64A(1)
64A(3) | 44 | 44
64A(3) | 4 | Part4
64A(3) | 6 | Part6
65(c) | (b) | 65(b)
66(2) | (1) | 66(1)
67(1) | (3) | 67(3)
73(3) | (2) | 73(2)
73(3) | 64A(2)(e) | 64A(2)(e)
74(2) | (1) | 74(1)
75(1) | 74 | 74
75(1) | 11 | 11
75(2)(a) | 8 | 8
75(2)(a) | 9 | 9
75(2)(a) | 10 | 10
75(2)(b) | 12 | 12
75(2)(b) | 13 | 13
77(1) | the Schedule | Sch
77(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Copyright Act 2021. -/
noncomputable def toCopyrightAct : Tree Ref := refs% "
2(1)(b) | 20(1) | 20(1)"

theorem toCopyrightAct_checked : Checked provisions CopyrightAct.provisions toCopyrightAct .nil :=
  checked CopyrightAct.sorted (by decide +kernel)

/-- To Supreme Court of Judicature Act 1969. -/
noncomputable def toSupremeCourtOfJudicatureAct : Tree Ref := refs% "
62(4) | 29C | 29C"

theorem toSupremeCourtOfJudicatureAct_checked : Checked provisions SupremeCourtOfJudicatureAct.provisions toSupremeCourtOfJudicatureAct .nil :=
  checked SupremeCourtOfJudicatureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch:1(1) | 17 | foreignLaw
Sch:1(3) | 3(5) | foreignLaw
Sch:2(2) | 3(5) | foreignLaw
Sch:2(3)(a) | 8(2) | foreignLaw
Sch:6(2) | 11 | foreignLaw
Sch:8(2) | 19 | foreignLaw
Sch:9(2) | 20 | foreignLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨698, 220, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toCopyrightAct.size + toSupremeCourtOfJudicatureAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toCopyrightAct_checked
#print axioms toSupremeCourtOfJudicatureAct_checked

end Law.RegisteredDesignsAct
