import Law
import Tables.PublicUtilitiesAct
import Tables.RegistrationOfDeedsAct
import Tables.SewerageAndDrainageAct
import Tables.TelecommunicationsAct
import Tables.PublicSectorGovernanceAct
import Tables.InterpretationAct
import Tables.LandAcquisitionAct
import Tables.InsolvencyRestructuringAndDissolutionAct
import Tables.GovernmentProceedingsAct
import Tables.BusinessTrustsAct
import Tables.CompaniesAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.SecuritiesAndFuturesAct
/-! Public Utilities Act 2001. 2020 Revised Edition. 496 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.PublicUtilitiesAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
Sch1 | 5(2) | 5(2)
Sch1:7 | 1 | Sch1:1
Sch1:7 | 8 | Sch1:8
Sch1:9(4) | (1) | Sch1:9(1)
Sch1:13(1) | (2) | Sch1:13(2)
Sch2 | 7(1) | 7(1)
Sch3 | 17 | 17
Sch4 | 24A(4) | 24A(4)
Sch4 | 32(3) | 32(3)
Sch4 | 40A | 40A
Sch4 | 40B | 40B
Sch4 | 40C | 40C
Sch4:1 | 24A(3) | 24A(3)
Sch4:2 | 24A | 24A
Sch4:2 | 32 | 32
Sch4:2(d) | 24A | 24A
Sch4:2(d) | 32 | 32
Sch4:3(b) | 24A | 24A
Sch4:3(b) | 32 | 32
Sch4:3(b) | 24A | 24A
Sch4:3(b) | 32 | 32
Sch4:4 | 24A | 24A
Sch4:4 | 32 | 32
2(b)(ii) | 41 | 41
2(b)(ii) | 3 | 3
2(b)(ii) | 18 | 18
2(b) | 40J | 40J
5(2) | First | Sch1
7(1) | Second | Sch2
8(2) | (1) | 8(1)
8(3) | (1) | 8(1)
8(4) | (1) | 8(1)
8(4) | (2) | 8(2)
9(2) | (1) | 9(1)
9(3)(a) | (1) | 9(1)
9(3)(b) | (1) | 9(1)
17 | Third | Sch3
18(3) | (1)(d) | 18(1)(d)
18A(1)(d) | (a) | 18A(1)(a)
18A(1)(d) | (b) | 18A(1)(b)
18A(1)(d) | (c) | 18A(1)(c)
18A(1)(e) | (a) | 18A(1)(a)
18A(1)(e) | (b) | 18A(1)(b)
18A(1)(i) | 16 | 16
20(2) | 14 | 14
20(3) | (2) | 20(2)
20(3)(a) | (7) | 20(7)
20(4) | (1) | 20(1)
20(10) | (7) | 20(7)
20(12) | 25 | 25
21(2)(b) | (a) | 21(2)(a)
21(4) | (3) | 21(3)
21(5)(a) | (3) | 21(3)
21(5)(b) | (4) | 21(4)
22(3) | (1) | 22(1)
22(4) | (3) | 22(3)
23(1) | 21 | 21
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
24(2) | (3) | 24(3)
24A(1)(c)(i) | (a) | 24A(1)(a)
24A(1)(c)(i) | (b) | 24A(1)(b)
24A(1)(d) | (a) | 24A(1)(a)
24A(1)(d) | (b) | 24A(1)(b)
24A(1)(d) | (c) | 24A(1)(c)
24A(2) | 3A | Part3A
24A(3) | (1) | 24A(1)
24A(4) | (3) | 24A(3)
24A(4)(c) | (b) | 24A(4)(b)
24A(4)(d) | Fourth | Sch4
24A(5)(a) | (1) | 24A(1)
24A(6) | (1) | 24A(1)
24A(7) | (5) | 24A(5)
24A(7) | (6) | 24A(6)
24B | 24 | 24
24B | 24A | 24A
24B | 31 | 31
24B | 32 | 32
24B | 33 | 33
31(2)(b) | (a) | 31(2)(a)
32(2) | (1) | 32(1)
32(3) | (2) | 32(2)
32(3)(c) | (b) | 32(3)(b)
32(3)(d) | Fourth | Sch4
33(2) | (1) | 33(1)
39(2) | (1) | 39(1)
39(4) | (1) | 39(1)
40A(1) | 40B | 40B
40A(1) | 40C | 40C
40A(1) | 24A | 24A
40A(1) | 32 | 32
40A(1) | Fourth | Sch4
40A(2) | Fourth | Sch4
40A(2)(a) | Fourth | Sch4
40A(2)(b) | (3) | 40A(3)
40A(3) | 24A | 24A
40A(3) | 32 | 32
40A(3)(c) | 24A(3) | 24A(3)
40A(3)(c) | 32(2) | 32(2)
40A(4) | 24A | 24A
40A(4) | 32 | 32
40A(5) | 24A | 24A
40A(5) | 32 | 32
40A(5) | Fourth | Sch4
40B(2) | (4) | 40B(4)
40B(2) | Fourth | Sch4
40B(2) | (3) | 40B(3)
40B(3) | Fourth | Sch4
40B(3)(a) | 24A(3) | 24A(3)
40B(3)(a) | 32(2) | 32(2)
40B(3)(b) | 24A(1) | 24A(1)
40B(3)(b) | 32(1) | 32(1)
40B(4) | (3) | 40B(3)
40B(5) | (4) | 40B(4)
40C | 24A | 24A
40C | 40E(1) | 40E(1)
40C | 40F(2)(d) | 40F(2)(d)
40C | 24A(3) | 24A(3)
40C | 32(2) | 32(2)
40C | Fourth | Sch4
40D(a) | 24A | 24A
40D(a) | 32 | 32
40D(a) | 24A | 24A
40D(a) | 32 | 32
40D(b)(iv) | 24A | 24A
40D(b)(iv) | 32 | 32
40E(1) | 24A | 24A
40E(1) | 32 | 32
40E(1)(b) | (a) | 40E(1)(a)
40E(1)(b) | (a) | 40E(1)(a)
40E(1)(b) | (b) | 40E(1)(b)
40E(4) | 40F | 40F
40E(4) | 24A | 24A
40E(4) | 32 | 32
40E(4) | 40F | 40F
40E(5) | 40F | 40F
40E(5)(b) | (a) | 40E(5)(a)
40E(5)(b) | (b) | 40E(5)(b)
40F(1) | 40E(1) | 40E(1)
40F(2) | 40E | 40E
40F(2)(a) | 40E | 40E
40F(2)(b) | 24A | 24A
40F(2)(b) | 32 | 32
40F(2)(c) | 40E | 40E
40F(2)(d)(i) | 24A(3) | 24A(3)
40F(2)(d)(i) | 32(2) | 32(2)
40F(2)(d)(ii) | 24A(3) | 24A(3)
40F(2)(d)(ii) | 32(2) | 32(2)
40G(4) | (3)(a) | 40G(3)(a)
40G(4) | (b) | 40G(3)(b)
40G(5) | (1) | 40G(1)
40G(5) | (3) | 40G(3)
40G(6)(a) | (1) | 40G(1)
40G(6)(a) | (3) | 40G(3)
40G(7) | (1) | 40G(1)
40G(7) | (2) | 40G(2)
40G(7) | (3) | 40G(3)
40G(7) | (4) | 40G(4)
40G(8) | (5) | 40G(5)
40G(8) | (6) | 40G(6)
40G(9) | (1) | 40G(1)
40G(9) | (2) | 40G(2)
40G(9) | (3) | 40G(3)
40G(9) | (4) | 40G(4)
40H(2) | (1) | 40H(1)
40I(2) | (1) | 40I(1)
40J(2) | (1)(c) | 40J(1)(c)
40J(2)(a) | (1)(a) | 40J(1)(a)
40J(3) | (1) | 40J(1)
40J(3) | (2) | 40J(2)
40J(4) | (3) | 40J(3)
40J(5)(b) | 40L | 40L
40J(5)(b) | 40M | 40M
40K(1)(e) | 40N | 40N
40K(1)(f) | 40J(1)(a) | 40J(1)(a)
40K(1)(f) | (d) | 40J(1)(d)
40L(2) | (1)(b) | 40L(1)(b)
40L(3) | (2) | 40L(2)
40L(4) | (2) | 40L(2)
40L(4) | (3) | 40L(3)
40M(1) | (2) | 40M(2)
40M(2) | (1) | 40M(1)
40M(2)(b) | 40L | 40L
40O(2) | (1) | 40O(1)
40P(2) | (1) | 40P(1)
40Q(1)(d) | 72 | 72
40Q(1)(e) | (2) | 40Q(2)
40Q(2) | (1) | 40Q(1)
40Q(2)(a) | (1)(a) | 40Q(1)(a)
40Q(2)(a)(i) | (1)(a) | 40Q(1)(a)
40Q(2)(a)(i) | (b) | 40Q(1)(b)
40Q(2)(a)(ii) | (i) | 40Q(2)(a)(i)
40Q(2)(b) | (1)(c) | 40Q(1)(c)
40Q(2)(b)(i) | (1)(c) | 40Q(1)(c)
40Q(2)(b)(ii) | (i) | 40Q(2)(b)(i)
40Q(2)(c) | (1)(d) | 40Q(1)(d)
40Q(2)(c)(iii) | (i) | 40Q(2)(c)(i)
40Q(2)(c)(iii) | (ii) | 40Q(2)(c)(ii)
40Q(2)(d) | (1)(e) | 40Q(1)(e)
40Q(2)(d)(ii) | (i) | 40Q(2)(d)(i)
40Q(3) | (1) | 40Q(1)
40Q(3)(a) | (2) | 40Q(2)
40Q(4) | (2) | 40Q(2)
40Q(5)(a) | (2)(c)(iv) | 40Q(2)(c)(iv)
40Q(5)(a) | (v) | 40Q(2)(c)(v)
41(2) | (1) | 41(1)
41(6) | 42 | 42
41(6)(a) | 42 | 42
41(7) | (6) | 41(6)
41(7)(a) | 42 | 42
41(8) | (7) | 41(7)
41(8) | (9) | 41(9)
41(9) | (7) | 41(7)
41(10) | (9) | 41(9)
41(11) | (7) | 41(7)
41(12) | (11) | 41(11)
42(1) | 41 | 41
42(1)(b) | 72 | 72
42(2) | (1) | 42(1)
42(2)(b) | (a) | 42(2)(a)
43(1) | 41 | 41
44 | 41 | 41
44A(1)(b) | 44D | 44D
44A(1)(b) | 44D | 44D
44A(1)(b) | 44D | 44D
44A(1)(d) | 44C(2) | 44C(2)
44A(3) | (2) | 44A(2)
44B(1)(a) | (2) | 44B(2)
44B(1)(a) | (8) | 44B(8)
44B(1)(b) | 72 | 72
44B(2) | (3) | 44B(3)
44B(3) | (2) | 44B(2)
44B(9) | 72 | 72
44C(1)(i) | (j) | 44C(1)(j)
44C(1)(i) | (r) | 44C(1)(r)
44C(1)(j) | (i) | 44C(1)(i)
44C(1)(j) | (r) | 44C(1)(r)
44C(1)(p) | (b) | 44C(1)(b)
44C(1)(p) | (o) | 44C(1)(o)
44C(1)(q) | (b) | 44C(1)(b)
44C(1)(q) | (o) | 44C(1)(o)
44C(1)(u) | 72 | 72
44C(3) | (5) | 44C(5)
44C(4) | (3) | 44C(3)
44C(5)(b) | (c) | 44C(5)(c)
44C(5)(b) | (d) | 44C(5)(d)
44C(5)(d) | (c) | 44C(5)(c)
44C(8) | 72 | 72
44D(2) | (1) | 44D(1)
44E(2) | (1) | 44E(1)
44E(3) | (1) | 44E(1)
44E(4) | (1) | 44E(1)
44E(5) | (3) | 44E(3)
44E(5) | (4) | 44E(4)
44E(5) | (1) | 44E(1)
44E(5) | (1) | 44E(1)
44F(2) | (1) | 44F(1)
44F(5) | (1) | 44F(1)
44F(5) | (3) | 44F(3)
44F(5)(b)(i) | (a) | 44F(5)(a)
44F(6) | (4) | 44F(4)
44F(8) | (7) | 44F(7)
44F(8) | (1) | 44F(1)
44F(8) | (3) | 44F(3)
44F(8) | (4) | 44F(4)
44F(9) | (1) | 44F(1)
44F(9) | (3) | 44F(3)
44F(9) | (4) | 44F(4)
44F(9) | (7) | 44F(7)
44F(10) | (1) | 44F(1)
44F(10) | (3) | 44F(3)
44F(10) | (4) | 44F(4)
44F(11) | (1) | 44F(1)
44F(11)(c) | 44G | 44G
44F(12) | (1) | 44F(1)
44F(12)(d) | 44G | 44G
44F(13) | (3) | 44F(3)
44F(13)(c) | 44G | 44G
44F(14) | (11) | 44F(11)
44F(14) | (12) | 44F(12)
44F(14) | (13) | 44F(13)
44F(14) | (1) | 44F(1)
44F(14) | (3) | 44F(3)
44F(14) | (1) | 44F(1)
44F(14) | (3) | 44F(3)
44G(1)(a) | (2) | 44G(2)
44G(1)(a) | (3) | 44G(3)
44G(1)(a) | (4) | 44G(4)
44G(1)(a) | 44F(1) | 44F(1)
44G(1)(a) | (3) | 44F(3)
44G(1)(a) | (4) | 44F(4)
44G(1)(b) | 44F(7) | 44F(7)
44G(1)(c) | 44F(1) | 44F(1)
44G(1)(c) | (3) | 44F(3)
44G(1)(c) | (4) | 44F(4)
44G(1)(d) | 44F(5) | 44F(5)
44G(1)(e) | 44F(6) | 44F(6)
44G(1)(f) | 44F(5) | 44F(5)
44G(2) | (1) | 44G(1)
44G(2)(b) | 44H | 44H
44G(3) | (1) | 44G(1)
44G(4) | (1) | 44G(1)
44G(4) | 44F(4) | 44F(4)
44G(5) | (2) | 44G(2)
44G(5) | (3) | 44G(3)
44G(5) | (4) | 44G(4)
44G(5)(b) | (a) | 44G(5)(a)
44G(6) | (2) | 44G(2)
44G(6) | (3) | 44G(3)
44G(6) | (4) | 44G(4)
44G(7) | (2) | 44G(2)
44G(7) | (3) | 44G(3)
44G(7) | (4) | 44G(4)
44G(7) | (6) | 44G(6)
44G(8) | (7) | 44G(7)
44G(8) | (2) | 44G(2)
44G(8) | (3) | 44G(3)
44G(8) | (4) | 44G(4)
44G(8) | (6) | 44G(6)
44G(9) | (2) | 44G(2)
44G(9) | (3) | 44G(3)
44G(9) | (6) | 44G(6)
44H(1) | 44G(2) | 44G(2)
44H(1) | (3) | 44G(3)
44H(1) | (4) | 44G(4)
44H(2) | (1) | 44H(1)
44H(2) | 44G(2) | 44G(2)
44H(2) | (3) | 44G(3)
44H(3) | (2)(d) | 44H(2)(d)
44I(2)(e) | (c) | 44I(2)(c)
44I(2)(e) | (d) | 44I(2)(d)
44I(3) | (2) | 44I(2)
44K(1) | 44L | 44L
44K(1)(a) | (2) | 44K(2)
44K(2) | (1)(a) | 44K(1)(a)
44K(3) | 72 | 72
44K(3)(a) | (2)(c) | 44K(2)(c)
44L(1) | (2) | 44L(2)
44L(2) | (1) | 44L(1)
44L(3)(f) | (d) | 44L(3)(d)
44L(3)(f) | (e) | 44L(3)(e)
44L(4) | (1) | 44L(1)
44L(5) | (1) | 44L(1)
44L(6) | (1) | 44L(1)
44L(8) | (1)(c) | 44L(1)(c)
44L(9)(a) | (1) | 44L(1)
44M(1) | 44K | 44K
44M(1) | 44L | 44L
44M(2) | (1) | 44M(1)
44M(2) | (4) | 44M(4)
44M(3) | (2) | 44M(2)
44M(4) | (5) | 44M(5)
44M(4) | (2) | 44M(2)
44M(4) | (2) | 44M(2)
44M(5) | (4) | 44M(4)
44M(5) | (2) | 44M(2)
45(3) | (2) | 45(2)
45(4) | (2) | 45(2)
45(5) | (4)(a) | 45(4)(a)
45(6) | (2) | 45(2)
45(8) | 72 | 72
45(8)(a) | (1) | 45(1)
45(8)(a) | (2) | 45(2)
45A(2) | (3) | 45A(3)
45A(2)(c) | (b) | 45A(2)(b)
45A(2)(d)(ii) | (c) | 45A(2)(c)
45A(3) | (2) | 45A(2)
45A(5) | (1) | 45A(1)
45A(5) | (2) | 45A(2)
45A(5) | (4) | 45A(4)
45A(7) | 72 | 72
46(3) | (1) | 46(1)
46(3) | (2) | 46(2)
47(2) | (1) | 47(1)
47(2) | 56A | 56A
47(3) | (1) | 47(1)
47(3) | 56A | 56A
47(4) | (3) | 47(3)
47(5) | (3) | 47(3)
47(6) | (5) | 47(5)
47(6) | (3) | 47(3)
47A(3) | (1) | 47A(1)
47A(3) | (2) | 47A(2)
47A(3) | 56A | 56A
47A(4) | (1) | 47A(1)
47A(4) | (2) | 47A(2)
47A(4) | (1) | 47A(1)
47A(4) | (2) | 47A(2)
47A(4) | 56A | 56A
47A(5) | (4) | 47A(4)
47A(6) | (4) | 47A(4)
47A(7) | (6) | 47A(6)
47A(7) | (4) | 47A(4)
48(3) | (2) | 48(2)
50(3) | (2)(c) | 50(2)(c)
50(4) | (2)(d) | 50(2)(d)
50(5) | (4) | 50(4)
50(5) | (2)(d) | 50(2)(d)
50(6) | (1) | 50(1)
50(6) | (2)(b) | 50(2)(b)
50(6) | (d) | 50(2)(d)
50(6) | 56A | 56A
55A(4) | (1) | 55A(1)
55B(2) | (1) | 55B(1)
57(2) | (1)(a) | 57(1)(a)
59(1)(a) | 45A | 45A
60(2) | (1) | 60(1)
60(3) | (1) | 60(1)
61(2) | (1) | 61(1)
62(1) | 61 | 61
62(4) | 61 | 61
63 | 61 | 61
64 | 61 | 61
65(1) | 61 | 61
68A(2) | (1) | 68A(1)
68A(2)(c) | 33(2)(b) | 33(2)(b)
68A(2)(c) | 47(4) | 47(4)
68A(2)(c) | (5) | 47(5)
68A(2)(c) | 47A(5) | 47A(5)
68A(2)(c) | (6) | 47A(6)
70(2) | (1) | 70(1)
72(2) | (1) | 72(1)
72A(1) | 72 | 72
72A(1)(c) | 72 | 72
72A(2) | (1) | 72A(1)
72A(3) | (1) | 72A(1)
72A(6) | (1) | 72A(1)
72A(7) | (1) | 72A(1)
72B(3) | (1) | 72B(1)
73(3) | (5) | 73(5)
73(5)(a) | 2 | 2
73(5)(b) | 38 | 38
73(5)(c)(i) | 2 | 2
73(5)(c)(ii) | 38 | 38"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Registration of Deeds Act 1988. -/
noncomputable def toRegistrationOfDeedsAct : Tree Ref := refs% "
Sch1:9(4) | 11 | 11"

