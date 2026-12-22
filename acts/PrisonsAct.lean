import Law
import Tables.PrisonsAct
import Tables.ArmsOffencesAct
import Tables.ChildrenAndYoungPersonsAct
import Tables.CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct
import Tables.ExplosiveSubstancesAct
import Tables.HostageTakingAct
import Tables.MisuseOfDrugsAct
import Tables.PenalCode
import Tables.CriminalProcedureCode
import Tables.MentalHealthCareAndTreatmentAct
import Tables.InfectiousDiseasesAct
/-! Prisons Act 1933. 2020 Revised Edition. 606 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PrisonsAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 50U(1) | 50U(1)
Sch1 | 81 | 81
Sch2 | 53(1)(c) | 53(1)(c)
Sch2 | 82 | 82
Sch2:(1) | 52 | 52
2 | 50S | 50S
2 | 20 | 20
2 | 20 | 20
2 | 20 | 20
2 | 20 | 20
2 | 59B | 59B
2 | 25 | 25
2 | 3 | 3
2 | 20 | 20
2 | 5B | Part5B
2 | 20 | 20
2 | 79 | 79
4(2) | (1) | 4(1)
4(2) | 84 | 84
4(3) | (1) | 4(1)
8(3) | (1) | 8(1)
11(3) | (1) | 11(1)
11(3) | (2) | 11(2)
12(2) | (1) | 12(1)
17(2) | (1) | 17(1)
31(4) | (1) | 31(1)
31(5) | (1) | 31(1)
31(6) | (1) | 31(1)
31(6) | (2) | 31(2)
34(3) | (1) | 34(1)
34(3)(a) | 31 | 31
34(3)(b) | 69 | 69
34(3)(c) | 72 | 72
34(3)(c) | 73 | 73
34(4) | (1) | 34(1)
36(2) | (1) | 36(1)
37(2) | (1) | 37(1)
40(2) | (1) | 40(1)
42(2) | (1) | 42(1)
42(3) | (1) | 42(1)
44(2) | (1) | 44(1)
44(4) | (3) | 44(3)
45(1) | (2) | 45(2)
45(3) | (2) | 45(2)
48(2) | (1) | 48(1)
50B(3) | (1) | 50B(1)
50B(3) | 31 | 31
50B(4) | (1) | 50B(1)
50H(1) | (2) | 50H(2)
50H(1) | (3) | 50H(3)
50H(3)(a) | 50T(1)(a) | 50T(1)(a)
50H(3)(b) | 50Y(1) | 50Y(1)
50H(3)(c) | (a) | 50H(3)(a)
50H(3)(c) | (b) | 50H(3)(b)
50I(1)(a) | (b) | 50I(1)(b)
50I(1)(b) | 50T(1)(a) | 50T(1)(a)
50I(1)(b) | 50Y(1) | 50Y(1)
50I(1)(b)(i)(A) | 50T(1)(a) | 50T(1)(a)
50I(1)(b)(i)(A) | 50Y(1) | 50Y(1)
50I(2) | (1) | 50I(1)
50I(2) | (1) | 50I(1)
50I(2)(d) | (4) | 50I(4)
50I(3) | (1) | 50I(1)
50I(4)(b) | 50T(1)(a) | 50T(1)(a)
50J(1) | 50I | 50I
50J(2) | (1) | 50J(1)
50J(2) | 50I(2) | 50I(2)
50K(1) | 50I | 50I
50K(1) | 50J | 50J
50K(1)(a) | (2) | 50K(2)
50K(1)(a) | (3) | 50K(3)
50K(2) | 50I | 50I
50K(3) | 50I | 50I
50K(3)(b) | (a) | 50K(3)(a)
50K(3)(c) | (b) | 50K(3)(b)
50K(4) | 50J | 50J
50K(4)(a)(i) | 50J | 50J
50K(4)(a)(ii) | 50I | 50I
50K(4)(a)(ii) | 50J | 50J
50K(4)(b)(i) | 50I | 50I
50K(4)(b)(i) | 50J | 50J
50K(4)(c) | (b) | 50K(4)(b)
50K(4)(d) | (c) | 50K(4)(c)
50K(4)(e) | (d) | 50K(4)(d)
50K(4)(e) | (b) | 50K(4)(b)
50K(4)(f) | (a) | 50K(4)(a)
50K(4)(f) | (e) | 50K(4)(e)
50K(4)(f) | 50I(2) | 50I(2)
50K(4)(f) | 50J | 50J
50K(5) | (3)(b) | 50K(3)(b)
50K(5) | (4)(d) | 50K(4)(d)
50L | 50M | 50M
50L | 50N | 50N
50L | 50I | 50I
50L | 50J | 50J
50L(a) | 50K | 50K
50L(b) | (a) | 50L(a)
50M(1)(a) | 50I | 50I
50M(1)(a) | 50J | 50J
50M(2)(a) | 50I | 50I
50M(2)(b) | 50L(b) | 50L(b)
50M(2)(b) | 50T | 50T
50M(2)(b) | 50L(b) | 50L(b)
50N(1) | 50I | 50I
50N(1) | 50J | 50J
50N(1) | 50X | 50X
50N(2) | 50I | 50I
50N(3) | 50I | 50I
50N(3) | 50J | 50J
50N(3) | 50X | 50X
50P(1) | (2) | 50P(2)
50P(2) | (1) | 50P(1)
50Q | 50P | 50P
50Q(c) | (b) | 50Q(b)
50R | 50P | 50P
50R(b) | (a) | 50R(a)
50S(1) | 2 | Part5BDiv2
50S(1) | 3 | Part5BDiv3
50S(1)(a) | 50Y(1) | 50Y(1)
50T(1) | 2 | Part5BDiv2
50T(1) | 3 | Part5BDiv3
50T(2) | 2 | Part5BDiv2
50T(2) | 3 | Part5BDiv3
50T(2)(a) | (1) | 50T(1)
50T(2)(b) | (1) | 50T(1)
50T(3) | (1) | 50T(1)
50T(3) | (2) | 50T(2)
50T(5) | 50N(1) | 50N(1)
50T(5) | 50N(1) | 50N(1)
50U(1)(a) | 50I | 50I
50U(1)(a) | 50J | 50J
50U(1)(b) | First | Sch1
50U(1)(c) | First | Sch1
50U(1)(d) | First | Sch1
50U(2)(a) | 50I | 50I
50U(2)(a) | 50J | 50J
50U(2)(b) | 50P | 50P
50U(3) | 50M | 50M
50U(3) | (1) | 50U(1)
50U(3) | (2) | 50U(2)
50V(2) | (3) | 50V(3)
50V(3) | (2) | 50V(2)
50V(3)(a) | (2) | 50V(2)
50V(3)(b) | (2) | 50V(2)
50V(3)(c) | (2) | 50V(2)
50V(3)(e)(i) | (2) | 50V(2)
50V(3)(f) | 50X | 50X
50V(3)(g) | (2) | 50V(2)
50V(4)(a) | (3) | 50V(3)
50V(4)(c) | (3) | 50V(3)
50X(2) | (4) | 50X(4)
50X(2) | (3) | 50X(3)
50X(3) | (2) | 50X(2)
50Y(2) | (1) | 50Y(1)
50Y(3) | (1) | 50Y(1)
50Y(3)(a) | (1) | 50Y(1)
50Y(3)(b) | (1) | 50Y(1)
50Y(5) | 50N(1) | 50N(1)
50Y(5) | 50Y(1) | 50Y(1)
50Y(5) | 50N(1) | 50N(1)
50Y(5) | 50Y(1) | 50Y(1)
50Z(1) | 50Y(1) | 50Y(1)
50Z(2) | 50Y(1) | 50Y(1)
50Z(3) | 50X | 50X
50ZB(2) | 50I | 50I
50ZB(2)(b) | 50I | 50I
50ZC(2) | (1) | 50ZC(1)
50ZD(2) | 50I | 50I
50ZD(2)(b) | 50I | 50I
50ZD(3) | 4 | Part5BDiv4
50ZD(3) | 5 | Part5BDiv5
50ZD(3) | (2)(b) | 50ZD(2)(b)
50ZD(4) | 50I | 50I
50ZD(4) | 50J | 50J
50ZD(4) | 50J | 50J
50ZD(5) | (4) | 50ZD(4)
50ZD(5) | 50J | 50J
50ZD(6) | 50J | 50J
50ZD(6) | (4) | 50ZD(4)
50ZD(6) | 2 | Part5BDiv2
50ZD(6) | 50K(3) | 50K(3)
50ZD(6)(b)(i) | 50I | 50I
50ZD(6)(b)(i) | 50J | 50J
50ZD(6)(c) | (b) | 50ZD(6)(b)
50ZD(6)(c) | (a) | 50ZD(6)(a)
50ZD(7) | (6)(b) | 50ZD(6)(b)
50ZD(7) | 50J | 50J
50ZD(7) | 50I | 50I
50ZD(7) | 50J | 50J
50ZD(7) | 50J | 50J
50ZD(7) | 50I | 50I
50ZE(2) | 2 | Part5BDiv2
50ZE(2) | (3) | 50ZE(3)
50ZE(2) | (4) | 50ZE(4)
50ZE(2) | (5) | 50ZE(5)
50ZE(2) | (6) | 50ZE(6)
50ZE(3) | 50I | 50I
50ZE(3) | 50K(2) | 50K(2)
50ZE(3) | (3) | 50K(3)
50ZE(3)(c) | (b) | 50ZE(3)(b)
50ZE(3)(d) | (b) | 50ZE(3)(b)
50ZE(3)(e) | (c) | 50ZE(3)(c)
50ZE(3)(e) | (d) | 50ZE(3)(d)
50ZE(3)(f) | (e) | 50ZE(3)(e)
50ZE(3)(f) | (a) | 50ZE(3)(a)
50ZE(3)(f) | 50Y(1) | 50Y(1)
50ZE(3)(f) | 50T(1)(a) | 50T(1)(a)
50ZE(3)(f) | 50I | 50I
50ZE(4) | 50J | 50J
50ZE(5) | 50J | 50J
50ZE(5) | 50K(4) | 50K(4)
50ZE(5)(a)(i) | 50J | 50J
50ZE(5)(a)(ii) | 50I | 50I
50ZE(5)(a)(ii) | 50J | 50J
50ZE(5)(b)(i) | 50I | 50I
50ZE(5)(b)(i) | 50J | 50J
50ZE(5)(c) | (b) | 50ZE(5)(b)
50ZE(5)(d) | (c) | 50ZE(5)(c)
50ZE(5)(e) | (a) | 50ZE(5)(a)
50ZE(5)(e) | (d) | 50ZE(5)(d)
50ZE(5)(e) | 50Y(1) | 50Y(1)
50ZE(5)(e) | 50T(1)(a) | 50T(1)(a)
50ZE(5)(e) | 50I | 50I
50ZE(5)(e) | 50I | 50I
50ZE(5)(e) | 50I | 50I
50ZE(5)(e) | 50I | 50I
50ZE(6)(a) | (3)(c) | 50ZE(3)(c)
50ZE(6)(a) | (5)(c) | 50ZE(5)(c)
50ZE(6)(b) | (3)(d) | 50ZE(3)(d)
50ZE(6)(b) | (5)(c) | 50ZE(5)(c)
50ZF(1)(a) | 4 | Part5BDiv4
50ZF(1)(a) | 50ZC | 50ZC
50ZF(1)(a) | 50I | 50I
50ZF(1)(a) | 50J | 50J
50ZF(1)(b) | 5 | Part5BDiv5
50ZF(1)(b) | 50ZC | 50ZC
50ZF(1)(b)(i) | 50I | 50I
50ZF(1)(b)(i) | 50J | 50J
50ZF(1)(b)(ii) | 50U | 50U
50ZF(2) | 5 | Part5BDiv5
50ZF(2) | 50ZC | 50ZC
50ZF(2)(a) | 50J | 50J
50ZF(2)(b) | 50U | 50U
51 | 52 | 52
52 | 53 | 53
53(1) | 52 | 52
53(1)(c) | Second | Sch2
53(1)(c) | 52 | 52
53(2) | (1)(c) | 53(1)(c)
53(3) | (1)(a) | 53(1)(a)
54(2)(a) | (1) | 54(1)
54(2)(b) | (1) | 54(1)
56(2) | (1)(b) | 56(1)(b)
56(2) | 57 | 57
56(2) | 58 | 58
57(1)(a) | 56(1)(b) | 56(1)(b)
57(2) | (1) | 57(1)
58(1) | (2) | 58(2)
58(1) | 70(1)(a) | 70(1)(a)
58(1) | (b) | 70(1)(b)
58(1) | 71(1)(b) | 71(1)(b)
58(1) | (c) | 71(1)(c)
58(1) | 57 | 57
58(1)(a) | 70(1)(a) | 70(1)(a)
58(1)(a) | 71(1)(b) | 71(1)(b)
58(1)(b) | 70(1)(b) | 70(1)(b)
58(1)(b) | 71(1)(c) | 71(1)(c)
58(2) | 70(1)(a) | 70(1)(a)
58(2) | 71(1)(b) | 71(1)(b)
58(2) | 70(1)(b) | 70(1)(b)
58(2) | 71(1)(c) | 71(1)(c)
58(2) | (1) | 58(1)
59(a)(i) | 56(1)(b) | 56(1)(b)
59(a)(ii) | 57(1) | 57(1)
59A | 59B | 59B
59B(3) | (1) | 59B(1)
59B(3) | (2) | 59B(2)
59B(3) | 59H(1) | 59H(1)
59D(2) | (1) | 59D(1)
59D(3)(a) | (1) | 59D(1)
59D(3)(b) | (1) | 59D(1)
59E(2) | (1)(b) | 59E(1)(b)
59F(1)(a) | 59E(1)(b) | 59E(1)(b)
59F(2) | (1) | 59F(1)
59G | 70(1)(a) | 70(1)(a)
59G | (b) | 70(1)(b)
59G | 71(1)(b) | 71(1)(b)
59G | (c) | 71(1)(c)
59G | 59F | 59F
59G(a) | 70(1)(a) | 70(1)(a)
59G(a) | 71(1)(b) | 71(1)(b)
59G(b) | 70(1)(b) | 70(1)(b)
59G(b) | 71(1)(c) | 71(1)(c)
59G(c) | 70(1)(a) | 70(1)(a)
59G(c) | 71(1)(b) | 71(1)(b)
59G(c) | 70(1)(b) | 70(1)(b)
59G(c) | 71(1)(c) | 71(1)(c)
59H(2) | (1) | 59H(1)
59I(a)(i) | 59E(1)(b) | 59E(1)(b)
59I(a)(ii) | 59F(1) | 59F(1)
59I(a)(iii) | 59H(1) | 59H(1)
60(1)(b) | (a) | 60(1)(a)
60(3) | (1) | 60(1)
60(3) | (2) | 60(2)
65(3) | (1)(a) | 65(1)(a)
65(3) | (2) | 65(2)
65(4)(b) | (3) | 65(3)
65(4)(c) | (3) | 65(3)
65(5) | (4) | 65(4)
65(5)(a)(ii) | (3) | 65(3)
65(5)(b)(i) | (3) | 65(3)
65(6) | (1) | 65(1)
65(6) | (2) | 65(2)
65(6) | (4) | 65(4)
70(1) | 72 | 72
70(1)(e) | 52 | 52
71(1) | 73 | 73
71(2) | (1) | 71(1)
71(3) | (2) | 71(2)
71(3)(a) | (1) | 71(1)
71(3)(b) | (1) | 71(1)
71(4) | (3)(b) | 71(3)(b)
71(5) | (1) | 71(1)
71(5) | (3) | 71(3)
71(6) | (3) | 71(3)
72(zv) | 52 | 52
72(zv) | 73 | 73
73(h) | 72 | 72
73(j) | 52 | 52
73(k) | 52 | 52
76(2) | (1) | 76(1)
79(4) | 74(1) | 74(1)
81(2) | (1) | 81(1)
82(1) | First | Sch1
82(1) | Second | Sch2
83(2) | (3) | 83(3)
83(3) | 50S | 50S
83(3) | 50T | 50T
84(2) | (1) | 84(1)
84(2)(o) | (n) | 84(2)(n)
84(2)(o) | 6 | Part6
84(4) | (3) | 84(3)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Arms Offences Act 1973. -/
noncomputable def toArmsOffencesAct : Tree Ref := refs% "
Sch1:1(1) | 3(1) | 3(1)
Sch1:1(1) | (2) | 3(2)
Sch1:1(2) | 8 | 8"

