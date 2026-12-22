import Law
/-! Civil List and Gratuity Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CivilListAndGratuityAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "974d0241dd9edd491c7732a22688be087c3c8e08866f7d14061ad3ddb67ad305"

noncomputable def provisions : Table := table% "
Sch Sch:(a) Sch:(b) Sch:(c) 1 2 2(1) 2(2) 2(3) 2(4) 2(5) 3 4 4(a) 4(b) 5 5(1) 5(2) 5(3) 6 7 10 12 12(a)
12(a)(i) 12(a)(ii) 12(b) 13 Part1 Part2"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
11 8 9"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.CivilListAndGratuityAct
