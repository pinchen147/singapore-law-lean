import Law
import Tables.HumanBiomedicalResearchAct
import Tables.InfectiousDiseasesAct
import Tables.MentalCapacityAct
import Tables.HumanOrganTransplantAct
import Tables.HumanCloningAndOtherProhibitedPracticesAct
import Tables.CriminalProcedureCode
import Tables.InquiriesAct
import Tables.LimitedLiabilityPartnershipsAct
/-! Human Biomedical Research Act 2015. 2020 Revised Edition. 292 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.HumanBiomedicalResearchAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 62(1) | 62(1)
Sch1:4(2) | (1) | Sch1:4(1)
Sch2 | 3(4) | 3(4)
Sch2 | 62(1) | 62(1)
Sch3 | 2 | 2
Sch3 | 30(1) | 30(1)
Sch3 | 62(1) | 62(1)
Sch3 | 3 | Sch4:3
Sch3 | Fourth | Sch4
Sch3:1 | 2(a)(i) | Sch4:2(a)(i)
Sch3:1 | (iii) | Sch4:2(a)(iii)
Sch3:1 | Fourth | Sch4
Sch3:2(a) | 2(a)(i) | Sch4:2(a)(i)
Sch3:2(a) | (iii) | Sch4:2(a)(iii)
Sch3:2(a) | Fourth | Sch4
Sch4 | 2 | 2
Sch4 | 31(1) | 31(1)
Sch4 | 62(1) | 62(1)
Sch4 | 1 | Sch3:1
Sch4 | Third | Sch3
Sch4:2(e) | (b) | Sch4:2(b)
Sch4:2(e) | (c) | Sch4:2(c)
Sch4:2(e) | (d) | Sch4:2(d)
Sch4:3 | Third | Sch3
Sch5 | 13(1) | 13(1)
Sch5 | 17(1)(f) | 17(1)(f)
Sch5 | 62(1) | 62(1)
Sch5:6(e)(ii) | 6 | 6
Sch5:6(g)(ii) | 6 | 6
Sch5:6(h) | (a) | Sch5:6(a)
Sch5:6(h) | (e) | Sch5:6(e)
Sch5:7 | 6 | Sch5:6
2 | 3 | Part3
2 | 4(2) | 4(2)
2 | 3 | 3
2(b) | 3 | 3
2(b) | First | Sch1
2(b) | 15 | 15
2(b) | 16 | 16
2(b) | Third | Sch3
2(b) | Fourth | Sch4
3(1) | (2) | 3(2)
3(1) | (3) | 3(3)
3(1) | (4) | 3(4)
3(3)(e) | (c) | 3(3)(c)
3(3)(e) | (d) | 3(3)(d)
3(4) | (2) | 3(2)
3(4) | (3) | 3(3)
3(4) | Second | Sch2
4(7) | (6) | 4(6)
6(b) | 7 | 7
6(b) | 8 | 8
6(b) | 9 | 9
6(b) | 10 | 10
6(b) | 11 | 11
6(c) | 12 | 12
7(2) | (1) | 7(1)
7(2)(b) | (1)(b)(i) | 7(1)(b)(i)
7(2)(b) | (iv) | 7(1)(b)(iv)
7(2)(b) | (1)(b)(i) | 7(1)(b)(i)
7(2)(b) | (iv) | 7(1)(b)(iv)
7(2)(c) | (1)(b)(i) | 7(1)(b)(i)
7(2)(c) | (iv) | 7(1)(b)(iv)
7(2)(c) | (1) | 7(1)
8(1)(b) | 13 | 13
8(2) | (1) | 8(1)
8(2) | (1) | 8(1)
9(2) | (1) | 9(1)
9(2)(b) | (1)(b)(i) | 9(1)(b)(i)
9(2)(b) | (iv) | 9(1)(b)(iv)
9(2)(b) | (1)(b)(i) | 9(1)(b)(i)
9(2)(b) | (iv) | 9(1)(b)(iv)
9(2)(c) | (1)(b)(i) | 9(1)(b)(i)
9(2)(c) | (iv) | 9(1)(b)(iv)
9(2)(c) | (1) | 9(1)
9(3) | (1) | 9(1)
9(3) | (2) | 9(2)
9(3) | 37(3) | 37(3)
10(2) | (1) | 10(1)
10(3) | (1)(b) | 10(1)(b)
10(3) | (c) | 10(1)(c)
10(3) | (2) | 10(2)
10(3) | 37(3) | 37(3)
11(2) | (1)(c) | 11(1)(c)
11(2) | (g) | 11(1)(g)
11(2) | (1) | 11(1)
12(1)(n) | 14 | 14
12(2)(c) | 37(3) | 37(3)
12(2)(f) | 14 | 14
12(4) | (3) | 12(3)
13(1)(a) | 1 | Sch5:Part1
13(1)(a) | Fifth | Sch5
13(1)(b) | 2 | Sch5:Part2
13(1)(b) | Fifth | Sch5
13(1)(c) | 3 | Sch5:Part3
13(1)(c) | Fifth | Sch5
13(2) | 8 | 8
13(2) | 10 | 10
13(3)(a) | (1) | 13(1)
13(3)(b) | (1) | 13(1)
13(3)(b) | (2) | 13(2)
13(3)(b) | 29 | 29
13(3)(b) | 39 | 39
13(4) | (1) | 13(1)
13(4) | (2) | 13(2)
13(5) | (1) | 13(1)
13(5) | (2) | 13(2)
14(3) | (1) | 14(1)
14(3) | (2)(b) | 14(2)(b)
15(4)(a) | 16 | 16
15(5) | (4) | 15(4)
15(6) | (4)(a) | 15(4)(a)
15(6) | (b) | 15(4)(b)
15(7) | (4) | 15(4)
16(2) | 15 | 15
16(3) | (2) | 16(2)
16(3) | 15 | 15
17(1)(f) | 3 | Sch5:Part3
17(1)(f) | Fifth | Sch5
17(2) | (1) | 17(1)
18(1) | 63 | 63
18(5)(b) | 19(1) | 19(1)
19(1) | 63 | 63
21(2) | (1) | 21(1)
21(3) | (1) | 21(1)
21(4) | (2) | 21(2)
22(2)(a) | (1) | 22(1)
22(2)(b)(i) | (a) | 22(2)(a)
22(2)(b)(ii) | 17(2) | 17(2)
22(2)(c) | 3 | Part3
22(2)(d) | 3 | Part3
22(3)(d) | (b) | 22(3)(b)
22(3)(d) | (c) | 22(3)(c)
22(6) | (1) | 22(1)
22(6) | (2) | 22(2)
22(6) | (3) | 22(3)
22(6) | (4) | 22(4)
23(1)(b) | 24(1) | 24(1)
23(1)(c) | 17(1) | 17(1)
23(1)(c) | 17(2) | 17(2)
23(2)(f)(ii) | (c) | 23(2)(c)
23(4) | (2)(b) | 23(2)(b)
23(6) | (1)(a) | 23(1)(a)
23(6) | (b) | 23(1)(b)
23(7) | (1)(c) | 23(1)(c)
23(8) | (3) | 23(3)
24(1) | 23(1) | 23(1)
24(2)(a) | (1)(a) | 24(1)(a)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
24(4) | (2) | 24(2)
25 | 3 | Part3
26(2) | (1)(c) | 26(1)(c)
27(2) | (1) | 27(1)
27(3) | 28 | 28
28(1)(b) | 27(3) | 27(3)
28(2) | (1) | 28(1)
28(2)(a) | 3 | Part3
28(3) | (2) | 28(2)
29(1)(a) | 3 | Part3
29(3) | (1) | 29(1)
29(3) | (2) | 29(2)
30(1) | Third | Sch3
30(2) | (1) | 30(1)
31(1) | Fourth | Sch4
31(2) | (1) | 31(1)
31(2) | (1) | 31(1)
31(2)(e) | 3 | Part3
31(3)(a)(i) | 3 | Part3
31(3)(a)(ii) | 13(2) | 13(2)
31(4) | (1) | 31(1)
31(4) | (3) | 31(3)
32(1) | (4) | 32(4)
32(1) | (5) | 32(5)
32(2) | (1) | 32(1)
32(3)(e) | (d) | 32(3)(d)
32(4) | (1) | 32(1)
32(4) | (3) | 32(3)
32(5) | (1) | 32(1)
32(5) | (3) | 32(3)
32(6) | 33 | 33
33(3) | (1) | 33(1)
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(3) | (2) | 34(2)
34(4) | (1) | 34(1)
34(4) | (2) | 34(2)
34(5) | (1) | 34(1)
35(1)(b) | 36 | 36
35(2)(e)(ii) | (c) | 35(2)(c)
35(2)(g) | (f) | 35(2)(f)
35(2)(g) | 27(3) | 27(3)
35(4) | (2)(b) | 35(2)(b)
35(6) | (1) | 35(1)
35(7) | (3) | 35(3)
36(1) | 35(1) | 35(1)
36(2)(a) | (1)(a) | 36(1)(a)
36(3) | (1) | 36(1)
36(3) | (2) | 36(2)
36(4) | (2) | 36(2)
37(3) | (2) | 37(2)
37(5)(c) | (a) | 37(5)(a)
37(5)(c) | (b) | 37(5)(b)
37(8) | (4) | 37(4)
37(8) | (5) | 37(5)
37(8) | (6) | 37(6)
37(8) | (7) | 37(7)
39(3) | (1) | 39(1)
39(3) | (2) | 39(2)
40(1)(e) | (a) | 40(1)(a)
40(1)(e) | (b) | 40(1)(b)
40(1)(e) | (c) | 40(1)(c)
40(1)(e) | (d) | 40(1)(d)
40(2) | (1) | 40(1)
41(1) | 40 | 40
41(2) | 40 | 40
41(3) | 40 | 40
42(1)(b)(ii) | 40 | 40
42(4) | (1) | 42(1)
42(4) | (2) | 42(2)
42(4) | (3) | 42(3)
43(2) | (1) | 43(1)
44(1) | 43(1) | 43(1)
44(2) | (1) | 44(1)
44(4) | (1) | 44(1)
45(1)(b) | 42 | 42
45(2) | (1) | 45(1)
45(3) | 4(6) | 4(6)
45(5) | (4) | 45(4)
45(6)(b) | (5)(c)(i) | 45(5)(c)(i)
45(6)(c) | (5)(c)(ii) | 45(5)(c)(ii)
45(7) | (1) | 45(1)
45(10) | (9) | 45(9)
46(1) | 45 | 45
46(2) | 45 | 45
46(2) | (1)(c)(ii) | 46(1)(c)(ii)
47(1) | (3) | 47(3)
47(3)(b) | (a) | 47(3)(a)
48(b) | 40 | 40
49(2) | (1) | 49(1)
52(2) | (1) | 52(1)
54(1)(a) | 43 | 43
54(1)(b) | 43 | 43
54(2) | 43 | 43
54(3) | (1) | 54(1)
54(3) | (2) | 54(2)
54(3) | (1) | 54(1)
54(4) | (1) | 54(1)
54(4) | (2) | 54(2)
54(4)(b) | (1) | 54(1)
54(4)(b) | (2) | 54(2)
54(5) | (3) | 54(3)
54(5) | (4) | 54(4)
54(8) | (7) | 54(7)
54(10) | (7) | 54(7)
55(1) | 54(1) | 54(1)
55(1) | (2) | 54(2)
55(1) | 54 | 54
55(1) | 54(1) | 54(1)
55(1) | (2) | 54(2)
56(1) | (2) | 56(2)
57(2) | (1) | 57(1)
57(2) | 5 | 5
58(1) | (2) | 58(2)
58(1)(a) | 54 | 54
58(1)(b) | 55(1) | 55(1)
58(1)(c) | 55 | 55
58(1)(c) | 57 | 57
58(1)(c) | 54 | 54
58(1)(c) | 55 | 55
58(2) | (1) | 58(1)
59(5) | (1) | 59(1)
62(1) | First | Sch1
62(1) | Second | Sch2
62(1) | Third | Sch3
62(1) | Fourth | Sch4
62(1) | Fifth | Sch5
62(2) | (1) | 62(1)
63(2) | (1) | 63(1)
64(1) | 30 | 30
64(2) | (1) | 64(1)
64(2) | 63 | 63
64(3)(b) | 27(3) | 27(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
Sch2:3 | 59A | 59A"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
2 | 4 | 4"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Human Organ Transplant Act 1987. -/
noncomputable def toHumanOrganTransplantAct : Tree Ref := refs% "
32(6)(a) | 13 | 13
32(6)(a) | 14 | 14"

theorem toHumanOrganTransplantAct_checked : Checked provisions HumanOrganTransplantAct.provisions toHumanOrganTransplantAct .nil :=
  checked HumanOrganTransplantAct.sorted (by decide +kernel)

/-- To Human Cloning and Other Prohibited Practices Act 2004. -/
noncomputable def toHumanCloningAndOtherProhibitedPracticesAct : Tree Ref := refs% "
32(6)(b) | 13 | 13"

theorem toHumanCloningAndOtherProhibitedPracticesAct_checked : Checked provisions HumanCloningAndOtherProhibitedPracticesAct.provisions toHumanCloningAndOtherProhibitedPracticesAct .nil :=
  checked HumanCloningAndOtherProhibitedPracticesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
46(1)(a) | 364(1) | 364(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Inquiries Act 2007. -/
noncomputable def toInquiriesAct : Tree Ref := refs% "
48 | 9(1) | 9(1)"

theorem toInquiriesAct_checked : Checked provisions InquiriesAct.provisions toInquiriesAct .nil :=
  checked InquiriesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
52(5) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

def counts : Counts := ⟨837, 292, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toInfectiousDiseasesAct.size + toMentalCapacityAct.size + toHumanOrganTransplantAct.size + toHumanCloningAndOtherProhibitedPracticesAct.size + toCriminalProcedureCode.size + toInquiriesAct.size + toLimitedLiabilityPartnershipsAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toInfectiousDiseasesAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toHumanOrganTransplantAct_checked
#print axioms toHumanCloningAndOtherProhibitedPracticesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toInquiriesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked

end Law.HumanBiomedicalResearchAct
