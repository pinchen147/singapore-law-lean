import Law
import Tables.MisuseOfDrugsAct
import Tables.AirNavigationAct
import Tables.PrisonsAct
import Tables.PoliceForceAct
import Tables.SingaporeArmedForcesAct
import Tables.CriminalProcedureCode
import Tables.RegistrationOfCriminalsAct
import Tables.CriminalLawTemporaryProvisionsAct
import Tables.IntoxicatingSubstancesAct
/-! Misuse of Drugs Act 1973. 2020 Revised Edition. 419 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.MisuseOfDrugsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 2 | 2
Sch1 | 58A(1) | 58A(1)
Sch1 | 59 | 59
Sch1 | Fourth | Sch4
Sch1:2 | 1 | Sch1:1
Sch1:3 | 1 | Sch1:1
Sch1:3 | 2 | Sch1:2
Sch1:3 | 2 | Sch1:Part2
Sch1:4 | 1 | Sch1:1
Sch1:4 | 2 | Sch1:2
Sch1:4 | 3 | Sch1:3
Sch1:5 | 1 | Sch1:1
Sch1:5 | 4 | Sch1:4
Sch1:6 | 1 | Sch1:1
Sch1:6 | 2 | Sch1:2
Sch1:6 | 3 | Sch1:3
Sch1:6 | 2 | Sch1:Part2
Sch1:2 | 1 | Sch1:1
Sch1:3 | 1 | Sch1:1
Sch1:3 | 2 | Sch1:2
Sch1:4 | 1 | Sch1:1
Sch1:4 | 2 | Sch1:2
Sch1:4 | 3 | Sch1:3
Sch1:4 | 6 | Sch1:6
Sch1:4 | 1 | Sch1:Part1
Sch1:2 | 1 | Sch1:1
Sch1:3 | 1 | Sch1:1
Sch1:3 | 2 | Sch1:2
Sch1:4 | 1 | Sch1:1
Sch1:4 | 2 | Sch1:2
Sch1:4 | 3 | Sch1:3
Sch1:(l) | (a) | Sch1:(a)
Sch1:(l) | (k) | Sch1:(k)
Sch1:(n) | (e) | Sch1:(e)
Sch1:(n) | (m) | Sch1:(m)
Sch3 | 2 | 2
Sch3 | 59 | 59
Sch3:2 | 1 | Sch3:1
Sch3:2 | 1 | Sch3:1
Sch4 | 2 | 2
Sch4 | 33A(5) | 33A(5)
Sch4 | 59 | 59
Sch4:2A | 4 | Sch1:Part4
Sch4:2A | First | Sch1
Sch5 | 24(1) | 24(1)
Sch5 | (3) | 24(3)
Sch5 | 26(1) | 26(1)
Sch5 | (2) | 26(2)
Sch5 | (3) | 26(3)
Sch5 | 27(5) | 27(5)
Sch5 | 32(1A) | 32(1A)
Sch5 | 58A | 58A
2 | 35 | 35
2 | 1 | Sch1:Part1
2 | 2 | Sch1:Part2
2 | 3 | Sch1:Part3
2 | First | Sch1
2 | 41 | 41
2 | 35 | 35
2 | 1 | Sch1:Part1
2 | 2 | Sch1:Part2
2 | 3 | Sch1:Part3
2 | First | Sch1
2 | Third | Sch3
2(b) | 3(1) | 3(1)
2(b) | 3 | 3
2(e) | (a) | 2(a)
2(e) | (d) | 2(d)
2(e) | 37 | 37
2(e) | Second | Sch2
2(e) | Fourth | Sch4
2(b) | (a) | 2(a)
3(2) | (1) | 3(1)
8A(1) | 8(b) | 8(b)
8A(1) | 31(4)(b) | 31(4)(b)
8A(2) | 8(b) | 8(b)
8A(2) | (1) | 8A(1)
10A(1)(d) | 6 | 6
10A(2) | (1)(d) | 10A(1)(d)
10A(2) | 10B | 10B
10B(2) | (1) | 10B(1)
11A(2) | (1) | 11A(1)
11B(3) | (1) | 11B(1)
11B(3) | (2) | 11B(2)
11B(4) | (1) | 11B(1)
11C(2) | (1) | 11C(1)
11C(3) | (1) | 11C(1)
11D(2) | (1) | 11D(1)
11D(3) | (1) | 11D(1)
11D(4) | (2) | 11D(2)
11D(5) | (1) | 11D(1)
11D(6) | (1) | 11D(1)
11D(7) | (1) | 11D(1)
11D(8) | (2) | 11D(2)
11D(8) | (1) | 11D(1)
11D(9) | (2) | 11D(2)
11D(9) | (1) | 11D(1)
11E | 5(1) | 5(1)
11E | 7 | 7
13(d) | (a) | 13(a)
13(d) | (c) | 13(c)
13(e) | (b) | 13(b)
22 | 31(4)(b) | 31(4)(b)
22 | 8(b) | 8(b)
23(1) | (3) | 23(3)
24(1)(a)(i) | Fifth | Sch5
24(1)(a)(i) | Fifth | Sch5
24(1)(c)(i) | Fifth | Sch5
24(1)(c)(i) | Fifth | Sch5
24(3) | (1) | 24(1)
24(3) | Fifth | Sch5
25(2) | (1) | 25(1)
26(1)(a) | Fifth | Sch5
26(1)(a) | Fifth | Sch5
26(1)(ba)(ii) | Fifth | Sch5
26(1)(ba)(iii) | Fifth | Sch5
26(2)(a) | Fifth | Sch5
26(2)(a) | Fifth | Sch5
26(2A)(a) | (1)(ba) | 26(1)(ba)
26(2A)(b) | (1)(ba) | 26(1)(ba)
26(2A)(c) | (2)(b) | 26(2)(b)
26(3) | (2) | 26(2)
26(3) | Fifth | Sch5
26A(1) | (2) | 26A(2)
26A(1) | (11) | 26A(11)
26A(3) | (2) | 26A(2)
26A(4) | (3) | 26A(3)
26A(5) | (3) | 26A(3)
26A(5) | (4) | 26A(4)
26A(7) | (6) | 26A(6)
26A(8) | (6) | 26A(6)
26A(9) | (8) | 26A(8)
26A(10) | (6) | 26A(6)
26A(11) | (6) | 26A(6)
26A(13) | 3(1) | 3(1)
26A(13) | 24 | 24
26A(13) | 26 | 26
27(2) | (1) | 27(1)
27(5) | Fifth | Sch5
30(2) | (1) | 30(1)
30(2) | 25 | 25
30(2) | 26 | 26
31(1) | 8(b) | 8(b)
31(1B) | 8(b) | 8(b)
31(2) | (1) | 31(1)
31(2) | (1A) | 31(1A)
31(2) | (1B) | 31(1B)
31(2A) | (1A) | 31(1A)
31(3)(b) | (4)(a) | 31(4)(a)
31(3)(b) | (b) | 31(4)(b)
31(5) | (4) | 31(4)
31(5) | (4)(a) | 31(4)(a)
31(5) | (1) | 31(1)
31(5) | (1A) | 31(1A)
31(5) | (1B) | 31(1B)
31(5) | (4)(b) | 31(4)(b)
31(7) | (6) | 31(6)
31(8) | (2) | 31(2)
31(9) | 31A | 31A
31(9)(b) | (2) | 31(2)
31(9)(b) | 8(b) | 8(b)
31(9)(b) | 31A(2) | 31A(2)
31(9)(c) | 34(2)(a) | 34(2)(a)
31(9)(d)(ii) | (2) | 31(2)
31(9)(d)(ii) | 8(b) | 8(b)
31(9)(d)(ii) | 31A(2) | 31A(2)
31(9)(a) | (a) | 31(9)(a)
31(9)(b) | (b) | 31(9)(b)
31(9)(b) | (2) | 31(2)
31(9)(b) | 8(b) | 8(b)
31(9)(b) | 31A(2) | 31A(2)
31(9)(c) | (c) | 31(9)(c)
31(9)(d) | (d) | 31(9)(d)
31A(1) | 8(b) | 8(b)
31A(2) | (1) | 31A(1)
31A(2) | (1A) | 31A(1A)
31A(2A) | (1A) | 31A(1A)
31A(5) | (4) | 31A(4)
31B(1) | 8(b) | 8(b)
31B(2) | (1) | 31B(1)
32(1A) | 24 | 24
32(1A) | 26 | 26
32(1A) | Fifth | Sch5
32(3) | (1) | 32(1)
32(3) | (2)(a) | 32(2)(a)
33(1) | (4A) | 33(4A)
33(1) | (4B) | 33(4B)
33(1) | (4C) | 33(4C)
33(1) | 33A | 33A
33(1) | Second | Sch2
33(1) | (2) | 33(2)
33(1) | (3) | 33(3)
33(2) | Second | Sch2
33(2)(a) | (b) | 33(2)(b)
33(3) | Second | Sch2
33(3A) | 8(b) | 8(b)
33(3A) | 31(2) | 31(2)
33(3A) | 31A(2) | 31A(2)
33(3A) | (4) | 33(4)
33(3A) | (4AA) | 33(4AA)
33(3A) | (4AB) | 33(4AB)
33(3A) | 33A | 33A
33(4) | 8(b) | 8(b)
33(4) | 31(2) | 31(2)
33(4) | 8(b) | 8(b)
33(4) | 31(2) | 31(2)
33(4) | 33A | 33A
33(4AA)(a)(i) | 31A(2) | 31A(2)
33(4AA)(a)(ii) | 34(2) | 34(2)
33(4AA)(b) | 8(b) | 8(b)
33(4AA)(b) | 31(2) | 31(2)
33(4AA)(b) | 33A | 33A
33(4AB)(a)(i) | 8(b) | 8(b)
33(4AB)(a)(i) | 31(2) | 31(2)
33(4AB)(a)(i) | 31A(2) | 31A(2)
33(4AB)(a)(ii) | 34(2) | 34(2)
33(4AB)(b) | 31A(2) | 31A(2)
33(4AB)(b) | 33A | 33A
33(4AE) | (4AC) | 33(4AC)
33(4AE) | (4AD) | 33(4AD)
33(4A)(a) | 5(1) | 5(1)
33(4A)(a) | 7 | 7
33(4A)(b) | 5(1) | 5(1)
33(4A)(b) | 7 | 7
33(4B) | 5(1) | 5(1)
33(4B) | 7 | 7
33(4C) | 11A | 11A
33(4D) | (4A) | 33(4A)
33(4D) | (4B) | 33(4B)
33(4D) | Second | Sch2
33(5)(a) | 8(b) | 8(b)
33(5)(a) | 8(b) | 8(b)
33(5)(b) | 31(2) | 31(2)
33(5)(b) | 31(2) | 31(2)
33(5)(c) | 31A(2) | 31A(2)
33(5)(c) | 31A(2) | 31A(2)
33(5)(e) | 34(2) | 34(2)
33(5)(f) | 8(b) | 8(b)
33(5)(f) | 31(2) | 31(2)
33(5)(f) | 31A(2) | 31A(2)
33A(1)(b) | 8(b) | 8(b)
33A(1)(c) | 31(2) | 31(2)
33A(1)(d) | 8(b) | 8(b)
33A(1)(e) | 31(2) | 31(2)
33A(1)(f) | 8(b) | 8(b)
33A(1)(f) | 31(2) | 31(2)
33A(1)(f) | 8(b) | 8(b)
33A(1)(f) | 31(2) | 31(2)
33A(1A)(b) | 8(b) | 8(b)
33A(1A)(c) | 31(2) | 31(2)
33A(1A)(d) | 8(b) | 8(b)
33A(1A)(e) | 31(2) | 31(2)
33A(1A)(f) | 8(b) | 8(b)
33A(1A)(f) | 31(2) | 31(2)
33A(1A)(f) | 31A(2) | 31A(2)
33A(1A)(f) | (1) | 33A(1)
33A(1B)(c) | 31(2) | 31(2)
33A(1B)(d) | 31A(2) | 31A(2)
33A(1B)(e) | 31A(2) | 31A(2)
33A(1B)(f) | 8(b) | 8(b)
33A(1B)(f) | 31A(2) | 31A(2)
33A(1B)(g) | 8(b) | 8(b)
33A(1B)(h) | 31A(2) | 31A(2)
33A(1B)(i) | 31(2) | 31(2)
33A(1B)(i) | 31A(2) | 31A(2)
33A(1B)(i) | 8(b) | 8(b)
33A(1B)(i) | 31(2) | 31(2)
33A(1B)(i) | 31A(2) | 31A(2)
33A(1B)(i) | (1) | 33A(1)
33A(2) | (1) | 33A(1)
33A(2) | (1A) | 33A(1A)
33A(2) | (1B) | 33A(1B)
33A(2) | 8(b) | 8(b)
33A(2) | 31(2) | 31(2)
33A(2) | 31A(2) | 31A(2)
33A(5)(a) | 8(b) | 8(b)
33A(5)(a)(i) | Fourth | Sch4
33A(5)(a)(ii) | 8(b) | 8(b)
33A(5)(b) | 31(2) | 31(2)
33A(5)(b) | 31(2) | 31(2)
33A(5)(ba) | 31A(2) | 31A(2)
33A(5)(ba) | 31A(2) | 31A(2)
33A(5)(c) | 34(2) | 34(2)
33A(5)(c)(i) | Fourth | Sch4
33A(5)(ca) | 8(b) | 8(b)
33A(5)(ca) | 31(2) | 31(2)
33A(5)(ca) | 31A(2) | 31A(2)
33A(5)(d)(ii) | Fourth | Sch4
33B(1) | 5(1) | 5(1)
33B(1) | 7 | 7
33B(1) | Second | Sch2
33B(1)(a) | (2) | 33B(2)
33B(1)(b) | (3) | 33B(3)
33B(2) | (1)(a) | 33B(1)(a)
33B(2)(a) | 5(1) | 5(1)
33B(2)(a) | 7 | 7
33B(2)(a)(iv) | (i) | 33B(2)(a)(i)
33B(2)(a)(iv) | (ii) | 33B(2)(a)(ii)
33B(2)(a)(iv) | (iii) | 33B(2)(a)(iii)
33B(3) | (1)(b) | 33B(1)(b)
33B(3)(a) | 5(1) | 5(1)
33B(3)(a) | 7 | 7
33B(3)(a)(iv) | (i) | 33B(3)(a)(i)
33B(3)(a)(iv) | (ii) | 33B(3)(a)(ii)
33B(3)(a)(iv) | (iii) | 33B(3)(a)(iii)
33B(3)(b) | 5(1) | 5(1)
33B(3)(b) | 7 | 7
34(2) | (1) | 34(1)
34(2) | 31(4)(b) | 31(4)(b)
34(2) | 31A | 31A
34(5) | (2)(b) | 34(2)(b)
34A(1) | 34(2)(a) | 34(2)(a)
34A(2) | (1) | 34A(1)
36(1)(a) | (b) | 36(1)(b)
36(2) | (1)(b) | 36(1)(b)
36(4) | (1)(b) | 36(1)(b)
39(2) | (1) | 39(1)
39(3) | (1) | 39(1)
40A(1)(d) | (2) | 40A(2)
40A(1)(d) | (3) | 40A(3)
40A(2) | (3) | 40A(3)
40A(2) | 40B | 40B
40A(3) | (2) | 40A(2)
40B(1) | (2) | 40B(2)
40B(1)(c) | 40C(1) | 40C(1)
40B(2) | (1) | 40B(1)
40B(2)(a) | 34(2)(a) | 34(2)(a)
40B(2)(b) | 34(2)(b) | 34(2)(b)
40B(3) | (2) | 40B(2)
40B(3)(a) | (1) | 40B(1)
40B(3)(b) | (1) | 40B(1)
40B(3)(c) | (5) | 40B(5)
40B(3)(c) | 40C(1) | 40C(1)
40B(4) | (2) | 40B(2)
40B(4) | (3) | 40B(3)
40B(5)(b) | 40A(2) | 40A(2)
40C(1) | 40B(1)(c) | 40B(1)(c)
40C(2) | (1) | 40C(1)
40D(1)(a) | 40B | 40B
40D(1)(b) | 40B | 40B
40D(2) | (1) | 40D(1)
40D(3) | (2)(d) | 40D(2)(d)
40D(3)(a) | (1)(a) | 40D(1)(a)
40D(3)(b) | (1)(b) | 40D(1)(b)
40D(3)(c) | (1) | 40D(1)
41(1) | 42 | 42
41(1) | 49 | 49
41(1) | 51 | 51
41(3) | 42 | 42
41(3) | 49 | 49
41(3) | 51 | 51
41(3) | (1) | 41(1)
41(3) | 42 | 42
41(3) | 49 | 49
41(3) | 51 | 51
44(3) | (1) | 44(1)
44(3) | (2) | 44(2)
45(2) | (1) | 45(1)
50(2) | (1) | 50(1)
56(4) | (1) | 56(1)
56(5) | (1) | 56(1)
56(6) | (1) | 56(1)
56(6) | (2) | 56(2)
57(2) | 40 | 40
57(3) | (1) | 57(1)
57(3) | 56 | 56
57(4) | (1) | 57(1)
58(1)(ca) | 11B(5) | 11B(5)
58(1)(cb) | 11D(1) | 11D(1)
58(1)(cc) | 11D(1) | 11D(1)
58(1)(pa) | 34(1) | 34(1)
58(1)(q) | 34(2)(a) | 34(2)(a)
58(1)(q) | 8(b) | 8(b)
58(1)(q) | 31(2) | 31(2)
58(1)(q) | (2A) | 31(2A)
58(1)(q) | 31A(2) | 31A(2)
58(1)(q) | (2A) | 31A(2A)
58A(1) | Fifth | Sch5
58A(1) | 1 | Sch1:Part1
58A(1) | 2 | Sch1:Part2
58A(1) | 3 | Sch1:Part3
58A(1) | First | Sch1
58A(2) | Fifth | Sch5
58A(2) | (1) | 58A(1)
58A(2) | Fifth | Sch5
58A(3) | (2)(a) | 58A(2)(a)
58A(3) | (b) | 58A(2)(b)
58A(3) | Fifth | Sch5
59 | First | Sch1
59 | Third | Sch3
59 | Fourth | Sch4"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def ownMissing : Tree Ref := refs% "
Sch3:2 | 1 | Sch3:1 | text lost by the parser
Sch3:2 | 1 | Sch3:1 | text lost by the parser
2(e) | Second | Sch2 | text lost by the parser
33(1) | Second | Sch2 | text lost by the parser
33(2) | Second | Sch2 | text lost by the parser
33(3) | Second | Sch2 | text lost by the parser
33(4D) | Second | Sch2 | text lost by the parser
33B(1) | Second | Sch2 | text lost by the parser"

