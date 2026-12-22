import Law
/-! Metrication Act 1970. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MetricationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (11 files). -/
def source : String := "e07655835bec72ac8a3cf314ca3a305f2b642c3ffe3443b9b9b7256c0b1f9f61"

noncomputable def provisions : Table := table% "
Sch1 Sch2 Sch3 Sch4 1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 4 4(1) 4(1)(a) 4(1)(b)
4(2) 5 5(a) 5(b) 6 7 7(1) 7(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MetricationAct
