import Law
import Tables.TraditionalChineseMedicinePractitionersAct
import Tables.NationalRegistrationAct
import Tables.CriminalProcedureCode
/-! Traditional Chinese Medicine Practitioners Act 2000. 2020 Revised Edition. 174 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TraditionalChineseMedicinePractitionersAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2 | 2
Sch | 37 | 37
2 | 3 | 3
2 | 16 | 16
2 | 26I(1) | 26I(1)
2 | 26H(1) | 26H(1)
2 | 28 | 28
2(e) | the Schedule | Sch
2(g) | 17 | 17
2(g) | 14(1) | 14(1)
2(c) | 12 | 12
2(c) | 14 | 14
2(c) | 14 | 14
7(1)(c) | 6 | 6
12(4) | (3) | 12(3)
12(5) | (3) | 12(3)
15(1)(a) | 14(4) | 14(4)
15(3) | (1) | 15(1)
15(3) | (2) | 15(2)
16(2) | 19 | 19
16(3) | (2) | 16(2)
17(7)(a) | 19 | 19
17(7)(a) | 26A | 26A
17(7)(b) | 26H(8)(a) | 26H(8)(a)
17(8) | (7) | 17(7)
17(9) | (8) | 17(8)
19(1)(j) | (2)(c) | 19(2)(c)
19(1)(j) | (d) | 19(2)(d)
19(1)(j) | (g) | 19(2)(g)
19(2) | (1)(e) | 19(1)(e)
19(2) | (k) | 19(1)(k)
19(2)(c) | 26B | 26B
19(2)(g) | 26B | 26B
19(2)(g)(ii) | (i) | 19(2)(g)(i)
19(3) | (1)(l) | 19(1)(l)
19(4) | (1) | 19(1)
19(4) | (2) | 19(2)
19(4)(b) | 26E(2) | 26E(2)
19(5) | (2)(d) | 19(2)(d)
19(6) | (7) | 19(7)
19(6) | 21(3) | 21(3)
19(6) | (1) | 19(1)
19(6) | (2) | 19(2)
19(6) | (3) | 19(3)
19(7) | (1) | 19(1)
19(8) | (7) | 19(7)
20(1)(a) | 19(1) | 19(1)
20(1)(b) | 19(2) | 19(2)
20(1)(b) | (3) | 19(3)
20(1)(c) | 26H(8)(a) | 26H(8)(a)
20(2) | (1) | 20(1)
20(4) | (1) | 20(1)
21(1) | 19(1) | 19(1)
21(1) | (2) | 19(2)
21(1) | (3) | 19(3)
21(3) | (1) | 21(1)
21(3) | 19(7) | 19(7)
22 | 19 | 19
22 | 21 | 21
23(1) | 19 | 19
23(1) | 26A | 26A
24(1)(b) | 14(4) | 14(4)
24(3) | (1) | 24(1)
24(3) | (2) | 24(2)
24(3) | 14(4) | 14(4)
24(4) | (1) | 24(1)
24(4) | (2) | 24(2)
24(5) | (2) | 24(2)
25 | 24 | 24
26A(1) | (2) | 26A(2)
26A(2) | (1) | 26A(1)
26A(3) | (2) | 26A(2)
26A(3)(a) | 19(1)(g) | 19(1)(g)
26A(3)(a) | (h) | 19(1)(h)
26A(3)(a) | (i) | 19(1)(i)
26A(3)(a) | (k) | 19(1)(k)
26A(3)(b) | 2 | Part4ADiv2
26B(1) | 19(1) | 19(1)
26B(2) | (1) | 26B(1)
26B(2)(b) | 19(1)(e) | 19(1)(e)
26B(2)(b) | (f) | 19(1)(f)
26B(2)(b) | (i) | 19(1)(i)
26B(2)(b) | (k) | 19(1)(k)
26B(2)(b) | (l) | 19(1)(l)
26C(1) | 26H | 26H
26C(1)(a) | 26B | 26B
26C(2) | (1) | 26C(1)
26C(4) | (3) | 26C(3)
26D(2)(a) | 26C | 26C
26D(2)(b) | 26E | 26E
26D(2)(c) | 19 | 19
26D(2)(c) | 19(1) | 19(1)
26D(2)(c) | (2) | 19(2)
26D(2)(c) | (3) | 19(3)
26D(2)(d) | 26H(1) | 26H(1)
26E(2) | (3) | 26E(3)
26E(3) | (2) | 26E(2)
26E(4)(a) | 26F | 26F
26E(5) | 19(1)(l) | 19(1)(l)
26E(5)(c) | (b) | 26E(5)(b)
26F(1) | 26E(4)(a) | 26E(4)(a)
26F(2) | (1) | 26F(1)
26F(3) | (1) | 26F(1)
26F(4) | (1) | 26F(1)
26F(5)(a) | 26E(4)(a) | 26E(4)(a)
26F(6) | (5) | 26F(5)
26F(6) | 26C | 26C
26G(1) | 26E(2) | 26E(2)
26G(1)(b)(i) | 19(1) | 19(1)
26G(1)(b)(i) | (2) | 19(2)
26G(1)(b)(i) | (3) | 19(3)
26G(2) | 26E(2) | 26E(2)
26G(2)(a) | 19(1) | 19(1)
26G(2)(a) | (2) | 19(2)
26G(2)(a) | (3) | 19(3)
26G(3) | (2)(c) | 26G(2)(c)
26G(3)(a) | (2)(c) | 26G(2)(c)
26G(3)(b) | (a) | 26G(3)(a)
26G(3)(b) | 26F | 26F
26G(4) | (3) | 26G(3)
26G(4) | (2)(a) | 26G(2)(a)
26G(4) | (b) | 26G(2)(b)
26H(1)(b) | 2 | Part4ADiv2
26H(3)(b) | 26G(2)(a) | 26G(2)(a)
26H(3)(b) | (b) | 26G(2)(b)
26H(4) | (5) | 26H(5)
26H(4) | (8) | 26H(8)
26H(6) | (5)(a) | 26H(5)(a)
26H(6)(b) | 26E | 26E
26H(6)(b) | 26F | 26F
26H(6)(b) | 26G(1)(a) | 26G(1)(a)
26H(6)(b) | (4)(b) | 26E(4)(b)
26H(7) | (5)(a) | 26H(5)(a)
26H(8) | (7) | 26H(7)
26H(9) | (8) | 26H(8)
26I(1) | 26E | 26E
26I(2) | 26E(4)(a) | 26E(4)(a)
26J(2) | 26I | 26I
26J(3)(a) | (1)(a) | 26J(1)(a)
26J(3)(b) | (1)(b) | 26J(1)(b)
26K(2) | (1) | 26K(1)
26K(3)(a) | 26E(4)(a) | 26E(4)(a)
27(2)(a) | 14 | 14
29(1)(b) | 4A | Part4A
29(2) | (4) | 29(4)
29(2) | (1) | 29(1)
29(3)(a) | (1) | 29(1)
29(3)(b) | (1)(b) | 29(1)(b)
29(3)(b) | 26F(1) | 26F(1)
29(4)(c) | (1)(b) | 29(1)(b)
29(5) | (2)(h) | 29(2)(h)
29(6) | (2)(i) | 29(2)(i)
29(7) | (2)(j) | 29(2)(j)
29(8) | (2)(k) | 29(2)(k)
29(8) | (3)(a) | 29(3)(a)
29(9) | (2)(k) | 29(2)(k)
29(9) | (3)(a) | 29(3)(a)
30(1)(d) | (c) | 30(1)(c)
30(2) | (1) | 30(1)
30(4)(a) | 29(2)(k) | 29(2)(k)
30(4)(a) | (3)(a) | 29(3)(a)
30(4)(b) | 29(2)(k) | 29(2)(k)
30(4)(b) | (3)(a) | 29(3)(a)
30(5) | 29(2)(k) | 29(2)(k)
30(5) | (3)(a) | 29(3)(a)
30(6) | (5) | 30(5)
30A(1) | 29(2)(j) | 29(2)(j)
30A(2) | 29(2)(j) | 29(2)(j)
30A(2) | (1)(c)(ii) | 30A(1)(c)(ii)
31(2) | (3) | 31(3)
36(2) | (1) | 36(1)
37 | the Schedule | Sch"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
12(5) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
30A(1)(a) | 364 | 364"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

def counts : Counts := ⟨468, 174, 0, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toNationalRegistrationAct.size + toCriminalProcedureCode.size, 0, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toCriminalProcedureCode_checked

end Law.TraditionalChineseMedicinePractitionersAct
