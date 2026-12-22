import Law
/-! Supply of Goods Act 1982. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SupplyOfGoodsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "115407a0dc2288df80cb80e84afec60b7e71758a526918b4508b49d8dea54540"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 1(2)(a) 1(2)(b) 1(2)(c) 1(2)(d) 1(3) 2 2(1) 2(2) 2(2)(a) 2(2)(b) 2(3) 2(4) 2(5) 2(5)(a) 2(5)(b)
2(5)(c) 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 4(2A) 4(3) 4(3)(a) 4(3)(b) 4(3)(c) 4(4) 4(4)(a) 4(4)(b) 4(5) 4(6)
4(7) 4(8) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(4) 5A 5A(1) 5A(1)(a) 5A(1)(b) 5A(2) 5A(3) 6 6(1) 6(2) 7 7(1)
7(2) 7(3) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(2) 9(2A) 9(3) 9(3)(a) 9(3)(b) 9(3)(c) 9(4) 9(4)(a) 9(4)(b) 9(5) 9(6)
9(7) 9(8) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(4) 10A 10A(1) 10A(1)(a) 10A(1)(b) 10A(2) 10A(3) 11
11(1) 11(2) 11(3) 18 18(1) 18(1)(a) 18(1)(b) 18(1)(c) 18(2) 18(3) 18(3)(a) 18(3)(b) 18(3)(c) 18(3)(d) 18(3)(e)
18(4) 18(5) 19 19(1) 19(2) Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
10(3) 17 5(3)"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.SupplyOfGoodsAct
