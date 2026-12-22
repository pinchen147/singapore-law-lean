import Law
/-! Public Service (Monthly Variable Component and Non-Pensionable Annual Allowance) Act 1988. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (4 files). -/
def source : String := "2c20a908ba341ef49361bfdcf9573fdbcf33516183177f1e5cf85db61417b58d"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(3) 3(3)(a) 3(3)(b) 4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PublicServiceMonthlyVariableComponentAndNonPensionableAnnualAllowanceAct
