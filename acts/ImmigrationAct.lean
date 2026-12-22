import Law
import Tables.ImmigrationAct
import Tables.EmploymentOfForeignManpowerAct
import Tables.MerchantShippingAct
import Tables.ElectronicTransactionsAct
import Tables.CriminalProcedureCode
import Tables.MaritimeAndPortAuthorityOfSingaporeAct
import Tables.HighCourtAdmiraltyJurisdictionAct
import Tables.HousingAndDevelopmentAct
import Tables.EnlistmentAct
import Tables.PenalCode
import Tables.RegistrationOfCriminalsAct
/-! Immigration Act 1959. 2020 Revised Edition. 391 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.ImmigrationAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch | 2(1) | 2(1)
Sch | 61A | 61A
2(c) | 5 | 5
2(c) | 5 | 5
2(c) | 55 | 55
2(c) | 3 | 3
2(c) | 26 | 26
2(c) | 25A | 25A
2(d) | 10 | 10
2(d) | 5 | 5
2(d) | 3 | 3
2(b) | the Schedule | Sch
2(b) | 8 | 8
2(b) | 11 | 11
2(b) | 2A | Part2A
3(2) | 4 | 4
4(2) | (1) | 4(1)
5(1A) | (1) | 5(1)
5(3A) | (3) | 5(3)
5(5) | (2) | 5(2)
5(5) | (4) | 5(4)
5(6) | (1A) | 5(1A)
5(6) | (3A) | 5(3A)
5(6) | (1) | 5(1)
5(7) | (6) | 5(6)
5A(1) | (2) | 5A(2)
5A(1)(b)(ii) | 9B | 9B
5A(3) | (1) | 5A(1)
5A(4) | (1) | 5A(1)
5B(3) | (1) | 5B(1)
5B(3) | (2) | 5B(2)
5B(4) | (3) | 5B(3)
5B(5) | (4) | 5B(4)
6(1)(a) | 10 | 10
6(1)(a) | 11 | 11
6(1)(b) | 12 | 12
6(1)(d) | 56 | 56
6(2) | 56 | 56
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
6(3)(a) | (1) | 6(1)
6(3)(b) | (2) | 6(2)
6(4) | (1) | 6(1)
6(4) | (1)(c) | 6(1)(c)
6A(2) | (1) | 6A(1)
6A(3) | (1) | 6A(1)
6A(4) | (3) | 6A(3)
6A(5) | (1) | 6A(1)
6A(5) | (4) | 6A(4)
6A(6) | (5) | 6A(5)
8(1) | (3) | 8(3)
8(2) | 56 | 56
8(2)(a) | (3)(o) | 8(3)(o)
8(3)(c) | 29(1) | 29(1)
8(3)(o) | 9 | 9
8(5) | 56 | 56
8(7) | 24 | 24
8(7) | 25 | 25
8(7) | 25A | 25A
8(7) | 26 | 26
9(1A) | (1)(a) | 9(1)(a)
9(2) | (1) | 9(1)
9(3) | (1)(a) | 9(1)(a)
9(4) | (1) | 9(1)
9(5) | (1) | 9(1)
9(6) | (5) | 9(5)
9(6) | (1) | 9(1)
9A(2) | (1) | 9A(1)
9B(1) | (2) | 9B(2)
9B(2) | (1) | 9B(1)
9C(2) | 5(2) | 5(2)
9C(2) | 55 | 55
10(2) | (1) | 10(1)
10(3)(a) | (2) | 10(2)
10(3)(b) | (2) | 10(2)
10(3A) | (3)(b) | 10(3)(b)
10(4) | (3)(b) | 10(3)(b)
11(2) | (3) | 11(3)
11(2) | (1) | 11(1)
11(3)(a) | (2) | 11(2)
11(3)(b) | (2) | 11(2)
11(4) | (3)(b) | 11(3)(b)
11(5) | (3)(b) | 11(3)(b)
11A(1) | (4) | 11A(4)
11A(3) | (2) | 11A(2)
11A(4) | (2) | 11A(2)
11A(4) | (1) | 11A(1)
11A(4)(b) | (5) | 11A(5)
11A(5) | (4)(b) | 11A(4)(b)
11A(6) | (1) | 11A(1)
11A(6) | (4)(b) | 11A(4)(b)
13 | 12 | 12
14(1) | 12 | 12
14(2) | 24 | 24
14(2) | 25 | 25
14(2) | 25A | 25A
14(2) | 26 | 26
14(5) | (2) | 14(2)
14(5) | (3) | 14(3)
14(5) | (4) | 14(4)
14(5) | (4) | 14(4)
15(1) | 14(4) | 14(4)
15(2) | 62 | 62
16(2) | (1) | 16(1)
17(2) | (4) | 17(4)
18(2) | (1) | 18(1)
18A(2) | (1) | 18A(1)
18B(3) | (1) | 18B(1)
18B(3) | (2) | 18B(2)
19(2) | (1) | 19(1)
19(2) | (1) | 19(1)
20(1) | 19(1)(a) | 19(1)(a)
20(1) | (b) | 19(1)(b)
20(1) | (c) | 19(1)(c)
20(1) | (d) | 19(1)(d)
21(1) | 19 | 19
21(2) | (1) | 21(1)
22(1) | 22A(4) | 22A(4)
22(3) | (1) | 22(1)
22(3) | (2) | 22(2)
22(3) | (1)(d) | 22(1)(d)
22(4) | (1)(f) | 22(1)(f)
22(5) | (1)(c) | 22(1)(c)
22A(2) | (1) | 22A(1)
22A(3) | (1) | 22A(1)
22A(4) | 22(1)(a) | 22(1)(a)
22A(4) | (2)(a) | 22(2)(a)
22A(4) | (b) | 22(2)(b)
23(1) | 23AA(4) | 23AA(4)
23(2) | (1) | 23(1)
23(2) | (1)(e) | 23(1)(e)
23(3) | (1)(f) | 23(1)(f)
23(4) | (1)(c) | 23(1)(c)
23A(1) | 23B(4) | 23B(4)
23A(3) | (1) | 23A(1)
23A(3) | (2) | 23A(2)
23A(3) | (1)(c) | 23A(1)(c)
23A(4) | (1)(d) | 23A(1)(d)
23A(5) | (1)(a) | 23A(1)(a)
23AA(2) | (1) | 23AA(1)
23AA(3) | (1) | 23AA(1)
23AA(4) | 23(1)(a) | 23(1)(a)
23AA(4) | (b) | 23(1)(b)
23AA(4) | (c) | 23(1)(c)
23B(2) | (1) | 23B(1)
23B(3) | (1) | 23B(1)
23B(4) | 23A(1)(a) | 23A(1)(a)
23B(4) | (2)(a) | 23A(2)(a)
23B(4) | (b) | 23A(2)(b)
24(4)(a) | (1) | 24(1)
24(4)(c) | (3) | 24(3)
24(4)(c) | (1) | 24(1)
24(6) | (3) | 24(3)
24(6) | (5) | 24(5)
25(4)(a) | (1) | 25(1)
25(4)(c) | (2) | 25(2)
25(4)(d) | (3) | 25(3)
25(4)(d) | (1) | 25(1)
25(5) | (2) | 25(2)
25A(4)(a) | (1) | 25A(1)
25A(4)(c) | (2) | 25A(2)
25A(4)(d) | (3) | 25A(3)
25A(4)(d) | (1) | 25A(1)
25A(5) | (2) | 25A(2)
27(3) | (1) | 27(1)
28(4)(a) | (1) | 28(1)
28(4)(c) | (1) | 28(1)
28(4)(e) | (a) | 28(4)(a)
28(4)(e) | (b) | 28(4)(b)
28(4)(e) | (c) | 28(4)(c)
28(4)(f) | (d) | 28(4)(d)
29(2) | (1) | 29(1)
29(3) | (1) | 29(1)
29(4) | (1) | 29(1)
29(5) | (1) | 29(1)
29(6) | (5) | 29(5)
29(7) | (5) | 29(5)
30(2) | (1) | 30(1)
31A(1) | (2) | 31A(2)
31A(2) | (1) | 31A(1)
31A(2)(b) | (a) | 31A(2)(a)
31A(4) | (3) | 31A(3)
31A(5) | (1) | 31A(1)
31A(5) | (4) | 31A(4)
32(1) | 5 | 5
32(1) | 6 | 6
32(1) | 8 | 8
32(1) | 9 | 9
32(2) | 5 | 5
33(1) | 15 | 15
33(1) | 62 | 62
33(2) | (1) | 33(1)
33(3) | (2) | 33(2)
33(3) | (1) | 33(1)
33(3) | 15 | 15
33(3) | 62 | 62
33(4) | (2) | 33(2)
33(4) | (1) | 33(1)
33(5) | (1) | 33(1)
34(2) | (1) | 34(1)
34(2) | 33(2) | 33(2)
34(3) | 33 | 33
34(4) | (1) | 34(1)
36A(d) | (c) | 36A(c)
36B(3) | (1)(b) | 36B(1)(b)
36C(1)(a) | 36B | 36B
36C(1)(b) | 36B | 36B
36C(2) | 36B(2) | 36B(2)
38(1) | 51AA | 51AA
38(4) | (3) | 38(3)
39(2) | (1) | 39(1)
39B(1) | 8(6) | 8(6)
39B(1) | 10(5) | 10(5)
39B(1) | 11(6) | 11(6)
39B(1) | 14(6) | 14(6)
39B(1) | 29(7) | 29(7)
39B(1) | 33 | 33
39B(2) | 8(6) | 8(6)
39B(2) | 10(5) | 10(5)
39B(2) | 11(6) | 11(6)
39B(2) | 14(6) | 14(6)
39B(2) | 29(7) | 29(7)
39B(2) | 33 | 33
39B(2) | (1) | 39B(1)
41(3) | (2) | 41(2)
43(1A) | (1) | 43(1)
43(2) | (1) | 43(1)
43(2) | (1A) | 43(1A)
43(3) | (2) | 43(2)
43(4) | (1) | 43(1)
43(4) | (1A) | 43(1A)
44(2) | (1) | 44(1)
45(2) | (1) | 45(1)
45(2) | (3) | 45(3)
45(5) | (3) | 45(3)
46(1)(b) | 19 | 19
46(1)(b) | 20 | 20
46(1)(b) | 24 | 24
46(1)(c) | 25 | 25
46(1)(c) | 25A | 25A
47(2) | (1) | 47(1)
47A(2) | (1) | 47A(1)
47A(3) | (2) | 47A(2)
47A(3) | (1) | 47A(1)
47A(4) | (2) | 47A(2)
47A(5) | (2) | 47A(2)
47A(6) | (2) | 47A(2)
47A(6) | (3) | 47A(3)
47A(6) | (1) | 47A(1)
47A(6) | (5) | 47A(5)
49(3) | (2) | 49(2)
49(4) | (1) | 49(1)
51(4) | (3) | 51(3)
51A(2) | (1) | 51A(1)
51A(3) | (2) | 51A(2)
51A(4) | (3) | 51A(3)
51A(4) | (a) | 51A(3)(a)
51A(4) | (b) | 51A(3)(b)
51AA(2) | (1) | 51AA(1)
51AA(4) | (1) | 51AA(1)
51AA(6) | (5) | 51AA(5)
51AA(7) | (5) | 51AA(5)
51AA(12) | (8) | 51AA(8)
51AA(12) | (9) | 51AA(9)
53 | 57(1)(a) | 57(1)(a)
53 | (b) | 57(1)(b)
53 | (c) | 57(1)(c)
53 | (d) | 57(1)(d)
53 | (e) | 57(1)(e)
55(1)(c)(ii) | (v) | 55(1)(c)(v)
55(1)(c)(iii) | (v) | 55(1)(c)(v)
55(1)(eb) | 5A | Part5A
55(1)(ga)(ii) | 5 | 5
55(1)(ga)(ii) | 6(1) | 6(1)
55(1)(ga)(ii) | 15 | 15
55(1)(ga)(ii) | 36 | 36
57(1)(a) | 6(1) | 6(1)
57(1)(e) | 6(1) | 6(1)
57(1)(e) | 15 | 15
57(1)(e) | 36 | 36
57(1)(i) | (j) | 57(1)(j)
57(1AA) | (1) | 57(1)
57(1AA)(a) | (1)(a) | 57(1)(a)
57(1AA)(b) | (1)(aa) | 57(1)(aa)
57(1AA)(c) | (1A) | 57(1A)
57(1AA)(c) | (1)(b) | 57(1)(b)
57(1AA)(c) | (e) | 57(1)(e)
57(1AA)(d) | (1)(c) | 57(1)(c)
57(1AA)(e) | (1)(d)(i) | 57(1)(d)(i)
57(1AA)(e) | (ii) | 57(1)(d)(ii)
57(1AA)(f) | (1)(d)(iii) | 57(1)(d)(iii)
57(1AA)(g) | (1)(f) | 57(1)(f)
57(1AA)(g) | (g) | 57(1)(g)
57(1AA)(g) | (h) | 57(1)(h)
57(1AA)(g) | (i) | 57(1)(i)
57(1AA)(g) | (j) | 57(1)(j)
57(1AA)(g) | (k) | 57(1)(k)
57(1AA)(g) | (l) | 57(1)(l)
57(1AA)(h) | (1)(m) | 57(1)(m)
57(1AA)(h) | (n) | 57(1)(n)
57(1A) | (1)(e) | 57(1)(e)
57(1B) | (1A) | 57(1A)
57(2) | (1)(e) | 57(1)(e)
57(5)(c) | 6(1) | 6(1)
57(6) | (1)(c) | 57(1)(c)
57(7) | (1)(d)(ii) | 57(1)(d)(ii)
57(7) | (iii) | 57(1)(d)(iii)
57(7A) | (1)(d)(ii) | 57(1)(d)(ii)
57(7A) | (iii) | 57(1)(d)(iii)
57(7B) | (1)(d)(ii) | 57(1)(d)(ii)
57(7B) | (7) | 57(7)
57(7B) | (1)(d)(iii) | 57(1)(d)(iii)
57(7C) | (7A) | 57(7A)
57(7C)(a) | (1)(d)(ii) | 57(1)(d)(ii)
57(7C)(a) | (7D) | 57(7D)
57(7C)(b) | (1)(d)(iii) | 57(1)(d)(iii)
57(7C)(b) | (7D) | 57(7D)
57(7D) | (7C) | 57(7C)
57(9) | (1)(e) | 57(1)(e)
57(10) | (9) | 57(9)
57(10) | (1)(e) | 57(1)(e)
57(11) | (8) | 57(8)
57(11) | (1)(e) | 57(1)(e)
57(12) | (11) | 57(11)
57(12A) | (1)(m) | 57(1)(m)
57(12B) | (1)(n) | 57(1)(n)
57(12C) | (1)(m) | 57(1)(m)
57(12C) | (n) | 57(1)(n)
57(12C)(b) | (a) | 57(12C)(a)
57(13) | 57A | 57A
57(13) | 57B | 57B
57(13) | 6(1) | 6(1)
57(13) | 15 | 15
57(13) | 36 | 36
57(14) | (7D) | 57(7D)
57(14) | (10) | 57(10)
57A(3) | (2)(b) | 57A(2)(b)
57A(3) | (c) | 57A(2)(c)
57A(4) | (3) | 57A(3)
57A(4) | (5) | 57A(5)
57A(5) | (4) | 57A(4)
57A(6) | (1) | 57A(1)
57A(7)(e) | (a) | 57A(7)(a)
57A(7)(e) | (e) | 57A(7)(e)
57B(2) | (1) | 57B(1)
57B(3) | (2) | 57B(2)
57B(3) | (1) | 57B(1)
57B(4) | (1) | 57B(1)
57B(5) | (3) | 57B(3)
57C(4) | (1) | 57C(1)
57C(4) | (2) | 57C(2)
57C(5) | (4) | 57C(4)
57D(3) | (1)(a) | 57D(1)(a)
57D(3) | (2) | 57D(2)
57D(4)(b) | (3) | 57D(3)
57D(4)(c) | (3) | 57D(3)
57D(5) | (4) | 57D(4)
57D(5)(a)(ii) | (3) | 57D(3)
57D(5)(b)(i) | (3) | 57D(3)
57D(6) | (1) | 57D(1)
57D(6) | (2) | 57D(2)
57D(6) | (4) | 57D(4)
61A | the Schedule | Sch"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch | 2(1) | 2(1) | fault"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Employment of Foreign Manpower Act 1990. -/
noncomputable def toEmploymentOfForeignManpowerAct : Tree Ref := refs% "
2(c) | 3 | 3"