theorem toArmsOffencesAct_checked : Checked provisions ArmsOffencesAct.provisions toArmsOffencesAct .nil :=
  checked ArmsOffencesAct.sorted (by decide +kernel)

/-- To Children and Young Persons Act 1993. -/
noncomputable def toChildrenAndYoungPersonsAct : Tree Ref := refs% "
Sch1:2(1) | 6 | 6
Sch1:2(2) | 8 | 8"

theorem toChildrenAndYoungPersonsAct_checked : Checked provisions ChildrenAndYoungPersonsAct.provisions toChildrenAndYoungPersonsAct .nil :=
  checked ChildrenAndYoungPersonsAct.sorted (by decide +kernel)

/-- To Corrosive and Explosive Substances and Offensive Weapons Act 1958. -/
noncomputable def toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct : Tree Ref := refs% "
Sch1:3(1) | 3 | 3
Sch1:3(2) | 5 | 5"

theorem toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked : Checked provisions CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.provisions toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct .nil :=
  checked CorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.sorted (by decide +kernel)

/-- To Explosive Substances Act 1924. -/
noncomputable def toExplosiveSubstancesAct : Tree Ref := refs% "
Sch1:4(1) | 3 | 3
Sch1:4(2) | 4 | 4
Sch1:4(3) | 6 | 6
Sch1:4(3) | 3 | 3
Sch1:4(3) | 4 | 4"

