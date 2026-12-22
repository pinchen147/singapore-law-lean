import Law
/-! Boundaries and Survey Maps Act 1998. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BoundariesAndSurveyMapsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "3d87aaebf284ead1e9a574c24a1c3d20488cbac7635ed1a6fa4a7dc6c297482a"

noncomputable def provisions : Table := table% "
1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(2) 3 3(1) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(b)(i)
4(1)(b)(ii) 4(1)(c) 4(1)(d) 4(1)(e) 4(2) 4(2)(a) 4(2)(b) 4(3) 5 5(1) 5(1)(a) 5(1)(a)(i) 5(1)(a)(ii)
5(1)(a)(iii) 5(1)(a)(iv) 5(1)(a)(v) 5(1)(b) 5(1)(c) 5(1)(c)(i) 5(1)(c)(ii) 5(1)(c)(iii) 5(2) 5(3) 6 6(1)
6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d) 6(2) 6(3) 7 7(a) 7(b) 7(c) 7(d) 7(e) 7(f) 8 9 9(1) 9(2) 9(2)(a) 9(2)(b) 10
10(1) 10(2) 10(2)(a) 10(2)(b) 10(3) 11 11(1) 11(2) 11(3) 12 12(1) 12(1)(a) 12(1)(b) 12(1)(c) 12(2) 12(3)
12(3)(a) 12(3)(b) 12(4) 13 13(1) 13(1)(a) 13(1)(b) 13(2) 14 14(1) 14(2) 14(3) 14(4) 14(5) 15 15(1) 15(2)
15(2)(a) 15(2)(b) 15(3) 15(3)(a) 15(3)(b) 15(3)(c) 15(4) 15(5) 15(6) 15(6)(a) 15(6)(b) 15(6)(c) 15(7) 16 16(1)
16(2) 16(3) 16(4) 16(5) 17 17(1) 17(2) 17(2)(a) 17(2)(b) 17(2)(c) 17(2)(d) 17(2)(e) 17(2)(f) 17(2)(f)(i)
17(2)(i) 17(2)(f)(ii) 17(2)(ii) 17(2)(f)(ii)(A) 17(2)(ii)(A) 17(2)(f)(ii)(B) 17(2)(ii)(B) 17(3) 17(4) 17(5)
17(6) 17(6)(a) 17(6)(b) 17(6)(c) 18 18(1) 18(2) 19 19(1) 19(2) 20 21 21(1) 21(2) 21(2)(a) 21(2)(b) 21(2)(c)
21(2)(c)(i) 21(2)(c)(ii) 21(2)(c)(iii) 21(2)(d) 21(2)(d)(i) 21(2)(d)(ii) 21(2)(d)(iii) 21(2)(d)(iv) 22 Part1
Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BoundariesAndSurveyMapsAct
