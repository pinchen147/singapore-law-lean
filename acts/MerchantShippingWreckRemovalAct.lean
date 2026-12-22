import Law
import Tables.MerchantShippingWreckRemovalAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.MerchantShippingAct
import Tables.HighCourtAdmiraltyJurisdictionAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.FinancialProcedureAct
/-! Merchant Shipping (Wreck Removal) Act 2017. 2020 Revised Edition. 177 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MerchantShippingWreckRemovalAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 30(a) | 30(a)
Sch1:Art2(2) | 1 | Sch1:Art2(1)
Sch1:Art3(2) | 4 | Sch1:Art4
Sch1:Art3(2) | 4 | Sch1:Art3(4)
Sch1:Art3(2) | 10 | Sch1:Art10
Sch1:Art3(2) | 11 | Sch1:Art11
Sch1:Art3(2) | 12 | Sch1:Art12
Sch1:Art3(2) | 7 | Sch1:Art7
Sch1:Art3(2) | 8 | Sch1:Art8
Sch1:Art3(2) | 9 | Sch1:Art9
Sch1:Art3(3) | 2 | Sch1:Art3(2)
Sch1:Art3(4) | 2 | Sch1:Art3(2)
Sch1:Art3(5) | 2 | Sch1:Art3(2)
Sch1:Art4(3) | 2 | Sch1:Art4(2)
Sch1:Art4(4)(a) | 3 | Sch1:Art3
Sch1:Art4(4)(a) | 2 | Sch1:Art4(2)
Sch1:Art4(4)(a)(i) | 2 | Sch1:Art2
Sch1:Art4(4)(a)(i) | 4 | Sch1:Art4(4)
Sch1:Art4(4)(a)(ii) | 9 | Sch1:Art9
Sch1:Art4(4)(a)(ii) | 1 | Sch1:Art4(1)
Sch1:Art4(4)(a)(iii) | 15 | Sch1:Art15
Sch1:Art4(4)(b) | 9 | Sch1:Art9
Sch1:Art4(4)(b) | 4 | Sch1:Art4(4)
Sch1:Art5(2) | 6 | Sch1:Art6
Sch1:Art9(3) | 12 | Sch1:Art12
Sch1:Art9(5) | 2 | Sch1:Art9(2)
Sch1:Art9(5) | 4 | Sch1:Art9(4)
Sch1:Art9(6)(a) | 6 | Sch1:Art6
Sch1:Art9(7) | 6(a) | Sch1:Art9(6)(a)
Sch1:Art9(9) | 2 | Sch1:Art9(2)
Sch1:Art9(9) | 3 | Sch1:Art9(3)
Sch1:Art9(10) | 4 | Sch1:Art9(4)
Sch1:Art9(10) | 8 | Sch1:Art9(8)
Sch1:Art9(11) | 5 | Sch1:Art5
Sch1:Art9(11) | 2 | Sch1:Art9(2)
Sch1:Art10(1) | 11 | Sch1:Art11
Sch1:Art10(1) | 7 | Sch1:Art7
Sch1:Art10(1) | 8 | Sch1:Art8
Sch1:Art10(1) | 9 | Sch1:Art9
Sch1:Art10(3) | 1 | Sch1:Art10(1)
Sch1:Art10(3) | 3 | Sch1:Art3
Sch1:Art10(3) | 2 | Sch1:Art10(2)
Sch1:Art11(1) | 10 | Sch1:Art10
Sch1:Art11(1) | 1 | Sch1:Art11(1)
Sch1:Art12(2) | 1 | Sch1:Art12(1)
Sch1:Art12(3)(a) | 2 | Sch1:Art12(2)
Sch1:Art12(6) | 2 | Sch1:Art12(2)
Sch1:Art12(6) | 5 | Sch1:Art12(5)
Sch1:Art12(8) | 2 | Sch1:Art12(2)
Sch1:Art12(11) | 2 | Sch1:Art12(2)
Sch1:Art12(11) | 14 | Sch1:Art12(14)
Sch1:Art12(12) | 1 | Sch1:Art12(1)
Sch1:Art12(13) | 5 | Sch1:Art12(5)
Sch1:Art12(13) | 12 | Sch1:Art12(12)
Sch1:Art12(13) | 2 | Sch1:Art12(2)
Sch1:Art12(13) | 2 | Sch1:Art12(2)
Sch1:Art12(13) | 12 | Sch1:Art12(12)
Sch1:Art12(14) | 1 | Sch1:Art12(1)
Sch1:Art12(14) | 2 | Sch1:Art12(2)
Sch1:Art15(4) | 2 | Sch1:Art2
Sch1:Art15(4) | 2 | Sch1:Art2
Sch1:Art15(5) | 3 | Sch1:Art15(3)
Sch1:Art15(5) | 4 | Sch1:Art15(4)
Sch1:Art18(2) | 1 | Sch1:Art18(1)
Sch1:Art18(2) | 1 | Sch1:Art18(1)
Sch1:Art21 | 12 | Sch1:Art12
Sch1:Art21 | 3 | Sch1:Art21(3)
Sch2 | 14(2) | 14(2)
Sch2 | 30(b) | 30(b)
Sch2 | 14 | 14
2 | First | Sch1
4(3) | (1) | 4(1)
4(3) | (2) | 4(2)
4(4) | (1) | 4(1)
4(4) | (2) | 4(2)
4(5) | (1) | 4(1)
4(5) | (2) | 4(2)
4(6) | (1) | 4(1)
4(6) | (2) | 4(2)
4(6) | (3) | 4(3)
6 | 7 | Sch1:Art7
6 | 8 | Sch1:Art8
8(1)(a) | 7(2) | 7(2)
8(2) | (1) | 8(1)
9 | 6 | Sch1:Art6
9(a) | 7(1) | 7(1)
9(a) | 8(1) | 8(1)
9(b) | 7(2)(a) | 7(2)(a)
9(b) | 8(1)(c) | 8(1)(c)
10(1)(b) | 3 | Part3
10(2) | (3) | 10(3)
10(2) | (4) | 10(4)
10(3)(a) | 1 | Sch1:Art11(1)
10(3)(a) | 11 | Sch1:Art11
10(4) | 1(a) | Sch1:Art10(1)(a)
10(4) | (b) | Sch1:Art10(1)(b)
10(4) | (c) | Sch1:Art10(1)(c)
10(4) | 10 | Sch1:Art10
11 | 10(2) | 10(2)
12 | 10 | 10
12 | 2 | Sch1:Art2
13 | 10 | 10
13(a) | 7 | 7
14(2) | Second | Sch2
14(2) | 12 | Sch1:Art12
15(2)(b) | (a) | 15(2)(a)
15(3)(a) | (1)(c) | 15(1)(c)
15(3)(a) | (2)(b) | 15(2)(b)
15(4)(a) | (1) | 15(1)
15(4)(b) | (2) | 15(2)
15(5) | (3)(a) | 15(3)(a)
15(5) | (b) | 15(3)(b)
15(6) | (4) | 15(4)
16(2) | (3) | 16(3)
16(2) | (1) | 16(1)
16(3)(b) | 12 | Sch1:Art12
16(5) | (4) | 16(4)
16(5)(b) | (3) | 16(3)
17(2) | 10 | 10
20(1) | (3) | 20(3)
20(2) | 15 | 15
20(2)(b) | 10 | 10
20(2)(b) | 12 | 12
20(3) | (2) | 20(2)
20(3) | 4 | Part4
20(3) | (1)(a) | 20(1)(a)
20(3) | (b) | 20(1)(b)
20(3) | 3 | Sch1:Art4(3)
20(3) | 4 | Sch1:Art4
23(2) | (1)(d) | 23(1)(d)
23(3) | (1)(d) | 23(1)(d)
23(4) | (1)(d) | 23(1)(d)
23(5)(b) | (1)(d) | 23(1)(d)
23(5)(c) | (1)(e) | 23(1)(e)
23(6) | (1) | 23(1)
24(3) | (2) | 24(2)
24(5) | (2) | 24(2)
25(3) | (2) | 25(2)
25(5) | (2) | 25(2)
27 | 4 | 4
27 | 15 | 15
30(a) | First | Sch1
30(b) | Second | Sch2
31(2) | (1) | 31(1)
31(2)(b) | 16 | 16"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
Sch2:(c) | 3 | 3"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
2 | 4 | 4
2(a) | 2 | Part2
12 | 8 | Part8
15(3)(b)(ii) | 2(1) | 2(1)
15(7) | 209 | 209"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To High Court (Admiralty Jurisdiction) Act 1961. -/
noncomputable def toHighCourtAdmiraltyJurisdictionAct : Tree Ref := refs% "
18 | 3(1)(i) | 3(1)(i)"

