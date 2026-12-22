import Law
import Tables.EmploymentOfForeignManpowerAct
import Tables.RegistrationOfCriminalsAct
import Tables.ImmigrationAct
import Tables.NationalRegistrationAct
import Tables.CompaniesAct
import Tables.BusinessNamesRegistrationAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.CriminalProcedureCode
import Tables.EmploymentAct
/-! Employment of Foreign Manpower Act 1990. 2020 Revised Edition. 197 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.EmploymentOfForeignManpowerAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2A | 2A
2 | 25H | 25H
2(e) | (a) | 2(a)
2(e) | (e) | 2(e)
2(e) | 3 | 3
2(e) | 7(5)(d) | 7(5)(d)
2(b) | 3 | 3
2(b) | 7(3) | 7(3)
2(b) | 11 | 11
2(a) | 9(1) | 9(1)
2(a) | 25(1) | 25(1)
2(a) | (2) | 25(2)
2(a) | (3) | 25(3)
2(a) | (4) | 25(4)
2(a) | 25A(2) | 25A(2)
2(c) | 25F | 25F
2(c) | (a) | 2(a)
2(c) | (b) | 2(b)
2(b) | 7 | 7
2(b) | 12 | 12
2(b) | 7 | 7
2A(1) | the Schedule | Sch
2A(2) | the Schedule | Sch
3(2) | (4) | 3(4)
3A | 3 | 3
5(4) | (1) | 5(1)
5(5) | (4) | 5(4)
5(6) | (1) | 5(1)
5(7) | (2) | 5(2)
5(8) | (3) | 5(3)
5(9)(a) | (6) | 5(6)
5(9)(a) | (6) | 5(6)
5(9)(b) | (1) | 5(1)
6A(3) | (2) | 6A(2)
6A(4) | (3)(a) | 6A(3)(a)
6A(4) | (5) | 6A(5)
6A(5) | (4) | 6A(4)
6A(6) | (1) | 6A(1)
6A(8) | (6) | 6A(6)
6A(8) | (6) | 6A(6)
6A(9) | (1) | 6A(1)
7(2) | (1) | 7(1)
7(3) | (2) | 7(2)
7(7) | (5)(a) | 7(5)(a)
7(7) | (6) | 7(6)
7(7)(a) | 29(2)(c) | 29(2)(c)
7(7)(b) | 29(2)(c) | 29(2)(c)
7(8) | (5)(d) | 7(5)(d)
7(9) | (8)(b) | 7(8)(b)
7(9)(d) | (a) | 7(9)(a)
7(9)(f) | (c) | 7(9)(c)
7(9)(f)(ii) | (i) | 7(9)(f)(i)
7(9)(f)(ii) | (ii) | 7(9)(f)(ii)
7(10) | (2) | 7(2)
7(10) | (4) | 7(4)
7(10) | (5) | 7(5)
7(12) | (11) | 7(11)
8(1) | 7 | 7
9(1) | 7(5) | 7(5)
9(3) | (1) | 9(1)
9(4) | (2) | 9(2)
9(5) | (1) | 9(1)
9(6) | (1) | 9(1)
10(2) | (1) | 10(1)
10(3)(a) | (2) | 10(2)
10(3)(a) | (2) | 10(2)
10(3)(b) | (1) | 10(1)
11(3) | (1) | 11(1)
11(5) | (4) | 11(4)
11(6)(a) | (1) | 11(1)
11(6)(b) | (4) | 11(4)
13(3) | (2) | 13(2)
14(2)(a) | (1) | 14(1)
14(2)(b) | (1) | 14(1)
15(1) | 7 | 7
15(1)(b) | (2) | 15(2)
15(2) | (1) | 15(1)
17(1)(c) | (a) | 17(1)(a)
17(1)(c) | (b) | 17(1)(b)
17(2) | (1) | 17(1)
17(2) | 18 | 18
17(4) | (3) | 17(3)
17(4) | 18 | 18
18(3) | (2) | 18(2)
20(2) | (1) | 20(1)
21(1)(a) | 5(6) | 5(6)
21(1)(a) | (7) | 5(7)
21(1)(a) | (8) | 5(8)
21(1)(a) | 10(2) | 10(2)
21(1)(a) | 22(1)(a) | 22(1)(a)
21(1)(a) | (c) | 22(1)(c)
21(1)(a) | (d) | 22(1)(d)
21(1)(a) | (e) | 22(1)(e)
21(1)(a) | (f) | 22(1)(f)
21(1)(a) | (2) | 22(2)
21(1)(a) | (3) | 22(3)
21(1)(a) | (4) | 22(4)
21(1)(a) | 22A(2) | 22A(2)
21(1)(a) | 22B(1) | 22B(1)
21(1)(b) | (a) | 21(1)(a)
21(2) | (1)(a) | 21(1)(a)
21(2) | 20 | 20
21(3) | (4) | 21(4)
21G(1) | 16(1)(c) | 16(1)(c)
21G(1) | (d) | 16(1)(d)
21G(1) | (h) | 16(1)(h)
21G(1) | 21E | 21E
21G(2) | 16(1)(c) | 16(1)(c)
21G(2) | (d) | 16(1)(d)
21G(2) | (h) | 16(1)(h)
21G(2) | 21E | 21E
21G(2) | (1)(b)(ii) | 21G(1)(b)(ii)
22(1)(b) | 13(4) | 13(4)
22(1)(c) | 16 | 16
22(1)(c) | 21 | 21
22(1)(c) | 21A | 21A
22(1)(c) | 21B | 21B
22(1)(c) | 21C | 21C
22(1)(c) | 21E | 21E
22(1)(c) | 21F | 21F
22(1)(g) | 13(1) | 13(1)
22(1)(g) | (2) | 13(2)
22(1)(g) | (3) | 13(3)
22(1)(g) | 14 | 14
22(1)(g) | 17(1) | 17(1)
22(1)(g) | (3) | 17(3)
22(1)(h) | (a) | 22(1)(a)
22(1)(h) | (b) | 22(1)(b)
22(1)(i) | (d) | 22(1)(d)
22(1)(i) | (e) | 22(1)(e)
22(1)(j) | (g) | 22(1)(g)
22(2)(a) | (1)(d) | 22(1)(d)
22(4)(a) | (3) | 22(3)
22A(2) | (1) | 22A(1)
22A(3)(a) | 25(6) | 25(6)
22A(3)(b) | 25(6)(a) | 25(6)(a)
22B(2)(a) | (1) | 22B(1)
22B(3) | (2) | 22B(2)
23(2) | 5(1) | 5(1)
23A(1) | 22A(2) | 22A(2)
23A(1) | 22B(1) | 22B(1)
23A(1)(a) | 22A(2) | 22A(2)
23A(1)(b) | 22B(1) | 22B(1)
23A(2) | (1) | 23A(1)
23A(3) | (1) | 23A(1)
23A(4)(a) | (1) | 23A(1)
23A(4)(b) | (b) | 23A(4)(b)
23A(5) | (1) | 23A(1)
25(4)(a) | (6) | 25(6)
25(4)(b) | (6) | 25(6)
25(5) | (1) | 25(1)
25(6) | (4) | 25(4)
25(6)(e) | 11(1) | 11(1)
25A(2) | (1) | 25A(1)
25B(2) | (1) | 25B(1)
25C(2) | (1) | 25C(1)
25C(6)(b) | 25B | 25B
25C(7) | (6) | 25C(6)
25C(8) | (6) | 25C(6)
25D(1) | 25C(6)(a) | 25C(6)(a)
25E(2) | (1) | 25E(1)
25G(1) | 25C(8) | 25C(8)
25G(2) | 25C(8) | 25C(8)
25G(3) | 25C(8) | 25C(8)
25G(4) | 25C(8) | 25C(8)
25G(5) | 25C(8) | 25C(8)
25G(6) | (5) | 25G(5)
25H(1) | 25G | 25G
25H(5) | 25C(8) | 25C(8)
27(2) | 20 | 20
29(2) | (1) | 29(1)
29(2)(f) | (d) | 29(2)(d)
29(2)(g) | 21(5) | 21(5)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
2A(2)(b) | 13A | 13A"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Immigration Act 1959. -/
noncomputable def toImmigrationAct : Tree Ref := refs% "
7(2)(a)(ii) | 8 | 8"

