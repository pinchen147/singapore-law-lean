import Law
/-! Status of Children (Assisted Reproduction Technology) Act 2013. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatusOfChildrenAssistedReproductionTechnologyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "f38489021f0a5a1f741039b7c82021141c533c6aa9c7a2c29c4055b96b30ab08"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(b)(i) 3(1)(b)(ii) 3(1)(b)(iii) 3(1)(b)(iv)
3(1)(b)(v) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(d) 3(4) 3(5) 3(6) 4 4(a) 4(b) 4(b)(i) 4(b)(ii) 5 5(a) 5(b) 6
7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(3)(a) 7(3)(b) 7(3)(c) 7(3)(d) 7(4) 7(4)(a) 7(4)(b) 7(4)(c)
7(5) 7(5)(a) 7(5)(b) 7(5)(c) 7(6) 7(6)(a) 7(6)(b) 7(6)(c) 7(6)(d) 7(6)(e) 7(7) 7(8) 8 8(1) 8(1)(a) 8(1)(b)
8(1)(c) 8(2) 8(2)(a) 8(2)(a)(i) 8(2)(a)(ii) 8(2)(b) 8(3) 8(3)(a) 8(3)(b) 8(3)(c) 8(4) 8(4)(a) 8(4)(b) 8(4)(c)
8(4)(d) 8(5) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c)
10(2)(d) 10(3) 10(4) 10(5) 10(6) 10(7) 10(7)(a) 10(7)(b) 10(7)(b)(i) 10(7)(b)(ii) 10(7)(b)(iii) 10(7)(b)(iv)
10(7)(b)(v) 10(7)(b)(vi) 10(7)(b)(vii) 10(7)(b)(viii) 10(7)(b)(ix) 10(7)(b)(x) 10(8) 10(9) 11 11(a) 11(b)
11(c) 12 13 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(2) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 15(4) Part1 Part2
Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatusOfChildrenAssistedReproductionTechnologyAct
