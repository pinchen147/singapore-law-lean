import Law
import Tables.BuildingControlAct
import Tables.BuildingAndConstructionAuthorityAct
import Tables.PlanningAct
import Tables.HousingAndDevelopmentAct
import Tables.LimitedLiabilityPartnershipsAct
import Tables.PropertyTaxAct
import Tables.CompaniesAct
import Tables.WorkplaceSafetyAndHealthAct
/-! Building Control Act 1989. 2020 Revised Edition. 519 cross-references, each written `where it stands | the words used | what it cites`. -/
namespace Law.BuildingControlAct

/-- To provisions of this Act. -/
noncomputable def own : Tree Ref := refs% "
2(1) | 16 | 16
2(1) | 16 | 16
2(1) | 5(3) | 5(3)
2(1) | 5A | Part5A
2(1)(g) | 49 | 49
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(c) | (c) | 2(1)(c)
2(1)(c) | 12 | 12
2(1)(c) | 3(1) | 3(1)
2(1)(d) | 4(d) | 4(d)
2(1)(d) | 7(1)(b) | 7(1)(b)
2(1)(d) | 5 | 5
2(1)(d) | 5A | 5A
2(1)(c) | (a) | 2(1)(a)
2(1)(c) | (b) | 2(1)(b)
2(1)(e) | (a) | 2(1)(a)
2(1)(e) | (d) | 2(1)(d)
2(1)(a) | (b) | 2(1)(b)
2(1)(a) | (c) | 2(1)(c)
2(1)(a) | (d) | 2(1)(d)
2(1)(b) | (c) | 2(1)(c)
2(1)(b)(ii) | (d) | 2(1)(d)
2(1)(d) | 22C | 22C
2(1)(b) | 10 | 10
2(1)(b) | 7(1)(c) | 7(1)(c)
2(1)(b) | 16 | 16
2(1)(b) | 5A | Part5A
2(1)(d) | 12(3) | 12(3)
2(1)(a) | 5 | 5
2(1)(b) | 5 | 5
2(3) | (1) | 2(1)
2(4A) | (4)(b) | 2(4)(b)
2(5)(b) | (a) | 2(5)(a)
2(5)(c) | (a) | 2(5)(a)
2(5)(c) | (a) | 2(5)(a)
3(3) | (2) | 3(2)
3(3)(c) | (2)(b) | 3(2)(b)
3(3)(c) | (c) | 3(2)(c)
4(b) | 3 | Part3
4(c) | 30 | 30
5(2)(d)(ii) | (i) | 5(2)(d)(i)
5(3) | (1) | 5(1)
5(4) | (3)(b) | 5(3)(b)
5(6) | (5) | 5(5)
5A(1) | 5(3)(a) | 5(3)(a)
5A(2) | (1) | 5A(1)
5A(2)(a) | 5(2)(b)(i) | 5(2)(b)(i)
5A(2)(a) | (ii) | 5(2)(b)(ii)
5A(2)(b)(ii) | (i) | 5A(2)(b)(i)
5A(3) | 5 | 5
5B(1) | 5 | 5
5B(1) | 5A | 5A
5B(2) | 5 | 5
5B(2) | 5A | 5A
5B(3) | (2) | 5B(2)
5B(3) | 5 | 5
5B(3) | 5A | 5A
6(1)(c) | 8 | 8
6(1)(c) | 11 | 11
6(2)(b)(i) | 8 | 8
6(2)(b)(i) | 11 | 11
6(2)(b)(ii) | 8 | 8
6(2)(b)(ii) | 11 | 11
6(2)(d) | (b) | 6(2)(b)
6(2)(d)(ii) | 10(1) | 10(1)
6(2)(d)(ii) | (2) | 10(2)
6(3) | (1) | 6(1)
6(3)(c) | 8 | 8
6(3)(c) | 11 | 11
6(5)(c) | 8 | 8
6(5)(c) | 11 | 11
6A(2) | (1) | 6A(1)
7(2)(a) | 8(1)(d)(ii) | 8(1)(d)(ii)
7(2)(a) | 11(1)(d)(ii) | 11(1)(d)(ii)
7(2)(a) | (iii)(B) | 11(1)(d)(iii)(B)
7(2)(b) | 10 | 10
7(2)(b) | (a) | 7(2)(a)
7(3) | (1) | 7(1)
7(3) | (2) | 7(2)
7A(1) | (3) | 7A(3)
7A(2) | (1) | 7A(1)
7A(3) | (1) | 7A(1)
7A(4) | (3) | 7A(3)
7A(5) | (1) | 7A(1)
7A(6) | (5) | 7A(5)
7A(6) | (1) | 7A(1)
7A(7) | (5) | 7A(5)
8(1)(a) | (c) | 8(1)(c)
8(1)(b) | (c) | 8(1)(c)
8(1)(d) | (c) | 8(1)(c)
8(1)(d)(i) | (a) | 8(1)(a)
8(1)(d)(ii) | (b) | 8(1)(b)
8(1)(e)(ii) | (i) | 8(1)(e)(i)
8(1)(f)(ii) | (c) | 8(1)(c)
8(2) | (1) | 8(1)
8(2)(a) | (1) | 8(1)
8(4) | (2)(b) | 8(2)(b)
8(5) | (3) | 8(3)
8(6) | (3) | 8(3)
9(1) | 8 | 8
9(1) | 11 | 11
9(1)(a)(ii) | 6A | 6A
9(1)(c)(i) | 10 | 10
9(1)(c)(iii) | 8 | 8
9(1)(c)(iii) | 11 | 11
9(2) | (1)(a) | 9(1)(a)
9(3) | (2)(b)(ii) | 9(2)(b)(ii)
9(4) | 8 | 8
9(4) | 11 | 11
9(4)(a)(ii) | 6A | 6A
9(4)(b)(ii) | 6A | 6A
9(5) | 8 | 8
9(5) | 11 | 11
9(6) | 10 | 10
9(6) | 10(5) | 10(5)
9(6) | 8 | 8
9(6) | 11 | 11
9(7) | 8 | 8
9(7) | 11 | 11
9(7)(e) | (c) | 9(7)(c)
9(7)(e) | (d) | 9(7)(d)
9(8) | 8 | 8
9(8) | 11 | 11
9(8) | (1)(a) | 9(1)(a)
9(8) | (2)(b) | 9(2)(b)
9(8A) | (2)(b)(ii) | 9(2)(b)(ii)
9(8A) | (3) | 9(3)
9(9) | 8 | 8
9(9) | (4)(a) | 9(4)(a)
9(9) | (b) | 9(4)(b)
9(10)(a) | 8 | 8
9(10)(a) | 11 | 11
9(10)(a) | (1)(b) | 9(1)(b)
9(10)(b) | 8 | 8
9(10)(b) | (4)(c) | 9(4)(c)
9(10)(b) | (d) | 9(4)(d)
9(10)(b) | (e) | 9(4)(e)
9(10)(b) | (7) | 9(7)
9(10)(d) | (1)(b) | 9(1)(b)
9(10)(d) | (4)(c) | 9(4)(c)
9(10)(d) | (d) | 9(4)(d)
9(10)(d) | (e) | 9(4)(e)
9(11)(a) | 8 | 8
9(11)(a) | 11 | 11
9(11)(a) | (5) | 9(5)
9(11)(b) | 8 | 8
9(11)(b) | (4)(f) | 9(4)(f)
9(11)(b) | (5) | 9(5)
9(12) | (1)(b) | 9(1)(b)
9(12) | (4)(c) | 9(4)(c)
10(1) | 8 | 8
10(1) | 11 | 11
10(2) | 8 | 8
10(2) | 11 | 11
10(5)(b) | 9(1)(c) | 9(1)(c)
10(6) | (5) | 10(5)
10(7) | (4) | 10(4)
10(8) | (5) | 10(5)
10(9) | (6) | 10(6)
11(1)(a)(ii) | 6A | 6A
11(1)(a)(iii) | 9(1)(c) | 9(1)(c)
11(1)(a)(iv) | 6A | 6A
11(1)(c) | 9(1)(c) | 9(1)(c)
11(1)(d)(iii)(A) | (i) | 11(1)(d)(i)
11(1)(d)(iii)(B) | (ii) | 11(1)(d)(ii)
11(1)(e) | (a) | 11(1)(a)
11(1)(f) | 6A | 6A
11(2)(a)(ii) | 6A | 6A
11(2)(a)(iv) | 6A | 6A
11(3) | (2) | 11(2)
11(3) | 8(1)(f)(ii) | 8(1)(f)(ii)
11(4) | 8 | 8
11(4) | (1) | 11(1)
11(4) | (2) | 11(2)
11(5) | 8 | 8
11(6) | (1)(a) | 11(1)(a)
11(6) | (2)(a) | 11(2)(a)
11(6) | (3) | 11(3)
11(7)(a) | (1)(b) | 11(1)(b)
11(7)(a) | (c) | 11(1)(c)
11(7)(b) | (2)(b) | 11(2)(b)
11(7)(d) | (1)(b) | 11(1)(b)
11(7)(d) | (c) | 11(1)(c)
11(7)(d) | (2)(b) | 11(2)(b)
11(8) | (1)(b) | 11(1)(b)
11(8) | (2)(b) | 11(2)(b)
11(9)(a) | (1)(d) | 11(1)(d)
11(9)(a) | (e) | 11(1)(e)
11(9)(a) | (f) | 11(1)(f)
11(9)(a) | (g) | 11(1)(g)
11(9)(a) | (h) | 11(1)(h)
11(9)(a) | (4) | 11(4)
11(9)(b) | (2)(c) | 11(2)(c)
11(9)(b) | (4) | 11(4)
11(10) | (5) | 11(5)
12(2) | (1) | 12(1)
12(5) | (3) | 12(3)
12(6) | (1) | 12(1)
12(6) | (3) | 12(3)
13(3)(a)(i) | (b) | 13(3)(b)
14(1)(a) | 16 | 16
14(1)(b) | 16 | 16
14(1)(c) | 16 | 16
14(2) | (1) | 14(1)
14(3) | (1) | 14(1)
15(2) | (1) | 15(1)
16(2) | (1) | 16(1)
16(4) | 17 | 17
17(1) | 22 | 22
17(1)(b) | 15(1) | 15(1)
17(1)(e) | 18(4) | 18(4)
17(1)(e) | (5) | 18(5)
17(2)(b) | 18(4) | 18(4)
17(2)(b) | (5) | 18(5)
17(3) | (1) | 17(1)
17(3) | (2) | 17(2)
17(4)(b) | (3) | 17(3)
17(5) | (1) | 17(1)
17(5) | (2) | 17(2)
17(5) | (4)(a) | 17(4)(a)
17(6) | (5) | 17(5)
17(6)(a) | (4)(b) | 17(4)(b)
17(6)(c) | (4)(a) | 17(4)(a)
17(7)(a) | 16(3) | 16(3)
17(8) | 14 | 14
17(9) | 16(3) | 16(3)
17(10) | (11) | 17(11)
17(11) | (1) | 17(1)
18(2) | 8(1) | 8(1)
18(3) | (1) | 18(1)
18(3) | (2) | 18(2)
18(4) | 5(2)(d) | 5(2)(d)
18(4) | 5A | 5A
18(4)(b)(ii) | 5(2)(d) | 5(2)(d)
18(4)(b)(ii) | 5A | 5A
18(5) | 5(2)(d) | 5(2)(d)
18(5) | 5A | 5A
18(10)(d) | (4) | 18(4)
19(2) | (1) | 19(1)
19(3) | (1) | 19(1)
19(4) | (1) | 19(1)
19(5) | (4) | 19(4)
19(5) | (1) | 19(1)
19(6) | (4) | 19(4)
20(1)(a) | 5 | 5
20(1)(a) | 5A | 5A
20(1)(b) | 6 | 6
20(2)(a) | 5 | 5
20(2)(a) | 5A | 5A
20(2)(b) | 6 | 6
21(1) | 20 | 20
21(2) | (1) | 21(1)
21(3) | (2) | 21(2)
21(5) | 20 | 20
22(1)(a) | 5 | 5
22(1)(a) | 5A | 5A
22(1)(b) | 6 | 6
22(1)(c) | 6A | 6A
22(1)(d) | 7A(3) | 7A(3)
22(1)(d) | 7(1) | 7(1)
22(1)(e) | 15 | 15
22(1)(f) | 22FG | 22FG
22(2) | 17 | 17
22(2A) | 22FI | 22FI
22A(2) | 22C | 22C
22A(2) | 22C | 22C
22A(2) | 22C | 22C
22B(2) | (1) | 22B(1)
22B(3) | (2) | 22B(2)
22B(4) | 22C | 22C
22C(2) | (1) | 22C(1)
22D(2)(b)(ii) | 2 | Part2
22E(2) | (1)(a) | 22E(1)(a)
22E(3) | (2) | 22E(2)
22E(4) | (2) | 22E(2)
22E(5) | (2) | 22E(2)
22F(1) | 22E(2) | 22E(2)
22F(2) | (1) | 22F(1)
22F(3) | 22E(2) | 22E(2)
22FA | 22FG | 22FG
22FB(1)(b) | (a) | 22FB(1)(a)
22FB(2) | (5) | 22FB(5)
22FB(3) | (1) | 22FB(1)
22FB(4) | (3) | 22FB(3)
22FB(7) | (1)(a) | 22FB(1)(a)
22FB(8) | (1) | 22FB(1)
22FB(9)(a) | (7) | 22FB(7)
22FB(9)(b) | (7)(c) | 22FB(7)(c)
22FC | 22FB | 22FB
22FC | 22FB(1)(a) | 22FB(1)(a)
22FC(a) | 22FB(5) | 22FB(5)
22FD(1) | (2) | 22FD(2)
22FD(1) | 22FB | 22FB
22FD(3) | (2) | 22FD(2)
22FD(4) | (3) | 22FD(3)
22FE(1)(a) | 22FC | 22FC
22FE(1)(b)(i) | 22FB(1)(a) | 22FB(1)(a)
22FE(1)(b)(i) | (5) | 22FE(5)
22FE(4) | (1)(b) | 22FE(1)(b)
22FE(5) | 22FB(1)(a) | 22FB(1)(a)
22FE(5) | (1)(b) | 22FE(1)(b)
22FE(6) | (1) | 22FE(1)
22FE(7) | (4) | 22FE(4)
22FE(7) | (5) | 22FE(5)
22FE(8)(a) | (3) | 22FE(3)
22FE(8)(b) | (3)(b) | 22FE(3)(b)
22FF(1) | (2) | 22FF(2)
22FF(2) | (1) | 22FF(1)
22FF(2)(b)(i) | 22FE(1)(b)(i) | 22FE(1)(b)(i)
22FF(3) | (1) | 22FF(1)
22FF(3)(a) | 22FG | 22FG
22FF(4) | (3) | 22FF(3)
22FG(1) | 22FF | 22FF
22FH(1) | 22FF | 22FF
22FH(2)(a) | (1) | 22FH(1)
22FH(2)(b) | (1)(c) | 22FH(1)(c)
22FI(1) | 22 | 22
22FI(2) | (1) | 22FI(1)
22FJ(2) | (1) | 22FJ(1)
22FJ(3) | (2) | 22FJ(2)
23(1)(e) | (2) | 23(2)
23(2) | (1)(a) | 23(1)(a)
23(2) | (b) | 23(1)(b)
23(2) | (c) | 23(1)(c)
23(2)(c) | 3 | Part3
23(3) | (1) | 23(1)
23(3) | (1) | 23(1)
23(3) | (2) | 23(2)
23(3) | 6 | 6
23(4) | (2) | 23(2)
23(5) | (4) | 23(4)
23(5) | (2) | 23(2)
23(5)(b) | (2) | 23(2)
23(5)(d) | (2) | 23(2)
23(6) | (2) | 23(2)
23(7) | (6) | 23(6)
23(8) | (1)(d) | 23(1)(d)
23(9) | (8) | 23(8)
23(10) | (8) | 23(8)
23(11) | (10) | 23(10)
23(11) | (8) | 23(8)
24(1)(b) | 3 | Part3
24(2) | (1) | 24(1)
24(2)(a) | (1) | 24(1)
24(3) | (2) | 24(2)
24(4) | (1) | 24(1)
24(5) | (4) | 24(4)
24(5) | (1) | 24(1)
24(6) | (2) | 24(2)
24(7) | (6) | 24(6)
24A(1)(b) | (a) | 24A(1)(a)
24A(2) | (1) | 24A(1)
24A(3) | (2) | 24A(2)
24A(4) | (2) | 24A(2)
24A(5) | (1) | 24A(1)
24A(6) | (5) | 24A(5)
24A(6) | (1) | 24A(1)
25(3A) | (3) | 25(3)
25(5) | (4) | 25(4)
25(6)(a) | (3) | 25(3)
25A(2)(a) | (1) | 25A(1)
25A(2)(b) | (1) | 25A(1)
25A(3) | (2) | 25A(2)
25A(4) | (2) | 25A(2)
26(1)(d) | (a) | 26(1)(a)
26(1)(d) | (b) | 26(1)(b)
26(1)(d) | (c) | 26(1)(c)
28(1) | (2) | 28(2)
28(1) | (2A) | 28(2A)
28(2) | (1) | 28(1)
28(2A) | (1) | 28(1)
28(3) | (1) | 28(1)
28(4) | (1) | 28(1)
28(5A) | (5) | 28(5)
28(6)(c) | (1) | 28(1)
28(7) | (6)(b) | 28(6)(b)
28(8) | (1) | 28(1)
28(9) | (3) | 28(3)
28(9) | (4) | 28(4)
28(9) | (7) | 28(7)
28(9) | (1) | 28(1)
28(9) | (7) | 28(7)
28(10) | (6)(a) | 28(6)(a)
28(10) | (b) | 28(6)(b)
28(10) | (c) | 28(6)(c)
29(1) | 28 | 28
29(4)(a) | 28 | 28
29(4)(b) | 28 | 28
29(5) | (1) | 29(1)
29A(1) | 2 | Part2
29A(1) | 3(2) | 3(2)
29A(1)(d) | 29L | 29L
29A(3)(a) | 2 | Part2
29A(3)(b) | 10 | 10
29B(3) | (1) | 29B(1)
29B(3) | (2) | 29B(2)
29B(4) | (2) | 29B(2)
29C(2)(a) | (1)(b) | 29C(1)(b)
29E(3) | 29F | 29F
29E(3) | 29G | 29G
29E(3) | (1) | 29E(1)
29F(1) | (2) | 29F(2)
29F(1) | (4) | 29F(4)
29F(1) | (5) | 29F(5)
29F(1)(c)(ii) | (i) | 29F(1)(c)(i)
29F(2) | (4) | 29F(4)
29F(2) | (5) | 29F(5)
29F(2)(a) | (1) | 29F(1)
29F(3) | (4) | 29F(4)
29F(4) | (1) | 29F(1)
29F(4) | (2) | 29F(2)
29F(4) | (3) | 29F(3)
29G(1) | (4) | 29G(4)
29G(1)(c)(ii) | (i) | 29G(1)(c)(i)
29G(2) | (4) | 29G(4)
29G(2)(a) | (1) | 29G(1)
29G(3) | (4) | 29G(4)
29G(4) | (1) | 29G(1)
29G(4) | (2) | 29G(2)
29G(4) | (3) | 29G(3)
29H(1)(a) | (2) | 29H(2)
29H(1)(b) | (a) | 29H(1)(a)
29H(3)(a) | (1)(a) | 29H(1)(a)
29I(1) | 29C(1)(b) | 29C(1)(b)
29I(2)(a)(ii) | 29F(1)(d)(ii) | 29F(1)(d)(ii)
29I(2)(a)(ii) | 29G(1)(d)(ii) | 29G(1)(d)(ii)
29I(3)(b) | 29F(2)(c) | 29F(2)(c)
29I(3)(b) | 29G(2)(c) | 29G(2)(c)
29I(4)(b) | 29F(3)(f) | 29F(3)(f)
29I(4)(b) | 29G(3)(f) | 29G(3)(f)
29I(5)(b) | 29F(2)(b) | 29F(2)(b)
29I(5)(b) | (3)(e) | 29F(3)(e)
29I(5)(b) | 29G(2)(b) | 29G(2)(b)
29I(5)(b) | (3)(e) | 29G(3)(e)
29I(6) | (1) | 29I(1)
29I(6) | (5) | 29I(5)
29I(6) | (1) | 29I(1)
29I(6) | (5) | 29I(5)
29I(8) | (7)(b) | 29I(7)(b)
29J(1) | (3) | 29J(3)
29J(1)(a) | 29H(1) | 29H(1)
29J(1)(a) | (3) | 29H(3)
29J(1)(a) | 29I(1) | 29I(1)
29J(1)(a) | (5) | 29I(5)
29J(1)(b) | 29I(6) | 29I(6)
29J(1)(c)(i) | 29I(2) | 29I(2)
29J(1)(c)(ii) | 29I(3) | 29I(3)
29J(1)(j) | (2)(b) | 29J(2)(b)
29J(1)(j) | (d) | 29J(2)(d)
29J(3) | (1) | 29J(1)
29J(3) | (2) | 29J(2)
29J(6) | 29K | 29K
29J(8) | (7)(b) | 29J(7)(b)
29K(2) | 29H | 29H
29K(2) | 29I | 29I
29K(3)(a) | 29J | 29J
29K(3)(b) | 29J(2) | 29J(2)
29L(b) | 29F(3)(c) | 29F(3)(c)
29L(b) | 29G(3)(c) | 29G(3)(c)
29L(c) | 29H | 29H
31(2) | (1) | 31(1)
33(1)(d) | 9(4) | 9(4)
33(1)(d) | 11(1)(c) | 11(1)(c)
33(1A) | (1) | 33(1)
33(1A) | (1) | 33(1)
33(2) | (1A) | 33(1A)
33(3) | (1A) | 33(1A)
33(4) | (1)(d) | 33(1)(d)
33(4) | (1) | 33(1)
33(4) | (1) | 33(1)
33(4A) | (4) | 33(4)
33(5) | (4) | 33(4)
33(6) | (1) | 33(1)
37(1) | (3) | 37(3)
37(2A) | (2) | 37(2)
37(3) | (2A) | 37(2A)
37(4) | (2) | 37(2)
37(5) | (2A) | 37(2A)
38(1) | 37 | 37
38(2) | 37 | 37
39 | 37(3) | 37(3)
39 | 38(1) | 38(1)
40(2) | (1) | 40(1)
41(2) | (1) | 41(1)
42(1A) | (1) | 42(1)
42(5)(a) | (1) | 42(1)
42(5)(b) | (1) | 42(1)
42(5)(c) | (1A) | 42(1A)
42(5)(d) | (1A) | 42(1A)
43(2) | (1) | 43(1)
45(1A) | 37(2) | 37(2)
45(2) | 33 | 33
49(2) | (1) | 49(1)
49(2)(ed) | 3B | Part3B
49(2)(fa) | 25A | 25A
49(2)(s) | 33 | 33
50(1) | 49 | 49
50(2) | (1) | 50(1)
50(3) | (1) | 50(1)
51(1) | (2) | 51(2)"

