import Law
/-! Singapore Totalisator Board Act 1987. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SingaporeTotalisatorBoardAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (26 files). -/
def source : String := "d73fd6ec7681b192d435ddd6046bf1576df60e004188d2fe5982840c4924b46b"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 Sch:6 Sch:7 Sch:8 Sch:8(a) Sch:8(b) Sch:9 Sch:10 Sch:10(a) Sch:10(b) Sch:11
Sch:12 Sch:12(1) Sch:12(2) Sch:12(3) Sch:12(4) Sch:12(5) Sch:12(6) Sch:13 Sch:14 Sch:15 1 2 2(a) 2(b) 2(b)(i)
2(b)(ii) 2(b)(iii) 2(b)(iv) 2(b)(v) 3 3(a) 3(b) 3(c) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e) 4(1)(f)
4(1)(f)(i) 4(1)(f)(ii) 4(2) 4(3) 5 5(1) 5(1)(a) 5(1)(b) 5(1)(c) 5(2) 5(2)(a) 5(2)(b) 6 7 7(1) 7(1)(a) 7(1)(b)
7(2) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 9 9(1) 9(1)(a) 9(1)(b) 9(2) 9(2)(a) 9(2)(b) 10 10(1) 10(2) 10(3) 11 12 12(a)
12(b) 13 13(1) 13(1)(a) 13(1)(b) 13(1)(c) 13(2) 14 15 15(1) 15(1)(a) 15(1)(b) 15(2) 15(3) 16 17 17(1) 17(2)
17(3) 17(4) 17(4)(a) 17(4)(b) 17(5) 17(6) 17(6)(a) 17(6)(b) 17(7) 18 18(a) 18(b) 19 19(a) 19(b) 19(c) 19(d)
19(e) 20 21 21(a) 21(b) 21(c) 22 22(1) 22(1)(a) 22(1)(b) 22(2) 22(3) 23 24 24(1) 24(2) 24(2)(a) 24(2)(a)(i)
24(2)(a)(ii) 24(2)(a)(iii) 24(2)(b) 24(2)(c) 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(3) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SingaporeTotalisatorBoardAct
