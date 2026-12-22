import Law
import Tables.CoOperativeSocietiesAct
import Tables.ElectronicTransactionsAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.MentalCapacityAct
import Tables.AccountingStandardsAct
import Tables.InsuranceAct
import Tables.CompaniesAct
import Tables.TrusteesAct
import Tables.ComputerMisuseAct
import Tables.CharitiesAct
/-! Co-Operative Societies Act 1979. 2020 Revised Edition. 400 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.CoOperativeSocietiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 14(2) | 14(2)
Sch | 97B(1) | 97B(1)
Sch | 4(1) | 4(1)
2(1) | 3(1) | 3(1)
2(1) | 36 | 36
2(1) | 33(1) | 33(1)
2(1) | 36(4)(b) | 36(4)(b)
2(1) | 71 | 71
2(1)(b) | 3(1) | 3(1)
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (b) | 2(1)(b)
2(1)(e) | (c) | 2(1)(c)
2(1)(e) | (d) | 2(1)(d)
2(1)(e) | 71 | 71
2(1)(e) | 66A | 66A
2(1)(e) | 66B | 66B
2(1)(e) | 39 | 39
2(1)(e) | 3(1) | 3(1)
2(1)(e) | 3(1) | 3(1)
2(1)(e) | 3(2) | 3(2)
2(1)(e) | 95 | 95
2(1)(e) | 93(2) | 93(2)
3(2) | (1) | 3(1)
4(1)(c) | (a) | 4(1)(a)
4(1)(c) | (b) | 4(1)(b)
4(2)(a) | 5 | Part5
4(3) | 5 | Part5
4(3) | (2)(b) | 4(2)(b)
5(1) | 39(1) | 39(1)
7(1)(b)(i) | 39(1) | 39(1)
9(2) | (1) | 9(1)
9(2) | (1)(a) | 9(1)(a)
9(2) | (b) | 9(1)(b)
9(2) | (c) | 9(1)(c)
9(3) | (1) | 9(1)
9(3)(c) | 39(4) | 39(4)
9A(1) | 9(4) | 9(4)
9A(4) | (3) | 9A(3)
9A(6) | (5) | 9A(5)
14(2) | the Schedule | Sch
15(7) | (6) | 15(6)
16(1) | (2) | 16(2)
16(2) | 15 | 15
16(2)(a)(i) | 15 | 15
16A(3) | (2) | 16A(2)
16A(5)(c) | 15 | 15
16A(5)(c) | 39(4) | 39(4)
16A(8)(a) | (7)(a) | 16A(7)(a)
16A(10) | (1) | 16A(1)
16A(10) | (8)(a) | 16A(8)(a)
16B(2) | (1) | 16B(1)
16BA(2) | (1) | 16BA(1)
16BA(3)(b) | (a) | 16BA(3)(a)
16BA(3)(c) | (a) | 16BA(3)(a)
16BA(3)(d)(i) | (a) | 16BA(3)(a)
16BA(7)(a) | (6) | 16BA(6)
16BA(7)(b) | 68(2) | 68(2)
16BA(8) | 67 | 67
16BA(10) | (7) | 16BA(7)
16BB(1) | 16A(5) | 16A(5)
16BB(1) | 16BA(3) | 16BA(3)
16BB(2) | 16A(5) | 16A(5)
16BB(2) | 16BA(3) | 16BA(3)
16BB(3) | 16A(5) | 16A(5)
16BB(3) | 16BA(3) | 16BA(3)
16BB(4) | 16A(5) | 16A(5)
16BB(4) | 16BA(3) | 16BA(3)
16BB(4) | (3) | 16BB(3)
16BB(5) | 16A(5) | 16A(5)
16BB(5) | 16BA(3) | 16BA(3)
16BB(6) | (5) | 16BB(5)
16BB(7) | 16A(5) | 16A(5)
16BB(7) | 16BA(3) | 16BA(3)
16C(1) | 6 | 6
16C(1) | 15 | 15
16C(1)(a) | 6(1) | 6(1)
16C(2) | (1) | 16C(1)
16C(3) | (1) | 16C(1)
17(2)(b) | (3) | 17(3)
19(2) | (1) | 19(1)
19(3) | (2) | 19(2)
25 | 24 | 24
26(1)(a) | 45 | 45
26(1)(c) | (a) | 26(1)(a)
26(1)(c) | (b) | 26(1)(b)
26(4) | (3) | 26(3)
26(5) | (1) | 26(1)
26(5) | (3) | 26(3)
29(3) | (1) | 29(1)
32A(2) | (1) | 32A(1)
32C(1) | (2) | 32C(2)
32C(2) | (1) | 32C(1)
32C(2)(a) | 83 | 83
33A(2) | 77 | 77
34(6) | (5) | 34(5)
34(7) | (9) | 34(9)
34(7) | (10) | 34(10)
34(7)(b) | (a) | 34(7)(a)
34(9) | (7) | 34(7)
34(10) | (7) | 34(7)
34(11) | (7) | 34(7)
35(7)(d) | (b) | 35(7)(b)
35(7)(d) | (c) | 35(7)(c)
35(8) | (7) | 35(7)
36(4)(b) | 33(1) | 33(1)
39(4) | (1) | 39(1)
39(4) | (2) | 39(2)
39(4) | (3) | 39(3)
39(5) | (4) | 39(4)
39(6) | (4) | 39(4)
42(4) | (1) | 42(1)
42(5) | (4) | 42(4)
43(1) | (2) | 43(2)
44(1) | 43 | 43
45(1) | (3) | 45(3)
45(3) | (1) | 45(1)
47(1) | 46 | 46
47(2) | (1) | 47(1)
51(1) | 50 | 50
53(2)(a) | (1) | 53(1)
53(5)(a) | 34(1) | 34(1)
55(3) | (2) | 55(2)
59(3) | (2) | 59(2)
59(4) | (2) | 59(2)
59(6)(b) | (1)(a) | 59(1)(a)
59(11) | (1) | 59(1)
59(12) | (11) | 59(11)
59A(2) | (1) | 59A(1)
59A(3) | (1) | 59A(1)
59A(4) | (1) | 59A(1)
59A(4)(b) | (1) | 59A(1)
59A(5) | (4) | 59A(4)
59A(6) | (1) | 59A(1)
59A(6) | (4) | 59A(4)
59A(7)(a) | (6) | 59A(6)
59A(8) | (1) | 59A(1)
59B(2) | (1)(a) | 59B(1)(a)
59B(2) | (b) | 59B(1)(b)
59B(2) | (c) | 59B(1)(c)
59B(2) | (d) | 59B(1)(d)
60(1)(b)(ii) | (2) | 60(2)
60(1)(f) | 94(1) | 94(1)
60(1)(f) | 94A(1) | 94A(1)
60(2) | (1)(b)(ii) | 60(1)(b)(ii)
60(5)(a) | 59B | 59B
60(6) | (5) | 60(5)
61(2) | (1) | 61(1)
63(2) | (3) | 63(3)
63(3) | (2) | 63(2)
63(5) | (1) | 63(1)
63(5) | (4) | 63(4)
64(2) | (1) | 64(1)
64(3) | (1) | 64(1)
64(5) | (4) | 64(4)
65A(3) | (2) | 65A(2)
65A(4) | (1) | 65A(1)
66A(3) | (2) | 66A(2)
66A(4) | (2) | 66A(2)
67(1) | (2) | 67(2)
67(2) | (1) | 67(1)
68(4)(a) | (3)(a) | 68(3)(a)
68(4)(b) | (3)(a) | 68(3)(a)
68(4)(b) | (b) | 68(3)(b)
68(5) | (3)(a) | 68(3)(a)
68(5) | (b) | 68(3)(b)
68(6) | (3)(a) | 68(3)(a)
68(6) | (b) | 68(3)(b)
68(7) | (3)(a) | 68(3)(a)
68(7) | (b) | 68(3)(b)
68(7) | (6) | 68(6)
68(8) | (6) | 68(6)
68(9) | (8) | 68(8)
69(2) | (1) | 69(1)
69(3) | 63 | 63
69(3) | (1) | 69(1)
69(3) | (2) | 69(2)
71(3) | (2)(b) | 71(2)(b)
71(4) | (2)(b) | 71(2)(b)
71(6) | (2)(a) | 71(2)(a)
73(7) | (3) | 73(3)
73(7) | (4) | 73(4)
73(7) | (5) | 73(5)
74(6)(b) | 9(1)(a) | 9(1)(a)
74(6)(b) | (b) | 9(1)(b)
74(6)(b) | (c) | 9(1)(c)
74(6)(b) | 9(3)(a) | 9(3)(a)
74(6)(b) | (f) | 9(3)(f)
74(6)(c) | (1) | 74(1)
74(6)(c) | (2) | 74(2)
74(6)(c) | (3) | 74(3)
75(6)(b) | (1) | 75(1)
75(6)(b) | (2) | 75(2)
75(6)(b) | (3) | 75(3)
75(6)(d) | (2) | 75(2)
77(3) | (2) | 77(2)
77(4)(a) | (1)(b) | 77(1)(b)
77(5) | (1)(b) | 77(1)(b)
77(5)(a) | (1)(b) | 77(1)(b)
77(5)(b) | (4) | 77(4)
77(6) | 79 | 79
77(6) | 80 | 80
77(6) | 81 | 81
79(3)(a) | (1) | 79(1)
79(4) | (1) | 79(1)
79(4) | (2) | 79(2)
79(5)(a) | (4) | 79(4)
79(6)(a) | (4)(b) | 79(4)(b)
79(6)(b) | (5) | 79(5)
79(7) | (3)(c) | 79(3)(c)
80(4)(a) | (3) | 80(3)
80(5)(a) | (3)(b) | 80(3)(b)
80(5)(b) | (4) | 80(4)
82(1) | 33A | 33A
82(1) | 79 | 79
82(1) | 80 | 80
82(2) | (1) | 82(1)
83(1) | 79 | 79
83(1) | 80 | 80
83(2)(b)(i) | 39 | 39
83(2)(c) | 9(4)(a) | 9(4)(a)
83(2)(c) | 9A | 9A
83(2)(d) | 16A(1) | 16A(1)
83(2)(d) | 16B(1) | 16B(1)
83(2)(e) | 34(1) | 34(1)
83(2)(f) | 53(1) | 53(1)
83(4) | (1) | 83(1)
83(4) | (2) | 83(2)
83(5) | (1) | 83(1)
83(5) | (2) | 83(2)
83(6) | (4) | 83(4)
84(1) | 85 | 85
84(1)(j) | 46 | 46
84(1)(j) | 47 | 47
84(2) | (1)(f) | 84(1)(f)
84(2) | (j) | 84(1)(j)
84(2) | (l) | 84(1)(l)
84(3) | (2) | 84(2)
85(d) | 84 | 84
86(1) | 85 | 85
86(2) | 84 | 84
86(2) | 85 | 85
89(1) | 83 | 83
89(3) | 88 | 88
89(3) | (2) | 89(2)
89(4) | (3) | 89(3)
89(5)(b) | 94(1) | 94(1)
89(5)(b) | 94A(1) | 94A(1)
89(6) | (3) | 89(3)
89(6) | (5) | 89(5)
90(1)(b)(ii) | (a)(ii)(A) | 90(1)(a)(ii)(A)
90(1)(b)(ii) | (B) | 90(1)(a)(ii)(B)
90(2) | (1) | 90(1)
90(4) | (1) | 90(1)
90(4) | 85 | 85
90(5) | (1) | 90(1)
90(5) | (4) | 90(4)
90(6)(a) | 33A | 33A
90(6)(b) | 79 | 79
90(6)(c) | 80 | 80
91(1)(d) | (2) | 91(2)
91(2) | (1) | 91(1)
91(2)(b) | (3) | 91(3)
91(4) | (2) | 91(2)
91(4) | (3) | 91(3)
91(5) | (3) | 91(3)
91(5) | (2)(a) | 91(2)(a)
92(1) | 91 | 91
93(3) | (2) | 93(2)
93(4) | (2) | 93(2)
93(5) | (2) | 93(2)
93A(1) | 93(2) | 93(2)
93A(1)(a) | 93(2) | 93(2)
93A(2) | (1) | 93A(1)
93A(3)(a) | (2)(b) | 93A(2)(b)
93A(3)(b) | 68(2) | 68(2)
93A(4) | 67 | 67
93A(5) | (1) | 93A(1)
93A(6) | (3) | 93A(3)
93B(3) | (2) | 93B(2)
94(2) | (1) | 94(1)
94(3) | (1) | 94(1)
94(4) | (1) | 94(1)
94(5) | (1)(b) | 94(1)(b)
94(5) | (1)(c) | 94(1)(c)
94(6) | (1)(b) | 94(1)(b)
94(6) | (1)(c) | 94(1)(c)
94(8) | (1) | 94(1)
94(8)(b) | (1) | 94(1)
94(9) | (8) | 94(8)
94(10) | (3) | 94(3)
94(10) | (9) | 94(9)
94(10) | (1) | 94(1)
94(10) | (2) | 94(2)
94(10) | (8) | 94(8)
94(11) | (10) | 94(10)
94(11) | (1) | 94(1)
94(11) | (2) | 94(2)
94(11) | (8) | 94(8)
94(11) | (1) | 94(1)
94(11) | (2) | 94(2)
94(11) | (8) | 94(8)
94(12) | (11) | 94(11)
94(13) | (1) | 94(1)
94(13) | (2) | 94(2)
94(13) | (8) | 94(8)
94(13) | (12) | 94(12)
94(13)(a) | (1) | 94(1)
94(13)(a) | (3) | 94(3)
94(13)(b) | (2) | 94(2)
94(13)(b) | (3) | 94(3)
94(13)(c) | (8) | 94(8)
94(13)(c) | (9) | 94(9)
94(13)(d) | (1) | 94(1)
94(13)(d) | (2) | 94(2)
94(13)(d) | (8) | 94(8)
94(13)(d) | (10) | 94(10)
94(13)(d) | (1) | 94(1)
94(13)(d) | (2) | 94(2)
94(13)(d) | (12) | 94(12)
94(13)(d) | (12) | 94(12)
94(14) | (13) | 94(13)
94(15)(a) | (11) | 94(11)
94(16)(a) | (13) | 94(13)
94(17) | (1) | 94(1)
94A(2) | (1) | 94A(1)
94A(3) | (1) | 94A(1)
94A(4) | (1) | 94A(1)
94A(5) | (1)(b) | 94A(1)(b)
94A(6) | (1)(b) | 94A(1)(b)
94A(8) | (1) | 94A(1)
94A(8)(b) | (1) | 94A(1)
94A(9) | (8) | 94A(8)
94A(10) | (3) | 94A(3)
94A(10) | (9) | 94A(9)
94A(10) | (1) | 94A(1)
94A(10) | (2) | 94A(2)
94A(10) | (8) | 94A(8)
94A(11) | (10) | 94A(10)
94A(11) | (1) | 94A(1)
94A(11) | (2) | 94A(2)
94A(11) | (8) | 94A(8)
94A(11) | (1) | 94A(1)
94A(11) | (2) | 94A(2)
94A(11) | (8) | 94A(8)
94A(12) | (11) | 94A(11)
94A(13) | (1) | 94A(1)
94A(13) | (2) | 94A(2)
94A(13) | (8) | 94A(8)
94A(13) | (12) | 94A(12)
94A(13)(a) | (1) | 94A(1)
94A(13)(a) | (3) | 94A(3)
94A(13)(b) | (2) | 94A(2)
94A(13)(b) | (3) | 94A(3)
94A(13)(c) | (8) | 94A(8)
94A(13)(c) | (9) | 94A(9)
94A(13)(d) | (1) | 94A(1)
94A(13)(d) | (2) | 94A(2)
94A(13)(d) | (8) | 94A(8)
94A(13)(d) | (10) | 94A(10)
94A(13)(d) | (1) | 94A(1)
94A(13)(d) | (2) | 94A(2)
94A(13)(d) | (12) | 94A(12)
94A(13)(d) | (12) | 94A(12)
94A(14) | (13) | 94A(13)
94A(15)(a) | (11) | 94A(11)
94A(16)(a) | (13) | 94A(13)
94A(17) | (1) | 94A(1)
95(2) | (1) | 95(1)
95(2)(c) | 34(7) | 34(7)
95(3) | (1) | 95(1)
95A(2) | (1) | 95A(1)
95A(2) | (1) | 95A(1)
95A(3) | (1) | 95A(1)
97B(1) | the Schedule | Sch
97B(2) | (1) | 97B(1)
97C(2) | (1) | 97C(1)
97C(3) | (1) | 97C(1)
97C(4)(c) | (1) | 97C(1)
98(2) | (1) | 98(1)
99(2) | (1) | 99(1)
100(2) | 16A | 16A
100A(2) | (1) | 100A(1)
100D(2) | (1) | 100D(1)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(e) | 2(1) | 2(1)
64(9)(b) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
26(7)(a) | 2(1) | 2(1)
26(7)(b) | 4 | 4
42(5)(a) | 2(1) | 2(1)
42(5)(b) | 4 | 4"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Accounting Standards Act 2007. -/
noncomputable def toAccountingStandardsAct : Tree Ref := refs% "
34(7)(a) | 3 | Part3"

