import Law
/-! State Immunity Act 1979. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StateImmunityAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "849c07be9c4fbb41580bc49685279622a92d6177632428f674cade306f1d5a9b"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 1(2)(a) 1(2)(b) 1(3) 2 2(1) 2(2) 2(2)(a) 2(2)(b) 3 3(1) 3(2) 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4)
4(4)(a) 4(4)(b) 4(5) 4(6) 4(7) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 6 6(1) 6(2) 6(2)(a)
6(2)(b) 6(2)(c) 6(3) 6(4) 6(5) 7 7(a) 7(b) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(3) 8(4) 8(4)(a) 8(4)(b) 9 9(a) 9(b)
9(c) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 11 11(1) 11(2) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b) 12(3)
12(4) 12(4)(a) 12(4)(b) 12(5) 13 13(a) 13(b) 13(c) 14 14(1) 14(2) 14(3) 14(4) 14(5) 14(6) 14(7) 15 15(1) 15(2)
15(2)(a) 15(2)(b) 15(3) 15(4) 15(5) 16 16(1) 16(1)(a) 16(1)(b) 16(1)(c) 16(2) 16(2)(a) 16(2)(b) 16(3) 16(4)
16(5) 16(6) 17 17(a) 17(b) 18 18(a) 18(b) 19 19(1) 19(2) 19(2)(a) 19(2)(b) 19(2)(c) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StateImmunityAct
