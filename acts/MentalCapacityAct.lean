import Law
import Tables.MentalCapacityAct
import Tables.ElectronicTransactionsAct
import Tables.WillsAct
import Tables.TrusteesAct
import Tables.HumanBiomedicalResearchAct
import Tables.InsuranceAct
import Tables.CentralProvidentFundAct
import Tables.HumanOrganTransplantAct
import Tables.MedicalTherapyEducationAndResearchAct
import Tables.FamilyJusticeAct
import Tables.NationalRegistrationAct
/-! Mental Capacity Act 2008. 2020 Revised Edition. 311 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MentalCapacityAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 11(2) | 11(2)
Sch1 | (3) | 11(3)
Sch1 | 12(6) | 12(6)
Sch1 | (7) | 12(7)
Sch1 | 16(1) | 16(1)
Sch1 | 45 | 45
Sch1:1(1)(a) | 3 | Sch1:3
Sch1:1(1)(b) | 2 | Sch1:2
Sch1:2(1)(a) | 1(1)(a) | Sch1:1(1)(a)
Sch1:2(1)(b)(i) | (a) | Sch1:2(1)(a)
Sch1:2(1)(c)(i) | (a) | Sch1:2(1)(a)
Sch1:2(1)(c)(ii) | 3 | 3
Sch1:4(5) | 8 | Sch1:8
Sch1:4(5) | 10 | Sch1:10
Sch1:4(5) | (1) | Sch1:4(1)
Sch1:4(5) | (2) | Sch1:4(2)
Sch1:4(5) | (3) | Sch1:4(3)
Sch1:5 | 4(2)(a) | Sch1:4(2)(a)
Sch1:6(1) | 4(2)(b) | Sch1:4(2)(b)
Sch1:6(2) | 4(2)(c) | Sch1:4(2)(c)
Sch1:7 | 5 | Sch1:5
Sch1:7 | 6 | Sch1:6
Sch1:8(1) | 4 | Sch1:4
Sch1:8(2) | (3) | Sch1:8(3)
Sch1:8(2) | 18(1) | 18(1)
Sch1:9(1) | (2) | Sch1:9(2)
Sch1:10(1) | (2) | Sch1:10(2)
Sch1:10(1)(a) | 5 | Sch1:5
Sch1:10(1)(a) | 6(2)(b) | Sch1:6(2)(b)
Sch1:10(1)(b) | 15(3) | 15(3)
Sch1:10(1)(b) | (5)(a) | 15(5)(a)
Sch1:10(1)(b) | (d) | 15(5)(d)
Sch1:10(3) | (4) | Sch1:10(4)
Sch1:10(3)(a) | 5 | Sch1:5
Sch1:10(3)(a) | 6(2)(b) | Sch1:6(2)(b)
Sch1:11(1)(a) | 6 | Sch1:6
Sch1:13(2) | (1) | Sch1:13(1)
Sch1:14(1)(b) | 15(5)(a) | 15(5)(a)
Sch1:14(1)(b) | (d) | 15(5)(d)
Sch1:15(a) | 17(2)(a) | 17(2)(a)
Sch1:15(b) | 17(2)(b) | 17(2)(b)
Sch1:15(c) | 17(4)(b) | 17(4)(b)
Sch1:15(c) | (c) | 17(4)(c)
Sch1:16(1) | (2) | Sch1:16(2)
Sch1:16(1) | 18(1) | 18(1)
Sch1:17(b) | 13 | Sch1:13
Sch1:18 | 15 | 15
Sch1:21 | 16(2)(a) | Sch1:16(2)(a)
Sch1:22(1) | 18 | Sch1:18
Sch1:22(1) | 19 | Sch1:19
Sch1:22(1) | 20 | Sch1:20
Sch1:22(1) | 21 | Sch1:21
Sch1:22(1)(b) | 13 | Sch1:13
Sch1:23 | 18 | Sch1:18
Sch1:23 | 19 | Sch1:19
Sch1:23 | 20 | Sch1:20
Sch1:23 | 21 | Sch1:21
Sch2 | 23(4) | 23(4)
Sch2 | (5) | 23(5)
Sch2 | 45 | 45
Sch2:1 | 2 | Sch2:2
Sch2:1 | 3 | Sch2:3
Sch2:1 | 4 | Sch2:4
Sch2:1 | 23 | 23
Sch2:3(1) | (2) | Sch2:3(2)
Sch2:3(1) | 20 | 20
Sch2:4(1) | 3 | Sch2:3
Sch2:4(2)(b) | 3 | Sch2:3
Sch2:4(4) | (3) | Sch2:4(3)
Sch2:4(4)(b)(ii) | (5) | Sch2:4(5)
Sch2:4(5) | (4)(b)(ii) | Sch2:4(4)(b)(ii)
Sch2:5(1) | 23 | 23
Sch2:5(2) | (1) | Sch2:5(1)
Sch2:6(1) | 23 | 23
Sch2:6(2) | (1) | Sch2:6(1)
Sch2:7(1) | (2) | Sch2:7(2)
Sch2:7(3) | (2) | Sch2:7(2)
Sch2:8(1) | (2) | Sch2:8(2)
Sch2:8(1) | (3) | Sch2:8(3)
Sch2:8(1)(a) | 23 | 23
Sch2:8(4)(a) | 23 | 23
Sch2:8(5) | (1) | Sch2:8(1)
Sch2:8(5) | (4) | Sch2:8(4)
Sch2:8(6) | (1) | Sch2:8(1)
Sch2:8(6) | (2) | Sch2:8(2)
Sch2:8(6) | (3) | Sch2:8(3)
Sch2:9(1) | (2) | Sch2:9(2)
Sch2:9(3) | (2) | Sch2:9(2)
Sch2:9(3) | 8(1) | Sch2:8(1)
Sch2:9(3) | (2) | Sch2:8(2)
Sch2:9(3) | (3) | Sch2:8(3)
Sch2:9(4) | (2) | Sch2:9(2)
Sch2:9(5) | (2) | Sch2:9(2)
Sch3 | 45 | 45
Sch3 | 47 | 47
Sch3:1(2)(a) | 24(1) | 24(1)
Sch3:1(2)(b) | (a) | Sch3:1(2)(a)
Sch3:1(3) | 20(8) | 20(8)
Sch3:1(4) | 25(1) | 25(1)
Sch3:1(5)(b) | 19 | 19
Sch3:1(5)(b) | 24 | 24
Sch3:1(6) | 19 | 19
Sch3:1(6) | 24 | 24
Sch3:2(2) | 19 | 19
Sch3:2(2) | 25 | 25
Sch3:2(2)(b) | 20(7) | 20(7)
Sch3:2(3) | (1) | Sch3:2(1)
Sch3:2(3) | 1 | Sch3:1
Sch3:3(1) | 20 | 20
Sch3:3(1) | 25 | 25
Sch3:3(2) | (1) | Sch3:3(1)
Sch3:5 | 1 | Sch3:1
2(1) | 20(2)(b) | 20(2)(b)
2(1) | 11(1) | 11(1)
2(1) | 11 | 11
2(1)(b) | 30(1) | 30(1)
2(1)(b) | 30(1A) | 30(1A)
4(5) | 21 | 21
5(1) | 4 | 4
6(2) | (3) | 6(3)
6(2) | (9) | 6(9)
6(9)(d) | (8) | 6(8)
6(10) | (1) | 6(1)
6(10) | (9) | 6(9)
6(11) | (1) | 6(1)
6(11) | (9) | 6(9)
6(12) | (2) | 6(2)
8(1) | 7 | 7
8(5) | 7 | 7
9(2) | (1) | 9(1)
10(1) | 7 | 7
10(1) | 9 | 9
10(3) | (1) | 10(1)
10(3) | (2) | 10(2)
11(2)(a) | 12 | 12
11(2)(b) | (1) | 11(1)
11(2)(b) | First | Sch1
11(3)(b) | 12 | 12
11(3)(b) | First | Sch1
11(4)(a) | 3 | 3
12(3) | (4) | 12(4)
12(3) | (7) | 12(7)
12(6) | (1) | 12(1)
12(6) | (2) | 12(2)
12(6) | I | Sch1:PartI
12(6) | II | Sch1:PartII
12(6) | First | Sch1
12(7) | (1) | 12(1)
12(7) | (2) | 12(2)
12(7) | I | Sch1:PartI
12(7) | II | Sch1:PartII
12(7) | First | Sch1
12(8)(b) | (9) | 12(9)
12(8)(b) | 15(5)(a) | 15(5)(a)
12(8)(b) | (d) | 15(5)(d)
13(6) | (8) | 13(8)
13(7) | (6) | 13(6)
14(1) | (2) | 14(2)
14(1) | (3) | 14(3)
14(3)(b) | 6(7) | 6(7)
14(4) | (3) | 14(3)
14(4) | 11(4) | 11(4)
15(4) | (5) | 15(5)
15(4)(b) | (6) | 15(6)
15(5)(b) | (7) | 15(7)
15(5)(c) | (8) | 15(8)
15(6) | (4)(b) | 15(4)(b)
16(1)(a) | First | Sch1
16(5) | (4) | 16(4)
17(1) | 18 | 18
17(3) | (4) | 17(4)
17(4)(c) | (3)(c) | 17(3)(c)
17(5) | (4)(b) | 17(4)(b)
17(6) | (4)(b) | 17(4)(b)
18(4) | 14(3) | 14(3)
19(2) | (1)(c) | 19(1)(c)
20(3) | 3 | 3
20(4) | 6 | 6
20(5) | 25 | 25
20(5) | (2) | 20(2)
20(6) | 6 | 6
21(1) | (2) | 21(2)
21(1) | 20 | 20
21(2) | 20 | 20
22(1) | 20 | 20
22(1)(d) | (3) | 22(3)
22(2) | (1) | 22(1)
22(2)(a) | 25 | 25
22(3) | (1)(d) | 22(1)(d)
23(1) | 20 | 20
23(2) | 20(3) | 20(3)
23(2) | (1)(b) | 23(1)(b)
23(2) | (h) | 23(1)(h)
23(2) | 6(7) | 6(7)
23(3) | (1)(k) | 23(1)(k)
23(4) | Second | Sch2
23(5) | 20(7) | 20(7)
23(5) | 6 | Sch2:6
23(5) | Second | Sch2
23(6) | (1) | 23(1)
23(6) | 25 | 25
24(6) | 21 | 21
24(8) | (1)(a)(i) | 24(1)(a)(i)
24(8) | (b)(i) | 24(1)(b)(i)
24(9) | (1)(a)(ii) | 24(1)(a)(ii)
24(9) | (iii) | 24(1)(a)(iii)
24(9) | (b)(ii) | 24(1)(b)(ii)
25(2) | 20(5) | 20(5)
25(5) | 3 | 3
25A(6) | (5) | 25A(5)
25A(7) | (6) | 25A(6)
25A(8) | (6) | 25A(6)
30(1B) | (3) | 30(3)
30(1B) | (4) | 30(4)
30(6) | (5) | 30(5)
30(7) | (6) | 30(6)
30(8) | (5) | 30(5)
30(8) | (6) | 30(6)
31(1)(i) | 10 | 10
31(2) | (1)(c) | 31(1)(c)
31(2) | (h) | 31(1)(h)
31(2) | (i) | 31(1)(i)
31(4) | (3)(b) | 31(3)(b)
32(1)(c) | (a) | 32(1)(a)
32(1)(c) | (b) | 32(1)(b)
32(2) | (1) | 32(1)
32(3) | (1)(b)(ii) | 32(1)(b)(ii)
32(5) | (4) | 32(4)
32(6) | (1) | 32(1)
32(7) | (1) | 32(1)
32(10) | (11) | 32(11)
32(11) | (10) | 32(10)
33(2) | (1) | 33(1)
33(3) | (1) | 33(1)
33(3) | (1) | 33(1)
33(4) | (1) | 33(1)
34(c) | 33 | 33
36A(1) | 36 | 36
36A(1) | (2) | 36A(2)
36A(2)(b) | 38(1)(a) | 38(1)(a)
36A(2)(b) | (b) | 38(1)(b)
36A(2)(b) | (c) | 38(1)(c)
36A(3) | (1) | 36A(1)
39(2) | (1) | 39(1)
40(4) | (3) | 40(3)
42(1) | (2) | 42(2)
42(4) | (3)(c) | 42(3)(c)
42(6) | (7) | 42(7)
42(7) | (6) | 42(6)
42(8) | (7) | 42(7)
42(8)(a) | (6) | 42(6)
42(8)(b) | (6) | 42(6)
43(2) | (1) | 43(1)
43(3) | (2) | 43(2)
43(4)(a) | (1) | 43(1)
43(4)(b) | (1) | 43(1)
43A(1) | (2) | 43A(2)
43A(2) | (1)(a) | 43A(1)(a)
45 | First | Sch1
45 | Second | Sch2
45 | Third | Sch3
46(2) | (1) | 46(1)
47 | Third | Sch3"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
Sch1:1(2) | 2 | Part2"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Wills Act 1838. -/
noncomputable def toWillsAct : Tree Ref := refs% "
Sch2:4(2)(a) | 6 | 6"

