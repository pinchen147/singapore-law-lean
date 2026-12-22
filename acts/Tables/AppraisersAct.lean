import Law
/-! Appraisers Act 1906. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AppraisersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "7fdf2bc05bc93f5f0730464c53100c66853f373c4249610ea28b5512e1de6d05"

noncomputable def provisions : Table := table% "
Sch 1 2 4 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 7 7(1) 7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(3) 7(3)(a) 7(3)(b) 10 11 11(a)
11(b) 12 13"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
3 5 8 9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.AppraisersAct
