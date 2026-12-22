import Law
/-! Republic of Singapore Independence Act 1965. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RepublicOfSingaporeIndependenceAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (14 files). -/
def source : String := "d2f771855d77989e3d06b8165fde4ffeb0c31de31cee9ccbcbb89ca9e96d4a82"

noncomputable def provisions : Table := table% "
1 2 3 4 5 6 6(1) 6(2) 6(3) 6(4) 6(4)(a) 6(4)(b) 6(4)(c) 6(4)(d) 6(4)(e) 6(4)(f) 6(4)(f)(i) 6(4)(f)(ii)
6(4)(f)(iii) 6(4)(f)(iv) 6(4)(f)(v) 6(4)(g) 6(4)(h) 6(4)(i) 6(5) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 8 8(1) 8(1)(a)
8(1)(b) 8(1)(c) 8(2) 9 10 10(1) 10(2) 10(3) 11 12 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(2)(c) 13(2)(d) 13(2)(e)
13(2)(f) 13(2)(g) 13(2)(h) 13(2)(i) 13(3) 13(3)(a) 13(3)(b) 13(3)(c) 13(3)(d) 13(4) 13(5) 13(6) 13(7) 14"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RepublicOfSingaporeIndependenceAct
