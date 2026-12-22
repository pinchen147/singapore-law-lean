import Law
/-! Computer Misuse Act 1993. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ComputerMisuseAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "3f16b72557422c2749fb89b61d800fb530ca3dad899338192046649f348aa1ec"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(2) 2(2)(a) 2(2)(b) 2(2)(c) 2(2)(d) 2(3) 2(3)(a) 2(3)(b) 2(4) 2(5)
2(5)(a) 2(5)(b) 2(6) 2(7) 2(7)(a) 2(7)(b) 2(7)(c) 2(8) 2(8)(a) 2(8)(b) 2(9) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3)
3(3)(a) 3(3)(b) 3(3)(c) 4 4(1) 4(2) 4(3) 4(4) 4(4)(a) 4(4)(b) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(3)(a) 5(3)(b)
5(3)(c) 5(4) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(3)(c) 7 7(1) 7(1)(a)
7(1)(b) 7(1)(c) 7(1)(d) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(2) 8(2)(a) 8(2)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(2)
9(2)(a) 9(2)(b) 9(3) 9(3)(a) 9(3)(b) 9(4) 9(5) 9(5)(a) 9(5)(b) 9(6) 9(7) 9(7)(a) 9(7)(b) 10 10(1) 10(1)(a)
10(1)(a)(i) 10(1)(a)(ii) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(3) 10(3)(a) 10(3)(b) 11 11(1) 11(2) 11(2)(a)
11(2)(b) 11(2)(c) 11(2)(d) 11(3) 12 12(1) 12(2) 13 13(1) 13(2) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 13(4) 13(4)(a)
13(4)(b) 13(4)(c) 13(4)(d) 13(5) 13(5)(a) 13(5)(b) 13(6) 13(6)(a) 13(6)(b) 13(7) 14 14(1) 14(1)(a) 14(1)(b)
14(1)(c) 14(2) 14(2)(a) 14(2)(b) 14(3) 14(4) 15 16 16(1) 16(2) 17 17(1) 17(2) 17(3) 18 19 Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ComputerMisuseAct
