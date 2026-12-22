import Law
/-! Homes for the Aged Act 1988. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.HomesForTheAgedAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (20 files). -/
def source : String := "38a284c99a75b8ecc1f72b6045b2036b6ef55514467eabf47bc2a9775b3b1947"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 3 3(1) 3(2) 4 4(1) 4(2) 4(3) 4(4) 5 5(a) 5(b) 5(c) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c)
6(1)(d) 6(1)(e) 6(1)(f) 6(1)(f)(i) 6(1)(f)(ii) 6(1)(f)(iii) 6(1)(f)(iv) 6(1)(g) 6(1)(h) 6(1)(i) 6(1)(j) 6(2) 7
8 8(1) 8(2) 9 9(1) 9(2) 10 11 11(1) 11(2) 11(3) 11(4) 12 13 13(1) 13(2) 14 14(1) 14(2) 15 15(1) 15(2) 16 16(1)
16(1)(a) 16(1)(b) 16(1)(c) 16(1)(d) 16(1)(e) 16(2) 16(2)(a) 16(2)(b) 17 18 19 19(1) 19(2) 20 20(1) 20(2)
20(2)(a) 20(2)(b) 20(2)(c) 20(2)(d) 20(2)(e) 20(2)(f) 20(2)(g) 20(2)(h) 20(2)(i) 20(2)(j) 20(2)(k) 20(2)(l)
20(2)(m) 20(3) 20(3)(a) 20(3)(b) 20(3)(c) 20(4)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.HomesForTheAgedAct
