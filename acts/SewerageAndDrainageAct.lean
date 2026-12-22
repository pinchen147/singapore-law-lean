import Law
import Tables.SewerageAndDrainageAct
import Tables.PublicUtilitiesAct
import Tables.PlanningAct
import Tables.PropertyTaxAct
import Tables.BuildingControlAct
import Tables.TownCouncilsAct
import Tables.LandAcquisitionAct
import Tables.LandTitlesAct
/-! Sewerage and Drainage Act 1999. 2020 Revised Edition. 378 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SewerageAndDrainageAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 44(3) | 44(3)
Sch | 45(3) | 45(3)
Sch | 47A | 47A
Sch | 47B | 47B
Sch | 47C | 47C
Sch:1 | 44(2) | 44(2)
Sch:2 | 4 | 4
Sch:2 | 21 | 21
Sch:2 | 44 | 44
Sch:2(d) | 4 | 4
Sch:2(d) | 21 | 21
Sch:2(d) | 44 | 44
Sch:2(d) | 45 | 45
Sch:3(b) | 4 | 4
Sch:3(b) | 21 | 21
Sch:3(b) | 44 | 44
Sch:3(b) | 4 | 4
Sch:3(b) | 21 | 21
Sch:3(b) | 44 | 44
Sch:3(b) | 45 | 45
Sch:4 | 4 | 4
Sch:4 | 21 | 21
Sch:4 | 44 | 44
Sch:4 | 45 | 45
2 | 3(2) | 3(2)
2(b) | 8 | 8
2(b) | 9 | 9
4(2) | (1) | 4(1)
4(2)(d) | (1) | 4(1)
4(3) | (1) | 4(1)
4(3) | 44 | 44
4(6) | (1) | 4(1)
4(7) | (1) | 4(1)
4(8) | (6) | 4(6)
4(8) | (7) | 4(7)
7(3) | (1) | 7(1)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(6) | (1) | 8(1)
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
9(5) | (3) | 9(3)
9(8) | (1) | 9(1)
10(2) | (1) | 10(1)
10(4) | (3) | 10(3)
10(5) | (1) | 10(1)
11(1)(b) | 33 | 33
11(2) | (1) | 11(1)
11(2) | (3) | 11(3)
11(3) | (2) | 11(2)
11(3)(a) | (1) | 11(1)
11(3)(b) | (2) | 11(2)
11(3)(c) | (2) | 11(2)
11(4) | (1) | 11(1)
11(5) | (1) | 11(1)
13(1) | 44 | 44
13A(2) | (1)(a) | 13A(1)(a)
14(1)(b) | 33 | 33
14(2) | (1) | 14(1)
14(2) | (3) | 14(3)
14(3) | (2) | 14(2)
14(3)(a) | (1) | 14(1)
14(3)(b) | (1)(a) | 14(1)(a)
14(3)(c) | (1)(b) | 14(1)(b)
14(3)(d) | (1)(a) | 14(1)(a)
14(4) | (1) | 14(1)
14(5) | 2 | 2
16(2) | (1) | 16(1)
16(2) | 16A | 16A
16(3) | (1) | 16(1)
16(4) | (3) | 16(3)
16(4) | (1) | 16(1)
16(5) | (1) | 16(1)
16A(2) | (1) | 16A(1)
16A(3) | (2) | 16A(2)
16A(3) | (1) | 16A(1)
16A(4) | (5) | 16A(5)
16A(4) | (6) | 16A(6)
16A(4) | (1) | 16A(1)
16A(5) | (1) | 16A(1)
16A(6) | (1) | 16A(1)
16A(9) | 17 | 17
16A(9)(a)(iv)(D) | (B) | 16A(9)(a)(iv)(B)
16A(9)(a)(iv)(D) | (C) | 16A(9)(a)(iv)(C)
17(2) | (1) | 17(1)
17(3) | (2) | 17(2)
17(3) | (5) | 17(5)
17(4) | (1) | 17(1)
17(5) | (1) | 17(1)
17(5) | (4) | 17(4)
17(6) | (5) | 17(5)
17(6) | 48 | 48
17(6) | 50 | 50
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
20(3) | (1) | 20(1)
20(3) | (2) | 20(2)
20(3) | 67A | 67A
20(4) | (1) | 20(1)
20(4) | (2) | 20(2)
20(4) | (1) | 20(1)
20(4) | (2) | 20(2)
20(4) | 67A | 67A
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(3) | 44 | 44
22(2) | (1) | 22(1)
22(3) | (2) | 22(2)
22(5) | (3) | 22(3)
22(8) | (1) | 22(1)
23(1) | 33 | 33
23(2) | (1) | 23(1)
23(2) | (3) | 23(3)
23(3) | (2) | 23(2)
23(3)(a) | (1) | 23(1)
23(3)(b) | (2) | 23(2)
23(3)(c) | (2) | 23(2)
23(4) | (1) | 23(1)
24(1)(c) | 33 | 33
24(2) | (1) | 24(1)
24(2) | (3) | 24(3)
24(3) | (2) | 24(2)
24(3)(a) | (1) | 24(1)
24(3)(b) | (2) | 24(2)
24(3)(c) | (2) | 24(2)
24(4) | (1) | 24(1)
26(1)(b) | 33 | 33
26(4) | (1) | 26(1)
26(4) | (2) | 26(2)
26(4) | (3) | 26(3)
26(4)(a)(iii) | (2)(b) | 26(2)(b)
26(4)(a)(iii) | (c) | 26(2)(c)
26(4)(a)(iii) | (3) | 26(3)
26(5)(a) | (1) | 26(1)
26(5)(a) | (2) | 26(2)
26(5)(b) | (4)(a) | 26(4)(a)
26(5)(c) | (4)(b) | 26(4)(b)
26(6) | (4)(a) | 26(4)(a)
26(6) | (5) | 26(5)
26(7) | (6) | 26(6)
26(7) | (4)(a) | 26(4)(a)
26(7) | 48 | 48
26(7) | 50 | 50
26(8) | (4)(a) | 26(4)(a)
27(2) | (1) | 27(1)
27(3) | (1) | 27(1)
27(4) | (3) | 27(3)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(6) | (1) | 29(1)
30(2) | (1) | 30(1)
31(5) | (1) | 31(1)
32(1)(b) | (a) | 32(1)(a)
32(2) | (1) | 32(1)
33(1) | 11 | 11
33(1) | 14 | 14
33(1) | 23 | 23
33(1) | 24 | 24
33(1) | 26 | 26
33(2) | (1) | 33(1)
33(4) | (3) | 33(3)
33(5) | (1) | 33(1)
33(6) | (5) | 33(5)
33(7) | (5) | 33(5)
33(8) | (5) | 33(5)
33(9) | 35(1)(e) | 35(1)(e)
33(9) | (f) | 35(1)(f)
33(9) | (3) | 33(3)
33(9) | (7) | 33(7)
33(9) | (10) | 33(10)
34(2) | (1) | 34(1)
35(1) | 34 | 34
35(1)(a) | 33(3) | 33(3)
35(1)(f) | (d) | 35(1)(d)
35(2) | (1) | 35(1)
35(3) | (1)(b) | 35(1)(b)
35(5) | 34 | 34
36(1) | (2) | 36(2)
36(2) | (1) | 36(1)
36(3) | (1) | 36(1)
36(3)(a) | (2) | 36(2)
36(4) | (2) | 36(2)
36(5) | (2)(c) | 36(2)(c)
38(3) | (1) | 38(1)
38(3) | (2) | 38(2)
39(4) | (1)(c) | 39(1)(c)
41(1) | 4(6) | 4(6)
41(1) | (7) | 4(7)
41(1) | 6 | 6
41(1) | 10 | 10
41(1) | 11 | 11
41(1) | 12 | 12
41(1) | 14 | 14
41(1) | 15 | 15
41(1) | 20 | 20
41(1) | 23 | 23
41(1) | 24 | 24
41(1) | 25 | 25
41(1) | 30 | 30
41(1)(b) | 44 | 44
41(2) | (1)(b) | 41(1)(b)
41(2) | 48 | 48
41(2) | 50 | 50
42(1) | 26(4)(a) | 26(4)(a)
42(1) | 41(1) | 41(1)
42(1)(b)(i) | 26(5) | 26(5)
42(1)(b)(i) | 41(1)(a) | 41(1)(a)
42(5) | 48 | 48
42(5) | 50 | 50
44(2) | (1) | 44(1)
44(3) | (2) | 44(2)
44(3)(c) | (b) | 44(3)(b)
44(3)(d) | the Schedule | Sch
44A | 44 | 44
45(2) | (1) | 45(1)
45(3) | (2) | 45(2)
45(3)(c) | (b) | 45(3)(b)
45(3)(d) | the Schedule | Sch
46A(2)(b) | (a) | 46A(2)(a)
47(2) | (1) | 47(1)
47(4)(a) | 9 | 9
47(4)(a) | 22 | 22
47(4)(b) | 27 | 27
47(4)(c) | 17 | 17
47(4)(d) | 4 | 4
47(4)(d) | 6 | 6
47(4)(d) | 10 | 10
47(4)(d) | 11 | 11
47(4)(d) | 12 | 12
47(4)(d) | 14 | 14
47(4)(d) | 15 | 15
47(4)(d) | 20 | 20
47(4)(d) | 21 | 21
47(4)(d) | 23 | 23
47(4)(d) | 24 | 24
47(4)(d) | 25 | 25
47(4)(d) | 26 | 26
47(4)(d) | 30 | 30
47(4)(d) | 44 | 44
47(4)(d) | 45 | 45
47A(1) | 47B | 47B
47A(1) | 47C | 47C
47A(1) | 4 | 4
47A(1) | 21 | 21
47A(1) | 44 | 44
47A(1) | 45 | 45
47A(1) | the Schedule | Sch
47A(2) | the Schedule | Sch
47A(2)(a) | the Schedule | Sch
47A(2)(b) | (3) | 47A(3)
47A(3) | 4 | 4
47A(3) | 21 | 21
47A(3) | 44 | 44
47A(3) | 45 | 45
47A(3)(c) | 44(2) | 44(2)
47A(3)(c) | 45(2) | 45(2)
47A(4) | 4 | 4
47A(4) | 21 | 21
47A(4) | 44 | 44
47A(4) | 45 | 45
47A(5) | 4 | 4
47A(5) | 21 | 21
47A(5) | 44 | 44
47A(5) | 45 | 45
47A(5) | the Schedule | Sch
47B(2) | (4) | 47B(4)
47B(2) | the Schedule | Sch
47B(2) | (3) | 47B(3)
47B(3) | the Schedule | Sch
47B(3)(a) | 44(2) | 44(2)
47B(3)(a) | 45(2) | 45(2)
47B(3)(b) | 4 | 4
47B(3)(b) | 21 | 21
47B(3)(b) | 44 | 44
47B(3)(b) | 45 | 45
47B(4) | (3) | 47B(3)
47B(5) | (4) | 47B(4)
47C | 4 | 4
47C | 21 | 21
47C | 44 | 44
47C | 47E(1) | 47E(1)
47C | 47F(2)(d) | 47F(2)(d)
47C | 44(2) | 44(2)
47C | 45(2) | 45(2)
47C | the Schedule | Sch
47D(a) | 4 | 4
47D(a) | 21 | 21
47D(a) | 44 | 44
47D(a) | 45 | 45
47D(a) | 4 | 4
47D(a) | 21 | 21
47D(a) | 44 | 44
47D(a) | 45 | 45
47D(b)(iv) | 4 | 4
47D(b)(iv) | 21 | 21
47D(b)(iv) | 44 | 44
47D(b)(iv) | 45 | 45
47E(1) | 4 | 4
47E(1) | 21 | 21
47E(1) | 44 | 44
47E(1) | 45 | 45
47E(1)(b) | (a) | 47E(1)(a)
47E(1)(b) | (a) | 47E(1)(a)
47E(1)(b) | (b) | 47E(1)(b)
47E(4) | 47F | 47F
47E(4) | 4 | 4
47E(4) | 21 | 21
47E(4) | 44 | 44
47E(4) | 45 | 45
47E(4) | 47F | 47F
47E(5) | 47F | 47F
47E(5)(b) | (a) | 47E(5)(a)
47E(5)(b) | (b) | 47E(5)(b)
47F(1) | 47E | 47E
47F(2) | 47E | 47E
47F(2)(a) | 47E | 47E
47F(2)(b) | 4 | 4
47F(2)(b) | 21 | 21
47F(2)(b) | 44 | 44
47F(2)(b) | 45 | 45
47F(2)(c) | 47E | 47E
47F(2)(d)(i) | 44(2) | 44(2)
47F(2)(d)(i) | 45(2) | 45(2)
47F(2)(d)(ii) | 44(2) | 44(2)
47F(2)(d)(ii) | 45(2) | 45(2)
48(2) | (1) | 48(1)
48(2)(c) | 26(6) | 26(6)
48(2)(c) | 41(1)(b) | 41(1)(b)
49(2) | (1) | 49(1)
50(4) | 62 | 62
50(5) | 52 | 52
50(6) | (1) | 50(1)
50(6) | (2) | 50(2)
50(6) | (5) | 50(5)
50(7) | (6) | 50(6)
51(1)(a) | 50 | 50
51(2) | 50 | 50
52(2) | (1)(b) | 52(1)(b)
52(2) | (1)(a) | 52(1)(a)
52(6) | (1) | 52(1)
52(8) | (1)(b) | 52(1)(b)
52(9) | (1)(b) | 52(1)(b)
53(1) | 52(1)(a) | 52(1)(a)
53(2) | (1) | 53(1)
54(1) | 52(1) | 52(1)
54(1) | (2) | 52(2)
55(1) | 52(1)(b) | 52(1)(b)
59(2) | (1) | 59(1)
63(b) | 33 | 33
64(1) | 33 | 33
66(2) | (3) | 66(3)
66(2) | (1) | 66(1)
66(3) | (2) | 66(2)
66(4) | (1) | 66(1)
66(4) | (2) | 66(2)
66(5) | (2) | 66(2)
70(3) | 41 | 41
74(1)(b) | 33 | 33
74(1)(b) | 11(1)(a) | 11(1)(a)
74(1)(b) | (b) | 11(1)(b)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Public Utilities Act 2001. -/
noncomputable def toPublicUtilitiesAct : Tree Ref := refs% "
2 | 3 | 3
2 | 2 | 2
11(5) | 40Q | 40Q"

