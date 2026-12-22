import Law
import Tables.SmallMotorisedVehiclesSafetyAct
import Tables.ActiveMobilityAct
import Tables.LandTransportAuthorityOfSingaporeAct
import Tables.PenalCode
import Tables.CompaniesAct
/-! Small Motorised Vehicles (Safety) Act 2020. 2020 Revised Edition. 88 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.SmallMotorisedVehiclesSafetyAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
1(2) | (c) | 2(1)(c)
1(2) | 2(1) | 2(1)
1(2) | (c) | 2(1)(c)
1(2) | 2(1) | 2(1)
1(2) | 29(e) | 29(e)
2(1) | 17 | 17
2(1)(b) | 18 | 18
2(1)(b) | 5(2)(a) | 5(2)(a)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (a) | 2(1)(a)
2(1)(b) | (a) | 2(1)(a)
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | 27 | 27
5(3) | (1) | 5(1)
5(4) | (3) | 5(3)
5(4)(a) | (1) | 5(1)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(6) | (5) | 7(5)
7(7) | (2) | 7(2)
7(7) | (1) | 7(1)
7(8) | (2) | 7(2)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
8(4) | (3) | 8(3)
8(5) | (4) | 8(4)
8(5)(a) | (1) | 8(1)
8(5)(a) | (2) | 8(2)
8(6) | (1) | 8(1)
8(6) | (3) | 8(3)
9(1) | 10 | 10
9(1) | 11 | 11
9(1)(d) | 7 | 7
10(1) | (2) | 10(2)
10(1)(h) | (g)(i) | 10(1)(g)(i)
10(1)(i) | 9 | 9
10(2) | (1) | 10(1)
10(2)(b) | 11 | 11
10(3) | (2) | 10(2)
10(3) | 9 | 9
10(4) | (1)(f) | 10(1)(f)
10(5) | (1)(g) | 10(1)(g)
10(6) | (1)(i) | 10(1)(i)
10(7) | (1)(i) | 10(1)(i)
10(8)(b) | (a) | 10(8)(a)
10(8)(c) | (a) | 10(8)(a)
10(8)(b) | (a) | 10(8)(a)
10(8)(b) | (d) | 10(8)(d)
11(1) | 5 | 5
11(1) | 8 | 8
11(2) | (1)(a) | 11(1)(a)
11(4) | (1)(b) | 11(1)(b)
12(1)(a) | 10(1)(a)(ii) | 10(1)(a)(ii)
12(1)(a) | (g)(ii) | 10(1)(g)(ii)
12(1)(b) | 10(1) | 10(1)
12(2) | 10(1)(i) | 10(1)(i)
12(3) | (1) | 12(1)
12(4) | (2) | 12(2)
12(5) | (1) | 12(1)
12(6) | (1) | 12(1)
13(1)(c) | (b) | 13(1)(b)
13(2) | (1) | 13(1)
15(2)(c)(iii) | (i) | 15(2)(c)(i)
15(2)(c)(iii) | (ii) | 15(2)(c)(ii)
15(2)(d) | 14 | 14
15(3) | (2) | 15(2)
17(4) | (3) | 17(3)
18(2) | (1) | 18(1)
19(2) | (1) | 19(1)
20(2) | (1) | 20(1)
22(3) | (2) | 22(2)
22(5) | (2) | 22(2)
23(3) | (2) | 23(2)
23(5) | (2) | 23(2)
23(6)(b) | 22 | 22"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Active Mobility Act 2017. -/
noncomputable def toActiveMobilityAct : Tree Ref := refs% "
2(2) | 2(1) | 2(1)
15(4) | 51 | 51
15(4) | 52 | 52
15(4) | 53 | 53
15(4) | 50 | 50"

theorem toActiveMobilityAct_checked : Checked provisions ActiveMobilityAct.provisions toActiveMobilityAct .nil :=
  checked ActiveMobilityAct.sorted (by decide +kernel)

/-- To Land Transport Authority of Singapore Act 1995. -/
noncomputable def toLandTransportAuthorityOfSingaporeAct : Tree Ref := refs% "
9(2) | 39 | 39
29(e) | 23 | Sch2:23
29(e) | Second | Sch2"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toLandTransportAuthorityOfSingaporeActMissing : Tree Ref := refs% "
29(e) | 23 | Sch2:23 | text being amended"

theorem toLandTransportAuthorityOfSingaporeAct_checked : Checked provisions LandTransportAuthorityOfSingaporeAct.provisions toLandTransportAuthorityOfSingaporeAct toLandTransportAuthorityOfSingaporeActMissing :=
  checked LandTransportAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
22(4)(a) | 5 | Chap5
22(4)(a) | 5A | Chap5A
23(4)(a) | 5 | Chap5
23(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
22(6) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

def counts : Counts := ⟨324, 88, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toActiveMobilityAct.size + toLandTransportAuthorityOfSingaporeAct.size + toPenalCode.size + toCompaniesAct.size, toLandTransportAuthorityOfSingaporeActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toActiveMobilityAct_checked
#print axioms toLandTransportAuthorityOfSingaporeAct_checked
#print axioms toPenalCode_checked
#print axioms toCompaniesAct_checked

end Law.SmallMotorisedVehiclesSafetyAct
