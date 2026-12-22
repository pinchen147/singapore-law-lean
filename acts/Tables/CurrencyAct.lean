import Law
/-! Currency Act 1967. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CurrencyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "d47ddb4de3d05ea0c11e4975e594ade6d9af3733893930a1bb6998d63de0d9e3"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 5 5(1) 5(2) 5(3) 5(4) 5(5) 5(5)(a) 5(5)(b) 5(6) 5(6)(a) 5(6)(b) 6 6(1) 6(2) 7 7(1) 7(2) 8 9
9(1) 9(2) 9(2)(a) 9(2)(b) 9(3) 10 11 11(1) 11(2) 12 13 13(1) 13(2) 13(3) 13(4) 13(5) 13(6) 13(6)(a) 13(6)(b)
13(7) 13(8) 13(9) 14 14(1) 14(1)(a) 14(1)(b) 14(2) 14(3) 15 15(1) 15(2) 15(3) 17 17(1) 17(2) 17(3) 17(4) 17(5)
18 18(1) 18(2) 19 19(1) 19(2) 19(3) 20 20(1) 20(1)(a) 20(1)(b) 20(2) 20(3) 20(4) 20(5) 21 22 22(1) 22(2) 23
23(1) 23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d) 23(2) 23(2)(a) 23(2)(b) 23(3) 23(3)(a) 23(3)(b) 23(4) 23(5) 23(5)(a)
23(5)(b) 24 25 25(a) 25(b) 26 28 29 29(1) 29(1)(a) 29(1)(b) 29(1)(c) 29(1)(d) 29(2) 29(3) 29(4) 29(5) Part1
Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
16 27"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.CurrencyAct