theorem toWillsAct_checked : Checked provisions WillsAct.provisions toWillsAct .nil :=
  checked WillsAct.sorted (by decide +kernel)

/-- To Trustees Act 1967. -/
noncomputable def toTrusteesAct : Tree Ref := refs% "
Sch2:5(2) | 5 | Part5"

theorem toTrusteesAct_checked : Checked provisions TrusteesAct.provisions toTrusteesAct .nil :=
  checked TrusteesAct.sorted (by decide +kernel)

/-- To Human Biomedical Research Act 2015. -/
noncomputable def toHumanBiomedicalResearchAct : Tree Ref := refs% "
6(6)(a) | 3 | Part3"

theorem toHumanBiomedicalResearchAct_checked : Checked provisions HumanBiomedicalResearchAct.provisions toHumanBiomedicalResearchAct .nil :=
  checked HumanBiomedicalResearchAct.sorted (by decide +kernel)

/-- To Insurance Act 1966. -/
noncomputable def toInsuranceAct : Tree Ref := refs% "
13(9)(a) | 132(2) | 132(2)
13(9)(a) | 133(2) | 133(2)
13(9)(b) | 132(2) | 132(2)
13(9)(b) | 133(2) | 133(2)
13(9)(b) | 132(7) | 132(7)
13(9)(b) | 133(4) | 133(4)
23(1)(i) | 132(2) | 132(2)
23(1)(i) | 133(2) | 133(2)
23(1)(j) | 132(2) | 132(2)
23(1)(j) | 133(2) | 133(2)
23(1)(j) | 132(7) | 132(7)
23(1)(j) | 133(4) | 133(4)
25(3)(b) | 132(2) | 132(2)
25(3)(b) | 133(2) | 133(2)
25(3)(c) | 132(2) | 132(2)
25(3)(c) | 133(2) | 133(2)
25(3)(c) | 132(7) | 132(7)
25(3)(c) | 133(4) | 133(4)"

