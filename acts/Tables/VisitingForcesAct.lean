import Law
/-! Visiting Forces Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.VisitingForcesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "5673a34c0d57686be9dd321f7b76b662cfa9435e9f358a9f3477bdf50b8ee6d0"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(2) 2(3) 2(4) 2(5) 3 3(1) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(3)
5 5(a) 5(b) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(3) 6(4) 6(5) 6(5)(a) 6(5)(b) 6(6) 7 7(1) 7(1)(a) 7(1)(a)(i)
7(1)(a)(ii) 7(1)(b) 7(2) 7(3) 7(4) 8 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(2)(a) 9(2)(b) 9(3) 9(4) 9(5)
9(5)(a) 9(5)(b) 10 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(3) 11(4) 11(5) 11(6) 12 12(1) 12(1)(a) 12(1)(b) 12(2)
12(2)(a) 12(2)(b) 12(3) 12(3)(a) 12(3)(b) 12(4) 12(4)(a) 12(4)(b) 12(5) 12(6) 13 13(1) 13(2) 14 14(1) 14(2)
14(2)(a) 14(2)(b) 14(2)(c) 14(3) 14(3)(a) 14(3)(b) 14(3)(c) 14(4) 14(5) 14(6) 15 15(1) 15(2) 15(3) 15(4) 16
16(a) 16(b) 17 17(1) 17(1)(a) 17(1)(b) 17(2) 17(3) 17(4) 17(4)(a) 17(4)(b) 17(5) 18 18(1) 18(1)(a) 18(1)(b)
18(2) 18(3) Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.VisitingForcesAct
