import Law
/-! Treasury Deposit Receipts Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.TreasuryDepositReceiptsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "d6360877726b1c4c8acf8f91927e9684fd4a5e9dbaba74a8645bcea40f6c53ab"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 5 6 7 7(1) 7(2) 7(3) 7(4) 7(5) 8 8(1) 8(2) 9 10 11"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.TreasuryDepositReceiptsAct