theorem toRegistrationOfDeedsAct_checked : Checked provisions RegistrationOfDeedsAct.provisions toRegistrationOfDeedsAct .nil :=
  checked RegistrationOfDeedsAct.sorted (by decide +kernel)

/-- To Sewerage and Drainage Act 1999. -/
noncomputable def toSewerageAndDrainageAct : Tree Ref := refs% "
2(b) | 2 | 2
2(b) | 2 | 2
2(b) | 2 | 2
40Q(7) | 11(2) | 11(2)"

theorem toSewerageAndDrainageAct_checked : Checked provisions SewerageAndDrainageAct.provisions toSewerageAndDrainageAct .nil :=
  checked SewerageAndDrainageAct.sorted (by decide +kernel)

/-- To Telecommunications Act 1999. -/
noncomputable def toTelecommunicationsAct : Tree Ref := refs% "
2(d) | 2 | 2"

theorem toTelecommunicationsAct_checked : Checked provisions TelecommunicationsAct.provisions toTelecommunicationsAct .nil :=
  checked TelecommunicationsAct.sorted (by decide +kernel)

/-- To Public Sector (Governance) Act 2018. -/
noncomputable def toPublicSectorGovernanceAct : Tree Ref := refs% "
8(1) | 5 | 5"

theorem toPublicSectorGovernanceAct_checked : Checked provisions PublicSectorGovernanceAct.provisions toPublicSectorGovernanceAct .nil :=
  checked PublicSectorGovernanceAct.sorted (by decide +kernel)