theorem toExplosiveSubstancesAct_checked : Checked provisions ExplosiveSubstancesAct.provisions toExplosiveSubstancesAct .nil :=
  checked ExplosiveSubstancesAct.sorted (by decide +kernel)

/-- To Hostage-Taking Act 2010. -/
noncomputable def toHostageTakingAct : Tree Ref := refs% "
Sch1:5(1) | 3(1) | 3(1)
Sch2:(9) | 3 | 3"

theorem toHostageTakingAct_checked : Checked provisions HostageTakingAct.provisions toHostageTakingAct .nil :=
  checked HostageTakingAct.sorted (by decide +kernel)

/-- To Misuse of Drugs Act 1973. -/
noncomputable def toMisuseOfDrugsAct : Tree Ref := refs% "
Sch1:6(1) | 5 | 5
Sch1:6(2) | 6 | 6
Sch1:6(3) | 7 | 7
Sch1:6(4) | 8 | 8
Sch1:6(5) | 9 | 9
Sch1:6(6) | 10 | 10
Sch1:6(7) | 10A(1) | 10A(1)
Sch1:6(8) | 11 | 11
Sch1:6(9) | 11A(1) | 11A(1)
Sch1:6(10) | 11B(1) | 11B(1)
Sch1:6(11) | 11B(2) | 11B(2)
Sch1:6(12) | 11C | 11C
Sch1:6(13) | 11D(1) | 11D(1)
Sch1:6(14) | 11D(2) | 11D(2)
Sch1:6(15) | 11E | 11E
Sch1:6(16) | 12 | 12
Sch1:6(17) | 13 | 13
Sch1:6(18) | 14 | 14
Sch1:6(19) | 30(1) | 30(1)
Sch1:6(20) | 31(2) | 31(2)
Sch1:6(21) | 31(2A) | 31(2A)
Sch1:6(22) | 31A(2) | 31A(2)
Sch1:6(23) | 31A(2A) | 31A(2A)
Sch1:6(24) | 31B(2) | 31B(2)
Sch1:6(25) | 40B(4)(a) | 40B(4)(a)
Sch2:(5) | 5 | 5"

