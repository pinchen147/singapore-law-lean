import Law
/-! Judicial Proceedings (Regulation of Reports) Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.JudicialProceedingsRegulationOfReportsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (5 files). -/
def source : String := "8cd654d965cba36b59c2a38c11a29486c820f2d67237262b1257e15d9ed4ed7e"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(b)(i) 2(1)(b)(ii) 2(1)(b)(iii) 2(1)(b)(iv) 2(2) 3 4 5 5(a) 5(b) 5(c)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.JudicialProceedingsRegulationOfReportsAct
