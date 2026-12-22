import Law
import Tables.PreventionOfPollutionOfTheSeaAct
import Tables.MerchantShippingAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct
import Tables.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct
import Tables.HighCourtAdmiraltyJurisdictionAct
/-! Prevention of Pollution of the Sea Act 1990. 2020 Revised Edition. 121 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PreventionOfPollutionOfTheSeaAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
4(1) | 3 | 3
4(2) | (1) | 4(1)
4(2) | 3 | 3
4(3) | 3 | 3
4(4) | (3) | 4(3)
4(5) | 3 | 3
6(1) | (2) | 6(2)
6(1) | (5) | 6(5)
6(2) | (1) | 6(1)
6(3) | (1) | 6(1)
6(4) | (2) | 6(2)
6(5) | (1) | 6(1)
7(1) | (2) | 7(2)
7(1) | (4) | 7(4)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(4) | (1) | 7(1)
8(1) | (2) | 8(2)
8(1) | 7 | 7
8(2) | 11 | 11
9(2) | (1) | 9(1)
10(1) | (2) | 10(2)
10(1) | (4) | 10(4)
10(2) | (1) | 10(1)
10(3) | (2) | 10(2)
10(4) | (1) | 10(1)
10A(1) | (2) | 10A(2)
10A(1) | (3) | 10A(3)
10A(1) | 10B | 10B
10A(2) | (1) | 10A(1)
10A(2) | 34 | 34
10A(3) | (1) | 10A(1)
10B | 10A(1) | 10A(1)
11(3) | (5) | 11(5)
11(6) | (4) | 11(4)
11(6) | (5) | 11(5)
11(7) | (3) | 11(3)
11(7) | (6) | 11(6)
12(1)(b) | 7(2) | 7(2)
12(1)(b) | 7(4) | 7(4)
12(1)(c) | 7(2) | 7(2)
12(3) | (2) | 12(2)
12(3) | (1) | 12(1)
12(4) | (2) | 12(2)
13(1)(b) | 10(2) | 10(2)
13(1)(b) | 10(4) | 10(4)
13(3) | (2) | 13(2)
13(3) | (1) | 13(1)
13(4) | (2) | 13(2)
13A(1)(b) | 10A(1) | 10A(1)
13A(1)(b) | 10A(3) | 10A(3)
13A(1)(c) | 10A(2) | 10A(2)
13A(1)(d) | 10B | 10B
13A(2)(c) | (b) | 13A(2)(b)
13A(2)(d) | (c) | 13A(2)(c)
14(1) | 12 | 12
14(1) | 13 | 13
14(1) | 13A | 13A
14(2) | 12 | 12
14(2) | 13 | 13
14(2) | 13A | 13A
14(3) | 12 | 12
14(3) | 13 | 13
14(3) | 13A | 13A
14(4)(a) | 12 | 12
14(4)(a) | 13 | 13
14(4)(a) | 13A | 13A
14(4)(c) | 12 | 12
14(4)(c) | 13 | 13
14(4)(c) | 13A | 13A
14(4)(c) | (b) | 14(4)(b)
15(2) | (1) | 15(1)
15(3) | (1) | 15(1)
15(4) | (1) | 15(1)
15(4) | (3) | 15(3)
15(5) | (3) | 15(3)
15(5)(b) | (3)(a) | 15(3)(a)
15(5)(b) | (1) | 15(1)
21 | 17 | 17
21 | 18 | 18
21 | 19 | 19
21 | 20 | 20
22(1) | (2) | 22(2)
22(2) | (1) | 22(1)
22(3)(a) | (2) | 22(2)
22(3)(b) | (2) | 22(2)
23(2)(a) | 17 | 17
23(2)(a) | 18 | 18
23(3) | (2) | 23(2)
24(1) | 23(2) | 23(2)
26(3) | (2) | 26(2)
27(1)(b) | (a) | 27(1)(a)
27(2) | (1) | 27(1)
27(4) | (2) | 27(2)
27(4) | (1) | 27(1)
31(2) | (4) | 31(4)
31(2) | (1) | 31(1)
31(3) | (2) | 31(2)
31(4) | (2) | 31(2)
31(5) | (1) | 31(1)
31(5) | (2) | 31(2)
33A | 33 | 33
34(1)(d) | (a) | 34(1)(a)
34(1)(d) | (b) | 34(1)(b)
34(1)(d) | (c) | 34(1)(c)
34(1)(e) | (a) | 34(1)(a)
34(1)(e) | (b) | 34(1)(b)
34(1)(e) | (c) | 34(1)(c)
34(1)(e) | (d) | 34(1)(d)
34(2) | (1) | 34(1)
34(2)(g) | (1)(a) | 34(1)(a)
34(2)(g) | (e) | 34(1)(e)
34(2)(g) | (1)(f) | 34(1)(f)
34(2)(h) | (g) | 34(2)(g)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
2(1)(c) | 4 | 4
2(1)(b) | 2 | Part2
2(1)(b) | 5 | 5"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(b) | 15 | 15"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Merchant Shipping (Civil Liability and Compensation for Oil Pollution) Act 1998. -/
noncomputable def toMerchantShippingCivilLiabilityAndCompensationForOilPollutionAct : Tree Ref := refs% "
18(4)(a) | 3 | 3"

theorem toMerchantShippingCivilLiabilityAndCompensationForOilPollutionAct_checked : Checked provisions MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct.provisions toMerchantShippingCivilLiabilityAndCompensationForOilPollutionAct .nil :=
  checked MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct.sorted (by decide +kernel)

/-- To Merchant Shipping (Civil Liability and Compensation for Bunker Oil Pollution) Act 2008. -/
noncomputable def toMerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct : Tree Ref := refs% "
18(4)(b) | 3 | 3"

theorem toMerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct_checked : Checked provisions MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct.provisions toMerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct .nil :=
  checked MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct.sorted (by decide +kernel)

/-- To High Court (Admiralty Jurisdiction) Act 1961. -/
noncomputable def toHighCourtAdmiraltyJurisdictionAct : Tree Ref := refs% "
23(4) | 3(1)(d) | 3(1)(d)"

theorem toHighCourtAdmiraltyJurisdictionAct_checked : Checked provisions HighCourtAdmiraltyJurisdictionAct.provisions toHighCourtAdmiraltyJurisdictionAct .nil :=
  checked HighCourtAdmiraltyJurisdictionAct.sorted (by decide +kernel)

def counts : Counts := ⟨295, 121, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toMerchantShippingCivilLiabilityAndCompensationForOilPollutionAct.size + toMerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct.size + toHighCourtAdmiraltyJurisdictionAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toMerchantShippingCivilLiabilityAndCompensationForOilPollutionAct_checked
#print axioms toMerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct_checked
#print axioms toHighCourtAdmiraltyJurisdictionAct_checked

end Law.PreventionOfPollutionOfTheSeaAct
