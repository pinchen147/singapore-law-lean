import Law
/-! Local Forces (Relief of Financial Hardship) Act 1953. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LocalForcesReliefOfFinancialHardshipAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "2748446925c8e0497bf9a7e7762d7655adf1851dacb6a30529573b00148392e9"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(2) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(2)(d)
5(2)(e) 5(2)(f) 5(3) 6 7"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LocalForcesReliefOfFinancialHardshipAct
