import Law
/-! Widows’ and Orphans’ Pension Act 1904. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.WidowsAndOrphansPensionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (47 files). -/
def source : String := "66316c31d0433f24132bd8a74bd613e5ced089c5ac502f636c31052143a60722"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(A) Sch1:1(B) Sch1:1(C) Sch1:1(2) Sch1:1(3) Sch2 1 2 2(a) 2(b) 2(b)(i) 2(b)(ii) 2(c) 2(d) 2A
3 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 5(1) 5(2) 6 6(1) 6(2) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(3) 7(4) 8 8(1)
8(1)(a) 8(1)(b) 8(1)(b)(i) 8(1)(b)(ii) 8(1)(b)(iii) 8(1)(c) 8(2) 8(3) 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 10
11 12 12(1) 12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 14 14(a) 14(b) 14(c) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c)
15(2) 15(2)(a) 15(2)(b) 15(3) 15(4) 15(4)(a) 15(4)(b) 15(5) 15(6) 15(7) 15(8) 15(8)(a) 15(8)(b) 16 16(1) 16(2)
16(3) 16(4) 17 18 19 20 20(1) 20(2) 20(3) 20(4) 20(5) 20(6) 20(7) 21 21(1) 21(2) 21(2)(a) 21(2)(b) 22 22(1)
22(2) 22(3) 22(4) 22(5) 23 23(1) 23(2) 24 24(1) 24(2) 24(3) 25 25(1) 25(1)(a) 25(1)(b) 25(1)(c) 25(2) 25(3) 26
27 27(1) 27(2) 28 29 30 31 32 33 33(a) 33(b) 34 34(a) 34(b) 35 36 37 38 39 39(1) 39(1)(a) 39(1)(b) 39(1)(c)
39(2) 39(3) 39(3)(a) 39(3)(b) 40 40(1) 40(2) 41 41(1) 41(2) 41(3) 42 43 44"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.WidowsAndOrphansPensionAct
