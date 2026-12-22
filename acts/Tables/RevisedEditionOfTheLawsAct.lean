import Law
/-! Revised Edition of the Laws Act 1983. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.RevisedEditionOfTheLawsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "12e0756ae9469f1c6661622d4ab6b4cf8ccd23754b37bdd70a26de178f83035f"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(1)(a) 4(1)(a)(i) 4(1)(a)(ii)
4(1)(a)(iii) 4(1)(a)(iv) 4(1)(a)(v) 4(1)(a)(vi) 4(1)(a)(vii) 4(1)(a)(viii) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e)
4(1)(e)(i) 4(1)(e)(ii) 4(1)(e)(iii) 4(1)(f) 4(1)(g) 4(1)(h) 4(1)(i) 4(1)(j) 4(1)(j)(i) 4(1)(j)(ii)
4(1)(j)(iii) 4(1)(k) 4(1)(l) 4(1)(m) 4(1)(n) 4(1)(o) 4(1)(p) 4(1)(q) 4(1)(r) 4(1)(s) 4(2) 4(3) 5 5(1) 5(2) 6
6(1) 6(2) 6(2)(a) 6(2)(b) 7 7(1) 7(2) 7(3) 7(4) 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(2) 8(3) 8(4) 8(5) 9
9(1) 9(1)(a) 9(1)(a)(i) 9(1)(a)(ii) 9(1)(b) 9(2) 9(3) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(1)(d) 10(1)(e)
10(2) 10(3) 10(3)(a) 10(3)(b) 11 11(1) 11(2) 11(3) 11(4) 11A 11A(1) 11A(2) 11A(3) 11A(4) 12 13 14 15 15(1)
15(2) 15(2)(a) 15(2)(b) 15(3) 15(4) 16 16(1) 16(2) 17 17(1) 17(2) 17(3) 17(4) 17(5) 17(5)(a) 17(5)(b) 17(6)
17(7) 17(8) 17(8)(a) 17(8)(b) 18 18(1) 18(2) 18(3) 19 19(1) 19(2) 20 20(1) 20(2) 21 21(1) 21(2) 21(3) 22 23
23(1) 23(1)(a) 23(1)(b) 23(2) 24"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.RevisedEditionOfTheLawsAct
