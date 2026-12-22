import Law
import Tables.StreetWorksAct
import Tables.BuildingControlAct
import Tables.PlanningAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.PropertyTaxAct
import Tables.ActiveMobilityAct
import Tables.EnergyMarketAuthorityOfSingaporeAct
import Tables.LandAcquisitionAct
/-! Street Works Act 1995. 2020 Revised Edition. 172 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.StreetWorksAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 53 | 53
5(2) | (1) | 5(1)
5(3) | (1) | 5(1)
8(2) | (1)(b) | 8(1)(b)
8(3) | (1) | 8(1)
8(3)(c) | (1) | 8(1)
8A(2) | (1) | 8A(1)
8A(3) | (1) | 8A(1)
9(2) | (1) | 9(1)
9(3) | (2) | 9(2)
9(3)(c) | (a) | 9(3)(a)
10A(1) | 7 | 7
10A(2) | 9 | 9
10A(5) | (1) | 10A(1)
10A(5) | (2) | 10A(2)
10A(5) | (4) | 10A(4)
10A(6) | (1) | 10A(1)
10A(6) | (2) | 10A(2)
11(1) | 9 | 9
11(1)(b) | (a) | 11(1)(a)
11(1)(b) | (a) | 11(1)(a)
11(1)(b) | (b) | 11(1)(b)
11(4) | 11A | 11A
11(4) | 9 | 9
11(4) | 11A | 11A
11(5) | 11A | 11A
11(5)(b) | (a) | 11(5)(a)
11(5)(b) | (b) | 11(5)(b)
11A(1) | 11(1) | 11(1)
11A(2) | 11(1) | 11(1)
11A(2)(a) | 11(1) | 11(1)
11A(2)(b) | 9 | 9
11A(2)(c) | 11 | 11
11A(2)(d)(i) | 9 | 9
11A(2)(d)(ii) | 9 | 9
11A(3) | 11(1) | 11(1)
12(2) | (1) | 12(1)
12(3) | (2) | 12(2)
12(4) | (1) | 12(1)
12(6) | (1) | 12(1)
13(2) | (1) | 13(1)
13(3) | (1) | 13(1)
13(4) | (1) | 13(1)
14(3) | (1) | 14(1)
15(2)(b) | (1)(d) | 15(1)(d)
15(7)(d) | 43 | 43
16(2)(c) | (1) | 16(1)
16(2)(c) | (3) | 16(3)
16(5) | (2) | 16(2)
16(7)(b) | (5) | 16(5)
16(8) | (5) | 16(5)
16(8) | (7) | 16(7)
16(10) | (5) | 16(5)
16(11) | (10) | 16(10)
16(12)(b) | (2) | 16(2)
16(13)(d) | 43 | 43
16(16) | (15) | 16(15)
17(2) | (1) | 17(1)
17(2)(b) | (3) | 17(3)
17(5) | (4) | 17(4)
17(6) | (4) | 17(4)
17(7) | (6) | 17(6)
17(8) | (6) | 17(6)
17(8) | (4) | 17(4)
17(11) | (1) | 17(1)
17(12) | (11) | 17(11)
18(1)(d) | (3) | 18(3)
18(9) | (8) | 18(8)
18(10)(d) | 35 | 35
18(12) | (11) | 18(11)
18(15) | (1) | 18(1)
18(16) | (17) | 18(17)
18(16) | (1) | 18(1)
18(16) | (4) | 18(4)
18(17) | (16) | 18(16)
19 | 18 | 18
20(1) | 16 | 16
20(1) | 18 | 18
20(2)(a) | (1) | 20(1)
20(3) | (1) | 20(1)
20(5) | (2) | 20(2)
20(6)(c) | 22 | 22
20(8) | (2) | 20(2)
20(9) | (8) | 20(8)
20(9) | (2) | 20(2)
21(1) | 20(6) | 20(6)
21(2) | 20(6) | 20(6)
22(1) | 20(6) | 20(6)
22(1) | 20(1) | 20(1)
22(3) | 23 | 23
23(1) | 20(6) | 20(6)
24(2) | (1) | 24(1)
24(3) | (1) | 24(1)
24(4) | (2) | 24(2)
24(4) | (3) | 24(3)
24(5) | (1) | 24(1)
24(5) | (2) | 24(2)
24(5) | (3) | 24(3)
24(5) | (1) | 24(1)
24(5) | (2) | 24(2)
24(5) | (3) | 24(3)
25(1) | (2) | 25(2)
25(2) | (1) | 25(1)
25(3) | (2) | 25(2)
25(4) | (1) | 25(1)
25(4)(c) | (1) | 25(1)
26(3) | (1) | 26(1)
26(4) | (1) | 26(1)
27(2) | (1) | 27(1)
27(5) | (1) | 27(1)
27(5) | (3) | 27(3)
27(10)(d) | 43 | 43
28(1) | 27 | 27
29(2) | (1) | 29(1)
30(4) | (2) | 30(2)
31(1) | 30 | 30
31(8) | 43 | 43
32A(2) | (1) | 32A(1)
32A(3) | (1) | 32A(1)
32A(4) | (3) | 32A(3)
32A(5) | (3) | 32A(3)
32A(6) | (4) | 32A(4)
32A(7) | (6) | 32A(6)
32A(8) | (3) | 32A(3)
32A(9) | (3) | 32A(3)
32A(9)(c) | (10) | 32A(10)
32A(9)(c) | (11) | 32A(11)
32A(10) | (9) | 32A(9)
32A(11) | (10) | 32A(10)
32A(12) | 47 | 47
32A(12)(a) | (4) | 32A(4)
32A(12)(b) | (9) | 32A(9)
32A(13) | (12)(a) | 32A(12)(a)
32A(13) | (12)(b) | 32A(12)(b)
32A(14) | (2) | 32A(2)
32A(14) | (7) | 32A(7)
32A(15) | 4 | 4
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
35(2)(b) | 43 | 43
35(2)(b) | 40 | 40
36(1)(b) | 35(2)(a) | 35(2)(a)
36(4) | 43 | 43
36(4) | 40 | 40
43(6) | (4) | 43(4)
43(7) | (1) | 43(1)
44(2) | 43 | 43
47(5) | (3)(a) | 47(3)(a)
47(5) | (b) | 47(3)(b)
53(1) | the Schedule | Sch
53(2) | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Building Control Act 1989. -/
noncomputable def toBuildingControlAct : Tree Ref := refs% "
2 | 16 | 16
2(d) | 3 | 3
54(2)(c) | 3 | 3"

