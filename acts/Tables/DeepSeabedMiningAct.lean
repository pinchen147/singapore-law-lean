import Law
/-! Deep Seabed Mining Act 2015. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DeepSeabedMiningAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "6d3b8c805ab22c2bf8e7935f1b69a14da6396c903ab8b5ea0d9c247ac9140eb9"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(2)(a) 4(2)(a)(i) 4(2)(a)(ii) 4(2)(b) 4(2)(b)(i) 4(2)(b)(ii) 5
5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(2)(a) 5(2)(a)(i) 5(2)(a)(ii) 5(2)(b) 5(2)(b)(i) 5(2)(b)(ii) 6 6(1)
6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 7 7(1) 7(2) 7(3) 7(3)(a) 7(3)(b) 7(3)(c) 7(3)(d) 8 8(a) 8(b) 9 9(1) 9(2)
9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(2) 10(2)(a) 10(2)(a)(i) 10(2)(a)(ii) 10(2)(b) 10(2)(c) 10(2)(d)
10(2)(e) 10(2)(f) 10(3) 10(4) 11 11(1) 11(2) 11(3) 11(4) 12 12(1) 12(1)(a) 12(1)(b) 12(2) 12(2)(a) 12(2)(b)
12(3) 12(4) 12(4)(a) 12(4)(b) 12(5) 12(5)(a) 12(5)(b) 12(6) 13 13(a) 13(b) 13(c) 13(d) 13(e) 14 14(1) 14(1)(a)
14(1)(b) 14(1)(c) 14(1)(d) 14(2) 15 15(1) 15(2) 15(3) 15(4) 15(5) 16 16(1) 16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d)
16(2) 16(2)(a) 16(2)(b) 16(3) 16(3)(a) 16(3)(b) 16(3)(c) 16(4) 16(4)(a) 16(4)(b) 16(4)(c) 16(5) 16(6) 16(7)
16(8) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 18 18(1) 18(2) 18(2)(a) 18(2)(b) 19 19(a) 19(b) 19(c) 19(d) 20 21 21(1)
21(1)(a) 21(1)(b) 21(2) 21(3) 21(3)(a) 21(3)(b) 21(4) 21(4)(a) 21(4)(b) 21(5) 21(5)(a) 21(5)(b) 22 23 24 24(1)
24(2) 24(2)(a) 24(2)(b) 24(2)(c) 24(2)(d) 24(2)(e) 24(2)(f) 24(2)(g) 24(2)(g)(i) 24(2)(g)(ii) 24(2)(h) 24(3)
25 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DeepSeabedMiningAct
