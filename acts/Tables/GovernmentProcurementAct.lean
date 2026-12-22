import Law
/-! Government Procurement Act 1997. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.GovernmentProcurementAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (26 files). -/
def source : String := "45e81d610e61ef202c0126612d95c1cc6c9bbc07f2cd6649f9ae2c19e78c9693"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 3 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(3)(c) 4(3)(d) 4(4) 4(4)(a) 4(4)(b) 4(4)(c) 4(4)(d)
4(5) 4(5)(a) 4(5)(a)(i) 4(5)(a)(ii) 4(5)(b) 4(5)(b)(i) 4(5)(b)(ii) 5 5(1) 5(2) 5(3) 6 6(1) 6(2) 6(2)(a)
6(2)(b) 6(2)(c) 6(2)(d) 6(2)(e) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 8 8(1) 8(2) 8(3) 8(4) 8(4)(a) 8(4)(b) 8(4)(c)
8(5) 8(6) 8(7) 8(8) 8(8)(a) 8(8)(b) 8(8)(c) 8(9) 9 9(1) 9(2) 9(3) 10 10(1) 10(2) 10(3) 10(3)(a) 10(3)(b) 10(4)
11 11(1) 11(2) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(2) 13 13(1) 13(2) 13(3) 13(4) 13(5) 14 14(a) 14(b) 14(c)
15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(2)(d) 15(2)(e) 15(2)(f) 15(2)(g) 15(3) 15(4) 16 16(1) 16(1)(a)
16(1)(b) 16(1)(c) 16(1)(d) 16(1)(e) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(5) 16(6) 16(7) 16(8) 17 17(1) 17(2)
18 18(1) 18(2) 18(3) 18(3)(a) 18(3)(b) 18(3)(c) 18(3)(d) 18(4) 18(5) 18(5)(a) 18(5)(b) 18(5)(c) 18(5)(d) 19
19(1) 19(2) 20 20(1) 20(2) 20(3) 21 21(1) 21(2) 22 22(1) 22(2) 22(2)(a) 22(2)(b) 22(2)(c) 22(2)(d) 22(2)(e)
22(2)(f) 22(2)(g) 22(2)(h) 22(3) 22(4) 22(5) 23 24 25 25(a) 25(b) 25(c) 25(d) 25(e) 26 26(1) 26(2) 26(2)(a)
26(2)(b) 26(2)(c) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.GovernmentProcurementAct
