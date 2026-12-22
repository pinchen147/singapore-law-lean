import Law
/-! Probation of Offenders Act 1951. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ProbationOfOffendersAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (13 files). -/
def source : String := "46c89293d9d1897d346295b8f0c89d4a6def3e5fa7ab05b918a59fbac06c4886"

noncomputable def provisions : Table := table% "
1 2 3 3(1) 3(2) 3(3) 3(4) 4 5 5(1) 5(1)(a) 5(1)(b) 5(2) 5(3) 5(3)(a) 5(3)(b) 5(4) 5(5) 5(5)(a) 5(5)(b) 5(6)
5(7) 5(8) 5(9) 5(10) 5(11) 5(11)(a) 5(11)(b) 5(11)(c) 6 6(1) 6(1)(a) 6(1)(b) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(4)
6(4)(a) 6(4)(b) 6(4)(c) 6(5) 6(6) 6(7) 6(8) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 7(3)(a) 7(3)(b) 8 8(1) 8(1)(a)
8(1)(b) 8(2) 8(3) 8(4) 9 9(1) 9(2) 9(2)(a) 9(2)(b) 9(2)(c) 9(3) 9(4) 9(5) 9(6) 10 10(1) 10(2) 10(3) 10(4)
10(4)(a) 10(4)(b) 11 11(1) 11(2) 11(3) 11(3)(a) 11(3)(b) 12 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(1)(d)
13(1)(e) 13(1)(f) 13(1)(g) 13(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ProbationOfOffendersAct