theorem toAccountingStandardsAct_checked : Checked provisions AccountingStandardsAct.provisions toAccountingStandardsAct .nil :=
  checked AccountingStandardsAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
45(4) | First | Sch1
45(4) | 131 | 131"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
64(9) | 4(1) | 4(1)
64(9)(a) | 4(1) | 4(1)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
69(3) | 3A | 3A"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- To Computer Misuse Act 1993. -/
noncomputable def toComputerMisuseAct : Tree Ref := refs% "
77(6) | 2(1) | 2(1)"

theorem toComputerMisuseAct_checked : Checked provisions ComputerMisuseAct.provisions toComputerMisuseAct .nil :=
  checked ComputerMisuseAct.sorted (by decide +kernel)

/-- To Charities Act 1994. -/
noncomputable def toCharitiesAct : Tree Ref := refs% "
89(7) | 2(1) | 2(1)"

theorem toCharitiesAct_checked : Checked provisions CharitiesAct.provisions toCharitiesAct .nil :=
  checked CharitiesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
39(6) | 1 | amendingAct
39(6) | the Schedule | amendingAct"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1223, 398, 0, 2, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toElectronicTransactionsAct.size + toLimitedLiabilityPartnershipsAct.size + toMentalCapacityAct.size + toAccountingStandardsAct.size + toInsuranceAct.size + toCompaniesAct.size + toTrusteesAct.size + toComputerMisuseAct.size + toCharitiesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toAccountingStandardsAct_checked
#print axioms toInsuranceAct_checked
#print axioms toCompaniesAct_checked
#print axioms toTrusteesAct_checked
#print axioms toComputerMisuseAct_checked
#print axioms toCharitiesAct_checked

end Law.CoOperativeSocietiesAct
