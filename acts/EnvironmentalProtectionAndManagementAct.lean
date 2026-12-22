import Law
import Tables.EnvironmentalProtectionAndManagementAct
import Tables.NationalEnvironmentAgencyAct
import Tables.PropertyTaxAct
import Tables.BuildingControlAct
import Tables.EnergyConservationAct
import Tables.LandTitlesAct
/-! Environmental Protection and Management Act 1999. 2020 Revised Edition. 210 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EnvironmentalProtectionAndManagementAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 6 | 6
Sch1 | 76(1) | 76(1)
Sch2 | 2 | 2
Sch2 | 21 | 21
Sch2 | 76(1) | 76(1)
Sch2:(c) | IV | Sch2:PartIV
Sch2:(c) | Second | Sch2
Sch2:(b) | (a) | Sch2:(a)
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | I | Sch2:PartI
Sch2 | IV | Sch2:PartIV
Sch3 | 76(1) | 76(1)
Sch3 | 77(1) | 77(1)
2(d) | 3(2) | 3(2)
2(b) | 3(1) | 3(1)
2(b) | I | Sch2:PartI
2(b) | Second | Sch2
2(b) | II | PartII
2(d) | 33 | 33
2(d) | 34 | 34
2(d) | First | Sch1
4 | 3(2) | 3(2)
6(1) | First | Sch1
6(2) | (1) | 6(1)
7(1) | 32 | 32
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
12(3) | (2) | 12(2)
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
14(3)(b) | 35 | 35
15(2) | 35 | 35
15(2) | (1) | 15(1)
15(3) | (4) | 15(4)
15(4) | (3) | 15(3)
15(5) | (3) | 15(3)
15(6) | 17 | 17
16(1) | 15 | 15
16(3) | (1) | 16(1)
16(3) | (2) | 16(2)
17(2) | (1)(b) | 17(1)(b)
17(3) | (2) | 17(2)
17(4) | (2) | 17(2)
17(5)(d) | 35 | 35
17(5)(d) | (1) | 17(1)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
21 | I | Sch2:PartI
21 | Second | Sch2
21(b) | II | PartII
22(3) | (1) | 22(1)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
24(3) | (1) | 24(1)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
25(3) | (2) | 25(2)
26(1)(b) | (a) | 26(1)(a)
26(1)(c) | (a) | 26(1)(a)
26(1)(e) | (a) | 26(1)(a)
26(3) | (2)(a) | 26(2)(a)
26(4)(a) | (2)(b) | 26(2)(b)
26(5) | (1) | 26(1)
26(5) | (2) | 26(2)
26(5) | (4) | 26(4)
28(2)(c) | (1) | 28(1)
28(3) | (1) | 28(1)
28(3)(b) | (1) | 28(1)
28(3)(b) | (1) | 28(1)
28(4) | (3) | 28(3)
29(4) | (1) | 29(1)
29(4) | (2) | 29(2)
29(5) | (4) | 29(4)
30 | 28 | 28
30 | 29 | 29
31(2) | 32(2) | 32(2)
33(2) | (1) | 33(1)
33(6) | (1) | 33(1)
33(7) | (6) | 33(6)
33(7) | (8) | 33(8)
33(7) | (9) | 33(9)
33(7) | (6) | 33(6)
33(8) | (1) | 33(1)
33(9) | (1) | 33(1)
33(10) | (1) | 33(1)
33(10) | (5) | 33(5)
33(10) | (9) | 33(9)
33(11) | (10) | 33(10)
33(12) | (11) | 33(11)
33(12)(a) | (5) | 33(5)
33(12)(a) | (9) | 33(9)
33(13) | (12)(b) | 33(12)(b)
33(13) | (10) | 33(10)
35(1) | 14 | 14
35(1) | 15 | 15
35(1) | 17 | 17
35(2) | 14 | 14
35(2) | 15 | 15
35(2) | 17 | 17
35(3) | (2)(b) | 35(2)(b)
35(3) | (c) | 35(2)(c)
35(4) | (3) | 35(3)
35(4) | (5) | 35(5)
35(5) | (4) | 35(4)
35(6) | (1) | 35(1)
35(6) | 14 | 14
35(6) | 15 | 15
35(6) | 17 | 17
36(2) | (1) | 36(1)
36(3)(a) | (1)(b) | 36(1)(b)
36(4) | (1) | 36(1)
36(4) | (3) | 36(3)
37(4) | (3) | 37(3)
37(5) | (1) | 37(1)
38(2) | (1) | 38(1)
38(2)(a) | (1) | 38(1)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
39(4) | (1) | 39(1)
39(5) | (4) | 39(4)
39(5) | (3) | 39(3)
41(1)(b) | 47 | 47
41(2) | (1)(b) | 41(1)(b)
41(2) | 51 | 51
41(2) | 53 | 53
42(1) | 41(1) | 41(1)
42(1)(b) | 41(1)(a) | 41(1)(a)
42(5) | 51 | 51
42(5) | 53 | 53
43(1) | 35 | 35
43(2) | (1) | 43(1)
43(4) | (3) | 43(3)
44(2) | (1)(a) | 44(1)(a)
44(4) | (1)(b) | 44(1)(b)
44A(2) | (1) | 44A(1)
44A(3) | (1) | 44A(1)
44A(4)(a) | (1) | 44A(1)
44A(4)(b) | (1) | 44A(1)
44A(5) | (1) | 44A(1)
44A(6) | (1) | 44A(1)
44A(7) | (1) | 44A(1)
44A(7) | (6) | 44A(6)
46(2) | (1) | 46(1)
46(2) | 51 | 51
46(2) | 53 | 53
47(4) | (3) | 47(3)
48(3) | (1) | 48(1)
51(2) | (1) | 51(1)
51(2)(c) | 41(1)(b) | 41(1)(b)
52(2) | (1) | 52(1)
52(3) | (1) | 52(1)
53(4) | 66 | 66
53(5) | 55 | 55
53(6) | (1) | 53(1)
53(6) | (2) | 53(2)
53(6) | (5) | 53(5)
53(7) | (6) | 53(6)
54(1)(a) | 53 | 53
54(2) | 53 | 53
55(2) | (1)(b) | 55(1)(b)
55(2) | (1)(a) | 55(1)(a)
55(6) | (1) | 55(1)
55(6) | (1) | 55(1)
55(6) | (5) | 55(5)
55(8) | (1)(b) | 55(1)(b)
55(9) | (1)(b) | 55(1)(b)
56(1) | 55(1)(a) | 55(1)(a)
56(2) | (1) | 56(1)
57(1) | 55(1) | 55(1)
57(1) | (2) | 55(2)
58(1) | 55(1)(b) | 55(1)(b)
62 | 61 | 61
63(2) | (1) | 63(1)
66(1) | (3) | 66(3)
66(2)(a) | (1) | 66(1)
67(1) | 7 | Part7
70(2) | (3) | 70(3)
70(2) | (1) | 70(1)
70(3) | (2) | 70(2)
70(4) | (1) | 70(1)
70(4) | (2) | 70(2)
70(5) | (2) | 70(2)
71(2) | (1) | 71(1)
76(1) | Third | Sch3
76(2) | (1) | 76(1)
77(1)(c) | (a) | 77(1)(a)
77(1)(c) | (b) | 77(1)(b)
77(1)(c) | Third | Sch3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Environment Agency Act 2002. -/
noncomputable def toNationalEnvironmentAgencyAct : Tree Ref := refs% "
2(d) | 16A(1) | 16A(1)"

theorem toNationalEnvironmentAgencyAct_checked : Checked provisions NationalEnvironmentAgencyAct.provisions toNationalEnvironmentAgencyAct .nil :=
  checked NationalEnvironmentAgencyAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(a) | 10 | 10
63(1)(b) | 19 | 19"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2(d) | 8 | 8
2(d) | 11 | 11"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Energy Conservation Act 2012. -/
noncomputable def toEnergyConservationAct : Tree Ref := refs% "
33(6) | 26A | 26A"

theorem toEnergyConservationAct_checked : Checked provisions EnergyConservationAct.provisions toEnergyConservationAct .nil :=
  checked EnergyConservationAct.sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
55(9) | 144 | 144"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

def counts : Counts := ⟨627, 210, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalEnvironmentAgencyAct.size + toPropertyTaxAct.size + toBuildingControlAct.size + toEnergyConservationAct.size + toLandTitlesAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalEnvironmentAgencyAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toBuildingControlAct_checked
#print axioms toEnergyConservationAct_checked
#print axioms toLandTitlesAct_checked

end Law.EnvironmentalProtectionAndManagementAct
