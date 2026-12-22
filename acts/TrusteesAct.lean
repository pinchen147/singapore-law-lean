import Law
import Tables.TrusteesAct
import Tables.LandTitlesAct
import Tables.CompaniesAct
import Tables.SecuritiesAndFuturesAct
import Tables.ProbateAndAdministrationAct
import Tables.WillsAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.CivilLawAct
/-! Trustees Act 1967. 2020 Revised Edition. 234 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.TrusteesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 3A(1) | 3A(1)
Sch1 | 41N | 41N
Sch1:1 | 1A | Sch1:Part1A
Sch1:1(b) | 1A | Sch1:Part1A
Sch1:1(b) | (a) | Sch1:1(a)
Sch1:1(b) | 1A | Sch1:Part1A
Sch1:1(a) | 41B | 41B
Sch1:1(b) | 41G | 41G
Sch1:1(c) | 41H | 41H
Sch1:1(c) | 41I | 41I
Sch1:1(e) | 41M | 41M
Sch1:1(2) | (1) | 41M(1)
Sch1:1(2)(c) | 41F | 41F
Sch1:1(2)(c) | 1A | Sch1:Part1A
Sch1:1(2)(a) | 16 | 16
Sch1:1(2)(b) | 1A | Sch1:Part1A
Sch1:1(2)(a) | 21 | 21
Sch1:1(2)(b) | 1A | Sch1:Part1A
Sch1:1(2)(a) | 24(1) | 24(1)
Sch1:1(2)(a) | (4) | 24(4)
Sch2 | 67(1) | 67(1)
Sch3 | 27(5) | 27(5)
Sch3 | 27(5) | 27(5)
3 | 4 | 4
3(b) | 5(3) | 5(3)
3(b) | 1A | Part1A
3A(1) | First | Sch1
3A(2) | (1) | 3A(1)
4(1)(b) | (a) | 4(1)(a)
4(2) | (1) | 4(1)
6(1) | (3) | 6(3)
6(2) | (3) | 6(3)
6(3) | (1) | 6(1)
6(3) | (2) | 6(2)
9(1)(a) | 6 | 6
9(1)(b) | 6 | 6
11(4) | (3) | 11(3)
11(6) | (5) | 11(5)
11(8) | (1) | 11(1)
11(8) | (2) | 11(2)
12(4) | (3) | 12(3)
14(3) | (2) | 14(2)
15(4) | (3) | 15(3)
16(2) | (1)(a) | 16(1)(a)
16(2) | (f) | 16(1)(f)
17(4) | (3) | 17(3)
21(3) | (2) | 21(2)
21(3) | 41B | 41B
24(2)(a) | (1) | 24(1)
24(3) | (2) | 24(2)
27(5)(a) | Third | Sch3
27(9) | (4) | 27(4)
28(1)(c) | (a) | 28(1)(a)
28(1)(c) | (b) | 28(1)(b)
28(2) | (1) | 28(1)
28(2)(a) | (c) | 28(2)(c)
28(2)(d) | (b) | 28(2)(b)
28(3) | (2)(d) | 28(2)(d)
28(5) | (1) | 28(1)
28(5) | (1) | 28(1)
33(1)(b) | (3) | 33(3)
33(2) | (1) | 33(1)
33(2) | (1) | 33(1)
34(2) | (1) | 34(1)
34(3) | (1) | 34(1)
34(4) | (1) | 34(1)
35(1)(b) | (a) | 35(1)(a)
37(4) | (1) | 37(1)
37(7) | (6) | 37(6)
41(2)(a) | (1) | 41(1)
41(2)(b) | (a) | 41(2)(a)
41(3)(c) | (1) | 41(1)
41(3)(c) | (2) | 41(2)
41(5) | (4) | 41(4)
41A(1) | (2) | 41A(2)
41A(2) | 41I(4) | 41I(4)
41A(2) | 41C(1) | 41C(1)
41A(2) | (3) | 41C(3)
41A(2) | 41J(4) | 41J(4)
41B(4) | (3)(c) | 41B(3)(c)
41C(1) | (2) | 41C(2)
41C(1) | 41B | 41B
41C(3) | 41B | 41B
41C(4) | 41B | 41B
41C(4) | 41G | 41G
41C(4) | 41H | 41H
41C(4) | 41I | 41I
41D(1) | (2) | 41D(2)
41D(1) | 41B | 41B
41D(1) | 41B | 41B
41D(1) | 5 | 5
41D(2) | 41B | 41B
41E(1) | (2) | 41E(2)
41E(1) | 41F(2) | 41F(2)
41E(1) | 41R | 41R
41E(1) | 41S | 41S
41E(1) | 41T | 41T
41E(2) | (3) | 41E(3)
41E(3) | (2) | 41E(2)
41F(2)(b)(ii) | 41M | 41M
41I(2) | (1) | 41I(1)
41J(1) | 41G | 41G
41J(1) | 41H | 41H
41J(1) | 41I | 41I
41J(2) | (1)(b) | 41J(1)(b)
41J(3) | 41G | 41G
41J(3) | 41H | 41H
41J(3) | 41I | 41I
41J(4) | (1) | 41J(1)
41J(4) | (3) | 41J(3)
41J(4) | 41G | 41G
41J(4) | 41H | 41H
41J(4) | 41I | 41I
41J(5) | 41G | 41G
41J(5)(a) | 41H | 41H
41J(5)(a) | 41I | 41I
41J(5)(b) | 41B | 41B
41J(6) | 41H | 41H
41J(6) | 41I | 41I
41J(6)(a) | 41G | 41G
41J(6)(b) | 41B | 41B
41K(1) | (2) | 41K(2)
41K(1) | 41R | 41R
41K(1) | 41S | 41S
41K(1) | 41T | 41T
41K(1) | 41G | 41G
41K(1) | 41H | 41H
41K(1) | 41I | 41I
41K(2) | 41G | 41G
41K(2) | 41H | 41H
41K(2) | 41I | 41I
41K(2) | (3) | 41K(3)
41K(3) | (2) | 41K(2)
41L(1) | 41M | 41M
41L(1) | 41N | 41N
41L(1) | 41B | 41B
41L(1) | 41G | 41G
41L(1) | 41H | 41H
41L(1) | 41I | 41I
41L(2) | (3) | 41L(3)
41L(2) | 41M | 41M
41L(2) | 41N | 41N
41L(3) | 41M | 41M
41L(3) | 41N | 41N
41M(2) | (1) | 41M(1)
41M(2)(a) | 41F | 41F
41M(3) | 41F(3) | 41F(3)
41M(3) | (4) | 41F(4)
41N(1) | 3 | Sch1:3
41N(1) | First | Sch1
41N(1)(b) | 41M | 41M
41N(2) | 3 | Sch1:3
41N(2) | First | Sch1
41N(2)(b) | 41M | 41M
41P(1) | (2) | 41P(2)
41P(1) | 41Q | 41Q
41P(1) | 41T | 41T
41P(2) | 41Q | 41Q
41P(2) | 41R | 41R
41Q(1) | (2) | 41Q(2)
41Q(1) | (3) | 41Q(3)
41Q(1) | (4) | 41Q(4)
41Q(3) | (2) | 41Q(2)
41R(1) | (4) | 41R(4)
41R(2) | (4) | 41R(4)
41R(5) | 4A | Part4A
41S(2) | 4A | Part4A
41T(1) | 4A | Part4A
41T(2) | (1) | 41T(1)
41T(3) | (1) | 41T(1)
42(2) | (1) | 42(1)
45(1) | (2) | 45(2)
45(1)(h) | (2) | 45(2)
45(2) | (1) | 45(1)
49(2) | (1) | 49(1)
52(5) | (4) | 52(4)
63(2) | (1) | 63(1)
65(1) | 67 | 67
67(1) | Second | Sch2
68(2) | 65(2) | 65(2)
75(2) | 65 | 65
78(2) | (1) | 78(1)
78(2) | (1) | 78(1)
78(3) | (2) | 78(2)
78(3) | (1) | 78(1)
78(4) | (1) | 78(1)
78(4) | (2) | 78(2)
78(6) | (1) | 78(1)
78(6) | (2) | 78(2)
78(6) | (4) | 78(4)
78(7) | (6) | 78(6)
79(3)(b) | (1) | 79(1)
83(2) | 84A | 84A
84(2) | (1) | 84(1)
84(2) | 84A | 84A
84A(2) | (1) | 84A(1)
84A(2)(b) | (a)(i) | 84A(2)(a)(i)
84A(2)(b) | (ii) | 84A(2)(a)(ii)
84A(2)(d) | (a) | 84A(2)(a)
84A(2)(d) | (b) | 84A(2)(b)
84A(2)(d) | (c) | 84A(2)(c)
84A(2)(f) | 83(2) | 83(2)
90(1) | (3) | 90(3)
90(2) | (1) | 90(1)
90(3) | (1) | 90(1)
90(4) | (1) | 90(1)
91(1) | 4 | 4
91(2) | 4 | 4"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
41N(1) | 3 | Sch1:3 | misread by the checker
41N(2) | 3 | Sch1:3 | misread by the checker"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Land Titles Act 1993. -/
noncomputable def toLandTitlesAct : Tree Ref := refs% "
3 | 4 | 4"