theorem toPublicUtilitiesAct_checked : Checked provisions PublicUtilitiesAct.provisions toPublicUtilitiesAct .nil :=
  checked PublicUtilitiesAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2 | 5 | 5"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(a)(ii) | 10 | 10
59(1)(b) | 19 | 19"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(d) | 8 | 8
2(d) | 11 | 11"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Town Councils Act 1988. -/
noncomputable def toTownCouncilsAct : Tree Ref := refs% "
2(c) | 4 | 4"

theorem toTownCouncilsAct_checked : Checked provisions TownCouncilsAct.provisions toTownCouncilsAct .nil :=
  checked TownCouncilsAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
47F(1) | 49 | 49
47F(2) | 49 | 49
47F(2) | 49A | 49A
47F(2)(a) | 49(1) | 49(1)
47F(2)(b) | 42 | 42
47F(2)(d) | 49A | 49A
47F(2)(d) | 42 | 42"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
52(9) | 144 | 144"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
26(2) | (1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨642, 377, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toPublicUtilitiesAct.size + toPlanningAct.size + toPropertyTaxAct.size + toBuildingControlAct.size + toTownCouncilsAct.size + toLandAcquisitionAct.size + toLandTitlesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toPublicUtilitiesAct_checked
#print axioms toPlanningAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toTownCouncilsAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toLandTitlesAct_checked

end Law.SewerageAndDrainageAct
