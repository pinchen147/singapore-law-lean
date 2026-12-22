import Law
/-! Statistics Act 1973. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatisticsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (16 files). -/
def source : String := "1b32e084ed4c5993be5464884963057f0180953b071456449056b9592531d915"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11 Sch3 Sch3:1
Sch3:2 Sch3:2(1) Sch3:2(2) 1 2 3 3(1) 3(2) 3(3) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(2) 4(3) 4(4) 4(4)(a)
4(4)(b) 5 5(1) 5(2) 5(2)(a) 5(2)(b) 5(2)(c) 5(3) 5(3)(a) 5(3)(b) 5(3)(c) 5(4) 6 6(1) 6(1)(a) 6(1)(b)
6(1)(b)(i) 6(1)(b)(ii) 6(2) 6(2)(a) 6(2)(b) 6(3) 6(4) 6(4)(a) 6(4)(b) 6(5) 7 7(1) 7(2) 7(2)(a) 7(2)(b)
7(2)(b)(i) 7(2)(b)(ii) 7(2)(c) 7(2)(d) 7(2)(e) 7(3) 7(4) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 9 9(1) 9(1)(a) 9(1)(b)
9(1)(c) 9(2) 10 11 11(1) 11(1)(a) 11(1)(a)(i) 11(1)(a)(ii) 11(1)(a)(iii) 11(1)(a)(iv) 11(1)(b) 11(1)(b)(i)
11(1)(b)(ii) 11(1)(b)(iii) 11(1)(c) 11(1)(c)(i) 11(1)(c)(ii) 11(1)(c)(iii) 11(2) 11(3) 11(4) 12 12(1) 12(1)(a)
12(1)(b) 12(1)(c) 12(1)(d) 12(2) 13"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatisticsAct
