import Law
/-! Rubber Industry Act 1992. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RubberIndustryAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (28 files). -/
def source : String := "d7d194c22ab021b193025888f45270edf10678b9620e3df1f267655124376ba9"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(2) 4(3)
4(3)(a) 4(3)(b) 4(3)(c) 4(4) 4(5) 5 5(1) 5(2) 5(3) 6 6(1) 6(2) 6(3) 7 8 9 10 10(1) 10(2) 10(2)(a) 10(2)(b)
10(3) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(1)(d) 11(1)(e) 11(1)(f) 11(1)(g) 11(2) 11(3) 11(4) 12 12(1) 12(2)
12(3) 12(4) 12(5) 12(6) 12(7) 13 13(1) 13(2) 14 14(a) 14(b) 14(c) 14(d) 15 16 17 18 19 20 21 22 23 23(1) 23(2)
23(3) 23(4) 24 25 26 26(1) 26(1)(a) 26(1)(b) 26(1)(c) 26(1)(d) 26(1)(e) 26(1)(f) 26(1)(g) 26(1)(h) 26(1)(i)
26(1)(j) 26(1)(k) 26(1)(l) 26(1)(m) 26(1)(n) 26(1)(o) 26(1)(p) 26(2) 27 27(1) 27(2) 28"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RubberIndustryAct