theorem toBuildingControlAct_checked : Checked provisions BuildingControlAct.provisions toBuildingControlAct .nil :=
  checked BuildingControlAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(d) | 5 | 5
2(d) | 3 | Part3
18(2)(b) | 21(6) | 21(6)"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(a) | 11 | 11"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(c) | 10 | 10
42(1)(b) | 19 | 19"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Active Mobility Act 2017. -/
noncomputable def toActiveMobilityAct : Tree Ref := refs% "
5(3) | 2 | Part2"

theorem toActiveMobilityAct_checked : Checked provisions ActiveMobilityAct.provisions toActiveMobilityAct .nil :=
  checked ActiveMobilityAct.sorted (by decide +kernel)

/-- To Energy Market Authority of Singapore Act 2001. -/
noncomputable def toEnergyMarketAuthorityOfSingaporeAct : Tree Ref := refs% "
10A(3) | 3 | 3"

theorem toEnergyMarketAuthorityOfSingaporeAct_checked : Checked provisions EnergyMarketAuthorityOfSingaporeAct.provisions toEnergyMarketAuthorityOfSingaporeAct .nil :=
  checked EnergyMarketAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
11A(1) | 49 | 49
11A(2) | 49 | 49
11A(2) | 49A | 49A
11A(2)(a) | 49(1) | 49(1)
11A(2)(b) | 42 | 42
11A(2)(d) | 49A | 49A
11A(2)(d) | 42 | 42"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
19 | 19 | earlierLaw
20(4) | (1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
54(2)(c) | 13(1) | unclearAct"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨607, 169, 0, 2, 1⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingControlAct.size + toPlanningAct.size + toLandTransportAuthorityOfSingaporeAct.size + toPropertyTaxAct.size + toActiveMobilityAct.size + toEnergyMarketAuthorityOfSingaporeAct.size + toLandAcquisitionAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingControlAct_checked
#print axioms toPlanningAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toActiveMobilityAct_checked
#print axioms toEnergyMarketAuthorityOfSingaporeAct_checked
#print axioms toLandAcquisitionAct_checked

end Law.StreetWorksAct
