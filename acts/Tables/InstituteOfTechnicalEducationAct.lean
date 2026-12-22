import Law
/-! Institute of Technical Education Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InstituteOfTechnicalEducationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (42 files). -/
def source : String := "33a6f3f0bdc5cde38b100b2b3c839bb24a20ce79f56eeb89928088bffd891f03"

noncomputable def provisions : Table := table% "
1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(2) 4(3) 5 5(a) 5(b) 5(c) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f)
6(1)(g) 6(1)(h) 6(1)(i) 6(1)(j) 6(1)(k) 6(1)(l) 6(1)(m) 6(1)(n) 6(1)(o) 6(1)(p) 6(2) 6(2)(a) 6(2)(b) 7 7(1)
7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(3) 7(4) 7(5) 7(6) 7(7) 7(8) 8 9 9(a) 9(b) 9(c) 9(d) 9(e) 10 10(1) 10(2) 11
11(1) 11(2) 11(3) 11(4) 11(5) 11(6) 13 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 16 16(1) 16(2) 17 18 19 19(1) 19(2)
19(3) 19(4) 22 22(1) 22(2) 22(2)(a) 22(2)(b) 23 24 26 27 28 28A 29 30 35 35(1) 35(2) 36 36(1) 36(2) 37 38
38(1) 38(2) 39 39(1) 39(2) 39(2)(a) 39(2)(b) 39(2)(c) 39(3) 39(3)(a) 39(3)(b) 39(4) 39(5) 39(6) 39(6)(a)
39(6)(b) 39(6)(c) 40 41 42 43 44 44(1) 44(2) 44(2)(a) 44(2)(b) 44(2)(c) 45 45(1) 45(2) Part1 Part2 Part3 Part4
Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
12 20 21 25"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.InstituteOfTechnicalEducationAct