/-- To Interpretation Act 1965. -/
noncomputable def toInterpretationAct : Tree Ref := refs% "
16 | 33A | 33A"

theorem toInterpretationAct_checked : Checked provisions InterpretationAct.provisions toInterpretationAct .nil :=
  checked InterpretationAct.sorted (by decide +kernel)

/-- To Land Acquisition Act 1966. -/
noncomputable def toLandAcquisitionAct : Tree Ref := refs% "
40F(1) | 49 | 49
40F(2) | 49 | 49
40F(2) | 49A | 49A
40F(2)(a) | 49(1) | 49(1)
40F(2)(b) | 42 | 42
40F(2)(d) | 49A | 49A
40F(2)(d) | 42 | 42"

theorem toLandAcquisitionAct_checked : Checked provisions LandAcquisitionAct.provisions toLandAcquisitionAct .nil :=
  checked LandAcquisitionAct.sorted (by decide +kernel)

/-- To Insolvency, Restructuring and Dissolution Act 2018. -/
noncomputable def toInsolvencyRestructuringAndDissolutionAct : Tree Ref := refs% "
41(8)(b) | 397 | 397
44A(1)(d) | 7 | Part7
44A(1)(d) | 2(1) | 2(1)
44A(1)(d) | 245 | 245
44I(1)(e) | 71 | 71
44I(1)(f) | 7 | Part7
44I(1)(g) | 94 | 94
44I(2)(a) | 71 | 71
44K(3)(b) | 7 | Part7
44L(3)(a) | 71 | 71
44L(3)(c) | 94(7) | 94(7)
44L(7)(a) | 125(2) | 125(2)
44L(7)(b) | 246(2) | 246(2)"

