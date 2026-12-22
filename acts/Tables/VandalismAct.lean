import Law
/-! Vandalism Act 1966. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.VandalismAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "799df6ded3338cfbdc9f082419262a8c169ef72721224534e57a2a4dc72402bd"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(a)(i) 2(a)(ii) 2(a)(iii) 2(b) 3 3(a) 3(b) 4 4(1) 4(2) 5 6 7 8"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.VandalismAct
