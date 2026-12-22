import Law
/-! Supreme Court of Judicature Act 1969. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SupremeCourtOfJudicatureAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (127 files). -/
def source : String := "05a7bfd6b7ae04b2f75c8229f42de1cae7ee5fe5781b1f5a9ef640afae3c8f27"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(a) Sch1:1(b) Sch1:1(c) Sch1:1(d) Sch1:2 Sch1:3 Sch1:4 Sch1:4(a) Sch1:4(b) Sch1:5 Sch1:5(a)
Sch1:5(b) Sch1:5(c) Sch1:6 Sch1:7 Sch1:8 Sch1:9 Sch1:10 Sch1:11 Sch1:12 Sch1:13 Sch1:14 Sch1:15 Sch1:16
Sch1:17 Sch1:18 Sch1:19 Sch1:20 Sch1:20(a) Sch1:20(b) Sch1:21 Sch1:22 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch3 Sch3:(a)
Sch3:(b) Sch3:(c) Sch3:(d) Sch4 Sch4:1 Sch4:1(b) Sch4:1(h) Sch4:1(i) Sch4:1(i)(i) Sch4:1(i)(ii) Sch4:1(j)
Sch4:1(k) Sch4:2 Sch5 Sch5:1 Sch5:2 Sch5:2(1) Sch5:2(2) Sch5:2(2)(a) Sch5:2(2)(b) Sch5:3 Sch5:3(a) Sch5:3(b)
Sch5:3(c) Sch5:3(d) Sch5:3(e) Sch5:3(e)(i) Sch5:3(e)(ii) Sch5:3(f) Sch5:3(g) Sch5:3(h) Sch5:3(h)(i)
Sch5:3(h)(ii) Sch5:3(i) Sch5:3(j) Sch5:3(k) Sch5:3(l) Sch5:3(l)(i) Sch5:3(l)(ii) Sch5:3(l)(iii) Sch5:3(l)(iv)
Sch5:3(l)(v) Sch5:3(l)(vi) Sch5:3(l)(vii) Sch5:3(l)(viii) Sch5:3(l)(ix) Sch5:3(l)(x) Sch5:3(m) Sch5:4
Sch5:4(1) Sch5:4(2) Sch6 Sch6:1 Sch6:1(a) Sch6:1(b) Sch6:1(c) Sch6:1(d) Sch6:1(e) Sch6:1(f) Sch6:1(g)
Sch6:1(h) Sch6:1(i) Sch6:1(i)(i) Sch6:1(i)(ii) Sch6:1(i)(iii) Sch6:1(i)(iv) Sch6:1(i)(v) Sch6:1(i)(vi)
Sch6:1(i)(vii) Sch6:1(i)(viii) Sch6:1(j) Sch6:1(k) Sch6:1(l) Sch7 Sch7:1 Sch7:1(1) Sch7:1(1)(a)
Sch7:1(1)(a)(i) Sch7:1(1)(a)(ii) Sch7:1(1)(b) Sch7:1(1)(c) Sch7:1(1)(d) Sch7:1(2) Sch7:1(2)(a) Sch7:1(2)(b)
Sch7:1(3) Sch7:2 Sch7:2(a) Sch7:2(b) Sch7:2(c) Sch7:2(d) Sch7:2(e) Sch7:2(f) Sch7:2(g) Sch7:2(h) Sch7:2(i)
Sch7:2(j) Sch7:2(k) Sch7:2(k)(i) Sch7:2(k)(i)(A) Sch7:2(k)(i)(B) Sch7:2(k)(ii) Sch7:3 Sch7:3(1) Sch7:3(1)(a)
Sch7:3(1)(a)(i) Sch7:3(1)(a)(ii) Sch7:3(1)(b) Sch7:3(1)(c) Sch7:3(1)(d) Sch7:3(2) Sch7:3(2)(a) Sch7:3(2)(b)
Sch7:3(3) Sch7:4 Sch7:4(a) Sch7:4(b) Sch7:4(c) Sch7:4(d) Sch7:4(e) Sch7:4(f) Sch7:4(g) Sch7:4(h) Sch7:4(i)
Sch7:4(j) Sch8 Sch8:1 Sch8:1(a) Sch8:1(b) Sch8:2 Sch8:2(a) Sch8:2(b) Sch9 Sch9:1 Sch9:1(a) Sch9:1(b) Sch9:1(c)
Sch9:1(d) Sch9:2 1 2 2(a) 2(b) 2(c) 3 4 4(a) 4(b) 4(c) 4(d) 4(e) 4(f) 5 5(1) 5(2) 5A 6 7 8 8(1) 8(2) 8(2A)
8(2A)(a) 8(2A)(b) 8(3) 8(3)(a) 8(3)(b) 8(4) 8(5) 8(5)(a) 8(5)(b) 8(5)(c) 8(6) 8(6)(a) 8(6)(b) 8(6)(c) 8(6)(d)
8(6)(e) 8(7) 8A 8A(1) 8A(2) 10 10(1) 10(2) 10(4) 10(5) 10(5)(a) 10(5)(b) 10(5)(c) 10(5)(d) 10(5)(e) 10A 10A(1)
10A(2) 10A(3) 10A(4) 10B 10B(1) 10B(2) 10B(2)(a) 10B(2)(b) 11 11(1) 11(2) 13 13(a) 13(b) 13(c) 13(d) 13(e) 14
14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(1)(d) 14(2) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(1)(d) 15(1)(e) 15(1)(f)
15(2) 16 16(1) 16(1)(a) 16(1)(a)(i) 16(1)(a)(ii) 16(1)(b) 16(2) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(1)(d)
17(1)(e) 17(1)(f) 17(1)(g) 17(1)(h) 17(2) 17A 17A(1) 17A(2) 17A(2)(a) 17A(2)(b) 17A(2)(c) 17A(3) 17A(3)(a)
17A(3)(b) 17A(3A) 17A(4) 17A(5) 17A(6) 17A(7) 17A(8) 17A(9) 18 18(1) 18(2) 18(3) 18A 18B 18B(1) 18B(2) 18C 18D
18D(1) 18D(1)(a) 18D(1)(b) 18D(1)(c) 18D(2) 18F 18F(1) 18F(1)(a) 18F(1)(b) 18F(1)(c) 18F(2) 18G 18H 18H(1)
18H(2) 18H(3) 18H(4) 18H(5) 18H(6) 18H(6)(a) 18H(6)(b) 18I 18I(1) 18I(1)(a) 18I(1)(b) 18I(2) 18J 18J(1) 18J(2)
18J(3) 18J(3)(a) 18J(3)(b) 18J(4) 18K 18K(1) 18K(1)(a) 18K(1)(b) 18K(2) 18L 18L(1) 18L(2) 18M 19 19(a) 19(b)
19(c) 19(d) 20 20(a) 20(b) 20(c) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(2A) 21(3) 22 22(1) 22(2) 23 24 25 26 27
27(1) 27(2) 27(3) 27(4) 28 28(1) 28(2) 28A 28A(1) 28A(2) 28A(2)(a) 28A(2)(a)(i) 28A(2)(a)(ii) 28A(2)(aa)
28A(2)(b) 28A(2)(c) 29 29(a) 29(b) 29A 29A(1) 29A(1)(a) 29A(1)(b) 29A(1)(c) 29A(2) 29A(2)(a) 29A(2)(b) 29A(3)
29B 29B(1) 29B(2) 29B(2)(a) 29B(2)(b) 29B(3) 29B(4) 29B(4)(a) 29B(4)(a)(i) 29B(4)(a)(ii) 29B(4)(b)
29B(4)(b)(i) 29B(4)(b)(ii) 29B(5) 29C 29C(1) 29C(2) 29C(3) 29D 29D(1) 29D(1)(a) 29D(1)(b) 29D(2) 29D(2)(a)
29D(2)(b) 29D(2)(c) 29D(2)(c)(i) 29D(2)(c)(ii) 29D(3) 29D(4) 29D(5) 29E 29E(1) 29E(1)(a) 29E(1)(b) 29E(2)
29E(2)(a) 29E(2)(b) 29E(3) 29E(4) 29E(5) 30 30(1) 30(2) 30(3) 30(3)(a) 30(3)(b) 31 31(1) 31(2) 31(3) 31(4) 32
32(1) 32(2) 32(3) 33 33(1) 33(2) 34 34(1) 34(1)(a) 34(1)(b) 34(2) 35 35(1) 35(2) 35(2)(a) 35(2)(b) 36 36(1)
36(1)(a) 36(1)(b) 36(2) 36(3) 36(3)(a) 36(3)(b) 37 37(1) 37(1)(a) 37(1)(b) 37(2) 38 38(1) 38(1)(a) 38(1)(b)
38(1)(c) 38(2) 38(2)(a) 38(2)(b) 38(3) 38(4) 39 40 40(1) 40(1)(a) 40(1)(b) 40(1)(c) 40(2) 40(3) 40(4) 40(4)(a)
40(4)(b) 40(5) 41 41(1) 41(2) 41(3) 41(4) 41(5) 41(6) 41(7) 41(7)(a) 41(7)(b) 42 43 43(1) 43(2) 43(3) 43(3)(a)
43(3)(b) 43(4) 44 45 45(1) 45(2) 46 47 47(1) 47(2) 47(3) 47(4) 47(4)(a) 47(4)(b) 47(4)(b)(i) 47(4)(b)(ii) 48
48(1) 48(2) 48(2)(a) 48(2)(b) 49 49(1) 49(2) 49(3) 50 50(1) 50(2) 50(3) 51 51(1) 51(2) 52 52(1) 52(1)(a)
52(1)(b) 52(2) 53 53(1) 53(2) 53(2)(a) 53(2)(b) 53(2)(c) 53(2)(d) 53(2)(d)(i) 53(2)(d)(ii) 53(2)(d)(ii)(A)
53(2)(d)(ii)(B) 54 54(1) 54(1)(a) 54(1)(b) 54(2) 54(3) 54(3)(a) 54(3)(b) 55 55(1) 55(1)(a) 55(1)(b) 55(2) 56
56(1) 56(1)(a) 56(1)(b) 56(1)(c) 56(2) 56(2)(a) 56(2)(b) 56(3) 56(4) 57 58 58(1) 58(1)(a) 58(1)(b) 58(1)(c)
58(2) 58(3) 58(4) 58(4)(a) 58(4)(b) 58(5) 59 59(1) 59(2) 59(3) 59(4) 59(5) 59(6) 59(7) 59(7)(a) 59(7)(b) 60
60A 60A(1) 60A(1)(a) 60A(1)(b) 60A(2) 60A(3) 60A(3)(a) 60A(3)(b) 60A(4) 60B 60C 60C(1) 60C(2) 60D 60D(a)
60D(b) 60D(c) 60D(d) 60D(e) 60D(f) 60E 60E(1) 60E(2) 60E(2)(a) 60E(2)(b) 60E(2)(c) 60E(2)(d) 61 61(1) 61(2) 62
62(1) 62(2) 63 63(1) 63(2) 64 64(1) 64(1)(a) 64(1)(b) 64(1)(c) 64(2) 65 65A 65A(1) 65A(2) 66 66(1) 66(2) 67
67(1) 67(2) 68 68(1) 68(2) 68(2)(a) 68(2)(b) 68(2)(c) 68(2)(c)(i) 68(2)(c)(ii) 68(2)(c)(iii) 68(2)(c)(iv)
68(2)(c)(v) 68(2)(c)(vi) 68(2)(d) 68(3) 69 70 71 71(1) 71(2) 72 72(1) 72(2) 72(2)(a) 72(2)(b) 72(3) 73 73(1)
73(2) 73(3) 73(4) 73(5) 73(6) 73(7) 73A 73A(1) 73A(1)(a) 73A(1)(b) 73A(1)(c) 73A(2) 73A(3) 73A(4) 73A(4)(a)
73A(4)(b) 73A(4)(c) 73A(5) 73A(6) 73A(7) 73A(7)(a) 73A(7)(b) 73A(8) 73A(8)(a) 73A(8)(b) 73A(9) 73A(9A) 73A(10)
73B 73B(1) 73B(2) 73B(2)(a) 73B(2)(b) 73B(3) 73B(3)(a) 73B(3)(b) 73B(4) 73B(4)(a) 73B(4)(b) 73B(5) 73B(6) 73C
73C(1) 73C(2) 73C(2)(a) 73C(2)(b) 73C(3) 73C(3)(a) 73C(3)(b) 73C(4) 73C(4)(a) 73C(4)(b) 73C(5) 73C(5)(a)
73C(5)(b) 73C(6) 73C(7) 73D 73D(1) 73D(2) 73D(2)(a) 73D(2)(b) 73D(3) 73D(3)(a) 73D(3)(b) 73D(4) 73D(4)(a)
73D(4)(b) 73D(5) 73D(5)(a) 73D(5)(b) 73D(6) 73D(7) 74 74(1) 74(1)(a) 74(1)(b) 74(2) 74(2A) 74(3) 74(4) 74(5)
75 75(1) 75(1)(a) 75(1)(a)(i) 75(1)(a)(ii) 75(1)(b) 75(2) 75(2)(a) 75(2)(b) 76 77 78 78(1) 78(1)(a) 78(1)(b)
78(2) 78(3) 78(4) 78(5) 78(6) 79 79(1) 79(2) 79(3) 79(4) 79(4)(a) 79(4)(b) 80 80(1) 80(2) 80(2)(a) 80(2)(b)
80(2)(c) 80(2)(d) 80(2)(e) 80(2)(ea) 80(2)(f) 80(2)(g) 80(2)(g)(i) 80(2)(g)(ii) 80(2)(g)(iii) 80(2)(h)
80(2)(i) 80(2)(j) 80(2)(k) 80(2)(l) 80(2)(m) 80(2)(n) 80(2)(o) 80(2)(p) 80(2)(q) 80(2A) 80(2A)(a) 80(2A)(b)
80(2A)(c) 80(2A)(d) 80(2A)(e) 80(2A)(f) 80(2A)(g) 80(2A)(h) 80(2A)(i) 80(2A)(j) 80(2A)(k) 80(3) 80(3)(a)
80(3)(b) 80(3)(c) 80(3)(d) 80(3)(e) 80(3)(f) 80(4) 80(5) 80(6) 81 81(a) 81(b) 81(c) 82 82(1) 82(1)(a) 82(1)(b)
82(2) 82(3) 82(3)(a) 82(3)(b) 83 83(1) 83(1A) 83(2) Part1 Part2 Part3 Part3Div1 Part3Div2 Part3Div3 Part3Div4
Part3Div5 Part3Div6 Part3Div7 Part3Div8 Part3Div9 Part4 Part4Div1 Part4Div2 Part4Div3 Part5 Part5Div1
Part5Div2 Part5Div3 Part6 Part6Div1 Part6Div2 Part6Div3 Part6Div4 Part6Div5 Part7 Part7Div1 Part7Div2
Part7Div3 Part7Div4 Part7Div5 Part7Div6 Part7Div7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10(3) 12 18E 21(2B) 28B 9 Sch4:1(a) Sch4:1(c) Sch4:1(d) Sch4:1(e) Sch4:1(f) Sch4:1(g) Sch4:3"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SupremeCourtOfJudicatureAct
