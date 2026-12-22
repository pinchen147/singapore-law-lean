import Law
import Tables.ParkingPlacesAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.RoadTrafficAct
import Tables.SharedMobilityEnterprisesControlAndLicensingAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
/-! Parking Places Act 1974. 2020 Revised Edition. 109 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ParkingPlacesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2 | 3(4) | 3(4)
2(c) | 4 | 4
2(c) | 4 | 4
2(c) | 3 | 3
4(2) | (1)(c) | 4(1)(c)
5(3) | (2)(a) | 5(2)(a)
5A(1)(c) | 22 | 22
5A(2) | (1) | 5A(1)
5A(3) | (1) | 5A(1)
5A(4) | (3) | 5A(3)
5A(4) | (1) | 5A(1)
6A(2) | (1) | 6A(1)
6A(2)(b) | 6B | 6B
6A(3) | 22 | 22
6A(4) | (1) | 6A(1)
6A(5) | (4) | 6A(4)
6B(1) | 6A(1)(b) | 6A(1)(b)
6B(1) | 22 | 22
6B(4) | 6A | 6A
6B(4) | 21 | 21
6B(5) | (1) | 6B(1)
6B(5) | 6A(1)(b) | 6A(1)(b)
6B(5) | 22 | 22
9(1)(a) | 4 | 4
9(1)(b) | (a) | 9(1)(a)
9(3) | (1) | 9(1)
9(3)(b) | (a) | 9(3)(a)
9(4) | (3)(a) | 9(3)(a)
9(4)(b) | (3)(b) | 9(3)(b)
9(5) | (4) | 9(4)
9(8)(b) | 4 | 4
12(2) | (1)(a) | 12(1)(a)
12(2) | (b) | 12(1)(b)
13(1)(b) | (a) | 13(1)(a)
13(2) | (1)(a) | 13(1)(a)
13(3) | (1) | 13(1)
13(3)(b) | (1) | 13(1)
13(4) | (1) | 13(1)
14(3) | (1) | 14(1)
14(4) | (3)(a) | 14(3)(a)
14(5) | (3)(a) | 14(3)(a)
14(7) | (6) | 14(6)
15(2)(b) | 8C | 8C
15(3) | (1)(d) | 15(1)(d)
15(3) | (2) | 15(2)
15(3) | (1)(e) | 15(1)(e)
15(3)(a) | 18 | 18
15(4)(b) | (b) | 15(4)(b)
15(5) | (1)(c) | 15(1)(c)
15(6) | (3)(b) | 15(3)(b)
15(8) | (2)(a) | 15(2)(a)
15(8) | (b) | 15(2)(b)
15(9)(a) | (2)(a) | 15(2)(a)
15(9)(b) | (2)(b) | 15(2)(b)
15(9)(b) | 8C | 8C
15(9)(b)(ii) | 12 | 12
15(10) | (9)(a) | 15(9)(a)
15(10) | (b)(iii) | 15(9)(b)(iii)
15(11) | (10) | 15(10)
15(11) | 8C | 8C
15(12) | (11) | 15(11)
15(13) | (2)(a) | 15(2)(a)
15(13) | (b) | 15(2)(b)
15(15) | (14) | 15(14)
15(16) | (4) | 15(4)
15(17) | 14 | 14
15B(2) | (1) | 15B(1)
15B(3) | (1) | 15B(1)
15B(3) | (1) | 15B(1)
15B(4)(b) | (1) | 15B(1)
15B(5) | (4)(b) | 15B(4)(b)
15C(2) | (1) | 15C(1)
17(3) | (2) | 17(2)
17(5) | (2) | 17(2)
17A(3) | (2) | 17A(2)
17A(5) | (2) | 17A(2)
18(2)(d) | 22 | 22
18(4) | 22 | 22
18(5) | (2)(a) | 18(2)(a)
18(5) | (b) | 18(2)(b)
18(8)(b) | 22 | 22
18(8)(b) | 22 | 22
18(8)(b) | 22 | 22
20 | 15 | 15
22(2) | (1) | 22(1)
22(2)(e) | 6B | 6B"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
15(2)(b) | 8C | 8C | old law on purpose
15(9)(b) | 8C | 8C | old law on purpose
15(11) | 8C | 8C | old law on purpose"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
2(a) | 11 | 11"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct .nil :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Road Traffic Act 1961. -/
noncomputable def toRoadTrafficAct : Tree Ref := refs% "
2(c) | 119 | 119
10(1) | 109 | 109
11(2) | 119 | 119
14(6)(c) | 28 | 28"

theorem toRoadTrafficAct_checked : Checked provisions RoadTrafficAct.provisions toRoadTrafficAct .nil :=
  checked RoadTrafficAct.sorted (by decide +kernel)

/-- To Shared Mobility Enterprises (Control and Licensing) Act 2020. -/
noncomputable def toSharedMobilityEnterprisesControlAndLicensingAct : Tree Ref := refs% "
15(2)(b) | 8(1) | 8(1)
15(2)(b) | 9(1) | 9(1)
15(2)(b) | 28(3) | 28(3)
15(9)(b) | 8(1) | 8(1)
15(9)(b) | 9(1) | 9(1)
15(9)(b) | 28(3) | 28(3)
15(9)(b)(ii) | 37 | 37
15(11) | 8(1) | 8(1)
15(11) | 9(1) | 9(1)
15(11) | 28(3) | 28(3)"

theorem toSharedMobilityEnterprisesControlAndLicensingAct_checked : Checked provisions SharedMobilityEnterprisesControlAndLicensingAct.provisions toSharedMobilityEnterprisesControlAndLicensingAct .nil :=
  checked SharedMobilityEnterprisesControlAndLicensingAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
17(4)(a) | 5 | Chap5
17(4)(a) | 5A | Chap5A
17A(4)(a) | 5 | Chap5
17A(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
17(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
15(2)(b) | 8S | earlierVersion
15(9)(b) | 8S | earlierVersion
15(11) | 8S | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨327, 106, 3, 3, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandTransportAuthorityOfSingaporeAct.size + toRoadTrafficAct.size + toSharedMobilityEnterprisesControlAndLicensingAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toRoadTrafficAct_checked
#print axioms toSharedMobilityEnterprisesControlAndLicensingAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.ParkingPlacesAct
