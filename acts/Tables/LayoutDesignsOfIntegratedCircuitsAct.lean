import Law
/-! Layout-Designs of Integrated Circuits Act 1999. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LayoutDesignsOfIntegratedCircuitsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (31 files). -/
def source : String := "524db8d128db017c231bdd9574f5e03730733890adb0e980209a84a42f7296bd"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(b)(i) 2(1)(b)(ii) 2(2) 2(3) 2(4) 3 4 5 5(1)
5(1)(a) 5(1)(b) 5(2) 5(3) 5(4) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(3) 7 7(a) 7(b) 8 8(a) 8(b) 9 10 10(a)
10(b) 10(c) 10(d) 10(e) 10(f) 10(f)(i) 10(f)(ii) 10(g) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(2)(a)
11(2)(b) 11(2)(c) 11(3) 11(3)(a) 11(3)(b) 12 12(1) 12(2) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 13(3) 14 14(1)
14(1)(a) 14(1)(b) 14(2) 14(3) 14(4) 14(4)(a) 14(4)(b) 14(5) 14(6) 14(7) 15 15(a) 15(b) 16 16(1) 16(1)(a)
16(1)(b) 16(2) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(2) 17(3) 17(4) 17(5) 18 18(1) 18(2) 18(3) 18(4) 19 19(1)
19(2) 19(3) 20 20(1) 20(2) 20(3) 20(4) 21 21(1) 21(1)(a) 21(1)(b) 21(2) 21(3) 21(4) 21(5) 21(5)(a) 21(5)(b)
21(5)(c) 21(6) 22 23 23(1) 23(2) 23(3) 23(3)(a) 23(3)(b) 24 24(1) 24(1)(a) 24(1)(b) 24(1)(c) 24(1)(d) 24(1)(e)
24(2) 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(3) 26 26(a) 26(b) 26(c) 27 27(1) 27(2) 27(3) 28 28(1) 28(1)(a)
28(1)(b) 28(2) 29 30 31 31(1) 31(2) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LayoutDesignsOfIntegratedCircuitsAct
