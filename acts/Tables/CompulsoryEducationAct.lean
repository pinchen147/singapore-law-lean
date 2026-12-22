import Law
/-! Compulsory Education Act 2000. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CompulsoryEducationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (12 files). -/
def source : String := "07fce766729626980a3f946b276b6d9631c65291f03d4adeb740959e0f1bdf8a"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 3(3)(a) 3(3)(b) 4 4(1) 4(2) 5 5(1) 5(2) 5(3)
5(4) 5(5) 5(6) 5(6)(a) 5(6)(b) 5(6)(c) 5(6)(d) 5(7) 5(8) 5(9) 5(10) 5(11) 5(12) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c)
6(2) 6(2)(a) 6(2)(b) 6(2)(c) 6(2)(d) 6(2)(e) 6(3) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(2)(c) 7(2)(d) 8 9 10 10(a)
10(b) 11 12"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CompulsoryEducationAct
