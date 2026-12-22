import Law
/-! Transboundary Haze Pollution Act 2014. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TransboundaryHazePollutionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "bd96385b4c06a3b0ce39b6cbb00c6ffd565c748c9676ca71c0e2cfa21b4bbf43"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(b)(i) 2(1)(b)(ii) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(3)(a)
2(3)(b) 2(3)(b)(i) 2(3)(b)(ii) 3 3(a) 3(b) 3(c) 3(c)(i) 3(i) 3(c)(ii) 3(ii) 4 5 5(1) 5(1)(a) 5(1)(a)(i)
5(1)(a)(ii) 5(1)(b) 5(2) 5(2)(a) 5(2)(b) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 5(3)(c)(i) 5(3)(c)(ii) 5(3)(d) 5(4)
5(4)(a) 5(4)(b) 5(5) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(3)(a) 6(3)(b) 6(3)(c) 6(4) 7 7(1)
7(1)(a) 7(1)(b) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(3) 7(3)(a) 7(3)(b) 7(4) 7(4)(a) 7(4)(b) 7(4)(c) 8 8(1) 8(1)(a)
8(1)(b) 8(1)(c) 8(2) 8(2)(a) 8(2)(b) 8(3) 8(3)(a) 8(3)(b) 8(4) 8(4)(a) 8(4)(b) 8(4)(c) 8(4)(d) 9 9(1) 9(1)(a)
9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(3)
10(3)(a) 10(3)(b) 10(3)(c) 10(3)(d) 10(3)(e) 10(4) 10(5) 10(6) 10(7) 10(7)(a) 10(7)(b) 10(8) 10(9) 10(10)
10(11) 10(11)(a) 10(11)(b) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(3) 11(3)(a) 11(3)(b) 11(3)(c) 11(3)(d)
11(4) 12 13 13(a) 13(b) 14 14(a) 14(b) 15 15(1) 15(1)(a) 15(1)(a)(i) 15(1)(a)(ii) 15(1)(a)(iii) 15(1)(a)(iv)
15(1)(a)(v) 15(1)(b) 15(1)(b)(i) 15(1)(b)(ii) 15(1)(b)(iii) 15(1)(c) 15(1)(c)(i) 15(1)(c)(ii) 15(1)(c)(iii)
15(2) 15(2)(a) 15(2)(b) 15(3) 16 16(1) 16(1)(a) 16(1)(b) 16(2) 17 17(1) 17(2) 17(3) 17(4) 17(5) 17(5)(a)
17(5)(b) 18 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(3) 20 20(1) 20(2) 21 21(1) 21(2) 22 23 24 24(1) 24(1)(a)
24(1)(b) 24(2) 24(2)(a) 24(2)(b) 24(3) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TransboundaryHazePollutionAct
