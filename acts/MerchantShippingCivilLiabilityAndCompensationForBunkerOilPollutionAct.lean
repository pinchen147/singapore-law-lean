import Law
import Tables.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct
import Tables.MerchantShippingAct
import Tables.HighCourtAdmiraltyJurisdictionAct
import Tables.ReciprocalEnforcementOfForeignJudgmentsAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Merchant Shipping (Civil Liability and Compensation for Bunker Oil Pollution) Act 2008. 2020 Revised Edition. 93 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(2)(e) | 3(2) | 3(2)
3(1) | (3) | 3(3)
3(2) | (3) | 3(3)
3(3)(b) | (2) | 3(2)
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
3(4) | (1) | 3(1)
3(4) | (2) | 3(2)
4 | 3 | 3
5(1)(b) | 3 | 3
5(2) | (1)(d) | 5(1)(d)
5(2)(b) | (a) | 5(2)(a)
5(2)(d) | 3(1)(b) | 3(1)(b)
5(2)(d) | (2)(a) | 3(2)(a)
5(2)(e) | (c) | 5(2)(c)
5(2)(e) | (d) | 5(2)(d)
5(3) | 3 | 3
6(1) | 3 | 3
6(1) | (4) | 6(4)
6(1) | 3 | 3
6(2) | (1) | 6(1)
6(3) | (2) | 6(2)
6(4) | (1) | 6(1)
6(4) | 3 | 3
6(5) | 3 | 3
7(1) | 3 | 3
7(1) | 6 | 6
7(5)(a) | 14 | 14
7(5)(b) | 3 | 3
7(8) | (2)(b) | 7(2)(b)
8 | 3 | 3
8(b) | 7 | 7
9 | 3 | 3
9 | (1) | 3(1)
9 | (2) | 3(2)
9(a) | 7 | 7
10 | 3 | 3
10 | 8 | 8
10 | 9 | 9
10(a) | 3 | 3
10(a) | 7 | 7
11 | 3 | 3
12(1) | (2) | 12(2)
12(2)(b) | (3) | 12(3)
12(4) | (3)(c) | 12(3)(c)
12(6) | (2) | 12(2)
12(7) | (5) | 12(5)
13(1) | (2) | 13(2)
13(1) | 12 | 12
13(2) | 3 | 3
14(1) | 3 | 3
14(1) | 12 | 12
14(3) | 6(4) | 6(4)
15(2)(d) | 5(1)(d) | 5(1)(d)
15(2)(e) | (3)(a) | 15(3)(a)
15(2)(e) | (b) | 15(3)(b)
15(3) | (2) | 15(2)
15(3)(a) | (2)(a) | 15(2)(a)
15(3)(b) | (2)(b) | 15(2)(b)
15(3)(c) | (a) | 15(3)(a)
15(3)(c) | (b) | 15(3)(b)
15(4) | 3 | 3
16 | 6 | 6
17(2) | 12(2) | 12(2)
17(3) | 3 | 3
17(4) | (3) | 17(3)
19(1) | 3 | 3
23(3) | (1) | 23(1)
24(2) | (1) | 24(1)
29(2) | (1) | 29(1)
29(2)(a) | 13(1) | 13(1)
29(2)(b) | 13(1) | 13(1)
29(2)(c) | 7(3) | 7(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
2(1) | 4 | 4
6(1) | 136 | 136
6(2) | 136 | 136
6(5) | 136 | 136
7(5)(b) | 136 | 136
9(b) | 136 | 136
12(9) | 209 | 209"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To High Court (Admiralty Jurisdiction) Act 1961. -/
noncomputable def toHighCourtAdmiraltyJurisdictionAct : Tree Ref := refs% "
15(1) | 3(1)(d) | 3(1)(d)"

theorem toHighCourtAdmiraltyJurisdictionAct_checked : Checked provisions HighCourtAdmiraltyJurisdictionAct.provisions toHighCourtAdmiraltyJurisdictionAct .nil :=
  checked HighCourtAdmiraltyJurisdictionAct.sorted (by decide +kernel)

/-- To Reciprocal Enforcement of Foreign Judgments Act 1959. -/
noncomputable def toReciprocalEnforcementOfForeignJudgmentsAct : Tree Ref := refs% "
15(4) | 1 | Part1
15(4) | 5(3) | 5(3)
15(4) | (4) | 5(4)
16 | 1 | Part1"

theorem toReciprocalEnforcementOfForeignJudgmentsAct_checked : Checked provisions ReciprocalEnforcementOfForeignJudgmentsAct.provisions toReciprocalEnforcementOfForeignJudgmentsAct .nil :=
  checked ReciprocalEnforcementOfForeignJudgmentsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
24(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(3) | 6 | treaty
6(5) | 1(a) | treaty
6(5) | 2 | treaty
12(2)(a) | 7 | treaty
13(1) | 7 | treaty
17(2) | 1 | treaty
17(2) | 7 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨181, 86, 0, 7, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size + toHighCourtAdmiraltyJurisdictionAct.size + toReciprocalEnforcementOfForeignJudgmentsAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked
#print axioms toHighCourtAdmiraltyJurisdictionAct_checked
#print axioms toReciprocalEnforcementOfForeignJudgmentsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.MerchantShippingCivilLiabilityAndCompensationForBunkerOilPollutionAct
