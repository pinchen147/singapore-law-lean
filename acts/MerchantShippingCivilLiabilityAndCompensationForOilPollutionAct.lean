import Law
import Tables.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct
import Tables.MerchantShippingAct
import Tables.HighCourtAdmiraltyJurisdictionAct
import Tables.ReciprocalEnforcementOfForeignJudgmentsAct
import Tables.CompaniesAct
/-! Merchant Shipping (Civil Liability and Compensation for Oil Pollution) Act 1998. 2020 Revised Edition. 148 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(3)(e) | 3(2) | 3(2)
3(3) | (4) | 3(4)
3(5) | (1) | 3(1)
3(5) | (2) | 3(2)
3(5) | (1) | 3(1)
3(5) | (2) | 3(2)
4 | 3 | 3
5(1)(b) | 3 | 3
5(2) | (1)(d) | 5(1)(d)
5(2)(b) | (a) | 5(2)(a)
5(2)(e) | 3(1)(b) | 3(1)(b)
5(2)(e) | (2)(a) | 3(2)(a)
5(2)(f) | (c) | 5(2)(c)
5(2)(f) | (d) | 5(2)(d)
5(2)(f) | (e) | 5(2)(e)
5(3) | 3 | 3
6(1) | 3 | 3
6(1) | (4) | 6(4)
6(1)(b) | 3 | 3
6(2) | (1)(b) | 6(1)(b)
6(3) | (2)(a) | 6(2)(a)
6(3) | (b) | 6(2)(b)
6(4) | (1) | 6(1)
6(4) | 3 | 3
7(1) | 3 | 3
7(1) | 6 | 6
7(5)(a) | 15 | 15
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
12 | 3 | 3
13(1) | (2) | 13(2)
13(2) | (3) | 13(3)
13(4) | (3)(c) | 13(3)(c)
13(6) | (2) | 13(2)
13(7) | (5) | 13(5)
13(10) | (2) | 13(2)
14(1) | (2) | 14(2)
14(1) | 13 | 13
14(2) | 3 | 3
15(1) | 3 | 3
15(1) | 13 | 13
15(3) | 6(4) | 6(4)
16(2)(d) | (d) | 5(1)(d)
16(2)(d) | 5(1) | 5(1)
16(2)(e) | (3)(a) | 16(3)(a)
16(2)(e) | (b) | 16(3)(b)
16(3) | (2) | 16(2)
16(3)(a) | (2)(a) | 16(2)(a)
16(3)(b) | (2)(b) | 16(2)(b)
16(3)(c) | (a) | 16(3)(a)
16(3)(c) | (b) | 16(3)(b)
16(4) | 3 | 3
17 | 6 | 6
18(2) | 13(2) | 13(2)
18(3) | 3 | 3
18(4) | (3) | 18(3)
20(1) | 3 | 3
25(2) | (1) | 25(1)
25(6) | (5) | 25(5)
25(9) | (8) | 25(8)
25(10) | 26 | 26
26(1) | 25 | 25
26(2) | 25(6) | 25(6)
26(4) | 25 | 25
27(1) | 3 | 3
27(1)(a)(iii) | 4 | 4
27(1)(c) | 3 | 3
27(1)(c) | 6 | 6
27(2) | (1) | 27(1)
27(3) | 2 | Part2
27(5) | 3 | 3
27(7)(b) | (9) | 27(9)
27(8) | 3 | 3
27(8) | (8) | 3(8)
27(8) | (9) | 27(9)
27(9) | (7) | 27(7)
27(9) | (8) | 27(8)
28(1) | 27 | 27
28(1)(a) | (b) | 28(1)(b)
28(1)(a) | (c) | 28(1)(c)
28(1)(a) | 3 | 3
28(1)(b) | (c) | 28(1)(c)
28(1)(c) | (a) | 28(1)(a)
28(1)(c) | (b) | 28(1)(b)
28(1)(d) | 7 | 7
28(2) | (1) | 28(1)
28(3) | (1)(c) | 28(1)(c)
28(3) | 27 | 27
28(4) | (1) | 28(1)
28(4) | (2) | 28(2)
28(4) | 27 | 27
28(4)(b) | (1) | 28(1)
28(5) | (4) | 28(4)
28(7) | (5)(b) | 28(5)(b)
29(2) | 3 | 3
29(3) | (2) | 29(2)
29(4) | (5) | 29(5)
29(4) | 27 | 27
29(5)(a) | 28(1) | 28(1)
30(2) | (1) | 30(1)
30(2) | 29(2) | 29(2)
30(2) | (3) | 29(3)
32(2) | (1) | 32(1)
32(2)(a) | 14(1) | 14(1)
32(2)(b) | 14(1) | 14(1)
32(2)(c) | 7(3) | 7(3)
32(2)(c) | 28(5) | 28(5)
34(3) | (2) | 34(2)
34(3) | (1) | 34(1)
38 | 37 | 37"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
2(1) | 4 | 4
6(1)(a) | 136 | 136
7(5)(b) | 136 | 136
9(b) | 136 | 136
13(9) | 209 | 209
27(1)(c) | 136 | 136"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To High Court (Admiralty Jurisdiction) Act 1961. -/
noncomputable def toHighCourtAdmiraltyJurisdictionAct : Tree Ref := refs% "
16(1) | 3(1)(d) | 3(1)(d)
29(1) | 3(1)(d) | 3(1)(d)"

theorem toHighCourtAdmiraltyJurisdictionAct_checked : Checked provisions HighCourtAdmiraltyJurisdictionAct.provisions toHighCourtAdmiraltyJurisdictionAct .nil :=
  checked HighCourtAdmiraltyJurisdictionAct.sorted (by decide +kernel)

/-- To Reciprocal Enforcement of Foreign Judgments Act 1959. -/
noncomputable def toReciprocalEnforcementOfForeignJudgmentsAct : Tree Ref := refs% "
16(4) | 1 | Part1
16(4) | 5(3) | 5(3)
16(4) | (4) | 5(4)
17 | 1 | Part1
29(4) | 1 | Part1
29(4) | 5(3) | 5(3)
29(4) | (4) | 5(4)
29(5) | 1 | Part1"

theorem toReciprocalEnforcementOfForeignJudgmentsAct_checked : Checked provisions ReciprocalEnforcementOfForeignJudgmentsAct.provisions toReciprocalEnforcementOfForeignJudgmentsAct .nil :=
  checked ReciprocalEnforcementOfForeignJudgmentsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
25(10) | 5 | 5"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
6(3) | 1 | treaty
6(3) | V | treaty
13(2) | VII | treaty
14(1) | VII | treaty
18(2)(b) | I | treaty
18(2)(b) | V | treaty
25(7)(a) | 12 | treaty
28(6) | 4 | treaty
28(6) | 5 | treaty
28(6) | 4 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨276, 138, 0, 10, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size + toHighCourtAdmiraltyJurisdictionAct.size + toReciprocalEnforcementOfForeignJudgmentsAct.size + toCompaniesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked
#print axioms toHighCourtAdmiraltyJurisdictionAct_checked
#print axioms toReciprocalEnforcementOfForeignJudgmentsAct_checked
#print axioms toCompaniesAct_checked

end Law.MerchantShippingCivilLiabilityAndCompensationForOilPollutionAct