theorem toImmigrationAct_checked : Checked provisions ImmigrationAct.provisions toImmigrationAct .nil :=
  checked ImmigrationAct.sorted (by decide +kernel)

/-- To National Registration Act 1965. -/
noncomputable def toNationalRegistrationAct : Tree Ref := refs% "
17(1)(a) | 10 | 10"

theorem toNationalRegistrationAct_checked : Checked provisions NationalRegistrationAct.provisions toNationalRegistrationAct .nil :=
  checked NationalRegistrationAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
17(1)(b) | 143 | 143"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Business Names Registration Act 2014. -/
noncomputable def toBusinessNamesRegistrationAct : Tree Ref := refs% "
17(1)(b) | 20 | 20"

theorem toBusinessNamesRegistrationAct_checked : Checked provisions BusinessNamesRegistrationAct.provisions toBusinessNamesRegistrationAct .nil :=
  checked BusinessNamesRegistrationAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
17(1)(b) | 32 | 32
18(2)(c) | 4(1) | 4(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
21G(1)(a) | 364(1) | 364(1)
22B(2)(b) | 325(1) | 325(1)
22B(2)(b) | 330(1) | 330(1)
22B(3) | 325(1) | 325(1)
22B(3) | 330(1) | 330(1)
23A(2)(b) | 359 | 359
23A(3) | 319 | 319
24 | 151 | 151
24 | 153 | 153"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Employment Act 1968. -/
noncomputable def toEmploymentAct : Tree Ref := refs% "
22A(3)(c) | 26 | 26
22A(3)(c) | 32 | 32
22A(3)(d) | 26 | 26
22A(3)(d) | 32 | 32"

theorem toEmploymentAct_checked : Checked provisions EmploymentAct.provisions toEmploymentAct .nil :=
  checked EmploymentAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
5(9)(a) | 5(1) | notHeld
6A(8) | 6A(1) | notHeld
10(3)(a) | 10(1) | notHeld
10(3)(a) | 10(1) | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨470, 193, 0, 4, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfCriminalsAct.size + toImmigrationAct.size + toNationalRegistrationAct.size + toCompaniesAct.size + toBusinessNamesRegistrationAct.size + toLimitedLiabilityPartnershipsAct.size + toCriminalProcedureCode.size + toEmploymentAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toImmigrationAct_checked
#print axioms toNationalRegistrationAct_checked
#print axioms toCompaniesAct_checked
#print axioms toBusinessNamesRegistrationAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toEmploymentAct_checked

end Law.EmploymentOfForeignManpowerAct