theorem toInsolvencyRestructuringAndDissolutionAct_checked : Checked provisions InsolvencyRestructuringAndDissolutionAct.provisions toInsolvencyRestructuringAndDissolutionAct .nil :=
  checked InsolvencyRestructuringAndDissolutionAct.sorted (by decide +kernel)

/-- To Government Proceedings Act 1956. -/
noncomputable def toGovernmentProceedingsAct : Tree Ref := refs% "
41(8)(b) | 10 | 10"

theorem toGovernmentProceedingsAct_checked : Checked provisions GovernmentProceedingsAct.provisions toGovernmentProceedingsAct .nil :=
  checked GovernmentProceedingsAct.sorted (by decide +kernel)

/-- To Business Trusts Act 2004. -/
noncomputable def toBusinessTrustsAct : Tree Ref := refs% "
44A(1)(b) | 2 | 2
44A(1)(d) | 2 | 2
44A(1)(d) | 2 | 2"

theorem toBusinessTrustsAct_checked : Checked provisions BusinessTrustsAct.provisions toBusinessTrustsAct .nil :=
  checked BusinessTrustsAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
44A(1)(b) | 4(1) | 4(1)
44A(1)(b) | 4(1) | 4(1)
44A(1)(d) | 4(1) | 4(1)
44A(1)(d) | 4(1) | 4(1)
44I(1)(e) | 210 | 210
44I(2)(a) | 210 | 210
44L(3)(a) | 210 | 210"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
44A(1)(d) | 2(1) | 2(1)
44L(7)(c) | 3(2) | Sch5:3(2)
44L(7)(c) | Fifth | Sch5"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Securities and Futures Act 2001. -/
noncomputable def toSecuritiesAndFuturesAct : Tree Ref := refs% "
44C(9) | 81SF | 81SF
44H(1)(b) | 2(1) | 2(1)"

