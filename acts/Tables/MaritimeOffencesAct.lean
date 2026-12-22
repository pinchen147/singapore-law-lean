import Law
/-! Maritime Offences Act 2003. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.MaritimeOffencesAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (15 files). -/
def source : String := "6f6afa3d672790adafe8ad5aadbb4227993afcbbd7311521b31dada021d49929"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(a)(i) 2(a)(ii) 2(a)(iii) 2(a)(iv) 2(b) 2(c) 2(d) 2(e) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(2)(c) 4 4(1)
4(1)(a) 4(1)(b) 4(1)(c) 4(2) 4(3) 4(3)(a) 4(3)(b) 4(4) 4(5) 4(5)(a) 4(5)(b) 4(5)(c) 5 5(1) 5(1)(a) 5(1)(b)
5(2) 5(3) 5(4) 5(4)(a) 5(4)(b) 5(5) 5(6) 5(6)(a) 5(6)(b) 5(6)(c) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b)
6(3) 6(4) 7 7(1) 7(2) 7(3) 7(3)(a) 7(3)(b) 7(3)(c) 7(3)(d) 7(4) 7(5) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(2)(c) 9
9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(2) 9(3) 9(3)(a) 9(3)(b) 9(4) 9(5) 9(5)(a) 9(5)(b) 9(5)(c) 10 10(1) 10(1)(a)
10(1)(b) 10(2) 10(3) 11 11(1) 11(2) 11(2)(a) 11(2)(b) 11(2)(c) 11(3) 11(4) 12 12(1) 12(2) 12(3) 12(4) 12(4)(a)
12(4)(b) 12(5) 12(5)(a) 12(5)(b) 12(6) 12(6)(a) 12(6)(b) 12(7) 12(8) 12(8)(a) 12(8)(b) 12(8)(b)(i)
12(8)(b)(ii) 12(9) 12(9)(a) 12(9)(a)(i) 12(9)(a)(ii) 12(9)(b) 13 13(1) 13(2) 14 14(1) 14(2) 14(2)(a) 14(2)(b)
14(2)(c) 14(2)(d) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(3) 15(3)(a) 15(3)(b) 15(4) 15(5) 15(5)(a) 15(5)(a)(i)
15(5)(a)(ii) 15(5)(b) 15(5)(b)(i) 15(5)(b)(ii)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.MaritimeOffencesAct
