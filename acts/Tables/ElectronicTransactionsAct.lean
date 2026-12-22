import Law
/-! Electronic Transactions Act 2010. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ElectronicTransactionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (62 files). -/
def source : String := "35f0340dc7c02d2cee0baf34638b480e9d50927cf84dff826f58e25e6dcc4e2d"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch2 Sch2:1 Sch3 Sch3:Part1 Sch3:Part2 Sch3:Part3 Sch3:1 Sch3:1(1)
Sch3:1(1)(a) Sch3:1(1)(b) Sch3:1(1)(c) Sch3:1(1)(d) Sch3:1(2) Sch3:2 Sch3:3 Sch3:3(a) Sch3:3(b) Sch3:3(b)(i)
Sch3:3(b)(ii) Sch3:3(b)(iii) Sch3:3(b)(iv) Sch3:4 Sch3:5 Sch3:5(a) Sch3:5(b) Sch3:5(c) Sch3:5(d) Sch3:6 Sch3:7
Sch3:7(a) Sch3:7(b) Sch3:7(c) Sch3:8 Sch3:9 Sch3:10 Sch3:10(1) Sch3:10(2) Sch3:11 Sch3:11(a) Sch3:11(b)
Sch3:11(b)(i) Sch3:11(b)(ii) Sch3:12 Sch3:13 Sch3:13(1) Sch3:13(1)(a) Sch3:13(1)(b) Sch3:13(1)(c)
Sch3:13(1)(d) Sch3:13(2) Sch3:13(2)(a) Sch3:13(2)(b) Sch3:14 Sch3:14(1) Sch3:14(1)(a) Sch3:14(1)(b)
Sch3:14(1)(b)(i) Sch3:14(1)(b)(ii) Sch3:14(2) Sch3:14(2)(a) Sch3:14(2)(b) Sch3:14(2)(c) Sch3:14(2)(d)
Sch3:14(2)(e) Sch3:14(2)(f) Sch3:15 Sch3:15(1) Sch3:15(2) Sch3:15(2)(a) Sch3:15(2)(b) Sch3:15(2)(c)
Sch3:15(2)(d) Sch3:15(2)(e) Sch3:15(3) Sch3:16 Sch3:16(a) Sch3:16(b) Sch3:16(c) Sch3:17 Sch3:17(a) Sch3:17(b)
Sch3:17(c) Sch3:18 Sch3:18(1) Sch3:18(1)(a) Sch3:18(1)(b) Sch3:18(1)(c) Sch3:18(1)(d) Sch3:18(1)(e) Sch3:18(2)
Sch3:19 Sch3:19(1) Sch3:19(2) Sch3:20 Sch3:20(1) Sch3:20(2) Sch3:21 Sch3:21(1) Sch3:21(2) Sch3:22 Sch3:23
Sch3:23(1) Sch3:23(1)(a) Sch3:23(1)(a)(i) Sch3:23(1)(a)(ii) Sch3:23(1)(b) Sch3:23(2) Sch3:23(2)(a)
Sch3:23(2)(b) Sch3:23(2)(c) Sch3:24 Sch3:24(1) Sch3:24(2) Sch3:25 Sch4 Sch4:1 1 2 2(1) 2(1)(a) 2(1)(b) 2(2)
2(2)(a) 2(2)(b) 2(3) 2(3)(a) 2(3)(b) 2(3)(c) 2(3)(c)(i) 2(3)(c)(ii) 2(3)(d) 2(4) 3 3(a) 3(b) 3(c) 3(d) 3(e)
3(f) 3(g) 3(h) 4 4(1) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 6 7 8 8(a) 8(b) 8(b)(i) 8(b)(ii) 9
9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d) 9(2) 9(3) 9(4) 9(4)(a) 9(4)(b) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(2)
10(2)(a) 10(2)(b) 10(3) 10(4) 11 11(1) 11(2) 12 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(3) 13(4) 13(5) 13(6) 14 15
16 16(1) 16(2) 16(2)(a) 16(2)(b) 16(3) 16A 16A(1) 16A(1)(a) 16A(1)(b) 16A(1)(c) 16A(2) 16A(2)(a) 16A(2)(b)
16A(2)(b)(i) 16A(2)(b)(ii) 16A(2)(c) 16B 16B(1) 16B(2) 16C 16C(a) 16C(b) 16D 16D(1) 16D(2) 16D(3) 16D(3)(a)
16D(3)(b) 16E 16F 16G 16G(a) 16G(b) 16H 16H(1) 16H(1)(a) 16H(1)(b) 16H(1)(b)(i) 16H(1)(b)(ii) 16H(1)(b)(iii)
16H(2) 16I 16I(1) 16I(1)(a) 16I(1)(b) 16I(2) 16J 16K 16L 16M 16M(1) 16M(2) 16M(2)(a) 16M(2)(b) 16M(3)
16M(3)(a) 16M(3)(b) 16M(4) 16N 16N(1) 16N(2) 16N(2)(a) 16N(2)(b) 16N(3) 16N(4) 16N(4)(a) 16N(4)(b) 16N(5) 16O
16O(1) 16O(1)(a) 16O(1)(a)(i) 16O(1)(a)(ii) 16O(1)(a)(iii) 16O(1)(a)(iv) 16O(1)(a)(v) 16O(1)(a)(vi)
16O(1)(a)(vii) 16O(1)(b) 16O(2) 16O(3) 16P 16P(1) 16P(2) 16Q 16Q(1) 16Q(1)(a) 16Q(1)(b) 16Q(1)(c) 16Q(1)(d)
16Q(1)(e) 16Q(1)(f) 16Q(1)(g) 16Q(1)(h) 16Q(2) 16Q(2)(a) 16Q(2)(b) 16Q(3) 16R 16R(1) 16R(2) 16S 16S(1) 16S(2)
17 17(1) 17(2) 17(2)(a) 17(2)(b) 17(2)(c) 17(2)(d) 17(2)(e) 17(2)(f) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c)
18(1)(d) 18(2) 19 19(1) 19(2) 19(2)(a) 19(2)(b) 19(3) 20 20(1) 20(2) 21 21(1) 21(2) 21(3) 21(3)(a) 21(3)(b)
21(3)(c) 21(3)(d) 21(4) 22 22(1) 22(1)(a) 22(1)(b) 22(1)(c) 22(1)(d) 22(2) 22(2)(a) 22(2)(b) 22(2)(c) 22(2)(d)
22(2)(e) 22(2)(f) 22(2)(g) 22(3) 22(3)(a) 22(3)(b) 22(3)(c) 22(3)(d) 22(3)(e) 22(3)(e)(i) 22(3)(e)(ii)
22(3)(e)(iii) 22(3)(f) 22(4) 23 23(1) 23(1)(a) 23(1)(b) 23(2) 23(3) 24 24(1) 24(2) 25 25(1) 25(1)(a) 25(1)(b)
25(1)(c) 25(1)(d) 25(1)(e) 25(2) 25(2)(a) 25(2)(b) 25(2)(c) 25(2)(d) 25(2)(e) 25(3) 25(3)(a) 25(3)(b) 25(3)(c)
25(3)(d) 25(3)(e) 25(3)(f) 25(3)(g) 25(3)(h) 25(4) 26 26(1) 26(1)(a) 26(1)(b) 26(2) 26(3) 26(3)(a) 26(3)(b)
26(3)(c) 26(3)(d) 26(4) 27 27(1) 27(2) 27(3) 27(4) 27(5) 27(6) 28 28(1) 28(1)(a) 28(1)(b) 28(1)(c) 28(1)(d)
28(2) 28(3) 29 29(1) 29(1)(a) 29(1)(b) 29(2) 29(2)(a) 29(2)(b) 29(3) 29(3)(a) 29(3)(b) 30 30(a) 30(b) 31 32
32(1) 32(1)(a) 32(1)(b) 32(2) 32(3) 32(3)(a) 32(3)(b) 32(4) 32(4)(a) 32(4)(b) 32(5) 32(5)(a) 32(5)(b) 32(6) 33
34 35 36 36(1) 36(1)(a) 36(1)(b) 36(2) 36(3) 37 38 39 39(1) 39(2) 39(2)(a) 39(2)(b) 39(2)(c) Part1 Part2 Part3
Part2A Part2ADiv1 Part2ADiv2 Part2ADiv3 Part2ADiv4 Part2ADiv5 Part2ADiv6 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ElectronicTransactionsAct
