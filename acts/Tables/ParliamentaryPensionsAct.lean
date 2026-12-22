import Law
/-! Parliamentary Pensions Act 1978. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ParliamentaryPensionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "505f822a7d074ecff7687e0115b7709b3203887c7538c654fefdc83e08e10503"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(c)(i) 2(1)(c)(ii) 2(2) 2(3) 2(4) 2A 2A(1) 2A(2) 2A(2)(a) 2A(2)(b) 2A(3)
3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(4) 3(5) 3(6) 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(4) 4(5) 4(6) 5 5(1) 5(1)(a)
5(1)(b) 5(1)(c) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(4)(a) 5(4)(b) 5(4)(c) 5(4)(d) 7 7(1) 7(1)(a) 7(1)(a)(i)
7(1)(a)(ii) 7(1)(b) 7(1)(b)(i) 7(1)(b)(ii) 7(1)(b)(iii) 7(1)(c) 7(1)(c)(i) 7(1)(c)(ii) 7(2) 7(2)(a) 7(2)(b)
7(3) 7(4) 7(5) 7(6) 7(7) 7(8) 7(9) 7(9)(a) 7(9)(b) 8 12 12(a) 12(b) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 14
15 15(1) 15(2) 15(3) 15(4) 15(5) 16 17 17(1) 17(2) 17(3) 17(4) 18 18(1) 18(1)(a) 18(1)(b) 18(2) 18(2)(a)
18(2)(b) 18(3) 18(4) Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10 11 6 9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ParliamentaryPensionsAct
