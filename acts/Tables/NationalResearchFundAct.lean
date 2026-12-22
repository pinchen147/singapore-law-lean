import Law
/-! National Research Fund Act 2006. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalResearchFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "6aef4ee5b5cdcc384be23b061e7abe72d099f2139a4488f1d45ee97d96aa03a8"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(a)(i) 3(1)(a)(ii) 3(1)(b) 3(1)(b)(i) 3(1)(b)(ii) 3(1)(b)(iii) 3(1)(b)(iv) 3(1)(b)(v)
3(2) 3(2)(a) 3(2)(b) 3(2)(c) 3(2)(d) 3(2)(e) 3(2)(f) 3(2)(g) 3(2)(h) 3(2)(i) 3(2)(j) 3(2)(k) 4 4(1) 4(2)
4(2)(a) 4(2)(b) 4(2)(c) 4(2)(d) 4(2)(d)(i) 4(2)(d)(ii) 4(2)(d)(iii) 4(2)(e) 4(2)(f) 4(3) 4(4) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(1)(d) 5(2) 5(2)(a) 5(2)(b) 5(2)(b)(i) 5(2)(b)(ii) 5(2)(c) 5(2)(d) 5(2)(e) 5(3) 5(3)(a)
5(3)(b) 6 7 7(1) 7(2) 8 9 9(1) 9(2) 9(3) 9(3)(a) 9(3)(b) 9(3)(c) 9(3)(d) 9(3)(e) 9(3)(f) 9(3)(g) 9(3)(h) 9(4)
10 10(a) 10(b) 10(b)(i) 10(b)(ii) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 12 12(1) 12(2) 12(3) 12(4) 12(5)
12(6) 13 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(2) 14(3) 14(4) 15 15(a) 15(b) 16 16(1) 16(1)(a) 16(1)(b) 16(2)
16(3) 16(3)(a) 16(3)(b) 16(4) 16(4)(a) 16(4)(b) 16(5) 16(5)(a) 16(5)(b) 16(6) 17 17(1) 17(2) 18 Part1 Part2
Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalResearchFundAct
