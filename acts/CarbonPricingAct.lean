import Law
import Tables.CarbonPricingAct
import Tables.LimitationAct
import Tables.ComputerMisuseAct
import Tables.EvidenceAct
import Tables.PenalCode
import Tables.LimitedLiabilityPartnershipsAct
import Tables.EnergyConservationAct
/-! Carbon Pricing Act 2018. 2020 Revised Edition. 291 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CarbonPricingAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2(1) | 2(1)
Sch1 | 73(1) | 73(1)
Sch2 | 2(1) | 2(1)
Sch2 | 73(1) | 73(1)
Sch3 | 16(3)(b) | 16(3)(b)
Sch3 | 26(1) | 26(1)
Sch4 | 66 | 66
Sch4 | 73(1) | 73(1)
Sch5 | 76(2) | 76(2)
Sch5:1 | 1 | Part1
Sch5:2 | 4 | Part4
Sch5:2(d) | (c) | Sch5:2(c)
Sch5:2(g) | 12 | 12
Sch5:2(h) | 13 | 13
Sch5:3 | 5 | Part5
Sch5:3(a)(iv) | 19 | 19
Sch5:3(c) | (a) | Sch5:3(a)
Sch5:3(c) | (b) | Sch5:3(b)
Sch5:4 | 6 | Part6
2(1) | 38 | 38
2(1) | 6 | Part6
2(1) | 6(2) | 6(2)
2(1) | 26 | 26
2(1) | First | Sch1
2(1) | 11 | 11
2(1)(a) | 3 | Sch2:Part3
2(1)(a) | Second | Sch2
2(1)(b) | 3 | Part3
2(1)(b) | 1 | Sch2:Part1
2(1)(b) | Second | Sch2
2(1)(b) | First | Sch1
2(1)(b) | 13(4) | 13(4)
2(1)(b) | 12(3)(a) | 12(3)(a)
2(1)(a) | 2 | Sch2:Part2
2(1)(a) | Second | Sch2
2(1)(b) | 2 | Part2
2(1)(c) | 7 | 7
2(1)(c) | 31 | 31
2(1)(c) | 76 | 76
2(1)(c) | 7 | 7
2(1)(c) | 11 | 11
2(1)(c) | 1 | Sch2:Part1
2(1)(c) | Second | Sch2
2(1)(c) | 7 | 7
2(1)(c) | 12 | 12
2(3)(b) | 13(4) | 13(4)
3(3) | (1) | 3(1)
3(3)(b) | (a) | 3(3)(a)
3(4) | (2)(b) | 3(2)(b)
4(3) | (1) | 4(1)
5(2) | (3) | 5(3)
7(2) | (1)(a) | 7(1)(a)
7(2)(b) | 8 | 8
7(3) | (1)(b) | 7(1)(b)
7(4) | (1)(c) | 7(1)(c)
7(5) | (1) | 7(1)
8(1) | 7 | 7
8(2) | (1) | 8(1)
8(4) | 10 | 10
9(2) | (1)(a) | 9(1)(a)
10(1) | 9 | 9
10(2) | (1) | 10(1)
10(4) | 4 | Part4
10(4) | 5 | Part5
11(2) | (1) | 11(1)
11(2)(b) | (a) | 11(2)(a)
11(2)(b) | (c) | 11(2)(c)
12(1) | (3) | 12(3)
12(1) | 11 | 11
12(1)(a) | 13(1) | 13(1)
12(1)(b) | (2) | 12(2)
12(1)(c) | 11 | 11
12(2) | (1) | 12(1)
12(3) | (1) | 12(1)
12(3)(a) | 13 | 13
13(1) | 12(1)(a) | 12(1)(a)
13(2) | (1)(b) | 13(1)(b)
13(3) | (2) | 13(2)
13(5) | 14(1) | 14(1)
13(5) | 15(2) | 15(2)
13(5) | 12(1)(a) | 12(1)(a)
14(2)(b) | (a) | 14(2)(a)
14(3)(b) | (a) | 14(3)(a)
15(2) | (1) | 15(1)
15(3) | (2) | 15(2)
16(1) | 12 | 12
16(2) | (1) | 16(1)
16(3) | (1) | 16(1)
16(3)(a) | (1) | 16(1)
16(3)(b) | 1 | Sch3:Part1
16(3)(b) | Third | Sch3
16(4) | (1) | 16(1)
17(1)(a) | 21(1) | 21(1)
17(1)(a) | (2) | 21(2)
17(2) | (1) | 17(1)
17(3) | (2)(a) | 17(2)(a)
17(4) | (2) | 17(2)
17(4) | (1) | 17(1)
17(4)(c) | (a) | 17(4)(a)
17(4)(c) | (b) | 17(4)(b)
17(4)(c) | (a) | 17(4)(a)
18(1)(b) | 17(4) | 17(4)
18(2)(b) | 17(4) | 17(4)
19(1)(b)(i) | 18 | 18
19(1)(b)(ii) | 23 | 23
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
19(4) | (2) | 19(2)
20(1)(b) | 17(4) | 17(4)
20(1)(c) | 17(4) | 17(4)
20(1)(d) | 19 | 19
20(2) | 17(4) | 17(4)
20(3) | 17(4) | 17(4)
21(1)(a) | 16(1) | 16(1)
21(2)(a) | 11(1) | 11(1)
21(2)(b) | (1) | 21(1)
21(3) | (2) | 21(2)
21(4) | (2) | 21(2)
21(5) | (1) | 21(1)
21(5) | (2) | 21(2)
21(5) | (1) | 21(1)
22(1) | 21 | 21
22(1) | 21(1) | 21(1)
22(1) | 21(1) | 21(1)
22(1) | (2) | 21(2)
22(2) | (1) | 22(1)
23(1) | 21 | 21
23(1) | 22 | 22
23(1)(a)(i) | 21(2) | 21(2)
23(2) | (1)(a) | 23(1)(a)
23(3) | (1)(b) | 23(1)(b)
23(4) | (3)(a) | 23(3)(a)
23(6) | (1)(b) | 23(1)(b)
23(7) | (1) | 23(1)
23(7) | 21(1) | 21(1)
26(1) | 2 | Sch3:Part2
26(1) | Third | Sch3
27(1) | 32 | 32
28(1) | 32 | 32
28(2) | (1) | 28(1)
29(1)(a) | 17 | 17
29(3) | (2) | 29(2)
29(4) | (1) | 29(1)
29(4) | (2) | 29(2)
30 | 33 | 33
31 | 3 | Part5Div3
32(2)(b) | 27(2) | 27(2)
32(2)(b) | 28 | 28
32(2)(c) | 17(2)(b) | 17(2)(b)
33(2)(a) | (1)(c) | 33(1)(c)
33(2)(a) | (d) | 33(1)(d)
33(2)(b) | (1)(e) | 33(1)(e)
33(3) | (2) | 33(2)
33(3)(a) | (6) | 33(6)
33(4) | (3)(b) | 33(3)(b)
33(5) | (3)(b) | 33(3)(b)
33(7) | (6) | 33(6)
33(7) | (1)(b) | 33(1)(b)
34(1)(c) | 19(1) | 19(1)
34(1)(c) | 19(2) | 19(2)
34(1)(d) | 23 | 23
34(2) | (1) | 34(1)
34(5) | (1) | 34(1)
35 | 34 | 34
36(1) | 34 | 34
36(3) | 37 | 37
37(2) | (1) | 37(1)
38(1) | 34(5) | 34(5)
40(1) | 13 | 13
40(2) | (1) | 40(1)
41(2) | (1) | 41(1)
41(3) | (1) | 41(1)
41(4) | 10 | 10
41(4) | 32 | 32
41(4) | 33 | 33
41(5) | (4) | 41(4)
42(1) | (2) | 42(2)
42(2) | (1) | 42(1)
42(2)(b) | (3) | 42(3)
42(3) | (2)(b) | 42(2)(b)
43(2) | (1) | 43(1)
43(3) | (2) | 43(2)
44(1) | (2) | 44(2)
44(2) | (1) | 44(1)
46(1) | (2) | 46(2)
46(1)(b) | 47 | 47
46(1)(b) | 48 | 48
46(2) | (1) | 46(1)
47(1) | 46 | 46
47(2) | (1) | 47(1)
48(1) | 49 | 49
48(1) | 46 | 46
48(2) | (1) | 48(1)
48(2)(b) | (a) | 48(2)(a)
49(2) | (1) | 49(1)
49(3) | (1) | 49(1)
49(3) | (2) | 49(2)
50(1) | 48 | 48
50(1)(d)(iii) | (ii) | 50(1)(d)(ii)
50(2) | 48(1)(g) | 48(1)(g)
50(2) | 49(2)(b) | 49(2)(b)
50(3) | 48 | 48
50(3) | 49 | 49
50(4) | 48(3) | 48(3)
50(4) | 49(4) | 49(4)
50(4) | (3) | 50(3)
50(5) | (3) | 50(3)
50(5) | 48(3) | 48(3)
50(5) | 49(4) | 49(4)
50(7) | 53(b) | 53(b)
50(7)(a) | 48 | 48
50(7)(a) | 49 | 49
51(1) | 46 | 46
51(1) | 50 | 50
51(1) | 3 | Part3
51(2) | (1) | 51(1)
54(1) | 7 | 7
54(2) | 7 | 7
54(3) | 7 | 7
54(5) | 9(2) | 9(2)
55(1) | 11 | 11
55(2) | (1) | 55(1)
55(3) | (2) | 55(2)
55(3) | 15(1) | 15(1)
56(1) | 11 | 11
56(1) | 12 | 12
56(2) | (1) | 56(1)
56(2) | (3) | 56(3)
56(2) | (4) | 56(4)
56(2) | (5) | 56(5)
56(3) | (2) | 56(2)
56(4) | (2) | 56(2)
56(5) | (2) | 56(2)
56(6) | (2) | 56(2)
56(6) | (3) | 56(3)
56(6) | 15(1) | 15(1)
57(1) | 13 | 13
57(2) | (1) | 57(1)
57(3) | (2) | 57(2)
57(3) | 15(1) | 15(1)
57(4) | (2) | 57(2)
58 | 13(2) | 13(2)
58 | 14 | 14
58 | 15(2) | 15(2)
58 | 15(1) | 15(1)
59 | 17(4)(b) | 17(4)(b)
61(1) | 34(4) | 34(4)
61(2) | 39(2) | 39(2)
62(1) | 40 | 40
62(2) | 44(1) | 44(1)
63(2) | (1) | 63(1)
65(3) | (1) | 65(1)
66 | Fourth | Sch4
68(3) | (2) | 68(2)
68(5) | (2) | 68(2)
69(3) | (2) | 69(2)
69(5) | (2) | 69(2)
70(2) | (3) | 70(3)
70(2) | (1) | 70(1)
70(3) | (1) | 70(1)
73(1) | First | Sch1
73(1) | Second | Sch2
73(1) | Fourth | Sch4
73(2) | (1) | 73(1)
73(3) | (1) | 73(1)
76(2) | (1) | 76(1)
76(2) | Fifth | Sch5
77(3) | (1) | 77(1)
77(7) | (5)(b) | 77(5)(b)
77(7) | (6)(b)(i) | 77(6)(b)(i)
77(8) | (1) | 77(1)
78(3) | (1) | 78(1)
79(3) | 11 | 11
79(3) | (1) | 79(1)
79(3) | (2) | 79(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Limitation Act 1959. -/
noncomputable def toLimitationAct : Tree Ref := refs% "
20(2) | 33(2) | 33(2)
20(3) | 6(4) | 6(4)"

theorem toLimitationAct_checked : Checked provisions LimitationAct.provisions toLimitationAct .nil :=
  checked LimitationAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
45 | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
50(3)(a) | 128 | 128
50(3)(a) | 128A | 128A
50(3)(a) | 129 | 129
50(3)(a) | 131 | 131"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
68(4)(a) | 5 | Chap5
68(4)(a) | 5A | Chap5A
69(4)(a) | 5 | Chap5
69(4)(a) | 5A | Chap5A"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
68(6) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Energy Conservation Act 2012. -/
noncomputable def toEnergyConservationAct : Tree Ref := refs% "
79(1)(b) | 26C | 26C
79(3) | 27 | 27
79(3) | (c) | 27(c)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toEnergyConservationActMissing : Tree Ref := refs% "
79(1)(b) | 26C | 26C | old law on purpose
79(3) | (c) | 27(c) | old law on purpose"

theorem toEnergyConservationAct_checked : Checked provisions EnergyConservationAct.provisions toEnergyConservationAct toEnergyConservationActMissing :=
  checked EnergyConservationAct.sorted (by decide +kernel)

def counts : Counts := ⟨815, 291, 2, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLimitationAct.size + toComputerMisuseAct.size + toEvidenceAct.size + toPenalCode.size + toLimitedLiabilityPartnershipsAct.size + toEnergyConservationAct.size, toEnergyConservationActMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLimitationAct_checked
#print axioms toComputerMisuseAct_checked
#print axioms toEvidenceAct_checked
#print axioms toPenalCode_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toEnergyConservationAct_checked

end Law.CarbonPricingAct