theorem toLandTitlesAct_checked : Checked provisions LandTitlesAct.provisions toLandTitlesAct .nil :=
  checked LandTitlesAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
3(a) | 201 | 201"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
27(8)(a) | 81SF | 81SF"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- To Probate and Administration Act 1934. -/
noncomputable def toProbateAndAdministrationAct : Tree Ref := refs% "
41P(2)(a) | 57(4) | 57(4)
41Q(4)(a) | 57(4) | 57(4)"

theorem toProbateAndAdministrationAct_checked : Checked provisions ProbateAndAdministrationAct.provisions toProbateAndAdministrationAct .nil :=
  checked ProbateAndAdministrationAct.sorted (by decide +kernel)

/-- To Wills Act 1838. -/
noncomputable def toWillsAct : Tree Ref := refs% "
41P(2)(b) | 10 | 10
41Q(4)(b) | 10 | 10"

theorem toWillsAct_checked : Checked provisions WillsAct.provisions toWillsAct .nil :=
  checked WillsAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
86 | 438 | 438
87(1)(a) | 361 | 361
87(1)(a) | 363 | 363
87(1)(a) | 364 | 364
87(1)(b) | 362 | 362
87(1)(b) | 363 | 363
87(1)(b) | 364 | 364
87(2) | 224 | 224
87(2) | 227 | 227"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Civil Law Act 1909. -/
noncomputable def toCivilLawAct : Tree Ref := refs% "
88 | 31 | 31
89 | 32 | 32
89 | 33 | 33
89 | 34 | 34"

theorem toCivilLawAct_checked : Checked provisions CivilLawAct.provisions toCivilLawAct .nil :=
  checked CivilLawAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
4(1)(b)(i) | I | earlierVersion
4(1)(b)(i) | II | earlierVersion
4(1)(b)(i) | III | earlierVersion
4(1)(b)(i) | First | earlierVersion
91(1) | First | earlierVersion
91(2) | First | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨721, 228, 2, 6, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toLandTitlesAct.size + toCompaniesAct.size + toSecuritiesAndFuturesAct.size + toProbateAndAdministrationAct.size + toWillsAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toCivilLawAct.size, ownMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toLandTitlesAct_checked
#print axioms toCompaniesAct_checked
#print axioms toSecuritiesAndFuturesAct_checked
#print axioms toProbateAndAdministrationAct_checked
#print axioms toWillsAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toCivilLawAct_checked

end Law.TrusteesAct
