import Law
/-! Civil Service College Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CivilServiceCollegeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (44 files). -/
def source : String := "01df3ff42e7dc848ce38fafcdaf042c6af00e02249c3e8b44f0a9761d5a4aa29"

noncomputable def provisions : Table := table% "
1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(3) 6 7 7(1) 7(2)
7(3) 7(4) 7(5) 8 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 9(4) 9(5) 9(6) 9(7) 11 11(1) 11(2) 12 12(1) 12(1)(a)
12(1)(b) 12(1)(c) 12(2) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d) 13(1)(e) 13(1)(f) 13(1)(g) 13(1)(h)
13(1)(i) 13(2) 13(3) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(1)(d) 14(1)(e) 14(1)(f) 14(1)(g) 14(1)(h) 14(1)(i)
14(1)(j) 14(1)(k) 14(1)(l) 14(1)(m) 14(1)(n) 14(1)(o) 14(2) 14(3) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 16 18
19 20 20(a) 20(b) 20(c) 20(d) 20(e) 20(f) 20(g) 21 22 22(a) 22(b) 22(c) 22A 23 23(1) 23(2) 24 25 30 30(1)
30(2) 30(3) 31 31(1) 31(2) 31(3) 32 32(1) 32(2) 32(3) 32(4) 32(5) 33 34 36 38 38(1) 38(2) 38(2)(a) 38(2)(b) 39
39(1) 39(2) 40 40(1) 40(2) 41 41(1) 41(2) 42 43 Part1 Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 17 26 27 28 29 35 37"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.CivilServiceCollegeAct
