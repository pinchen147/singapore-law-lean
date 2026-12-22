import Law
/-! Loans (International Banks) Act 1958. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LoansInternationalBanksAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "48098130126147392ba8e514d9481fae6d8c59970b18b309a403105fa2dbe102"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(2) 5 5(1) 5(2) 5(3) 5(4) 5(5) 6 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 8 9
9(1) 9(1)(a) 9(1)(b) 9(2) 9(3) 10 10(1) 10(2) 11 12 12(1) 12(2) 12(2)(a) 12(2)(b) 12(3) 12(4)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LoansInternationalBanksAct
