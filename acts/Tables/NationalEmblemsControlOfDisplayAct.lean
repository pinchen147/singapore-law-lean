import Law
/-! National Emblems (Control of Display) Act 1949. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalEmblemsControlOfDisplayAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (8 files). -/
def source : String := "ed9cc3005215e89f8d94caf6c9bfc91de146ce9421830244585910a821b286df"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 4 4(a) 4(a)(i) 4(a)(ii) 4(a)(iii) 4(b) 5 6 7 8 8(1) 8(1)(a) 8(1)(b) 8(1)(b)(i) 8(1)(i)
8(1)(b)(ii) 8(1)(ii) 8(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalEmblemsControlOfDisplayAct
