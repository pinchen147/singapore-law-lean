import Law
/-! Silver Support Scheme Act 2015. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SilverSupportSchemeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "0658bcd13d25c9cc89272a514f137fbdb57e37f56f3cd7a4e75638a87ed0d362"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(4) 5 5(1) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(6) 5(6)(a)
5(6)(b) 5(6)(c) 5(7) 5(8) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 7 7(1) 7(2) 8
8(1) 8(1)(a) 8(1)(b) 8(2) 8(2)(a) 8(2)(b) 8(3) 8(3)(a) 8(3)(b) 8(4) 8(4)(a) 8(4)(b) 8(4)(c) 8(5) 8(6) 8(7)
8(7)(a) 8(7)(b) 8(7)(c) 8(7)(d) 8(7)(e) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(3)(a) 9(3)(b) 9(3)(b)(i)
9(3)(b)(ii) 9(4) 9(5) 9(6) 9(7) 10 10(1) 10(1)(a) 10(1)(a)(i) 10(1)(a)(ii) 10(1)(b) 10(2) 10(2)(a) 10(2)(b)
10(3) 10(3)(a) 10(3)(b) 11 11(1) 11(1)(a) 11(1)(a)(i) 11(1)(a)(ii) 11(1)(b) 11(2) 12 12(a) 12(b) 13 13(a)
13(b) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(b)(i) 14(1)(b)(ii) 14(1)(c) 14(2) 14(2)(a) 14(2)(b) 14(3) 14(4) 15 16
16(1) 16(1)(a) 16(1)(b) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(4)(a) 16(4)(b) 16(5) 16(5)(a) 16(5)(b) 17 17(1)
17(1)(a) 17(1)(b) 17(2) 17(3) 18 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c) 19(1)(d) 19(1)(e) 19(1)(f) 19(2) 19(3)
19(4) 20 20(1) 20(2) 20(2)(a) 20(2)(b) 20(2)(c) 20(2)(d) 20(2)(e) 20(2)(f) 20(2)(g) 20(2)(h) 20(2)(i) 20(3)
20(4) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SilverSupportSchemeAct
