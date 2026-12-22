import Law
/-! Maritime Conventions Act 1911. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MaritimeConventionsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (10 files). -/
def source : String := "805b770b404aa9822097601c8b5743090012963054d75707555b82f141be6332"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 1(3) 1(4) 2 2(1) 2(2) 2(2)(a) 2(2)(b) 3 3(1) 3(2) 3(3) 5 6 6(1) 6(2) 8 8(1) 8(2) 8(3) 8(3)(a)
8(3)(b) 9 9(1) 9(2) 9(3) 9(4) 9(5) 10 Part1 Part2 Part3"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
4 7"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.MaritimeConventionsAct