theorem toInsuranceAct_checked : Checked provisions InsuranceAct.provisions toInsuranceAct .nil :=
  checked InsuranceAct.sorted (by decide +kernel)

/-- To Central Provident Fund Act 1953. -/
noncomputable def toCentralProvidentFundAct : Tree Ref := refs% "
13(9A)(a) | 15(6A) | 15(6A)
13(9A)(a) | 25(1) | 25(1)
13(9A)(a) | 25(1) | 25(1)
13(9A)(b) | 25(1) | 25(1)
23(1)(l) | 15(6A) | 15(6A)
23(1)(l) | 25(1) | 25(1)
23(1)(l) | 25(1) | 25(1)
23(1)(m) | 25(1) | 25(1)
25(3)(e) | 15(6A) | 15(6A)
25(3)(e) | 25(1) | 25(1)
25(3)(e) | 25(1) | 25(1)
25(3)(f) | 25(1) | 25(1)"

theorem toCentralProvidentFundAct_checked : Checked provisions CentralProvidentFundAct.provisions toCentralProvidentFundAct .nil :=
  checked CentralProvidentFundAct.sorted (by decide +kernel)

/-- To Human Organ Transplant Act 1987. -/
noncomputable def toHumanOrganTransplantAct : Tree Ref := refs% "
26(i) | 8 | 8"

theorem toHumanOrganTransplantAct_checked : Checked provisions HumanOrganTransplantAct.provisions toHumanOrganTransplantAct .nil :=
  checked HumanOrganTransplantAct.sorted (by decide +kernel)

/-- To Medical (Therapy, Education and Research) Act 1972. -/
noncomputable def toMedicalTherapyEducationAndResearchAct : Tree Ref := refs% "
26(k) | 3 | 3
26(k) | 9 | 9"

theorem toMedicalTherapyEducationAndResearchAct_checked : Checked provisions MedicalTherapyEducationAndResearchAct.provisions toMedicalTherapyEducationAndResearchAct .nil :=
  checked MedicalTherapyEducationAndResearchAct.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
39(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
43A(2) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch3:1(1) | 9 | notHeld
Sch3:2(1) | I | notHeld
Sch3:2(1) | I | notHeld
Sch3:3(1) | I | notHeld
13(8)(a) | 2 | treaty
25(3)(g)(i) | 2 | treaty
26(j) | 3 | treaty
26(j) | 7 | treaty
47 | I | notHeld"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨900, 302, 0, 9, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toElectronicTransactionsAct.size + toWillsAct.size + toTrusteesAct.size + toHumanBiomedicalResearchAct.size + toInsuranceAct.size + toCentralProvidentFundAct.size + toHumanOrganTransplantAct.size + toMedicalTherapyEducationAndResearchAct.size + toFamilyJusticeAct.size + toNationalRegistrationAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toWillsAct_checked
#print axioms toTrusteesAct_checked
#print axioms toHumanBiomedicalResearchAct_checked
#print axioms toInsuranceAct_checked
#print axioms toCentralProvidentFundAct_checked
#print axioms toHumanOrganTransplantAct_checked
#print axioms toMedicalTherapyEducationAndResearchAct_checked
#print axioms toFamilyJusticeAct_checked
#print axioms toNationalRegistrationAct_checked

end Law.MentalCapacityAct