theorem own_checked : Checked provisions provisions own .nil :=
  checked sorted (by decide +kernel)

/-- To Building and Construction Authority Act 1999. -/
noncomputable def toBuildingAndConstructionAuthorityAct : Tree Ref := refs% "
2(1)(g) | 3 | 3"

theorem toBuildingAndConstructionAuthorityAct_checked : Checked provisions BuildingAndConstructionAuthorityAct.provisions toBuildingAndConstructionAuthorityAct .nil :=
  checked BuildingAndConstructionAuthorityAct.sorted (by decide +kernel)

/-- To Planning Act 1998. -/
noncomputable def toPlanningAct : Tree Ref := refs% "
2(1)(c) | 5 | 5
5B(1)(a) | 12 | 12
5B(1)(a) | 20 | 20"

theorem toPlanningAct_checked : Checked provisions PlanningAct.provisions toPlanningAct .nil :=
  checked PlanningAct.sorted (by decide +kernel)

/-- To Housing and Development Act 1959. -/
noncomputable def toHousingAndDevelopmentAct : Tree Ref := refs% "
2(1)(d) | 3 | 3"

theorem toHousingAndDevelopmentAct_checked : Checked provisions HousingAndDevelopmentAct.provisions toHousingAndDevelopmentAct .nil :=
  checked HousingAndDevelopmentAct.sorted (by decide +kernel)

/-- To Limited Liability Partnerships Act 2005. -/
noncomputable def toLimitedLiabilityPartnershipsAct : Tree Ref := refs% "
2(1)(d) | 2(1) | 2(1)"

theorem toLimitedLiabilityPartnershipsAct_checked : Checked provisions LimitedLiabilityPartnershipsAct.provisions toLimitedLiabilityPartnershipsAct .nil :=
  checked LimitedLiabilityPartnershipsAct.sorted (by decide +kernel)

/-- To Property Tax Act 1960. -/
noncomputable def toPropertyTaxAct : Tree Ref := refs% "
2(1)(e) | 10 | 10
26(1)(d) | 10 | 10"

theorem toPropertyTaxAct_checked : Checked provisions PropertyTaxAct.provisions toPropertyTaxAct .nil :=
  checked PropertyTaxAct.sorted (by decide +kernel)

/-- To Companies Act 1967. -/
noncomputable def toCompaniesAct : Tree Ref := refs% "
2(4)(b) | 81 | 81
2(4)(c)(i) | 81 | 81
2(4A)(a) | 7(5) | 7(5)
2(4A)(a) | 81 | 81
2(4A)(b) | 7(4A) | 7(4A)
2(4A)(b) | 81 | 81
2(4A)(b)(i) | 6 | 6
2(4A)(b)(ii) | 7(4) | 7(4)"

