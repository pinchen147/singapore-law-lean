import Law
/-! State Lands Encroachments Act 1883. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StateLandsEncroachmentsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "7059e355e287c2b708eaed7c8df4f60df5685d043ff2765ba863295e35511bae"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 4(3) 4(4) 4(5) 5 6 6(1) 6(2) 6(3) 6(4) 6(5) 6(6) 6(7) 6(8) 7 7(1) 7(1)(a)
7(1)(b) 7(1)(c) 7(2) 7(2)(a) 7(2)(b) 7(3) 7A 7A(1) 7A(1)(a) 7A(1)(b) 7A(1)(c) 7A(2) 8 8(1) 8(2) 8(3) 9 10
10(1) 10(2) 10(3) 11 11(1) 11(2) 11(3) 12 13 14 16 16(1) 16(2) 17 17(1) 17(2) 18 19 20"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

/-- Printed as deleted, repealed, omitted or spent. -/
noncomputable def deleted : Tree Nat := table% "
15"

theorem deleted_absent : ∀ k ∈ deleted, ¬ k ∈ provisions := absent sorted (by decide +kernel)

end Law.StateLandsEncroachmentsAct