theorem own_checked : Checked provisions provisions own ownMissing :=
  checked sorted (by decide +kernel)

/-- To Air Navigation Act 1966. -/
noncomputable def toAirNavigationAct : Tree Ref := refs% "
2 | 2(1) | 2(1)
2(b) | 2(1) | 2(1)"

theorem toAirNavigationAct_checked : Checked provisions AirNavigationAct.provisions toAirNavigationAct .nil :=
  checked AirNavigationAct.sorted (by decide +kernel)

/-- To Prisons Act 1933. -/
noncomputable def toPrisonsAct : Tree Ref := refs% "
2 | 20 | 20"

theorem toPrisonsAct_checked : Checked provisions PrisonsAct.provisions toPrisonsAct .nil :=
  checked PrisonsAct.sorted (by decide +kernel)

/-- To Police Force Act 2004. -/
noncomputable def toPoliceForceAct : Tree Ref := refs% "
2(e) | 8 | Part8"

theorem toPoliceForceAct_checked : Checked provisions PoliceForceAct.provisions toPoliceForceAct .nil :=
  checked PoliceForceAct.sorted (by decide +kernel)

/-- To Singapore Armed Forces Act 1972. -/
noncomputable def toSingaporeArmedForcesAct : Tree Ref := refs% "
31(1B) | 3 | 3
31(9)(d)(ii) | 34 | 34
33(4AA)(a)(iii) | 34 | 34
33(4AB)(a)(iii) | 34 | 34
33(4AD)(a) | 82(5)(c) | 82(5)(c)
33(4AD)(b) | 34 | 34
33(5)(d) | 34 | 34
33(5)(d) | 34 | 34
33A(1B)(a) | 34 | 34
33A(1B)(b) | 34 | 34
33A(1B)(c) | 34 | 34
33A(1B)(g) | 34 | 34
33A(1B)(h) | 34 | 34
33A(4) | 82(5) | 82(5)
33A(5)(bb) | 34 | 34
33A(5)(bb) | 34 | 34
58(1)(q) | 34 | 34"