theorem toEmploymentOfForeignManpowerAct_checked : Checked provisions EmploymentOfForeignManpowerAct.provisions toEmploymentOfForeignManpowerAct .nil :=
  checked EmploymentOfForeignManpowerAct.sorted (by decide +kernel)

/-- To Merchant Shipping Act 1995. -/
noncomputable def toMerchantShippingAct : Tree Ref := refs% "
2(c) | 4(1) | 4(1)
2(c) | 4(3) | 4(3)"

theorem toMerchantShippingAct_checked : Checked provisions MerchantShippingAct.provisions toMerchantShippingAct .nil :=
  checked MerchantShippingAct.sorted (by decide +kernel)

/-- To Electronic Transactions Act 2010. -/
noncomputable def toElectronicTransactionsAct : Tree Ref := refs% "
2(e) | 2(1) | 2(1)"

theorem toElectronicTransactionsAct_checked : Checked provisions ElectronicTransactionsAct.provisions toElectronicTransactionsAct .nil :=
  checked ElectronicTransactionsAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
6(3)(a) | 325(1) | 325(1)
6(3)(a) | 330(1) | 330(1)
11A(6)(b) | 325(1) | 325(1)
11A(6)(b) | 330(1) | 330(1)
15(3)(b) | 325(1) | 325(1)
15(3)(b) | 330(1) | 330(1)
51(4) | 67 | 67
51(4) | 68 | 68
51AA(16) | 2(1) | 2(1)
57(1AA)(b)(i) | 325(1) | 325(1)
57(1AA)(b)(i) | 330(1) | 330(1)
57(1AA)(d) | 325(1) | 325(1)
57(1AA)(d) | 330(1) | 330(1)
57(1A) | 325(1) | 325(1)
57(1A) | 330(1) | 330(1)
57(1B) | 325(1) | 325(1)
57(1B) | 330(1) | 330(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Maritime and Port Authority of Singapore Act 1996. -/
noncomputable def toMaritimeAndPortAuthorityOfSingaporeAct : Tree Ref := refs% "
6(5) | 3 | 3"

theorem toMaritimeAndPortAuthorityOfSingaporeAct_checked : Checked provisions MaritimeAndPortAuthorityOfSingaporeAct.provisions toMaritimeAndPortAuthorityOfSingaporeAct .nil :=
  checked MaritimeAndPortAuthorityOfSingaporeAct.sorted (by decide +kernel)

/-- To High Court (Admiralty Jurisdiction) Act 1961. -/
noncomputable def toHighCourtAdmiraltyJurisdictionAct : Tree Ref := refs% "
48(6) | 3(1)(r) | 3(1)(r)"

theorem toHighCourtAdmiraltyJurisdictionAct_checked : Checked provisions HighCourtAdmiraltyJurisdictionAct.provisions toHighCourtAdmiraltyJurisdictionAct .nil :=
  checked HighCourtAdmiraltyJurisdictionAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
51A(5) | 3 | 3"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Enlistment Act 1970. -/
noncomputable def toEnlistmentAct : Tree Ref := refs% "
52(1) | 3 | 3"

theorem toEnlistmentAct_checked : Checked provisions EnlistmentAct.provisions toEnlistmentAct .nil :=
  checked EnlistmentAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
57(1AA)(b)(i) | 107(1)(b) | 107(1)(b)
57(1AA)(b)(i) | (c) | 107(1)(c)"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode .nil :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
61A(b) | 13A | 13A"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

def counts : Counts := ⟨771, 391, 1, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toEmploymentOfForeignManpowerAct.size + toMerchantShippingAct.size + toElectronicTransactionsAct.size + toCriminalProcedureCode.size + toMaritimeAndPortAuthorityOfSingaporeAct.size + toHighCourtAdmiraltyJurisdictionAct.size + toHousingAndDevelopmentAct.size + toEnlistmentAct.size + toPenalCode.size + toRegistrationOfCriminalsAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toEmploymentOfForeignManpowerAct_checked
#print axioms toMerchantShippingAct_checked
#print axioms toElectronicTransactionsAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMaritimeAndPortAuthorityOfSingaporeAct_checked
#print axioms toHighCourtAdmiraltyJurisdictionAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toEnlistmentAct_checked
#print axioms toPenalCode_checked
#print axioms toRegistrationOfCriminalsAct_checked

end Law.ImmigrationAct