theorem toSecuritiesAndFuturesAct_checked : Checked provisions SecuritiesAndFuturesAct.provisions toSecuritiesAndFuturesAct .nil :=
  checked SecuritiesAndFuturesAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
73(5)(a) | IV | earlierVersion
73(5)(a) | V | earlierVersion
73(5)(a) | VII | earlierVersion
73(5)(a) | VIII | earlierVersion
73(5)(a) | IX | earlierVersion
73(5)(a) | X | earlierVersion
73(5)(a) | 130 | earlierVersion
73(5)(b) | VIII | earlierVersion
73(5)(c)(i) | IV | earlierVersion
73(5)(c)(i) | V | earlierVersion
73(5)(c)(i) | VII | earlierVersion
73(5)(c)(i) | VIII | earlierVersion
73(5)(c)(i) | IX | earlierVersion
73(5)(c)(i) | X | earlierVersion
73(5)(c)(i) | 130 | earlierVersion
73(5)(c)(ii) | VIII | earlierVersion
73(6) | 62 | earlierVersion
73(6) | 65 | earlierVersion"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1162, 478, 0, 18, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toRegistrationOfDeedsAct.size + toSewerageAndDrainageAct.size + toTelecommunicationsAct.size + toPublicSectorGovernanceAct.size + toInterpretationAct.size + toLandAcquisitionAct.size + toInsolvencyRestructuringAndDissolutionAct.size + toGovernmentProceedingsAct.size + toBusinessTrustsAct.size + toCompaniesAct.size + toLimitedLiabilityPartnershipsAct.size + toSecuritiesAndFuturesAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toRegistrationOfDeedsAct_checked
#print axioms toSewerageAndDrainageAct_checked
#print axioms toTelecommunicationsAct_checked
#print axioms toPublicSectorGovernanceAct_checked
#print axioms toInterpretationAct_checked
#print axioms toLandAcquisitionAct_checked
#print axioms toInsolvencyRestructuringAndDissolutionAct_checked
#print axioms toGovernmentProceedingsAct_checked
#print axioms toBusinessTrustsAct_checked
#print axioms toCompaniesAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toSecuritiesAndFuturesAct_checked

end Law.PublicUtilitiesAct
