import Law
/-! Prevention of Human Trafficking Act 2014. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PreventionOfHumanTraffickingAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "90f8a8e5c8251840f70a1386f8a21efaec7e2c991f3c2ea0b3523578ec3f4fce"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(2) 3(3) 3(3)(a) 3(3)(b)
3(4) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(e) 4(2)(f) 4(2)(g) 4(2)(h) 5 5(1)
5(1)(a) 5(1)(b) 5(1)(c) 5(1)(c)(i) 5(1)(c)(ii) 5(1)(c)(iii) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(2)
7(2)(a) 7(2)(b) 7(2)(c) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(1)(e) 8(1)(f) 8(1)(g) 8(1)(h) 8(1)(i) 8(2)
8(3) 8(3)(a) 8(3)(b) 8(3)(c) 8(4) 8(4)(a) 8(4)(b) 8(4)(c) 8(4)(d) 8(4)(e) 8(5) 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6)
10 10(1) 10(2) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d) 11(3) 12 12(1) 12(2) 12(2)(a) 12(2)(b) 13 14
15 16 16(1) 16(1)(a) 16(1)(b) 16(1)(b)(i) 16(1)(b)(ii) 16(2) 16(2)(a) 16(2)(b) 16(3) 17 18 18(1) 18(1)(a)
18(1)(b) 18(2) 18(2)(a) 18(2)(b) 18(2)(c) 18(3) 18(4) 18(5) 18(6) 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(2)(a)
19(2)(b) 19(3) 19(4) 20 20(a) 20(b) 21 21(1) 21(2) 21(3) 21(3)(a) 21(3)(b) 21(4) 22 23 23(1) 23(2) 24 Part1
Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PreventionOfHumanTraffickingAct