theorem toMisuseOfDrugsAct_checked : Checked provisions MisuseOfDrugsAct.provisions toMisuseOfDrugsAct .nil :=
  checked MisuseOfDrugsAct.sorted (by decide +kernel)

/-- To Penal Code 1871. -/
noncomputable def toPenalCode : Tree Ref := refs% "
Sch1:9(1) | 130E | 130E
Sch1:9(2) | 148 | 148
Sch1:9(3) | 304 | 304
Sch1:9(4) | 304B | 304B
Sch1:9(5) | 304C | 304C
Sch1:9(6) | 305 | 305
Sch1:9(7) | 306 | 306
Sch1:9(8) | 307 | 307
Sch1:9(9) | 308A | 308A
Sch1:9(10) | 325 | 325
Sch1:9(11) | 326 | 326
Sch1:9(12) | 329 | 329
Sch1:9(13) | 331 | 331
Sch1:9(14) | 333 | 333
Sch1:9(15) | 335A | 335A
Sch1:9(16) | 354(2) | 354(2)
Sch1:9(17) | 354A | 354A
Sch1:9(18) | 363 | 363
Sch1:9(19) | 363A | 363A
Sch1:9(20) | 365 | 365
Sch1:9(21) | 366 | 366
Sch1:9(22) | 367 | 367
Sch1:9(23) | 375 | 375
Sch1:9(24) | 376 | 376
Sch1:9(25) | 376A | 376A
Sch1:9(26) | 376AA | 376AA
Sch1:9(27) | 376B | 376B
Sch1:9(28) | 376C | 376C
Sch1:9(29) | 376D | 376D
Sch1:9(30) | 376E | 376E
Sch1:9(31) | 376EA | 376EA
Sch1:9(32) | 376EB | 376EB
Sch1:9(33) | 376EC | 376EC
Sch1:9(34) | 376ED | 376ED
Sch1:9(35) | 376EE | 376EE
Sch1:9(36) | 376F(1) | 376F(1)
Sch1:9(36) | (3) | 376F(3)
Sch1:9(38) | 376H(2)(a) | 376H(2)(a)
Sch1:9(39) | 377(3) | 377(3)
Sch1:9(40) | 377B(3) | 377B(3)
Sch1:9(41) | 377BB(8) | 377BB(8)
Sch1:9(42) | 377BC(4) | 377BC(4)
Sch1:9(43) | 377BD(3) | 377BD(3)
Sch1:9(44) | 377BE(4) | 377BE(4)
Sch1:9(45) | 377BF(4) | 377BF(4)
Sch1:9(46) | 377BG | 377BG
Sch1:9(47) | 377BH | 377BH
Sch1:9(48) | 377BI | 377BI
Sch1:9(49) | 377BJ | 377BJ
Sch1:9(50) | 377BK | 377BK
Sch1:9(51) | 377BL | 377BL
Sch1:9(52) | 379 | 379
Sch1:9(53) | 379A | 379A
Sch1:9(54) | 380 | 380
Sch1:9(55) | 381 | 381
Sch1:9(56) | 382 | 382
Sch1:9(57) | 384 | 384
Sch1:9(58) | 385 | 385
Sch1:9(59) | 386 | 386
Sch1:9(60) | 387 | 387
Sch1:9(61) | 388 | 388
Sch1:9(62) | 389 | 389
Sch1:9(63) | 392 | 392
Sch1:9(64) | 393 | 393
Sch1:9(65) | 394 | 394
Sch1:9(66) | 395 | 395
Sch1:9(67) | 399 | 399
Sch1:9(68) | 400 | 400
Sch1:9(69) | 401 | 401
Sch1:9(70) | 402 | 402
Sch1:9(71) | 403 | 403
Sch1:9(72) | 404 | 404
Sch1:9(73) | 406 | 406
Sch1:9(74) | 407 | 407
Sch1:9(75) | 408 | 408
Sch1:9(76) | 409 | 409
Sch1:9(77) | 411 | 411
Sch1:9(78) | 412 | 412
Sch1:9(79) | 413 | 413
Sch1:9(80) | 414 | 414
Sch1:9(81) | 417 | 417
Sch1:9(82) | 418 | 418
Sch1:9(83) | 419 | 419
Sch1:9(84) | 420 | 420
Sch1:9(85) | 420A | 420A
Sch1:9(86) | 421 | 421
Sch1:9(87) | 422 | 422
Sch1:9(88) | 423 | 423
Sch1:9(89) | 424 | 424
Sch1:9(90) | 424A | 424A
Sch1:9(91) | 447 | 447
Sch1:9(92) | 448 | 448
Sch1:9(93) | 449 | 449
Sch1:9(94) | 450 | 450
Sch1:9(95) | 451 | 451
Sch1:9(96) | 452 | 452
Sch1:9(97) | 453 | 453
Sch1:9(103) | 459 | 459
Sch1:9(104) | 460 | 460
Sch1:9(105) | 461 | 461
Sch1:9(106) | 462 | 462
Sch2:(6)(a) | 147 | 147
Sch2:(6)(b) | 148 | 148
Sch2:(6)(c) | 304 | 304
Sch2:(6)(d) | 307 | 307
Sch2:(6)(e) | 325 | 325
Sch2:(6)(f) | 326 | 326
Sch2:(6)(g) | 354 | 354
Sch2:(6)(h) | 354A | 354A
Sch2:(6)(i) | 363 | 363
Sch2:(6)(j) | 364 | 364
Sch2:(6)(k) | 376 | 376
Sch2:(6)(o) | 395 | 395
Sch2:(6)(p) | 400 | 400
Sch2:(6)(q) | 130E | 130E
Sch2:(6)(r) | 363A | 363A
Sch2:(6)(s) | 364A | 364A
Sch2:(6)(t) | 375 | 375
Sch2:(6)(u) | 376 | 376
Sch2:(6)(v) | 376A | 376A
Sch2:(6)(w) | 376F | 376F
Sch2:(6)(x) | 376G | 376G
Sch2:(6)(y) | 377(4) | 377(4)
Sch2:(6)(z) | 377B(4) | 377B(4)
Sch2:(6)(za) | 304B | 304B
Sch2:(6)(zb) | 304C | 304C
Sch2:(6)(zc) | 305 | 305
Sch2:(6)(zd) | 306 | 306
Sch2:(6)(ze) | 308A | 308A
Sch2:(6)(zf) | 329 | 329
Sch2:(6)(zg) | 331 | 331
Sch2:(6)(zh) | 333 | 333
Sch2:(6)(zi) | 335A | 335A
Sch2:(6)(zj) | 363A | 363A
Sch2:(6)(zk) | 365 | 365
Sch2:(6)(zl) | 366 | 366
Sch2:(6)(zm) | 367 | 367
Sch2:(6)(zn) | 376AA | 376AA
Sch2:(6)(zo) | 376B | 376B
Sch2:(6)(zp) | 376C | 376C
Sch2:(6)(zq) | 376D | 376D
Sch2:(6)(zr) | 376E | 376E
Sch2:(6)(zs) | 376EA | 376EA
Sch2:(6)(zt) | 376EB | 376EB
Sch2:(6)(zu) | 376EC | 376EC
Sch2:(6)(zv) | 376ED | 376ED
Sch2:(6)(zw) | 376EE | 376EE
Sch2:(6)(zx) | 376G | 376G
Sch2:(6)(zy) | 376H(2)(a) | 376H(2)(a)
Sch2:(6)(zz) | 377BB | 377BB
Sch2:(6)(zza) | 377BC | 377BC
Sch2:(6)(zzb) | 377BD | 377BD
Sch2:(6)(zzc) | 377BE | 377BE
Sch2:(6)(zzd) | 377BF(4) | 377BF(4)
Sch2:(6)(zze) | 377BG | 377BG
Sch2:(6)(zzf) | 377BH | 377BH
Sch2:(6)(zzg) | 377BI | 377BI
Sch2:(6)(zzh) | 377BJ | 377BJ
Sch2:(6)(zzi) | 377BK | 377BK
Sch2:(6)(zzj) | 377BL | 377BL
Sch2:(7) | 224 | 224
50I(4)(a) | 379 | 379
50I(4)(a) | 417 | 417
50I(4)(b) | 379 | 379
50I(4)(c) | 379 | 379
50K(3)(c) | 379 | 379
50K(3)(c) | 417 | 417
50K(3)(c) | 448 | 448"

