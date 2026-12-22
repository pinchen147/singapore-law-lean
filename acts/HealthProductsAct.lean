import Law
import Tables.HealthProductsAct
import Tables.PoisonsAct
import Tables.HealthSciencesAuthorityAct
import Tables.NationalParksBoardAct
import Tables.AnimalsAndBirdsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Health Products Act 2007. 2020 Revised Edition. 220 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HealthProductsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 4 | 4
Sch1 | 29(1) | 29(1)
Sch1 | 73(1) | 73(1)
Sch1 | 75 | 75
Sch1:2 | 12(1) | 12(1)
Sch1:2 | 6 | Part6
Sch1:2 | 7 | Part7
Sch1:3(2) | (1) | 12(1)
Sch1:5(2) | (1) | 12(1)
Sch2 | 72(2) | 72(2)
Sch2 | (4) | 72(4)
Sch2:1 | 72 | 72
Sch2:1(n) | 65 | 65
Sch2:2 | 1 | Sch2:1
1(2) | 14 | Part14
2(1)(h) | 8 | 8
2(1)(h) | 11 | 11
2(1)(b) | 7 | 7
2(1)(b) | First | Sch1
2(1)(b) | 14 | Part14
2(1)(c) | 34 | 34
2(1)(c) | 7 | Part7
2(1)(c) | 72 | 72
2(1)(f) | (a) | 2(1)(a)
2(1)(f) | (e) | 2(1)(e)
2(1)(g) | (a) | 2(1)(a)
2(1)(g) | (f) | 2(1)(f)
4(1) | 14 | Part14
4(1) | First | Sch1
4(2) | First | Sch1
4(3) | First | Sch1
5 | 14 | Part14
6 | 14 | Part14
12(6) | (1) | 12(1)
12(6) | (3) | 12(3)
12(6) | (4) | 12(4)
12(6) | (5) | 12(5)
12(6)(a) | (1) | 12(1)
12(6)(a) | (3) | 12(3)
12(6)(a) | (4) | 12(4)
12(6)(a) | (5)(c) | 12(5)(c)
12(6)(b) | (5)(a) | 12(5)(a)
12(6)(b) | (b) | 12(5)(b)
12(7) | (5) | 12(5)
13(6) | (1) | 13(1)
13(6) | (3) | 13(3)
13(6) | (4) | 13(4)
13(6) | (5) | 13(5)
13(6)(a) | (1) | 13(1)
13(6)(a) | (3) | 13(3)
13(6)(a) | (4) | 13(4)
13(6)(a) | (5)(d) | 13(5)(d)
13(6)(b) | (5)(a) | 13(5)(a)
13(6)(b) | (b) | 13(5)(b)
13(6)(b) | (c) | 13(5)(c)
13(7) | (5) | 13(5)
14(4) | (1) | 14(1)
14(4) | (2) | 14(2)
14(4) | (3) | 14(3)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
16(2)(a) | (1)(d) | 16(1)(d)
16(2)(b) | (1)(a) | 16(1)(a)
16(2)(b) | (b) | 16(1)(b)
16(2)(b) | (c) | 16(1)(c)
16(3) | (1) | 16(1)
17(2) | (1) | 17(1)
17(3) | (1) | 17(1)
18(2) | (1) | 18(1)
19(2) | (1)(a) | 19(1)(a)
19(2) | (b) | 19(1)(b)
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
22 | 19 | 19
22 | 20 | 20
22 | 21 | 21
22(c) | 19 | 19
22(c) | 20 | 20
22(c) | 21 | 21
23(1) | 19 | 19
23(1) | 20 | 20
23(1) | 21 | 21
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
24(2) | (1) | 24(1)
24(3) | (2)(b) | 24(2)(b)
24(7) | (1) | 24(1)
24(7) | (6) | 24(6)
25(2) | (1) | 25(1)
25(4) | (1) | 25(1)
27(3) | (1) | 27(1)
28(1)(a) | 24 | 24
28(1)(b) | 24 | 24
28(1)(c) | 27 | 27
28(2) | (1) | 28(1)
28(3) | (1) | 28(1)
28(3)(a) | 24 | 24
28(3)(b) | 27 | 27
29(1) | First | Sch1
30(2) | (1) | 30(1)
30(3) | 33 | 33
30(5) | (4)(a) | 30(4)(a)
30(6) | (4)(a) | 30(4)(a)
30(7) | (6)(a) | 30(6)(a)
30(7)(b) | (4)(a) | 30(4)(a)
30(9) | (2)(b) | 30(2)(b)
30(9) | (4)(b) | 30(4)(b)
30(9) | (7)(c) | 30(7)(c)
31(b) | 37(1) | 37(1)
33(3) | (2)(c) | 33(2)(c)
33(4) | (3)(b)(ii) | 33(3)(b)(ii)
35(2) | (1) | 35(1)
35(4) | (3) | 35(3)
35(5) | (1) | 35(1)
36(1)(b) | 35 | 35
36(1)(b) | (2) | 36(2)
36(2) | (1) | 36(1)
36(4) | (3) | 36(3)
36(5) | (4) | 36(4)
36(5) | (3) | 36(3)
37(2) | 31(a) | 31(a)
37(4) | (1) | 37(1)
37(4) | (2) | 37(2)
38(1)(a) | 30 | 30
38(1)(b) | 32 | 32
38(1)(c) | 36 | 36
38(1)(d) | 37 | 37
38(2) | (1) | 38(1)
38(3) | (1) | 38(1)
38(3)(a) | 32 | 32
38(3)(b) | 36 | 36
38(3)(c) | 37 | 37
39 | 3 | Part3
39 | 4 | Part4
39 | 7 | Part7
40(2) | (1) | 40(1)
40(3) | (1) | 40(1)
40(3) | (2) | 40(2)
40(4) | (1)(b) | 40(1)(b)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
42(2) | (1) | 42(1)
42(3) | (2) | 42(2)
42(4) | (2)(b) | 42(2)(b)
42(5)(a) | (1) | 42(1)
42(5)(a) | (2) | 42(2)
42(5)(a) | (3) | 42(3)
42(5)(b) | (1) | 42(1)
42(5)(b) | (2) | 42(2)
42(5)(b) | (3) | 42(3)
43(2) | (1) | 43(1)
43(2)(a) | 33 | 33
43(3) | (1) | 43(1)
43(4) | (1) | 43(1)
44(2) | (1) | 44(1)
44(3)(a) | (1) | 44(1)
44(3)(a) | (2) | 44(2)
44(3)(b) | (1) | 44(1)
47(2) | (1) | 47(1)
47(3) | (2)(b) | 47(2)(b)
47(5) | (4) | 47(4)
49(1)(c) | (a) | 49(1)(a)
49(1)(c) | (b) | 49(1)(b)
49(2) | (1)(a) | 49(1)(a)
49(2) | (b) | 49(1)(b)
49(2)(b) | (a) | 49(2)(a)
49(4)(b) | (1)(c) | 49(1)(c)
49(4)(b) | (i) | 49(1)(i)
49(5) | (1)(d) | 49(1)(d)
49(5)(c) | (b) | 49(5)(b)
49(5)(e)(ii) | (d)(i) | 49(5)(d)(i)
49(5)(e)(iii) | (d)(ii) | 49(5)(d)(ii)
49(6) | (1)(f) | 49(1)(f)
49(7) | (1)(g) | 49(1)(g)
49(7)(a) | (1)(h) | 49(1)(h)
49(8) | (1)(h) | 49(1)(h)
49(9) | (1)(g) | 49(1)(g)
49(10)(a) | (1)(e) | 49(1)(e)
49(10)(b) | (1)(g) | 49(1)(g)
49(11)(a) | (1)(e) | 49(1)(e)
49(11)(a) | (i) | 49(1)(i)
49(11)(b) | (3) | 49(3)
49(11)(b) | (4) | 49(4)
57(1) | (2) | 57(2)
57(2) | (1) | 57(1)
57(3) | (1) | 57(1)
57(4) | (1) | 57(1)
59(2) | (1) | 59(1)
62(2) | (1) | 62(1)
62(3) | (1) | 62(1)
62(5)(b) | 49(5)(b) | 49(5)(b)
62(8) | (7) | 62(7)
66(1) | (2) | 66(2)
66(2) | (1) | 66(1)
66(4) | (1) | 66(1)
66(4) | (2) | 66(2)
67(2) | (1)(c) | 67(1)(c)
67(2) | (d)(ii) | 67(1)(d)(ii)
70(2) | (1) | 70(1)
72(2) | (1) | 72(1)
72(2) | Second | Sch2
72(4) | 1(l) | Sch2:1(l)
72(4) | Second | Sch2
73(1)(a) | First | Sch1
73(2) | (1) | 73(1)
74 | 73 | 73
74 | 49 | 49
75 | 10 | Part10
75 | 13 | Part13
75 | 73 | 73
75(e) | First | Sch1"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Poisons Act 1938. -/
noncomputable def toPoisonsAct : Tree Ref := refs% "
Sch1:3(2)(d) | the Schedule | Sch"

