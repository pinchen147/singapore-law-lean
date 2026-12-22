import Law
/-! State Lands Act 1920. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StateLandsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "30046e16d9f6487fa284a01ea98eb43e69831ee1236083216fedecf8d2ac9892"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 5 5(a) 5(b) 5(c) 6 6(1) 6(2) 6(3) 7 7(1) 7(2) 7(2)(a) 7(2)(b)
7(2)(c) 8 8(a) 8(b) 8(c) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(a)(i) 9(2)(a)(ii) 9(2)(b) 9(2)(c) 9(3)
9(3)(a) 9(3)(b) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(3) 10(3)(a) 10(3)(b) 10(4)
10(5) 10(6) 10(7) 10(7)(a) 10(7)(b) 11 11(1) 11(2) 11(3) 11(4) 11(4)(a) 11(4)(b) 11(4)(c) 11(5) 12 12(1)
12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b) 12(2)(c) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(2) 13(3) 14
14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(1)(d) 14(1)(e) 14(2) 14(2)(a) 14(2)(b) 15 15(1) 15(2) 16 16(1) 16(2) 16(3)
16(4) 16(5) 16(6) 16(7) 17 17(1) 17(2) 17(3) 18 18(1) 18(2) 18(3) 18(4) 19 19(1) 19(2) 20 20(1) 20(2) 20(3) 21
21(1) 21(2) 21(3) 21(4) 21(5) 21(5)(a) 21(5)(b) 21(6) 21(7) 22 22(1) 22(2) 23 23(a) 23(b) 24 25 26 27 27(1)
27(1)(a) 27(1)(b) 27(2) 27(3) 28 28(1) 28(2) 29 29(1) 29(2) 29(3) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StateLandsAct
