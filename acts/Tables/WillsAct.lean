import Law
/-! Wills Act 1838. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.WillsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (28 files). -/
def source : String := "1c9ead40399b9553c2898bce190f772bc2a05f842ad1f3def62e5d14f07e1af3"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 4 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(b)(i) 5(2)(b)(ii) 5(2)(c)
5(2)(d) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 5(3)(d) 5(4) 5(5) 5(6) 5(7) 5(8) 5(8)(a) 5(8)(b) 5(9) 6 6(1) 6(2) 6(3)
6(3)(a) 6(3)(b) 6(3)(c) 6(3)(d) 6(3)(e) 6(4) 7 7(1) 7(2) 8 9 10 10(1) 10(2) 10(3) 10(4) 11 12 13 13(1) 13(2)
14 15 15(a) 15(b) 15(c) 15(d) 16 16(1) 16(2) 17 17(1) 17(2) 18 19 20 21 21(1) 21(2) 22 23 23(1) 23(2) 24 25 26
27 27(1) 27(2) 27(3) 27(4) 27(5) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 28(3) 28(3)(a) 28(3)(b) 28(4) 28(4)(a)
28(4)(b) 28(4)(c) 28(5) 28(6) 28(6)(a) 28(6)(b) 28(7) 28(7)(a) 28(7)(b) 28(7)(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.WillsAct