theorem toPoisonsAct_checked : Checked provisions PoisonsAct.provisions toPoisonsAct .nil :=
  checked PoisonsAct.sorted (by decide +kernel)

/-- To Health Sciences Authority Act 2001. -/
noncomputable def toHealthSciencesAuthorityAct : Tree Ref := refs% "
2(1)(h) | 3 | 3
2(1)(h) | 15 | 15"

theorem toHealthSciencesAuthorityAct_checked : Checked provisions HealthSciencesAuthorityAct.provisions toHealthSciencesAuthorityAct .nil :=
  checked HealthSciencesAuthorityAct.sorted (by decide +kernel)

/-- To National Parks Board Act 1996. -/
noncomputable def toNationalParksBoardAct : Tree Ref := refs% "
2(1)(b) | 3 | 3"

theorem toNationalParksBoardAct_checked : Checked provisions NationalParksBoardAct.provisions toNationalParksBoardAct .nil :=
  checked NationalParksBoardAct.sorted (by decide +kernel)

/-- To Animals and Birds Act 1965. -/
noncomputable def toAnimalsAndBirdsAct : Tree Ref := refs% "
2(1)(g) | 53 | 53"

theorem toAnimalsAndBirdsAct_checked : Checked provisions AnimalsAndBirdsAct.provisions toAnimalsAndBirdsAct .nil :=
  checked AnimalsAndBirdsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
59(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨737, 220, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPoisonsAct.size + toHealthSciencesAuthorityAct.size + toNationalParksBoardAct.size + toAnimalsAndBirdsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPoisonsAct_checked
#print axioms toHealthSciencesAuthorityAct_checked
#print axioms toNationalParksBoardAct_checked
#print axioms toAnimalsAndBirdsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.HealthProductsAct
