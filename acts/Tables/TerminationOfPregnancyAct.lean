import Law
/-! Termination of Pregnancy Act 1974. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TerminationOfPregnancyAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "03ebdcf4ecc82ef2306901589f3d2e5baf7f829b47b6c5c4f00f5ac027205fe6"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(4) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(b)(i) 4(1)(b)(ii) 4(2) 5 6 6(1)
6(2) 6(3) 7 7(1) 7(1)(a) 7(1)(b) 7(2) 8 10 10(a) 10(b) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(2)(d)
11(2)(e)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.TerminationOfPregnancyAct
