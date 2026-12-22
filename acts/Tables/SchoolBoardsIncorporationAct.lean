import Law
/-! School Boards (Incorporation) Act 1990. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SchoolBoardsIncorporationAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "2b848fda256010401657e8700001c2cdfd8d7468e91edd0676ab4b880d1ff622"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 3 3(1) 3(2) 3(3) 3(4) 3(4)(a) 3(4)(b) 3(4)(c) 3(4)(d) 3(4)(e) 3(4)(f) 3(4)(g) 3(4)(h) 3(4)(i)
3(4)(ii) 3(4)(iii) 3(4)(iii)(i) 3(4)(j) 3(4)(k) 3(4)(l) 3(5) 3(6) 3(6)(a) 3(6)(b) 3(7) 4 5 5(1) 5(2) 5(2)(a)
5(2)(b) 5(2)(c) 5(2)(d) 5(2)(e) 5(2)(f) 5(2)(g) 5(3) 6 6(1) 6(2) 7 8 8(a) 8(b) 9 9(1) 9(2) 9(3) 10 10(1) 10(2)
10(3) 10(4) 11 11(1) 11(1)(a) 11(1)(b) 11(1)(c) 11(2) 11(2)(a) 11(2)(a)(i) 11(2)(a)(ii) 11(2)(a)(iii)
11(2)(a)(iv) 11(2)(b) 11(2)(c) 11(2)(d) 11(2)(e) 12 13 14 15 16 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SchoolBoardsIncorporationAct