/-- Of those, the ones whose target is not there, and why. Only `fault` is called broken. -/
noncomputable def toPenalCodeMissing : Tree Ref := refs% "
Sch2:(6)(s) | 364A | 364A | old law on purpose"

theorem toPenalCode_checked : Checked provisions PenalCode.provisions toPenalCode toPenalCodeMissing :=
  checked PenalCode.sorted (by decide +kernel)

/-- To Criminal Procedure Code 2010. -/
noncomputable def toCriminalProcedureCode : Tree Ref := refs% "
4(2) | 313 | 313
4(2) | 332 | 332
44(3) | 305(5) | 305(5)
50O(b) | 334 | 334"

theorem toCriminalProcedureCode_checked : Checked provisions CriminalProcedureCode.provisions toCriminalProcedureCode .nil :=
  checked CriminalProcedureCode.sorted (by decide +kernel)

/-- To Mental Health (Care and Treatment) Act 2008. -/
noncomputable def toMentalHealthCareAndTreatmentAct : Tree Ref := refs% "
43(3) | 15 | 15"

theorem toMentalHealthCareAndTreatmentAct_checked : Checked provisions MentalHealthCareAndTreatmentAct.provisions toMentalHealthCareAndTreatmentAct .nil :=
  checked MentalHealthCareAndTreatmentAct.sorted (by decide +kernel)

