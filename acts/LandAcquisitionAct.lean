import Law
import Tables.LandAcquisitionAct
import Tables.BuildingMaintenanceAndStrataManagementAct
import Tables.PenalCode
import Tables.LandTitlesAct
/-! Land Acquisition Act 1966. 2020 Revised Edition. 243 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.LandAcquisitionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 42(4) | 42(4)
Sch | 43 | 43
Sch | 44 | 44
Sch | 44A | 44A
Sch | 44B | 44B
Sch:1 | 42(3) | 42(3)
Sch:2 | 42 | 42
Sch:2(d) | 42 | 42
Sch:3 | 42 | 42
Sch:3(d) | 42 | 42
Sch:4 | 42 | 42
2(1) | 26(2) | 26(2)
2(1) | 19(1) | 19(1)
2(1) | 19(2) | 19(2)
2(1) | 42 | 42
2(3) | (2)(h) | 2(2)(h)
3(1) | 5(1) | 5(1)
3(3) | 5 | 5
4(1) | 3 | 3
5(1A) | (1) | 5(1)
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
6 | 5(1) | 5(1)
7(2) | (1) | 7(1)
7(2) | 3 | 3
8(3) | (1) | 8(1)
8(3) | (2) | 8(2)
8(3)(b)(ii) | 7 | 7
8(4) | (3) | 8(3)
8(5) | (1) | 8(1)
8(5) | (2) | 8(2)
9(2) | 8 | 8
10(1) | 8(1) | 8(1)
10(1) | 8(2) | 8(2)
10(1) | 7 | 7
10(1A) | (1)(c) | 10(1)(c)
10(1A) | (1B) | 10(1B)
10(1B) | (1) | 10(1)
10(1B)(a) | 16 | 16
10(3) | (2) | 10(2)
10(5) | 23 | 23
10(5) | 23 | 23
12 | 10 | 10
12 | 7 | 7
12(a) | 7 | 7
12(b) | 8(1) | 8(1)
12(b) | 8(2) | 8(2)
12(b) | 7 | 7
12(c) | 10(1)(a) | 10(1)(a)
15 | 33 | 33
15 | 34 | 34
16 | 10 | 10
16 | 45 | 45
17(1) | 8(1) | 8(1)
17(1) | 8(2) | 8(2)
17(1) | 5(1) | 5(1)
17(2) | 5(1) | 5(1)
18 | 16 | 16
18 | 17 | 17
19(1) | 26 | 26
23(1) | 10 | 10
23(1A) | (1) | 23(1)
24 | 23(3) | 23(3)
24(a) | 23(1)(b) | 23(1)(b)
24(b) | 23 | 23
24(b) | 23(1)(c) | 23(1)(c)
26(1)(a) | (2) | 26(2)
26(1)(b) | (2) | 26(2)
26(2) | (1) | 26(1)
26(4) | (6) | 26(6)
29(2A) | (2) | 29(2)
29(2A) | (2) | 29(2)
30(3) | (2) | 30(2)
31(b) | 24 | 24
32(2) | (3) | 32(3)
32(2) | (4) | 32(4)
32(3B) | (3A) | 32(3A)
32(3C) | (3A) | 32(3A)
33(1)(a)(i) | 3(1) | 3(1)
33(1)(a)(i) | 5 | 5
33(1)(a)(ii) | 5 | 5
33(1A) | (1) | 33(1)
33(1A)(a)(i) | 3(1) | 3(1)
33(1A)(a)(i) | 5 | 5
33(1A)(a)(ii) | 5 | 5
33(2) | (1)(c) | 33(1)(c)
33(2) | (d) | 33(1)(d)
33(2) | (1A)(c) | 33(1A)(c)
33(2) | (d) | 33(1A)(d)
33(5) | (1)(a) | 33(1)(a)
33(5)(d) | 5(1) | 5(1)
33(6) | 5(1) | 5(1)
34(d) | 5 | 5
34(f) | 5 | 5
34(g) | 5 | 5
35(1) | 8(1) | 8(1)
35(1) | 8(2) | 8(2)
35(1) | 10 | 10
39A(1) | 29(2) | 29(2)
39A(2) | 38(2) | 38(2)
39B(1) | 39A(1) | 39A(1)
39B(1)(a) | 29(2) | 29(2)
39B(1)(a) | (2A) | 29(2A)
39B(1)(a) | (3) | 29(3)
39B(1)(a) | (4) | 29(4)
39B(1)(b) | 29(4) | 29(4)
39B(1)(c) | 29(5) | 29(5)
39B(2) | 39A(2) | 39A(2)
39B(2)(a) | 38(3) | 38(3)
39B(2)(b) | 38(2) | 38(2)
40(1) | 10 | 10
40(1) | (2) | 40(2)
40(1) | (1A) | 40(1A)
40(1A)(a) | 10 | 10
40(1A)(b) | (1) | 40(1)
40(1A)(c) | 10(1B)(a) | 10(1B)(a)
40(1A)(d) | 10(1B) | 10(1B)
40(1A)(d) | (2) | 40(2)
40(3) | (1) | 40(1)
40(3) | 23 | 23
42(2) | (1) | 42(1)
42(3) | (2) | 42(2)
42(4) | (3) | 42(3)
42(4)(c) | (b) | 42(4)(b)
42(4)(d) | the Schedule | Sch
42(5) | (3) | 42(3)
42(5) | (1) | 42(1)
42(5) | (1) | 42(1)
42(7) | 49A(1) | 49A(1)
42(7)(a) | (1) | 42(1)
42(7)(b) | (1) | 42(1)
43(1) | 44 | 44
43(1) | 44A | 44A
43(1) | the Schedule | Sch
43(2) | the Schedule | Sch
43(2)(a) | the Schedule | Sch
43(2)(b) | (3) | 43(3)
43(3)(c) | 42(3) | 42(3)
43(4)(a) | 42 | 42
43(5) | the Schedule | Sch
44(2) | (4) | 44(4)
44(2) | the Schedule | Sch
44(2) | (3) | 44(3)
44(3) | the Schedule | Sch
44(3)(a) | 42(3) | 42(3)
44(3)(b) | 42 | 42
44(3)(b) | 42(7) | 42(7)
44(3)(c) | 42(7) | 42(7)
44(4) | (3) | 44(3)
44(5) | (4) | 44(4)
44A | 49(1) | 49(1)
44A | 49A(9) | 49A(9)
44A | 42(3) | 42(3)
44A | the Schedule | Sch
44B(1) | 43(4)(a) | 43(4)(a)
44B(1)(a) | 43(4)(b) | 43(4)(b)
44B(1)(b) | 43(4)(b) | 43(4)(b)
44B(1)(c) | (2) | 44B(2)
44B(2) | (1) | 44B(1)
44B(4) | the Schedule | Sch
44B(4)(a) | the Schedule | Sch
44B(4)(b) | 43(3) | 43(3)
44B(5) | 23(3) | 23(3)
44B(5) | (4) | 23(4)
44B(5) | 24 | 24
44B(5) | 25 | 25
44B(5) | 26 | 26
44B(5) | 27 | 27
44B(5) | 31 | 31
44B(5) | 32 | 32
44B(5) | 23 | 23
44C | 42(3) | 42(3)
44C(a) | 42 | 42
44C(a) | 42 | 42
44C(b)(iv) | 42 | 42
45(3)(a) | (1) | 45(1)
46(1)(a) | 3 | 3
46(1)(b) | 3 | 3
46(2) | (1)(b) | 46(1)(b)
46(3) | (1) | 46(1)
48(1) | 49 | 49
48(1) | 49A | 49A
48(2) | 3 | 3
48(2) | 7 | 7
48(2) | 4 | 4
48(3) | 3 | Part3
48(4) | (2) | 48(2)
49(1)(b) | (a) | 49(1)(a)
49(1)(b) | (a) | 49(1)(a)
49(1)(b) | (b) | 49(1)(b)
49(1)(c) | 42 | 42
49(4) | 49A | 49A
49(5) | 49A | 49A
49(5)(b) | (a) | 49(5)(a)
49(5)(b) | (b) | 49(5)(b)
49A(1) | 49(1) | 49(1)
49A(1)(a) | 42 | 42
49A(2) | 49(1) | 49(1)
49A(2) | (1)(a) | 49A(1)(a)
49A(2) | (b) | 49A(1)(b)
49A(2) | (c) | 49A(1)(c)
49A(3) | (1)(a) | 49A(1)(a)
49A(3) | (b) | 49A(1)(b)
49A(3) | (c) | 49A(1)(c)
49A(4) | 5 | 5
49A(4) | 6 | 6
49A(4) | 8 | 8
49A(4) | 49(1) | 49(1)
49A(4) | (5) | 49A(5)
49A(5) | 49(1) | 49(1)
49A(5)(b)(i) | 10 | 10
49A(5)(b)(ii) | 10 | 10
49A(6) | 49(1) | 49(1)
49A(6) | (2) | 49A(2)
49A(6) | (3) | 49A(3)
49A(6)(a) | 49(1) | 49(1)
49A(6)(b) | (1) | 49A(1)
49A(7) | (6) | 49A(6)
49A(8)(b) | (1)(a) | 49A(1)(a)
49A(8)(b) | (b) | 49A(1)(b)
49A(8)(b) | (c) | 49A(1)(c)
49A(9)(a)(i) | 42(3) | 42(3)
49A(9)(a)(ii) | 42(1) | 42(1)
49A(9)(b) | 5 | 5
49A(9)(c) | 5(1) | 5(1)
49A(9)(c) | 42 | 42
50(1) | 10 | 10
50(1) | 15 | 15
50(1) | 33(1)(c) | 33(1)(c)
50(2) | 5 | 5
50(2) | 6 | 6
50(2) | 8 | 8
50(2) | 10 | 10
50(2) | 5 | 5"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Building Maintenance and Strata Management Act 2004. -/
noncomputable def toBuildingMaintenanceAndStrataManagementAct : Tree Ref := refs% "
2(3) | 34 | 34
2(3) | 35 | 35
9(1) | 85A(2) | 85A(2)
9(1) | 85A(4) | 85A(4)
10(1B) | 85A(4) | 85A(4)
40(1A)(b) | 85A(4) | 85A(4)"

theorem toBuildingMaintenanceAndStrataManagementAct_checked : Checked provisions BuildingMaintenanceAndStrataManagementAct.provisions toBuildingMaintenanceAndStrataManagementAct .nil :=
  checked BuildingMaintenanceAndStrataManagementAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
9(2) | 175 | 175
9(2) | 176 | 176"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
18(b) | 143(2) | 143(2)"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

def counts : Counts := ⟨463, 243, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingMaintenanceAndStrataManagementAct.size + toPenalCode.size + toLandTitlesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingMaintenanceAndStrataManagementAct_checked
#print axioms toPenalCode_checked
#print axioms toLandTitlesAct_checked

end Law.LandAcquisitionAct
