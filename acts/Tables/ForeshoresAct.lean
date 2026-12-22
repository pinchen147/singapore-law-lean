import Law
/-! Foreshores Act 1920. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ForeshoresAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "83705c5a6bfc3a548e9beae23307ec85ccbafb7aa22a432dd2baf106094a13ce"

noncomputable def provisions : Table := table% "
1 2 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 5(1) 5(2) 6 7 7(1) 7(2) 7(3) 7(3)(a) 7(3)(b) 8 9 9(1) 9(2) 9(3) 9(4)
9(4)(a) 9(4)(b) 9(5) 10 10(1) 10(2) 11 11(1) 11(2) 11(3) 11(4) 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
3"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.ForeshoresAct
