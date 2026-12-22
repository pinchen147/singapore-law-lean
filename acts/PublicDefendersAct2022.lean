import Law
import Tables.PublicDefendersAct2022
import Tables.GamblingControlAct2022
import Tables.CriminalProcedureCode
import Tables.LegalProfessionAct
import Tables.EvidenceAct
import Tables.SingaporeAcademyOfLawAct
/-! Public Defenders Act 2022. Act 23 of 2022. 186 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicDefendersAct2022

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 8(2) | 8(2)
Sch | (3) | 8(3)
2(1) | 4 | 4
2(1) | 4(1)(a) | 4(1)(a)
2(1) | (b) | 4(1)(b)
2(1) | 3(1) | 3(1)
2(1)(b) | 8(2) | 8(2)
2(1)(b) | 12 | 12
2(1)(b) | 8(1) | 8(1)
2(1)(b) | 12(8) | 12(8)
2(1)(b) | 3(6) | 3(6)
3(4) | (6) | 3(6)
3(5) | (6) | 3(6)
3(6)(b) | (a) | 3(6)(a)
3(8)(b) | (6)(b) | 3(6)(b)
4(3)(b) | (1)(a) | 4(1)(a)
4(3)(b) | (b) | 4(1)(b)
4(4) | (1) | 4(1)
4(4) | 5(1) | 5(1)
4(5)(b) | 12(1)(c)(ii) | 12(1)(c)(ii)
5(1)(a) | 4(1)(b) | 4(1)(b)
5(2) | (1) | 5(1)
6(1) | (2) | 6(2)
6(1) | 25 | 25
6(1) | 4(1)(a) | 4(1)(a)
6(1) | (b) | 4(1)(b)
7(1) | (2) | 7(2)
7(1)(b) | 4(1)(a) | 4(1)(a)
7(1)(b) | 4(5) | 4(5)
7(1)(c) | 12(1)(c)(ii) | 12(1)(c)(ii)
7(1)(c) | 12(1)(c) | 12(1)(c)
7(1)(c) | 20 | 20
7(1)(c) | 4(5) | 4(5)
7(1)(d) | 12(9) | 12(9)
7(1)(d) | 12(7)(b) | 12(7)(b)
7(2) | (1) | 7(1)
7(3) | (1) | 7(1)
8(1) | 12(8) | 12(8)
8(1)(b) | (a) | 8(1)(a)
8(2) | (1) | 8(1)
8(2)(a) | the Schedule | Sch
8(2)(b) | the Schedule | Sch
8(3) | the Schedule | Sch
8(4) | (3) | 8(3)
8(5) | (3) | 8(3)
9(1) | 10 | 10
9(3) | (4) | 9(4)
9(3) | 12 | 12
9(3) | 20 | 20
9(4) | (3) | 9(3)
10(2) | (1) | 10(1)
10(3)(c) | (4) | 10(4)
10(4) | (3) | 10(3)
10(5) | (3) | 10(3)
11(1)(d) | 4 | 4
11(1)(d) | 4(1)(a) | 4(1)(a)
11(2) | (1)(a) | 11(1)(a)
11(2) | (b) | 11(1)(b)
11(2) | (c) | 11(1)(c)
12(1)(b)(i) | 8(1)(a) | 8(1)(a)
12(1)(b)(ii) | 8(1)(b) | 8(1)(b)
12(1)(c)(i)(B) | 8(1)(a) | 8(1)(a)
12(1)(c)(i)(C) | 8(1)(b) | 8(1)(b)
12(1)(c)(ii) | 4 | 4
12(1)(c)(ii) | (i)(A) | 12(1)(c)(i)(A)
12(1)(c)(ii) | (B) | 12(1)(c)(i)(B)
12(1)(c)(ii) | (C) | 12(1)(c)(i)(C)
12(2) | (1)(d) | 12(1)(d)
12(2)(e)(ii) | 4 | 4
12(3) | (2)(d) | 12(2)(d)
12(4) | (1) | 12(1)
12(4)(b) | (1)(b) | 12(1)(b)
12(4)(c) | (1)(a) | 12(1)(a)
12(4)(c) | (c) | 12(1)(c)
12(4)(c) | (d) | 12(1)(d)
12(5) | (1) | 12(1)
12(5) | (1)(a) | 12(1)(a)
12(5) | (b) | 12(1)(b)
12(5) | (c) | 12(1)(c)
12(5) | (d) | 12(1)(d)
12(6) | (5) | 12(5)
12(6) | (1) | 12(1)
12(7)(b) | (1) | 12(1)
12(7)(b) | (4) | 12(4)
12(8) | 8(1) | 8(1)
12(8) | (1) | 12(1)
12(8) | (4) | 12(4)
12(8) | (7) | 12(7)
12(8)(a) | (1)(b)(i) | 12(1)(b)(i)
12(8)(b) | (a) | 12(8)(a)
12(9) | (7)(b) | 12(7)(b)
12(10) | (9) | 12(9)
12(10)(b) | (7)(b) | 12(7)(b)
12(11) | (9) | 12(9)
13(1)(b) | 4 | 4
16(2) | 13 | 13
16(2)(b) | (a) | 16(2)(a)
17(2) | (1) | 17(1)
18(2) | (3) | 18(3)
18(3) | (2) | 18(2)
18(3) | 4 | 4
19(1) | (2) | 19(2)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
20(1)(a) | 12(1)(b)(i) | 12(1)(b)(i)
20(1)(b) | (b) | 20(1)(b)
20(2) | 12 | 12
20(2) | (1) | 20(1)
20(3) | (1) | 20(1)
22(2) | (1) | 22(1)
22(2) | (1)(a)(ii) | 22(1)(a)(ii)
22(2)(b) | (a) | 22(2)(a)
22(3) | (1) | 22(1)
22(3) | 12(5) | 12(5)
22(4) | (1) | 22(1)
22(5) | (4) | 22(4)
22(5) | 4(5) | 4(5)
22(5) | (1)(a)(ii) | 22(1)(a)(ii)
22(5) | (b)(ii) | 22(1)(b)(ii)
25(2) | (1) | 25(1)
25(2)(a) | 4(1)(a) | 4(1)(a)
25(2)(a) | 4(1)(a) | 4(1)(a)
25(2)(a) | (b) | 4(1)(b)
25(5) | 24 | 24
26 | 3 | 3
27(1)(b) | 3(8)(b) | 3(8)(b)
27(2) | 3(6) | 3(6)
27(3)(b) | 3 | 3
27(3)(b) | 3(6) | 3(6)
28(1) | 3 | 3
28(1) | 3(6) | 3(6)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Gambling Control Act 2022. -/
noncomputable def toGamblingControlAct2022 : Tree Ref := refs% "
Sch:(d)(i) | 139(a) | 139(a)
Sch:(d)(iii) | 139(b) | 139(b)
Sch:(d)(vii) | 139(c) | 139(c)"

