import Law
/-! Inland Revenue Authority of Singapore Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InlandRevenueAuthorityOfSingaporeAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (36 files). -/
def source : String := "e8af34e453eb150203d25c8bb1a0493b2e5c8563b82a7ff3ef0c09913d64b2cc"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:1(3) Sch1:1(4) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:6 Sch1:7 Sch1:7(a)
Sch1:7(b) Sch1:8 Sch1:9 Sch1:9(a) Sch1:9(b) Sch1:10 Sch1:11 Sch1:11(1) Sch1:11(2) Sch1:11(3) Sch1:11(4)
Sch1:11(5) Sch1:12 Sch1:13 Sch1:14 Sch3 Sch3:1 Sch3:2 Sch3:3 Sch3:4 Sch3:5 Sch3:6 Sch3:7 Sch3:8 Sch3:9 Sch3:10
Sch4 Sch4:1 Sch4:2 Sch4:3 Sch4:4 Sch4:5 Sch4:6 1 2 3 3(a) 3(b) 3(c) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 5 5(1) 5(1)(a)
5(1)(b) 5(2) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(1)(e) 6(1)(f) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(2) 7(2)(a)
7(2)(b) 7(2)(c) 7(2)(d) 7(2)(e) 7(2)(f) 7(2)(g) 7(2)(h) 7(2)(i) 7(2)(j) 7A 8 8(1) 8(2) 9 9(1) 9(2) 9(2)(a)
9(2)(b) 9(3) 10 12 12(a) 12(b) 12(c) 12(d) 12(e) 12(f) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(2) 13A 13A(a)
13A(b) 14 15 15(1) 15(2) 16 17 18 18(1) 18(2) 19 19(1) 19(2) 20 20(1) 20(2) 20(3) 20(4) 20(5) 21 22 23 23(1)
23(2) 24 25 26 26(1) 26(2) 27 27(1) 27(2) 28 28(1) 28(2) 30 31 31(1) 31(2) 31(2)(a) 31(2)(b) 31(2)(c) Part1
Part2 Part3 Part4 Part5 Part6 Part7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
11 29 Sch2"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.InlandRevenueAuthorityOfSingaporeAct
