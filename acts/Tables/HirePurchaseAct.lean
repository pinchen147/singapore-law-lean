import Law
/-! Hire-Purchase Act 1969. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HirePurchaseAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (62 files). -/
def source : String := "6399116dc1bf2ba227becec626f2ce4adadec5c67694d40ace4dbe9d0b8f4b47"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:2(1) Sch1:2(1)(a) Sch1:2(1)(b) Sch1:2(1)(c) Sch1:2(2) Sch1:2(2)(a) Sch1:2(2)(b) Sch1:3
Sch2 Sch2:1 Sch2:1(a) Sch2:1(b) Sch2:5 Sch2:9 Sch2:10 Sch2:11 Sch2:12 Sch2:13 Sch2:14 Sch2:16 Sch2:17 Sch2:18
Sch2:20 Sch2:21 Sch2:22 Sch3 Sch3:(a) Sch3:(b) Sch3:(c) Sch3:(d) Sch3:(e) Sch4 Sch4:(a) Sch4:(b) Sch4:(c)
Sch4:(d) Sch5 Sch5:1 Sch5:1(a) Sch5:1(b) Sch5:2 Sch5:3 Sch5:4 Sch5:5 1 1(1) 1(2) 1(3) 1(4) 1(5) 2 2(1) 2(1)(a)
2(1)(b) 2(1)(b)(i) 2(1)(b)(ii) 2(1)(b)(iii) 2(2) 2(3) 2(4) 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(c)(i)
3(3)(c)(ii) 3(3)(c)(iii) 3(3)(c)(iv) 3(3)(c)(v) 3(3)(d) 3(3)(e) 3(3)(e)(i) 3(3)(e)(ii) 3(3)(e)(iii)
3(3)(e)(iv) 3(3)(e)(v) 3(3)(e)(vi) 3(3)(e)(vii) 3(3)(e)(viii) 3(3)(e)(ix) 3(3)(e)(x) 4 4(1) 4(1)(a) 4(1)(b)
4(2) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(b)(i) 6(1)(b)(ii) 6(2) 6(2)(a) 6(2)(b)
6(2)(b)(i) 6(2)(b)(ii) 6(2)(b)(iii) 6(3) 6A 6A(1) 6A(2) 6A(3) 6B 6B(1) 6B(2) 6B(3) 6B(4) 6B(4)(a) 6B(4)(b)
6B(4)(c) 6B(4)(d) 6B(4)(e) 6B(5) 6B(5)(a) 6B(5)(b) 6B(5)(c) 6B(6) 6B(6)(a) 6B(6)(b) 6B(7) 6B(8) 6B(9) 6C 6C(1)
6C(1)(a) 6C(1)(b) 6C(1)(c) 6C(2) 6D 6D(1) 6D(1)(a) 6D(1)(b) 6D(2) 6D(3) 6D(3)(a) 6D(3)(b) 6E 6F 6F(1) 6F(2)
6F(3) 6G 6G(a) 6G(b) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(3)(a) 7(3)(b) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2)
8(2)(a) 8(2)(b) 8(3) 8(3)(a) 8(3)(a)(i) 8(3)(a)(ii) 8(3)(a)(iii) 8(3)(b) 9 9(1) 9(2) 10 10(1) 10(2) 11 11(1)
11(2) 11(3) 11(4) 11(5) 11(5)(a) 11(5)(b) 11A 11A(1) 11A(2) 11A(2)(a) 11A(2)(b) 11A(2)(b)(i) 11A(2)(b)(ii)
11A(3) 11A(4) 12 12(1) 12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 14 14(1) 14(2) 14(3) 14(4) 14(4)(a) 14(4)(b)
14(5) 14(6) 14(6)(a) 14(6)(b) 15 15(1) 15(2) 15(3) 15(4) 15(4)(a) 15(4)(b) 15(5) 15(6) 15(7) 16 16(a) 16(b) 17
17(1) 17(1)(a) 17(1)(a)(i) 17(1)(a)(ii) 17(1)(b) 17(1)(b)(i) 17(1)(b)(ii) 17(2) 17(2)(a) 17(2)(b) 17(3)
17(3)(a) 17(3)(b) 17(3)(c) 17(3)(d) 17(3)(e) 17(4) 17(5) 17(5)(a) 17(5)(a)(i) 17(5)(a)(ii) 17(5)(b) 17(6)
17(7) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c) 18(2) 18(3) 18(3)(a) 18(3)(b) 19 20 20(1) 20(2) 20(3) 20(4) 20(5)
20(6) 20(7) 20(8) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(1)(d) 21(2) 21(2)(a) 21(2)(b) 21(2)(c) 21(2)(d) 21(3)
22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(3) 22(4) 23 23(1) 23(2) 24 25 26 26(1) 26(2) 26(3) 26(4) 27 27(1) 27(2) 28
28(a) 28(b) 28(c) 29 29(1) 29(2) 29(3) 29(4) 32 32(1) 32(2) 32(2)(a) 32(2)(b) 32(2)(c) 32(2)(d) 32(2)(e) 32(3)
32(3)(a) 32(3)(b) 32(3)(c) 32(4) 32(5) 32(5)(a) 32(5)(b) 32(6) 33 33(a) 33(b) 33(c) 33(d) 33(e) 33(f) 33(g) 34
34(a) 34(b) 35 35(a) 35(b) 36 36(1) 36(1)(a) 36(1)(b) 36(2) 36(2)(a) 36(2)(b) 37 37(a) 37(b) 37(c) 38 38(a)
38(b) 39 39(1) 39(1)(a) 39(1)(b) 39(1)(b)(i) 39(1)(i) 39(1)(b)(ii) 39(1)(ii) 39(2) 40 40(1) 40(2) 41 41(1)
41(2) 41(3) 42 43 44 44(1) 44(1)(a) 44(1)(b) 44(2) 44(3) 45 45(a) 45(b) 45(c) 46 47 47(1) 47(1)(a) 47(1)(b)
47(2) 47(2)(a) 47(2)(b) 47(2)(c) 47(2)(d) 47(2)(e) 47(3) 47(4) 48 49 49(1) 49(2) 49(2)(a) 49(2)(b) 49(2)(c)
Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
30 31"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.HirePurchaseAct
