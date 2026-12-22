import Law
import Tables.AmusementRidesSafetyAct
import Tables.BuildingAndConstructionAuthorityAct
import Tables.BuildingControlAct
import Tables.CivilDefenceAct
import Tables.PropertyTaxAct
import Tables.PublicEntertainmentsAct
/-! Amusement Rides Safety Act 2011. 2020 Revised Edition. 307 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.AmusementRidesSafetyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(d)(iii) | 36(4)(a) | 36(4)(a)
2(1)(b) | 3(1) | 3(1)
2(1)(b) | (a)(i) | 2(1)(a)(i)
2(1)(b) | (v) | 2(1)(a)(v)
2(1)(b) | 3(3) | 3(3)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (a) | 2(1)(a)
2(1)(d) | (a) | 2(1)(a)
2(1)(d) | 6 | 6
2(1)(d) | 24 | 24
2(1)(d) | 14 | 14
2(1)(b)(iv) | 75 | 75
2(1)(b)(v) | 73 | 73
2(1)(b) | 72 | 72
2(1)(b) | 16 | 16
2(3)(b) | (a) | 2(3)(a)
2(3)(c) | (a) | 2(3)(a)
2(3)(c) | (a) | 2(3)(a)
3(4) | (3) | 3(3)
3(5) | (3) | 3(3)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
5(3)(b) | (a) | 5(3)(a)
5(4) | (3)(a) | 5(3)(a)
5(5) | (3)(a) | 5(3)(a)
5(5) | (b) | 5(3)(b)
5(5) | (4)(b) | 5(4)(b)
5(6) | (3) | 5(3)
5(6) | (4) | 5(4)
5(6) | (1) | 5(1)
5(7) | 51(2) | 51(2)
5(7) | (6) | 5(6)
6(2) | (1) | 6(1)
6(2)(a)(iii) | 12 | 12
6(2)(a)(iii) | (i) | 6(2)(a)(i)
6(2)(a)(iii) | (ii) | 6(2)(a)(ii)
6(2)(a)(iii) | (iii) | 6(2)(a)(iii)
6(2)(c) | 36 | 36
6(3) | (1) | 6(1)
6(3)(a) | (4) | 6(4)
6(4)(b) | 46 | 46
6(4)(b) | (2)(a)(i) | 6(2)(a)(i)
6(4)(d) | 36(3)(a) | 36(3)(a)
6(4)(e) | (2)(a)(ii) | 6(2)(a)(ii)
6(4)(e) | (b) | 6(4)(b)
6(5) | (3)(b) | 6(3)(b)
7(3)(a) | (1) | 7(1)
7(3)(a) | (2) | 7(2)
7(3)(b) | 11 | 11
7(4)(a) | (1) | 7(1)
7(4)(a) | (2) | 7(2)
7(5) | (1) | 7(1)
7(6) | (2) | 7(2)
7(8) | (3) | 7(3)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9(2) | (1)(a) | 9(1)(a)
9(3) | (2)(b) | 9(2)(b)
9(4) | (1)(b) | 9(1)(b)
9(5) | (1)(b) | 9(1)(b)
11(1)(b) | 6(2)(a)(ii) | 6(2)(a)(ii)
11(1)(b) | 41(1)(b)(i) | 41(1)(b)(i)
11(1)(b) | (ii) | 41(1)(b)(ii)
11(3)(a) | (2) | 11(2)
11(4) | (5) | 11(5)
11(4) | (2) | 11(2)
11(4) | (3) | 11(3)
12(a) | 6(2)(a)(iii) | 6(2)(a)(iii)
12(a) | 46 | 46
12(b) | 36 | 36
13(1)(b)(ii) | 38 | 38
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (3)(a) | 13(3)(a)
13(5) | (3)(a) | 13(3)(a)
13(5) | (b) | 13(3)(b)
13(5) | (4)(b) | 13(4)(b)
13(6) | (3) | 13(3)
13(6) | (4) | 13(4)
13(6) | (1) | 13(1)
13(7) | 51(2) | 51(2)
13(7) | (6) | 13(6)
14(2) | (1) | 14(1)
14(2)(a) | (3) | 14(3)
14(3)(b)(i)(A) | 12 | 12
14(3)(b)(i)(B) | 30 | 30
14(3)(b)(i)(C) | (A) | 14(3)(b)(i)(A)
14(3)(b)(i)(C) | (B) | 14(3)(b)(i)(B)
14(3)(d) | 36 | 36
14(3)(d) | 38 | 38
14(3)(f) | 16 | 16
14(4) | (2)(b) | 14(2)(b)
16(2) | (1) | 16(1)
16(2)(b)(i) | (1) | 16(1)
16(3) | (2)(b)(i) | 16(2)(b)(i)
16(3) | (2)(b)(ii) | 16(2)(b)(ii)
16(4) | (1) | 16(1)
16(4) | (3) | 16(3)
16(5) | (2)(a) | 16(2)(a)
16(6) | (2)(a) | 16(2)(a)
16(6) | (b)(ii) | 16(2)(b)(ii)
17(2) | (1)(a) | 17(1)(a)
17(2) | (b) | 17(1)(b)
18(2) | (1) | 18(1)
18(2) | 22 | 22
18(3)(a) | (1) | 18(1)
18(4) | (1) | 18(1)
18(5) | (2) | 18(2)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
20(2) | (1)(a) | 20(1)(a)
20(3) | (2)(b) | 20(2)(b)
20(4) | (1)(b) | 20(1)(b)
20(5) | (1)(b) | 20(1)(b)
22(1)(b) | 13(1)(b)(iii) | 13(1)(b)(iii)
22(3)(a) | (2) | 22(2)
22(4) | (5) | 22(5)
22(4) | (2) | 22(2)
22(4) | (3) | 22(3)
22(5)(d) | 37 | 37
23(2) | (1) | 23(1)
23(3) | (1) | 23(1)
23(3)(b) | (a) | 23(3)(a)
23(4) | (3)(a) | 23(3)(a)
23(5) | (3)(a) | 23(3)(a)
23(5) | (b) | 23(3)(b)
23(5) | (4)(b) | 23(4)(b)
23(6) | (3) | 23(3)
23(6) | (4) | 23(4)
23(6) | (1) | 23(1)
23(7) | 51(2) | 51(2)
23(7) | (6) | 23(6)
24(2) | (1) | 24(1)
24(2)(a)(iii) | 30 | 30
24(2)(a)(iii) | (i) | 24(2)(a)(i)
24(2)(a)(iii) | (ii) | 24(2)(a)(ii)
24(2)(a)(iii) | (iii) | 24(2)(a)(iii)
24(2)(c) | 36 | 36
24(3) | (1) | 24(1)
24(3)(a) | (4) | 24(4)
24(4)(b) | 46 | 46
24(4)(b) | (2)(a)(i) | 24(2)(a)(i)
24(4)(d) | 36(3)(a) | 36(3)(a)
24(4)(e) | (2)(a)(ii) | 24(2)(a)(ii)
24(4)(e) | (b) | 24(4)(b)
24(5) | (3)(b) | 24(3)(b)
25(3)(a) | (1) | 25(1)
25(3)(a) | (2) | 25(2)
25(3)(b) | 29 | 29
25(4)(a) | (1) | 25(1)
25(4)(a) | (2) | 25(2)
25(5) | (1) | 25(1)
25(6) | (2) | 25(2)
25(8) | (3) | 25(3)
26(2) | (1) | 26(1)
26(3) | (1) | 26(1)
27(2) | (1)(a) | 27(1)(a)
27(3) | (2)(b) | 27(2)(b)
27(4) | (1)(b) | 27(1)(b)
27(5) | (1)(b) | 27(1)(b)
29(1)(b) | 24(2)(a)(ii) | 24(2)(a)(ii)
29(1)(b) | 44(1)(b)(i) | 44(1)(b)(i)
29(1)(b) | (ii) | 44(1)(b)(ii)
29(3)(a) | (2) | 29(2)
29(4) | (5) | 29(5)
29(4) | (2) | 29(2)
29(4) | (3) | 29(3)
30(a) | 24(2)(a)(iii) | 24(2)(a)(iii)
30(a) | 46 | 46
30(b) | 36 | 36
31(2) | (1) | 31(1)
32(2) | (1) | 32(1)
32(3) | (1) | 32(1)
32(3) | (2) | 32(2)
33(2) | (1) | 33(1)
33(3)(a) | (1) | 33(1)
33(3)(b) | (2)(a) | 33(2)(a)
33(3)(b) | (2)(b) | 33(2)(b)
33(3)(b) | (c) | 33(2)(c)
34(2) | (1) | 34(1)
34(3)(a) | (1) | 34(1)
34(3)(b) | (2)(a) | 34(2)(a)
34(3)(b) | (2)(b) | 34(2)(b)
34(3)(b) | (c) | 34(2)(c)
34(5)(f) | (2) | 34(2)
34(6)(a) | (4) | 34(4)
34(6)(a) | (5) | 34(5)
34(7)(a) | (4) | 34(4)
34(7)(a) | (5) | 34(5)
34(8)(a)(i)(C) | (2) | 34(2)
34(8)(b)(i) | 36 | 36
34(8)(b)(ii) | (a) | 34(8)(a)
34(9)(a) | (6) | 34(6)
34(9)(b) | (8)(b)(ii) | 34(8)(b)(ii)
35(2) | (1) | 35(1)
35(3) | (1) | 35(1)
35(4) | (2) | 35(2)
36(2) | (1) | 36(1)
36(3) | (1)(a) | 36(1)(a)
36(3)(b)(ii) | 38 | 38
36(4) | (1)(b) | 36(1)(b)
36(4)(a)(i) | (3)(a) | 36(3)(a)
36(4)(a)(ii) | 38 | 38
36(4)(b)(ii) | 38 | 38
36(5) | (3)(b) | 36(3)(b)
36(5) | (4)(b) | 36(4)(b)
37(1) | 36(3)(a) | 36(3)(a)
37(1)(a)(ii) | 38 | 38
37(2) | (1) | 37(1)
37(2) | 36(3)(a) | 36(3)(a)
38(b)(ii) | 36(3)(a) | 36(3)(a)
39(6) | (1) | 39(1)
39(6) | (2) | 39(2)
40(1) | 6(2)(a)(i) | 6(2)(a)(i)
40(1)(c)(i) | (b) | 40(1)(b)
40(1)(c)(ii) | 46 | 46
40(2) | (1)(a) | 40(1)(a)
40(2) | (b)(ii) | 40(1)(b)(ii)
41(1) | 6(2)(a)(ii) | 6(2)(a)(ii)
41(1)(b)(iii) | (i) | 41(1)(b)(i)
41(1)(b)(iii) | (ii) | 41(1)(b)(ii)
41(2) | (1)(a) | 41(1)(a)
41(2) | (b)(ii) | 41(1)(b)(ii)
41(3) | (1)(b)(iii) | 41(1)(b)(iii)
42(1) | 6(2)(a)(iii) | 6(2)(a)(iii)
42(1) | 12 | 12
42(2) | (1)(a) | 42(1)(a)
42(2) | (b)(ii) | 42(1)(b)(ii)
43(1) | 24(2)(a)(i) | 24(2)(a)(i)
43(1)(c)(i) | (b) | 43(1)(b)
43(1)(c)(ii) | 46 | 46
43(2) | (1)(a) | 43(1)(a)
43(2) | (b)(ii) | 43(1)(b)(ii)
44(1) | 24(2)(a)(ii) | 24(2)(a)(ii)
44(1)(b)(iii) | (i) | 44(1)(b)(i)
44(1)(b)(iii) | (ii) | 44(1)(b)(ii)
44(2) | (1)(a) | 44(1)(a)
44(2) | (b)(ii) | 44(1)(b)(ii)
44(3) | (1)(b)(iii) | 44(1)(b)(iii)
45(1) | 24(2)(a)(iii) | 24(2)(a)(iii)
45(1) | 30 | 30
45(2) | (1)(a) | 45(1)(a)
45(2) | (b)(ii) | 45(1)(b)(ii)
46(1) | (2) | 46(2)
46(2) | (3) | 46(3)
46(2) | (5) | 46(5)
46(3) | (2) | 46(2)
46(4) | (2) | 46(2)
46(4)(a) | (3) | 46(3)
46(4)(b) | (2) | 46(2)
46(5) | (2) | 46(2)
46(5) | 34(4)(b) | 34(4)(b)
46(5) | (8)(a) | 34(8)(a)
47(2) | (1) | 47(1)
48(2) | (1) | 48(1)
48(3) | (2) | 48(2)
50(2) | (1) | 50(1)
50(2)(a) | (1) | 50(1)
50(2)(b) | (1) | 50(1)
50(3) | (2) | 50(2)
51(1) | 50 | 50
51(2) | (1) | 51(1)
51(2)(c) | (b) | 51(2)(b)
51(2)(e)(ii) | (d)(i) | 51(2)(d)(i)
51(2)(e)(iii) | (d)(ii) | 51(2)(d)(ii)
52(2) | (1) | 52(1)
53(2) | (1)(a) | 53(1)(a)
53(2)(b)(i) | (1)(a) | 53(1)(a)
53(2)(b)(ii) | (i) | 53(2)(b)(i)
53(3) | (1)(a) | 53(1)(a)
53(4) | (1)(a) | 53(1)(a)
53(4) | (1)(b) | 53(1)(b)
54(2) | (1) | 54(1)
54(3) | (2)(b) | 54(2)(b)
54(3)(a) | (2)(a) | 54(2)(a)
54(4) | (2)(a) | 54(2)(a)
54(5)(a) | (1) | 54(1)
54(5)(b)(i) | (2)(a) | 54(2)(a)
54(5)(b)(ii) | (2)(b) | 54(2)(b)
60(2) | (1) | 60(1)
63(2) | (1) | 63(1)
63(3) | (1) | 63(1)
63(5)(b) | 51(2)(b) | 51(2)(b)
63(8) | (7) | 63(7)
65(2)(a) | (1) | 65(1)
65(2)(b) | (1) | 65(1)
65(6) | (1) | 65(1)
69(4)(b) | (1)(d) | 69(1)(d)
71(1) | (2) | 71(2)
71(2) | 6 | Part6
72(2) | (1) | 72(1)
72(2)(p) | 62 | 62
73(1) | 72 | 72
73(2) | (1) | 73(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
2(1)(b)(iv) | 75 | 75 | spent"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Building and Construction Authority Act 1999. -/
noncomputable def toBuildingAndConstructionAuthorityAct : Tree Ref := refs% "
2(1)(d)(iii) | 3 | 3"

theorem toBuildingAndConstructionAuthorityAct_checked : Checked provisions BuildingAndConstructionAuthorityAct.provisions toBuildingAndConstructionAuthorityAct .nil :=
  checked BuildingAndConstructionAuthorityAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(1)(d)(iii) | 2(1) | 2(1)
2(1)(d)(iii) | 2(1) | 2(1)
2(1)(b) | 3(1) | 3(1)
6(2)(b) | 5 | 5
6(4)(c) | 5 | 5
14(3)(c) | 12 | 12
24(2)(b) | 5 | 5
24(4)(c) | 5 | 5"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Civil Defence Act 1986. -/
noncomputable def toCivilDefenceAct : Tree Ref := refs% "
2(1)(b) | 6 | 6"

theorem toCivilDefenceAct_checked : Checked provisions CivilDefenceAct.provisions toCivilDefenceAct .nil :=
  checked CivilDefenceAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(a) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Public Entertainments Act 1958. -/
noncomputable def toPublicEntertainmentsAct : Tree Ref := refs% "
2(1)(b)(iii) | 2 | 2"

theorem toPublicEntertainmentsAct_checked : Checked provisions PublicEntertainmentsAct.provisions toPublicEntertainmentsAct .nil :=
  checked PublicEntertainmentsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1)(d)(iii) | (g) | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨975, 306, 1, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingAndConstructionAuthorityAct.size + toBuildingControlAct.size + toCivilDefenceAct.size + toPropertyTaxAct.size + toPublicEntertainmentsAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingAndConstructionAuthorityAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toCivilDefenceAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toPublicEntertainmentsAct_checked

end Law.AmusementRidesSafetyAct
