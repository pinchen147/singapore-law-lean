import Law
/-! Parliamentary Pensions (Abolition) Act 2012. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ParliamentaryPensionsAbolitionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (7 files). -/
def source : String := "6c837c3dd98f78efc851c5ffb24c12f2ca0c3ef8328d0d0cd1450697112fea73"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:2(a) Sch:2(b) Sch:3 Sch:3(1) Sch:3(1)(a) Sch:3(1)(b) Sch:3(2) Sch:3(3) Sch:4 Sch:4(1)
Sch:4(2) Sch:4(3) Sch:4(4) Sch:5 1 1(1) 1(2) 2 2(a) 2(b) 2(c) 2(d) 2(e) 2(f) 2(g) 2(h) 3 3(a) 3(b) 4 4(1)
4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 4(3) 4(3)(a) 4(3)(b) 4(4) 5 5(1) 5(2) 6 6(1) 6(2) 6(2)(a) 6(2)(b) 6(3)
6(3)(a) 6(3)(b)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ParliamentaryPensionsAbolitionAct
