import Law
import Tables.VulnerableAdultsAct
import Tables.AlliedHealthProfessionsAct
import Tables.PoliceForceAct
import Tables.MentalCapacityAct
import Tables.DentalRegistrationAct
import Tables.NursesAndMidwivesAct
import Tables.PropertyTaxAct
import Tables.CriminalProcedureCode
import Tables.FamilyJusticeAct
/-! Vulnerable Adults Act 2018. 2020 Revised Edition. 351 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.VulnerableAdultsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1)(d) | 3(9) | 3(9)
2(1)(b) | 9(4)(a) | 9(4)(a)
2(1)(b) | 22(4) | 22(4)
2(1)(b) | (5) | 22(5)
2(1)(b) | (7) | 22(7)
2(1)(b) | 23(2)(a) | 23(2)(a)
2(1)(b) | (3) | 23(3)
2(1)(b) | 33 | 33
2(1)(b) | 35(7) | 35(7)
2(1)(b) | 3(5) | 3(5)
2(1)(g) | 3(4) | 3(4)
2(1)(c) | 19 | 19
2(1)(c) | 19 | 19
2(1)(c) | 3(2) | 3(2)
2(1)(a) | 3(3) | 3(3)
3(7) | (6) | 3(6)
3(9) | 27 | 27
3(9) | 28 | 28
3(9) | 29 | 29
3(11) | (12) | 3(12)
3(12) | (11) | 3(11)
3(13) | (11) | 3(11)
4(2) | (1) | 4(1)
4(3)(b) | (1) | 4(1)
5(b) | 14 | 14
5(b) | 15 | 15
6(1)(c) | (a) | 6(1)(a)
6(1)(c) | (b) | 6(1)(b)
6(1)(d) | (a) | 6(1)(a)
6(1)(d)(iii) | 7(3) | 7(3)
6(2) | (1)(d)(ii) | 6(1)(d)(ii)
6(3) | (2) | 6(2)
6(5) | (1)(d) | 6(1)(d)
6(6) | (1)(d) | 6(1)(d)
6(6)(c) | 7(4) | 7(4)
6(8)(a) | (1)(c) | 6(1)(c)
6(8)(a) | (4) | 6(4)
6(8)(b) | (1)(c) | 6(1)(c)
6(8)(b) | (4) | 6(4)
6(9) | 7 | 7
7(1) | 6 | 6
7(2) | (1) | 7(1)
7(2) | 6 | 6
7(2)(b) | (3) | 7(3)
7(3) | 6 | 6
7(3) | 6(1) | 6(1)
7(4) | (3) | 7(3)
8(1) | 6(1)(a) | 6(1)(a)
8(1) | (b) | 6(1)(b)
8(1) | (d) | 6(1)(d)
8(1) | 10 | 10
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
9(2) | (1) | 9(1)
9(2)(a) | (1) | 9(1)
9(2)(b) | (1) | 9(1)
9(3)(a) | (1) | 9(1)
9(3)(b) | (1) | 9(1)
9(4) | (2) | 9(2)
9(4) | (3) | 9(3)
9(5)(a) | (2) | 9(2)
9(5)(a) | (3) | 9(3)
9(5)(b) | (2) | 9(2)
9(6)(a) | (2) | 9(2)
10(1)(c) | (4) | 10(4)
10(2) | (1)(b) | 10(1)(b)
10(3) | (2) | 10(2)
10(4) | (1) | 10(1)
10(5) | (1) | 10(1)
11(1) | 10 | 10
11(1)(b) | 12 | 12
11(1)(b) | 14 | 14
11(1)(b) | 15 | 15
11(1)(b) | (2) | 11(2)
11(2) | 12 | 12
11(2) | 14 | 14
11(2) | 15 | 15
11(2) | (1)(b) | 11(1)(b)
11(2)(a) | 12 | 12
11(2)(b) | 12 | 12
11(3) | (2) | 11(2)
11(3) | 12 | 12
11(4) | 10 | 10
11(4)(a) | 14 | 14
11(5) | (4) | 11(4)
12(1) | (2) | 12(2)
12(1) | 14 | 14
12(1) | 15 | 15
12(2) | 14 | 14
12(2) | 15 | 15
12(2)(a)(i) | 14(1) | 14(1)
12(2)(a)(i) | 15 | 15
12(2)(a)(ii) | 14(1)(e) | 14(1)(e)
12(2)(a)(ii) | (f) | 14(1)(f)
12(2)(a)(ii) | (g) | 14(1)(g)
12(2)(a)(ii) | (h) | 14(1)(h)
12(2)(a)(ii) | 15 | 15
12(2)(a)(iii) | 14(1)(e) | 14(1)(e)
12(2)(a)(iii) | (f) | 14(1)(f)
12(2)(a)(iii) | (g) | 14(1)(g)
12(2)(a)(iii) | (h) | 14(1)(h)
12(2)(a)(iii) | 15 | 15
12(2)(b)(i) | 14(1) | 14(1)
12(2)(b)(i) | 15 | 15
12(2)(b)(ii) | 14(1)(e) | 14(1)(e)
12(2)(b)(ii) | (f) | 14(1)(f)
12(2)(b)(ii) | (g) | 14(1)(g)
12(2)(b)(ii) | (h) | 14(1)(h)
12(2)(b)(ii) | 15 | 15
12(2)(b)(iii) | 14(1)(e) | 14(1)(e)
12(2)(b)(iii) | (f) | 14(1)(f)
12(2)(b)(iii) | (g) | 14(1)(g)
12(2)(b)(iii) | (h) | 14(1)(h)
12(2)(b)(iii) | 15 | 15
12(2)(b)(iv) | 14(1)(e) | 14(1)(e)
12(2)(b)(iv) | (f) | 14(1)(f)
12(2)(b)(iv) | (g) | 14(1)(g)
12(2)(b)(iv) | (h) | 14(1)(h)
12(2)(b)(iv) | 15 | 15
13(1) | 7(3) | 7(3)
13(1) | 10(4) | 10(4)
13(1) | 11(2) | 11(2)
13(1) | 12 | 12
13(1) | 17 | 17
13(1) | 22(4) | 22(4)
13(2) | 7(3) | 7(3)
13(2) | 10(4) | 10(4)
13(2) | 11(2) | 11(2)
13(2) | 12 | 12
13(2) | 17 | 17
13(2) | 22(4) | 22(4)
13(3) | (4) | 13(4)
13(3) | 7(3) | 7(3)
13(3) | 10(4) | 10(4)
13(3) | 11(3) | 11(3)
13(3) | 14 | 14
13(3) | 15 | 15
13(4) | (3) | 13(3)
13(4)(a) | 11(3) | 11(3)
13(4)(a) | 14 | 14
13(4)(a) | 15 | 15
13(5) | 7(3) | 7(3)
13(5) | 10(4) | 10(4)
13(5) | 11(2) | 11(2)
13(5) | 12 | 12
13(5) | 17 | 17
13(5) | 22(4) | 22(4)
13(6) | 14(1)(b) | 14(1)(b)
13(6) | (j) | 14(1)(j)
13(7) | (6) | 13(6)
13(8)(b) | 14(1)(b) | 14(1)(b)
13(8)(b) | (j) | 14(1)(j)
14(1) | 12(1)(a) | 12(1)(a)
14(1)(j) | (2) | 14(2)
14(2) | (3) | 14(3)
14(2) | (1)(j) | 14(1)(j)
14(3) | (1)(j) | 14(1)(j)
14(4) | 12(1)(a) | 12(1)(a)
14(4)(d) | (c) | 14(4)(c)
14(4)(e) | (1) | 14(1)
14(5) | (4)(b) | 14(4)(b)
14(5) | (4)(d) | 14(4)(d)
14(6) | (4)(d) | 14(4)(d)
14(6) | (1) | 14(1)
14(7) | (1) | 14(1)
14(8) | (1)(e) | 14(1)(e)
14(9) | (1)(f) | 14(1)(f)
14(10) | (1)(e) | 14(1)(e)
14(10) | (f) | 14(1)(f)
14(10) | (g) | 14(1)(g)
14(10) | (h) | 14(1)(h)
14(10)(a) | (1)(e) | 14(1)(e)
14(10)(a) | (f) | 14(1)(f)
14(10)(a) | (g) | 14(1)(g)
14(10)(a) | (h) | 14(1)(h)
14(10)(b) | (1)(e) | 14(1)(e)
14(10)(b) | (f) | 14(1)(f)
14(10)(b) | (g) | 14(1)(g)
14(11) | (10) | 14(10)
14(12)(a) | (1)(a) | 14(1)(a)
14(12)(a) | (b) | 14(1)(b)
14(12)(a) | (c) | 14(1)(c)
14(12)(a) | (d) | 14(1)(d)
14(12)(a) | (i) | 14(1)(i)
14(12)(a) | (j) | 14(1)(j)
14(12)(b) | (1)(a) | 14(1)(a)
14(12)(b) | (b) | 14(1)(b)
14(12)(b) | (c) | 14(1)(c)
14(12)(b) | (d) | 14(1)(d)
14(12)(b) | (i) | 14(1)(i)
14(12)(b) | (j) | 14(1)(j)
14(13)(a) | (4)(a) | 14(4)(a)
14(13)(a) | (b) | 14(4)(b)
14(13)(a) | (e) | 14(4)(e)
14(13)(b) | (4)(c) | 14(4)(c)
14(14)(c) | (a) | 14(14)(a)
14(14)(c) | (b) | 14(14)(b)
14(14)(e) | (a) | 14(14)(a)
14(14)(e) | (d) | 14(14)(d)
15(1) | 14(1)(e) | 14(1)(e)
15(1) | (f) | 14(1)(f)
15(1) | (g) | 14(1)(g)
15(1) | (h) | 14(1)(h)
15(2)(a) | 14(1)(e) | 14(1)(e)
15(2)(a) | (f) | 14(1)(f)
15(2)(a) | (g) | 14(1)(g)
15(2)(a) | (h) | 14(1)(h)
15(4)(b) | 12 | 12
15(5) | (4) | 15(4)
15(7) | 14(7) | 14(7)
15(7) | (8) | 14(8)
15(7) | (9) | 14(9)
15(8) | (2) | 15(2)
15(9) | (8) | 15(8)
16(1) | (2) | 16(2)
16(1) | 14(10) | 14(10)
16(1) | (13)(a) | 14(13)(a)
16(1) | 15(8) | 15(8)
16(2) | 14(10) | 14(10)
16(2) | (13)(a) | 14(13)(a)
16(2) | 15(8) | 15(8)
16(3) | 14(10) | 14(10)
16(3) | (13)(a) | 14(13)(a)
16(3) | 15(8) | 15(8)
16(4) | 14 | 14
16(4) | 15 | 15
16(4)(a) | (5) | 16(5)
16(4)(a) | 14(1)(e) | 14(1)(e)
16(4)(b) | (5) | 16(5)
16(4)(b) | 14(1)(e) | 14(1)(e)
16(4)(c) | 14(1)(i) | 14(1)(i)
16(4)(d) | 14(1)(e) | 14(1)(e)
16(4)(d) | (f) | 14(1)(f)
16(4)(d) | (g) | 14(1)(g)
16(4)(d) | (4)(a) | 14(4)(a)
16(4)(d) | (b) | 14(4)(b)
16(4)(d) | (c) | 14(4)(c)
16(5) | (4)(a) | 16(4)(a)
16(5) | (b) | 16(4)(b)
16(6) | (4)(c) | 16(4)(c)
16(7)(a) | (4)(a) | 16(4)(a)
16(7)(b) | (4)(b) | 16(4)(b)
16(7)(c) | (4)(d) | 16(4)(d)
17(1) | (2) | 17(2)
17(1) | 14(1) | 14(1)
17(1) | 15 | 15
17(2) | (4) | 17(4)
17(2)(a) | 14(1)(a) | 14(1)(a)
17(2)(a) | (b) | 14(1)(b)
17(2)(b) | 14(1)(c) | 14(1)(c)
17(2)(c) | 14(1)(d) | 14(1)(d)
17(2)(d) | 14(1)(e) | 14(1)(e)
17(2)(d) | (f) | 14(1)(f)
17(2)(d) | (g) | 14(1)(g)
17(2)(d) | (h) | 14(1)(h)
17(2)(d) | 15 | 15
17(2)(d)(ii) | 12 | 12
17(2)(d)(iv) | 12 | 12
17(2)(e) | 14(1)(i) | 14(1)(i)
17(2)(f) | 14(1)(j) | 14(1)(j)
17(3) | (2) | 17(2)
17(4) | (2)(c) | 17(2)(c)
18(1)(a) | 11(1)(a) | 11(1)(a)
18(1)(b) | 14(1)(a) | 14(1)(a)
18(1)(b) | (b) | 14(1)(b)
18(2) | (1) | 18(1)
18(3) | (2)(a) | 18(2)(a)
18(4) | (3) | 18(3)
19(2) | (1) | 19(1)
20(2)(a)(ii) | 14 | 14
20(3) | (2) | 20(2)
20(4)(a) | (3)(a) | 20(3)(a)
21(c)(iii) | (i) | 21(c)(i)
21(c)(iii) | (ii) | 21(c)(ii)
22(2)(a) | (1)(a) | 22(1)(a)
22(2)(a) | (b) | 22(1)(b)
22(2)(a) | (c) | 22(1)(c)
22(2)(b) | (1)(a) | 22(1)(a)
22(2)(b) | (b) | 22(1)(b)
22(2)(b) | (c) | 22(1)(c)
22(3) | (2) | 22(2)
22(4) | (1) | 22(1)
22(4) | (2) | 22(2)
22(5) | (4) | 22(4)
22(6) | (1) | 22(1)
22(7) | (6) | 22(6)
22(7) | (1) | 22(1)
22(7) | (2) | 22(2)
22(8) | 14(2)(b)(ii) | 14(2)(b)(ii)
23(2) | (1) | 23(1)
23(3)(a) | (1) | 23(1)
23(3)(b) | (1) | 23(1)
24(1) | (2) | 24(2)
24(2) | (3) | 24(3)
25(a) | 6(7) | 6(7)
25(b) | 6 | 6
26(1)(a) | 14 | 14
26(1)(a) | 15 | 15
26(2)(a) | 14 | 14
26(2)(a) | 15 | 15
26(2)(b) | (a) | 26(2)(a)
26(2)(c) | (1) | 26(1)
26(2)(d) | (a) | 26(2)(a)
26(2)(d) | 14 | 14
26(2)(d) | 15 | 15
26(2)(e) | 14 | 14
26(2)(e) | 15 | 15
26(2)(h)(ii) | 14 | 14
26(2)(h)(ii) | 15 | 15
26(3) | (2)(c) | 26(2)(c)
26(3) | (d) | 26(2)(d)
26(3) | (e) | 26(2)(e)
26(3) | (h) | 26(2)(h)
26(4) | (3)(b) | 26(3)(b)
26(5) | (2)(a) | 26(2)(a)
26(6) | (2)(e) | 26(2)(e)
26(6) | (f) | 26(2)(f)
26(7) | (2)(g) | 26(2)(g)
26(8) | (2)(g) | 26(2)(g)
28(1) | 14(10) | 14(10)
28(1) | 15(8) | 15(8)
28(2) | (1) | 28(1)
28(6) | (5) | 28(5)
29(1) | 28 | 28
30(2) | (1)(b) | 30(1)(b)
32(1)(c) | (b) | 32(1)(b)
32(2) | (1) | 32(1)
33(2) | (1) | 33(1)
33(5) | (4) | 33(4)
37(2) | (1) | 37(1)
37(2)(e) | 28(5) | 28(5)
37(2)(e) | (6) | 28(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Allied Health Professions Act 2011. -/
noncomputable def toAlliedHealthProfessionsAct : Tree Ref := refs% "
2(1)(d) | 2 | 2"

theorem toAlliedHealthProfessionsAct_checked : Checked provisions AlliedHealthProfessionsAct.provisions toAlliedHealthProfessionsAct .nil :=
  checked AlliedHealthProfessionsAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(1)(d) | 9 | Part9"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Mental Capacity Act 2008. -/
noncomputable def toMentalCapacityAct : Tree Ref := refs% "
2(1)(b) | 2(1) | 2(1)
2(1)(b) | 2(1) | 2(1)
2(2) | 4 | 4"

theorem toMentalCapacityAct_checked : Checked provisions MentalCapacityAct.provisions toMentalCapacityAct .nil :=
  checked MentalCapacityAct.sorted (by decide +kernel)

/-- To Dental Registration Act 1999. -/
noncomputable def toDentalRegistrationAct : Tree Ref := refs% "
2(1)(c) | 14(1) | 14(1)
2(1)(c) | (2) | 14(2)"

theorem toDentalRegistrationAct_checked : Checked provisions DentalRegistrationAct.provisions toDentalRegistrationAct .nil :=
  checked DentalRegistrationAct.sorted (by decide +kernel)

/-- To Nurses and Midwives Act 1999. -/
noncomputable def toNursesAndMidwivesAct : Tree Ref := refs% "
2(1)(c) | 2 | 2"

theorem toNursesAndMidwivesAct_checked : Checked provisions NursesAndMidwivesAct.provisions toNursesAndMidwivesAct .nil :=
  checked NursesAndMidwivesAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
14(14)(e) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
28(4) | 68 | 68
28(4) | 75 | 75
28(4) | 76 | 76
29(1) | 78 | 78
29(1) | 79 | 79
29(2) | 83 | 83
30(1)(a) | 364 | 364
33(3) | 153 | 153
33(5)(a) | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Family Justice Act 2014. -/
noncomputable def toFamilyJusticeAct : Tree Ref := refs% "
36(1) | 46(1) | 46(1)"

theorem toFamilyJusticeAct_checked : Checked provisions FamilyJusticeAct.provisions toFamilyJusticeAct .nil :=
  checked FamilyJusticeAct.sorted (by decide +kernel)

def counts : Counts := ⟨521, 351, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAlliedHealthProfessionsAct.size + toPoliceForceAct.size + toMentalCapacityAct.size + toDentalRegistrationAct.size + toNursesAndMidwivesAct.size + toPropertyTaxAct.size + toCriminalProcedureCode.size + toFamilyJusticeAct.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAlliedHealthProfessionsAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toMentalCapacityAct_checked
#print axioms toDentalRegistrationAct_checked
#print axioms toNursesAndMidwivesAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toFamilyJusticeAct_checked

end Law.VulnerableAdultsAct
