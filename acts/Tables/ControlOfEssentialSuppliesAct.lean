import Law
/-! Control of Essential Supplies Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ControlOfEssentialSuppliesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (30 files). -/
def source : String := "991d6cd12adafb3bf38949a5153ccde91825a181a2ba3fef0db0e41d55d0c90a"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 4(3) 5 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 6(2)(e) 6(2)(f) 6(2)(g) 6(2)(h) 6(2)(i)
6(2)(j) 6(2)(k) 6(2)(l) 6(2)(m) 6(2)(n) 6(2)(o) 6(3) 6(3)(a) 6(3)(b) 7 7(1) 7(2) 7(3) 7(4) 7(5) 7(6) 8 8(1)
8(1)(a) 8(1)(a)(i) 8(1)(a)(ii) 8(1)(a)(iii) 8(1)(a)(iv) 8(1)(b) 8(1)(c) 8(1)(d) 8(2) 8(3) 8(4) 8(4)(a) 8(4)(b)
9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(3) 11 11(1) 11(1)(a) 11(1)(b) 11(2)
11(2)(a) 11(2)(b) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d) 12(2) 13 13(1) 13(2) 14 15 16 16(1)
16(1)(a) 16(1)(b) 16(1)(c) 16(2) 16(2)(a) 16(2)(b) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 18 18(1) 18(2) 19 19(a)
19(b) 19(c) 20 20(1) 20(2) 20(3) 20(4) 21 22 22(1) 22(2) 22(3) 22(3)(a) 22(3)(a)(i) 22(3)(a)(ii) 22(3)(b)
22(4) 22(4)(a) 22(4)(b) 22(5) 23 24 24(1) 24(2) 25 26 26(1) 26(1)(a) 26(1)(b) 26(2) 27 28 29 29(1) 29(2) 30
30(1) 30(2) 30(3) 30(4) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ControlOfEssentialSuppliesAct
