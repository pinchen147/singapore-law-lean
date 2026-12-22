import Law
/-! Choice of Court Agreements Act 2016. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ChoiceOfCourtAgreementsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "f638c4d457c5cfb3156cd32e010c028853c0d18e50ece21fb7e9bdee71d4629d"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(b)(i) 2(1)(b)(ii) 2(1)(a)(i) 2(1)(a)(ii) 2(1)(a)(iii) 2(2) 2(2)(a) 2(2)(b) 2(3)
2(4) 2(4)(a) 2(4)(b) 2(4)(c) 2(4)(d) 3 3(1) 3(1)(a) 3(1)(a)(i) 3(1)(a)(ii) 3(1)(b) 3(2) 3(2)(a) 3(2)(a)(i)
3(2)(a)(ii) 3(2)(b) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(2)(a) 4(2)(b) 5 5(a) 5(b) 6 6(a) 6(b) 6(c) 6(d) 7 8 9 9(1)
9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 9(2)(b)(i) 9(2)(b)(ii) 9(2)(b)(iii) 9(2)(b)(iv) 9(2)(b)(v) 9(2)(c)
9(2)(d) 9(2)(e) 9(2)(f) 9(2)(f)(i) 9(2)(f)(ii) 9(2)(f)(iii) 9(2)(f)(iv) 9(2)(g) 9(2)(h) 9(2)(i) 9(2)(j)
9(2)(k) 9(2)(l) 9(2)(m) 9(2)(n) 9(2)(o) 9(3) 9(4) 9(4)(a) 9(4)(a)(i) 9(4)(a)(ii) 9(4)(b) 9(4)(b)(i)
9(4)(b)(ii) 9(5) 9(6) 9(7) 9(8) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 11 11(1) 11(2) 11(3) 11(4) 11(4)(a) 11(4)(b)
11(5) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(1)(d) 12(1)(e) 12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3)
13(3)(a) 13(3)(b) 13(4) 14 14(a) 14(a)(i) 14(a)(ii) 14(b) 14(c) 15 15(1) 15(1)(a) 15(1)(b) 15(1)(c) 15(1)(d)
15(1)(e) 15(1)(f) 15(2) 15(2)(a) 15(2)(b) 15(3) 15(3)(a) 15(3)(b) 15(4) 15(4)(a) 15(4)(b) 15(4)(c) 16 16(1)
16(2) 17 17(1) 17(2) 17(3) 17(3)(a) 17(3)(b) 17(4) 17(5) 17(6) 18 18(a) 18(b) 19 19(a) 19(b) 20 20(1) 20(2)
20(2)(a) 20(2)(a)(i) 20(2)(a)(ii) 20(2)(b) 20(3) 20(4) 21 21(a) 21(b) 21(c) 22 22(1) 22(2) 22(2)(a) 22(2)(b)
22(2)(c) 22(3) 23 23(1) 23(2) 23(3) 24 24(1) 24(2) 24(3) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ChoiceOfCourtAgreementsAct