theorem toCompaniesAct_checked : Checked provisions CompaniesAct.provisions toCompaniesAct .nil :=
  checked CompaniesAct.sorted (by decide +kernel)

/-- To Workplace Safety and Health Act 2006. -/
noncomputable def toWorkplaceSafetyAndHealthAct : Tree Ref := refs% "
29E(4)(e) | 7 | 7"

theorem toWorkplaceSafetyAndHealthAct_checked : Checked provisions WorkplaceSafetyAndHealthAct.provisions toWorkplaceSafetyAndHealthAct .nil :=
  checked WorkplaceSafetyAndHealthAct.sorted (by decide +kernel)

/-- Point to something this collection does not hold as a table. -/
noncomputable def outside : Tree Aside := aside% "
2(1)(d) | 8(1) | earlierLaw"

theorem outside_placed : Placed provisions outside := placed (by decide +kernel)

def counts : Counts := ⟨1247, 518, 0, 1, 0⟩

/-- Provisions, references looked up, of which missing, pointing outside, and unclear. -/
theorem counted : counts = ⟨provisions.size, own.size + toBuildingAndConstructionAuthorityAct.size + toPlanningAct.size + toHousingAndDevelopmentAct.size + toLimitedLiabilityPartnershipsAct.size + toPropertyTaxAct.size + toCompaniesAct.size + toWorkplaceSafetyAndHealthAct.size, 0, outside.size, 0⟩ := by
  decide +kernel

#print axioms counted
#print axioms own_checked
#print axioms toBuildingAndConstructionAuthorityAct_checked
#print axioms toPlanningAct_checked
#print axioms toHousingAndDevelopmentAct_checked
#print axioms toLimitedLiabilityPartnershipsAct_checked
#print axioms toPropertyTaxAct_checked
#print axioms toCompaniesAct_checked
#print axioms toWorkplaceSafetyAndHealthAct_checked

end Law.BuildingControlAct