theorem toHighCourtAdmiraltyJurisdictionAct_checked : Checked provisions HighCourtAdmiraltyJurisdictionAct.provisions toHighCourtAdmiraltyJurisdictionAct .nil :=
  checked HighCourtAdmiraltyJurisdictionAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
24(4)(a) | 5 | Chap5
24(4)(a) | 5A | Chap5A
25(4)(a) | 5 | Chap5
25(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
24(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Financial Procedure Act 1966. -/
noncomputable def toFinancialProcedureAct : Tree Ref := refs% "
28(4) | 20 | 20"

theorem toFinancialProcedureAct_checked : Checked provisions FinancialProcedureAct.provisions toFinancialProcedureAct .nil :=
  checked FinancialProcedureAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:Art6(d) | 211 | treaty
Sch1:Art6(d) | 6 | treaty
Sch1:Art15(3) | 287 | treaty
Sch1:Art15(3) | 287 | treaty
Sch1:Art15(4) | 287 | treaty
Sch1:Art15(4) | 1 | treaty
Sch1:Art15(4) | 287 | treaty
Sch1:Art21 | 12 | treaty
Sch1:Art21 | 12 | treaty"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
Sch1:Art4(4)(a)(ii) | 5 | treatyNumbering
Sch1:Art4(4)(a)(ii) | 7 | treatyNumbering
Sch1:Art4(4)(a)(ii) | 8 | treatyNumbering
Sch1:Art4(4)(a)(ii) | 9 | treatyNumbering
Sch1:Art4(4)(a)(ii) | 10 | treatyNumbering
Sch1:Art12(1) | 6(1)(b) | treatyNumbering
Sch1:Art20(3) | 102 | unclearAct
12 | 1(d) | treatyNumbering
12 | (e) | treatyNumbering"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨400, 159, 0, 9, 9⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toMerchantShippingAct.size + toHighCourtAdmiraltyJurisdictionAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toFinancialProcedureAct.size, 0, outside.size, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toMerchantShippingAct_checked
#print axioms toHighCourtAdmiraltyJurisdictionAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toFinancialProcedureAct_checked

end Law.MerchantShippingWreckRemovalAct
