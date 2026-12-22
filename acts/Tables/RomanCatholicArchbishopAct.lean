import Law
/-! Roman Catholic Archbishop Act 1975. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RomanCatholicArchbishopAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "2a5c2836d7ce80a77037b80371ccba6a741ac952d4f4d19d1a496cd2d7432589"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(2) 2(3) 2(4) 3 4 4(1) 4(2) 5 6 7 7(1) 7(1)(a) 7(1)(b) 7(2) 7(3) 7(4)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RomanCatholicArchbishopAct
