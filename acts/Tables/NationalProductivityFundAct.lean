import Law
/-! National Productivity Fund Act 2010. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.NationalProductivityFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (32 files). -/
def source : String := "ad9c9cd3892578114b005f101514d62ecbfe0f7dd52399a8b225cfb28ebfb054"

noncomputable def provisions : Table := table% "
Sch1 Sch1:1 Sch1:1(1) Sch1:1(2) Sch1:1(3) Sch1:2 Sch1:3 Sch1:4 Sch1:5 Sch1:5(a) Sch1:5(b) Sch1:5(c) Sch1:5(d)
Sch1:5(e) Sch1:6 Sch1:7 Sch1:7(a) Sch1:7(b) Sch1:7(c) Sch1:8 Sch1:8(1) Sch1:8(2) Sch1:8(2)(a) Sch1:8(2)(b)
Sch1:8(3) Sch1:8(4) Sch1:9 Sch1:10 Sch1:10(1) Sch1:10(2) Sch1:10(3) Sch1:11 Sch1:11(1) Sch1:11(2) Sch1:11(3)
Sch1:11(4) Sch1:11(5) Sch1:11(6) Sch1:11(7) Sch1:11(8) Sch1:11(9) Sch1:11(10) Sch1:12 Sch1:13 Sch1:13(1)
Sch1:13(2) Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch2:11 Sch2:12 Sch2:13
Sch2:14 Sch2:15 Sch2:16 Sch2:17 Sch2:18 Sch2:19 Sch2:20 Sch3 Sch3:1 Sch3:2 Sch3:2(1) Sch3:2(1)(a) Sch3:2(1)(b)
Sch3:2(1)(b)(i) Sch3:2(1)(b)(ii) Sch3:2(2) Sch3:2(2)(a) Sch3:2(2)(b) Sch3:2(2)(c) Sch3:2(3) Sch3:3 Sch3:4
Sch3:5 Sch3:6 Sch3:7 Sch3:7(a) Sch3:7(b) Sch3:7(c) Sch3:7(d) Sch3:8 Sch3:8(1) Sch3:8(2) Sch3:9 Sch3:9(1)
Sch3:9(2) Sch3:9(3) Sch3:10 Sch3:10(a) Sch3:10(b) 1 2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(2) 4 4(1)
4(1)(a) 4(1)(b) 4(1)(c) 4(2) 5 6 7 7(a) 7(b) 7(c) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 10 10(1)
10(1)(a) 10(1)(b) 10(1)(c) 10(1)(d) 10(2) 10(3) 11 11(1) 11(2) 11(3) 11(4) 12 12(1) 12(2) 12(2)(a) 12(2)(b)
12(2)(c) 12(3) 12(4) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(2)(c) 13(2)(d) 14 14(1) 14(2) 14(2)(a) 14(2)(b) 14(3)
14(4) 15 15(1) 15(2) 16 17 17(1) 17(1)(a) 17(1)(b) 17(2) 18 18(1) 18(2) 19 19(1) 19(2) 19(3) 19(4) 20 20(a)
20(b) 21 22 22(1) 22(2) 22(3) 23 23(1) 23(2) 24 24(1) 24(1)(a) 24(1)(b) 24(2) 24(2)(a) 24(2)(b) 24(2)(c) 25 26
26(a) 26(b) 26(c) 27 27(1) 27(1)(a) 27(1)(b) 27(2) 27(3) 27(3)(a) 27(3)(b) 27(4) 27(5) 27(5)(a) 27(5)(b) 27(6)
27(6)(a) 27(6)(b) 27(7) 28 28(1) 28(1)(a) 28(1)(b) 28(2) 28(3) 28(4) 29 Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.NationalProductivityFundAct