/-- To Infectious Diseases Act 1976. -/
noncomputable def toInfectiousDiseasesAct : Tree Ref := refs% "
45(2) | 8(1) | 8(1)
46(1) | 8(1) | 8(1)"

theorem toInfectiousDiseasesAct_checked : Checked provisions InfectiousDiseasesAct.provisions toInfectiousDiseasesAct .nil :=
  checked InfectiousDiseasesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
Sch1:7(1) | Regulation 10(1) | subsidiary
Sch1:7(2) | Regulation 12(5) | subsidiary
Sch1:7(3) | Regulation 15(6) | subsidiary
Sch1:8(1) | Regulation 12(1) | subsidiary
Sch1:8(2) | Regulation 12(2) | subsidiary
Sch1:8(3) | Regulation 12(3) | subsidiary
Sch1:9(37) | 376G(1) | earlierVersion
Sch1:9(37) | (4) | earlierVersion
Sch1:9(98) | 454 | earlierVersion
Sch1:9(99) | 455 | earlierVersion
Sch1:9(100) | 456 | earlierVersion
Sch1:9(101) | 457 | earlierVersion
Sch1:9(102) | 458 | earlierVersion
Sch1:9(106)(a) | 5 | earlierVersion
Sch1:9(106)(a) | 6 | earlierVersion
Sch1:9(106)(a) | 7 | earlierVersion
Sch1:9(106)(a) | 8 | earlierVersion
Sch1:9(106)(a) | 9 | earlierVersion
Sch1:9(106)(a) | 10 | earlierVersion
Sch1:9(106)(a) | 10A(1) | earlierVersion
Sch1:9(106)(a) | 11 | earlierVersion
Sch1:9(106)(a) | 11A(1) | earlierVersion
Sch1:9(106)(a) | 11B(1) | earlierVersion
Sch1:9(106)(a) | (2) | earlierVersion
Sch1:9(106)(a) | 11C | earlierVersion
Sch1:9(106)(a) | 11D(1) | earlierVersion
Sch1:9(106)(a) | (2) | earlierVersion
Sch1:9(106)(a) | 11E | earlierVersion
Sch1:9(106)(a) | 12 | earlierVersion
Sch1:9(106)(a) | 12A | earlierVersion
Sch1:9(106)(b) | regulation 10(1) | subsidiary
Sch1:9(106)(c) | regulation 12(1) | subsidiary
Sch2:(6)(l) | 376B | earlierVersion
Sch2:(6)(m) | 376C | earlierVersion
Sch2:(6)(n) | 377 | earlierVersion
Sch2:(8) | 19 | earlierVersion
Sch2:(8) | 47 | earlierVersion
Sch2:(8) | 49 | earlierVersion
Sch2:(8) | 14 | earlierVersion
Sch2:(8) | 28 | earlierVersion
Sch2:(8) | 28B | earlierVersion
Sch2:(10) | 6 | earlierVersion
Sch2:(10) | 8 | earlierVersion
Sch2:(10) | 8 | earlierVersion
Sch2:(10) | 5 | earlierVersion
Sch2:(10) | 7 | earlierVersion
Sch2:(10) | 7 | earlierVersion
50O(b) | 238 | earlierVersion
50O(c) | 213 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1074, 557, 1, 49, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toArmsOffencesAct.size + toChildrenAndYoungPersonsAct.size + toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct.size + toExplosiveSubstancesAct.size + toHostageTakingAct.size + toMisuseOfDrugsAct.size + toPenalCode.size + toCriminalProcedureCode.size + toMentalHealthCareAndTreatmentAct.size + toInfectiousDiseasesAct.size, toPenalCodeMissing.size, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toArmsOffencesAct_checked
#print axioms toChildrenAndYoungPersonsAct_checked
#print axioms toCorrosiveAndExplosiveSubstancesAndOffensiveWeaponsAct_checked
#print axioms toExplosiveSubstancesAct_checked
#print axioms toHostageTakingAct_checked
#print axioms toMisuseOfDrugsAct_checked
#print axioms toPenalCode_checked
#print axioms toCriminalProcedureCode_checked
#print axioms toMentalHealthCareAndTreatmentAct_checked
#print axioms toInfectiousDiseasesAct_checked

end Law.PrisonsAct
