import Law
/-! Education Endowment and Savings Schemes Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EducationEndowmentAndSavingsSchemesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (36 files). -/
def source : String := "cd3ea796b56c9e701b6d032ece3b3eb96c346fe21be18d55c2e946eed025b727"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(3) Sch:1(3)(a) Sch:1(3)(b) Sch:1(3)(c) Sch:1(3)(d) Sch:2 Sch:3 Sch:4 Sch:5
Sch:6 Sch:7 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(a)(iii) 2(2) 3 3(1) 3(1)(a)
3(1)(b) 3(1)(c) 3(1)(d) 3(2) 3(3) 4 4(1) 4(2) 4(3) 4(4) 5 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(2) 7 7(1)
7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(4) 7(5) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2) 8(3) 8(3)(a)
8(3)(b) 8(3)(c) 8(3)(d) 8(4) 8(5) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(3)(a) 9(3)(b) 9(4) 9(4)(a) 9(4)(b)
9(4)(c) 9(5) 9(6) 9(7) 9(7)(a) 9(7)(b) 10 11 11(1) 11(2) 11(3) 11(4) 12 13 13(1) 13(2) 13(2)(a) 13(2)(b) 14
14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(2) 14(3) 14(4) 14(5) 14(5)(a) 14(5)(b) 14(6) 15 15(1) 15(2) 16 16(1)
16(1)(a) 16(1)(b) 16(2) 17 18 18(1) 18(1)(a) 18(1)(b) 18(2) 18(3) 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c) 19(1)(d)
19(1)(d)(i) 19(1)(d)(ii) 19(1)(e) 19(2) 19(2)(a) 19(2)(b) 19(3) 19(4) 19(5) 19(6) 20 20(a) 20(b) 21 21(1)
21(2) 21(3) 21(4) 21(4)(a) 21(4)(b) 21(5) 21(6) 21(6)(a) 21(6)(b) 21(7) 21(8) 21(9) 21(10) 21(10)(a) 21(10)(b)
22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(3) 22(3)(a) 22(3)(b) 22(4) 22(5) 23 23(1) 23(2) 23(3) 24 24(1) 24(2)
24(2)(a) 24(2)(b) 24(3) 24(4) 24(5) 24(6) 25 25(1) 25(2) 25(3) 25(4) 26 26(1) 26(2) 26(3) 27 27(1) 27(1)(a)
27(1)(b) 27(2) 27(3) 27(4) 28 28(1) 28(2) 29 30 30(1) 30(1)(a) 30(1)(b) 30(1)(b)(i) 30(1)(b)(ii) 30(2) 31
31(1) 31(1)(a) 31(1)(b) 31(2) 31(3) 31(4) 31(4)(a) 31(4)(b) 31(4)(c) 31(4)(d) 31(5) 31(6) 32 32(1) 32(2) 33 34
34(a) 34(b) 35 35(1) 35(2) 35(2)(a) 35(2)(b) 35(2)(c) 35(2)(d) 35(2)(e) 35(2)(f) 35(2)(g) 35(2)(h) 35(2)(i)
35(2)(j) 35(2)(k) Part1 Part2 Part3 Part3A Part3B Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.EducationEndowmentAndSavingsSchemesAct