theorem toGamblingControlAct2022_checked : Checked provisions GamblingControlAct2022.provisions toGamblingControlAct2022 .nil :=
  checked GamblingControlAct2022.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
Sch:(e) | 11(10) | 11(10)
Sch:(2) | (b) | 2(1)(b)
Sch:(2) | 2(1) | 2(1)
2(1) | 20 | Part20
2(1)(a) | 1B | Part20Div1B
2(1)(a) | 2 | Part20Div2
2(1)(a) | 3 | Part20Div3
2(1)(a) | 4 | Part20Div4
2(1)(a) | 20 | Part20
2(1)(b) | 5 | Part20Div5
2(1)(b) | 20 | Part20
12(3)(b) | 2(1) | 2(1)
24(a) | 428A | 428A
24(a) | 428A(3) | 428A(3)
24(b) | 428A(15) | 428A(15)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Legal Profession Act 1966. -/
noncomputable def toLegalProfessionAct : Tree Ref := refs% "
3(3)(a) | 2(1) | 2(1)
27(1) | 29(2) | 29(2)
27(2) | 34(1) | 34(1)
27(2) | (ca) | 34(1)(ca)
27(3) | 82 | 82
27(3)(a) | (c) | 82(1)(c)
27(3)(a) | (1) | 82(1)
27(3)(b) | (2) | 82(2)
27(4) | 82A | 82A
27(4)(a) | (1) | 82A(1)
27(4)(b) | (2) | 82A(2)
27(4)(c) | (3) | 82A(3)
27(4)(d) | (4) | 82A(4)
27(4)(d) | (5) | 82A(5)
27(4)(d) | (6A) | 82A(6A)
27(4)(d) | (8) | 82A(8)
27(4)(d) | (9) | 82A(9)
27(4)(d) | (10) | 82A(10)
27(4)(d) | (12)(a) | 82A(12)(a)
27(4)(e) | (10) | 82A(10)
27(5) | 94A(3) | 94A(3)
27(6) | 98A(1) | 98A(1)"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toLegalProfessionActMissing : Tree Ref := refs% "
27(3)(a) | (c) | 82(1)(c) | text being amended"

theorem toLegalProfessionAct_checked : Checked provisions LegalProfessionAct.provisions toLegalProfessionAct toLegalProfessionActMissing :=
  checked LegalProfessionAct.sorted (by decide +kernel)

/-- To Evidence Act 1893. -/
noncomputable def toEvidenceAct : Tree Ref := refs% "
26 | 3 | 3
26 | (6) | 3(6)
26 | 23 | 23
26 | 128 | 128
26 | 130 | 130
26 | 131 | 131"

theorem toEvidenceAct_checked : Checked provisions EvidenceAct.provisions toEvidenceAct .nil :=
  checked EvidenceAct.sorted (by decide +kernel)

/-- To Singapore Academy of Law Act 1988. -/
noncomputable def toSingaporeAcademyOfLawAct : Tree Ref := refs% "
28(1) | 2 | 2
28(2) | 14 | 14
28(2) | (b) | 14(b)
28(3) | 16(1) | 16(1)
28(3)(a) | (b) | 16(1)(b)
28(3)(b) | (b) | 16(1)(b)"

theorem toSingaporeAcademyOfLawAct_checked : Checked provisions SingaporeAcademyOfLawAct.provisions toSingaporeAcademyOfLawAct .nil :=
  checked SingaporeAcademyOfLawAct.sorted (by decide +kernel)

/-- Not settled by the words as printed, so not looked up. -/
noncomputable def unclear : Tree Aside := aside% "
27(1)(a) | (e) | quotedText
27(1)(b) | (f) | quotedText"

theorem unclear_placed : Placed provisions unclear := placed (by decide +kernel)

def counts : Counts := ⟨329, 184, 1, 0, 2⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toGamblingControlAct2022.size + toCriminalProcedureCode.size + toLegalProfessionAct.size + toEvidenceAct.size + toSingaporeAcademyOfLawAct.size, toLegalProfessionActMissing.size, 0, unclear.size⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toGamblingControlAct2022_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toLegalProfessionAct_checked
#print axioms toEvidenceAct_checked
#print axioms toSingaporeAcademyOfLawAct_checked

end Law.PublicDefendersAct2022