theorem toSingaporeArmedForcesAct_checked : Checked provisions SingaporeArmedForcesAct.provisions toSingaporeArmedForcesAct .nil :=
  checked SingaporeArmedForcesAct.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
32(1A) | 22 | 22
33(3) | 325(1) | 325(1)
33(3) | 330(1) | 330(1)"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Registration of Criminals Act 1949. -/
noncomputable def toRegistrationOfCriminalsAct : Tree Ref := refs% "
40D(2)(b) | 4 | 4
40D(2)(b) | 13F | 13F"

theorem toRegistrationOfCriminalsAct_checked : Checked provisions RegistrationOfCriminalsAct.provisions toRegistrationOfCriminalsAct .nil :=
  checked RegistrationOfCriminalsAct.sorted (by decide +kernel)

/-- To Criminal Law (Temporary Provisions) Act 1955. -/
noncomputable def toCriminalLawTemporaryProvisionsAct : Tree Ref := refs% "
40D(2)(c)(i) | 27C | 27C"

theorem toCriminalLawTemporaryProvisionsAct_checked : Checked provisions CriminalLawTemporaryProvisionsAct.provisions toCriminalLawTemporaryProvisionsAct .nil :=
  checked CriminalLawTemporaryProvisionsAct.sorted (by decide +kernel)

/-- To Intoxicating Substances Act 1987. -/
noncomputable def toIntoxicatingSubstancesAct : Tree Ref := refs% "
40D(2)(c)(ii) | 26D | 26D"

theorem toIntoxicatingSubstancesAct_checked : Checked provisions IntoxicatingSubstancesAct.provisions toIntoxicatingSubstancesAct .nil :=
  checked IntoxicatingSubstancesAct.sorted (by decide +kernel)

def counts : Counts := ⟨1219, 419, 8, 0, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toAirNavigationAct.size + toPrisonsAct.size + toPoliceForceAct.size + toSingaporeArmedForcesAct.size + toCriminalProcedureCode.size + toRegistrationOfCriminalsAct.size + toCriminalLawTemporaryProvisionsAct.size + toIntoxicatingSubstancesAct.size, ownMissing.size, 0, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toAirNavigationAct_checked
#print axioms toPrisonsAct_checked
#print axioms toPoliceForceAct_checked
#print axioms toSingaporeArmedForcesAct_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toRegistrationOfCriminalsAct_checked
#print axioms toCriminalLawTemporaryProvisionsAct_checked
#print axioms toIntoxicatingSubstancesAct_checked

end Law.MisuseOfDrugsAct
