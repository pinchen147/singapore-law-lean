import Law
import Tables.MerchantShippingMaritimeLabourConventionAct
import Tables.MerchantShippingAct
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.WorkInjuryCompensationAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Merchant Shipping (Maritime Labour Convention) Act 2014. 2020 Revised Edition. 248 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MerchantShippingMaritimeLabourConventionAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 81(1) | 81(1)
Sch2 | 14(5) | 14(5)
Sch2 | 58(5) | 58(5)
Sch2 | 81(1) | 81(1)
2(1)(b) | (a) | 2(1)(a)
2(1)(b) | 50 | 50
2(1)(b) | 52 | 52
2(1)(b) | First | Sch1
3(1) | 1 | Part1
3(1) | 11 | Part11
3(1)(c) | (a) | 3(1)(a)
3(1)(c) | (b) | 3(1)(b)
3(2) | 3 | Part3
3(2) | 7 | Part7
3(2) | 9 | Part9
3(2)(b) | (a) | 3(2)(a)
4(2) | (1) | 4(1)
4(3) | (1) | 4(1)
4(3) | (2) | 4(2)
5(2) | (1) | 5(1)
7(1) | (3) | 7(3)
7(1) | (4) | 7(4)
8(1) | (2) | 8(2)
8(1) | (3) | 8(3)
8(6) | (1) | 8(1)
8(6) | (4) | 8(4)
8(6) | (5) | 8(5)
10(2) | (1) | 10(1)
12(3) | (1) | 12(1)
12(3) | (2) | 12(2)
14(5) | Second | Sch2
14(8) | 22 | 22
14(10) | (14)(c) | 14(14)(c)
14(12) | (10) | 14(10)
14(13) | (9) | 14(9)
14(13) | (12) | 14(12)
15(2) | (1) | 15(1)
16(8) | (7) | 16(7)
16(11) | (1) | 16(1)
17(1) | 16(10) | 16(10)
17(1) | (2) | 17(2)
17(2) | (1) | 17(1)
17(2)(b) | (1) | 17(1)
17(3) | (2) | 17(2)
17(3) | (1) | 17(1)
18(1) | (2) | 18(2)
18(2) | (1) | 18(1)
18(3) | (1) | 18(1)
19(2) | (1) | 19(1)
20(2) | (1) | 20(1)
20(3) | (2) | 20(2)
20(8) | 21 | 21
20(9) | (4) | 20(4)
20(9) | (6) | 20(6)
20(9) | (7) | 20(7)
22(1) | (4) | 22(4)
22(10) | (9) | 22(9)
22(11) | (3) | 22(3)
23(1) | (3) | 23(3)
23(1) | (4) | 23(4)
23(5) | (4) | 23(4)
23(7) | (6) | 23(6)
23(9) | (6) | 23(6)
23(11) | (2)(c)(ii) | 23(2)(c)(ii)
24(2) | (3) | 24(3)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
25(1) | (2) | 25(2)
25(1) | (3) | 25(3)
25(2) | (1) | 25(1)
25(3) | (1) | 25(1)
25(3) | (1) | 25(1)
25(5) | (1) | 25(1)
26(2) | 27 | 27
29(3) | (2) | 29(2)
31(b) | (a) | 31(a)
34(1) | (2) | 34(2)
34(2) | (1) | 34(1)
34(3) | (2)(b) | 34(2)(b)
34(3)(a) | 23(9) | 23(9)
34(3)(a) | 24(1) | 24(1)
34(3)(a) | 35 | 35
34(3)(a) | 36 | 36
34(3)(a) | 37 | 37
34(4) | (2) | 34(2)
34(5) | (1) | 34(1)
34(6) | 34A | 34A
34A(1) | 34 | 34
34A(5) | (3) | 34A(3)
34A(5) | (4) | 34A(4)
34A(9) | (7) | 34A(7)
34A(9) | (8) | 34A(8)
34A(12) | (10) | 34A(10)
35(1) | 38 | 38
35(1) | (3) | 35(3)
35(1) | (4) | 35(4)
35(1)(a) | 23 | 23
35(1)(b) | (a) | 35(1)(a)
35(3) | (1) | 35(1)
35(3) | 23 | 23
35(4) | (1) | 35(1)
35(5) | (1) | 35(1)
36(1) | 38 | 38
36(1)(a) | 23 | 23
36(1)(b) | (a) | 36(1)(a)
36(2) | (1) | 36(1)
36(2) | 23 | 23
36(3) | (4) | 36(4)
36(3) | (1) | 36(1)
36(3) | 23 | 23
36(4) | (3) | 36(3)
36(4) | (1) | 36(1)
36(5) | (2) | 36(2)
36(5) | (3) | 36(3)
36(6) | (2) | 36(2)
36(6) | (3) | 36(3)
38 | 35 | 35
38 | 36 | 36
38 | 37 | 37
38(a) | 35 | 35
38(a) | 36 | 36
38(b) | 35 | 35
38(b) | 36 | 36
39(1) | 35 | 35
39(2) | 36 | 36
39(3) | (1) | 39(1)
39(3) | (2) | 39(2)
39(3) | 35 | 35
39(3) | 36 | 36
39(3)(a) | 35 | 35
39(3)(a) | 36 | 36
40(2) | (1) | 40(1)
41(1) | 40 | 40
42(a) | 40(2)(b) | 40(2)(b)
44(2) | (1)(a) | 44(1)(a)
44(2) | (b) | 44(1)(b)
44(3) | (1) | 44(1)
44(3)(b) | (a) | 44(3)(a)
44(4) | (3) | 44(3)
45(3)(a) | 44(3)(a) | 44(3)(a)
45(3)(b) | 44(3)(a) | 44(3)(a)
46(2) | (1) | 46(1)
47(1) | 49 | 49
47(2) | 49 | 49
48(2) | (1) | 48(1)
48(3) | (1) | 48(1)
49(6) | (5) | 49(5)
51(1) | (2) | 51(2)
52(3) | (2) | 52(2)
53(1) | (6) | 53(6)
53(1) | (8) | 53(8)
53(2) | (14) | 53(14)
53(3) | (2) | 53(2)
53(6) | (8) | 53(8)
53(6) | (9) | 53(9)
53(7) | (8) | 53(8)
53(7) | (9) | 53(9)
53(9) | (8) | 53(8)
53(11) | 52 | 52
53(11)(a) | 52(2)(b) | 52(2)(b)
53(11)(b) | 52(4) | 52(4)
53(12) | 51 | 51
53(12) | (11)(c) | 53(11)(c)
53(12) | (g) | 53(11)(g)
53(15) | (14) | 53(14)
54(3) | (1) | 54(1)
54(3) | (2) | 54(2)
55(2) | (1) | 55(1)
55(5) | (4) | 55(4)
55(6) | (4) | 55(4)
56(1) | 55 | 55
58(2) | (3) | 58(3)
58(3) | (4) | 58(4)
58(4) | (3) | 58(3)
58(4)(a) | (2) | 58(2)
58(4)(b) | (2) | 58(2)
58(5) | (4)(a) | 58(4)(a)
58(5) | (b) | 58(4)(b)
58(5) | (c) | 58(4)(c)
58(5) | (d) | 58(4)(d)
58(5) | Second | Sch2
58(6) | (4)(e) | 58(4)(e)
59(1) | 58(3) | 58(3)
59(1)(b) | (a) | 59(1)(a)
59(1)(b) | (b) | 59(1)(b)
60(2) | (1) | 60(1)
61(2)(a) | (1) | 61(1)
61(2)(b) | (1)(a) | 61(1)(a)
61(3) | (1)(a) | 61(1)(a)
61(4) | (1)(a) | 61(1)(a)
64(d) | 58 | 58
65(2) | (1) | 65(1)
73(1)(e) | 50 | 50
73(1)(f) | 27 | 27
73(1)(f) | 51 | 51
73(1)(f) | 52 | 52
73(2) | (1) | 73(1)
80(2) | (1) | 80(1)
80(3) | (1) | 80(1)
80(4) | (1) | 80(1)
80(4) | (5) | 80(5)
80(5)(a) | (1) | 80(1)
80(5)(b) | (1) | 80(1)
80(5)(c) | (1) | 80(1)
80(5)(d) | (1) | 80(1)
81(2) | (1) | 81(1)
82(2) | (1) | 82(1)
82(2)(y) | 41(2) | 41(2)
82(2)(z) | 34(2) | 34(2)
82(2)(z)(iii) | 34 | 34
82(2)(za) | 34(2) | 34(2)
82(2)(zb) | 34(2) | 34(2)
82(2)(zb) | (za) | 82(2)(za)
82(2)(zc)(i) | 34(2) | 34(2)
82(2)(zd) | 34(2) | 34(2)
82(2)(ze) | 34(2) | 34(2)
83(1) | 14(14) | 14(14)
83(5) | 35 | 35
83(5) | 36 | 36"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
Sch1:1 | 47 | 47
Sch1:1 | 51 | 51
Sch1:1 | 70 | 70
Sch1:1 | 71 | 71
2(1)(b) | 4 | 4
2(1)(b) | 5(1) | 5(1)
2(1)(b) | 116 | 116
2(1)(b)(ii) | 5 | 5
15(1)(a) | 2 | Part2
73(1)(a) | 2 | Part2
73(1)(b) | 2 | Part2
73(1)(d) | 2 | Part2
83(1) | 54 | 54
83(3) | 62 | 62"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
2(1)(b) | 15 | 15"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To Work Injury Compensation Act 2019. -/
noncomputable def toWorkInjuryCompensationAct : Tree Ref := refs% "
39(1) | 16(1) | 16(1)
39(2) | 17 | 17
39(3) | 63 | 63"

theorem toWorkInjuryCompensationAct_checked : Checked provisions WorkInjuryCompensationAct.provisions toWorkInjuryCompensationAct .nil :=
  checked WorkInjuryCompensationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
60(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:1 | Regulations 3 | subsidiary
Sch1:1 | Regulations 4 | subsidiary
Sch1:1 | Regulations 5 | subsidiary
39(1) | 14(2) | earlierVersion
39(2) | 14A | earlierVersion
39(3) | 33 | earlierVersion
50(2)(a) | I | otherDocument
50(2)(b) | II | otherDocument
83(4) | 75 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨774, 239, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toMerchantShippingAct.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toWorkInjuryCompensationAct.size + toLimitedLiabilityPartnershipsAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toMerchantShippingAct_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toWorkInjuryCompensationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.MerchantShippingMaritimeLabourConventionAct
