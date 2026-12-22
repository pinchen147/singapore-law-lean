import Law
/-! Health Promotion Board Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HealthPromotionBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (44 files). -/
def source : String := "7e6951c5368863266674275959297bbfeb19b0848aaf938e4c235df6fbfc99a0"

noncomputable def provisions : Table := table% "
Sch Sch:1 1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 5(1) 5(1)(a) 5(1)(b) 5(2) 6 7 7(1) 7(2) 7(3) 7(4)
7(5) 8 9 9(1) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(b)(i) 11(1)(b)(ii) 11(1)(b)(iii)
11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(f)(i) 11(1)(f)(ii) 11(1)(g) 11(1)(h) 11(1)(i) 11(1)(j) 11(2) 11(3)
12 12(a) 12(b) 12(c) 12(d) 12(e) 12(e)(i) 12(e)(ii) 12(f) 12(g) 12(h) 12(i) 12(j) 12(k) 12(l) 12(m) 12(n) 13
13(1) 13(2) 14 14(1) 14(2) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 16 16(1) 16(2) 18 19 19(1) 19(2) 19(3) 19(4)
20 20(a) 20(b) 20(c) 20(d) 20(e) 20(f) 20(g) 21 22 22A 23 24 25 30 30(1) 30(2) 30(3) 31 31(1) 31(2) 32 32(1)
32(2) 32(3) 32(4) 32(5) 33 34 35 35(1) 35(2) 35(3) 35(4) 36 38 38(1) 38(2) 39 39(1) 39(2) 40 40(1) 40(2) 41
41(a) 41(b) 42 Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 17 26 27 28 29 37"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.HealthPromotionBoardAct
