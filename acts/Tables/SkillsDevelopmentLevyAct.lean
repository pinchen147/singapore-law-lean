import Law
/-! Skills Development Levy Act 1979. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SkillsDevelopmentLevyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "28d4bef09428703cfcc2517f2f9015c203a203f5f43b3e1968f92f06aed2c328"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:2 Sch1:3 Sch1:4 Sch1:4(1) Sch1:4(2) Sch1:5 Sch1:6 Sch1:6(1) Sch1:6(1)(a) Sch1:6(1)(b)
Sch1:6(1)(c) Sch1:6(1)(d) Sch1:6(2) Sch1:7 Sch1:8 Sch1:8(1) Sch1:8(2) Sch1:9 Sch1:9(1) Sch1:9(2) Sch1:9(3)
Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:6A Sch2:7 Sch2:8 Sch2:9 Sch2:10 1 2 2(a) 2(b) 3 3(1)
3(1)(a) 3(1)(b) 3(2) 3(3) 3(4) 4 4(a) 4(b) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 6 7
7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 8 8(1) 8(2) 9 9(1) 9(2) 9(3) 9(4) 10 11
11(1) 11(1)(a) 11(1)(b) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(3) 11(4) 11(5) 12 12(1) 12(2) 12(3) 13 13(1) 13(2)
14 14(a) 14(b) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(2)(d) 15(2)(e)
15(2)(e)(i) 15(2)(e)(ii) 15(2)(e)(iii) 15(2)(f) 15(3) 15(3)(a) 15(3)(b) 15(3)(c) 16 17 17(1) 17(2) 18 19 20 21
21(1) 21(2) 21(3) 21(4) 24 24(1) 24(2) 24(3) 24(3)(a) 24(3)(b) 24(4) 24(4)(a) 24(4)(b) 24(4)(c) 24(4)(d) 24(5)
25 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
22 23"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SkillsDevelopmentLevyAct
