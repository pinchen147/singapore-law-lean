import Law
/-! Prevention of Corruption Act 1960. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.PreventionOfCorruptionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (44 files). -/
def source : String := "8651df6ef950c655092c0837f9465fb276f9b9c82ea7cbed8fb8fcf188a520bf"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 2(d) 2(e) 3 3(1) 3(2) 3(3) 3(4) 3(5) 4 4(1) 4(2) 4A 4A(1) 4A(2) 4A(2)(a) 4A(2)(b) 4A(2)(c)
4A(3) 4A(3)(a) 4A(3)(b) 4A(3)(c) 4A(3)(d) 4A(4) 4A(4)(a) 4A(4)(b) 4A(5) 4A(5)(a) 4A(5)(b) 4A(6) 4B 4B(1) 4B(2)
4B(3) 4C 4C(1) 4C(1)(a) 4C(1)(b) 4C(2) 4C(2)(a) 4C(2)(b) 4C(2)(c) 4D 4E 4E(1) 4E(2) 4E(3) 4E(4) 4E(4)(a)
4E(4)(b) 4E(5) 4E(5)(a) 4E(5)(b) 4E(6) 4E(7) 4E(8) 4E(9) 4E(10) 4F 4F(1) 4F(1)(a) 4F(1)(b) 4F(2) 4F(2)(a)
4F(2)(b) 4F(3) 5 5(a) 5(a)(i) 5(a)(ii) 5(b) 5(b)(i) 5(b)(ii) 6 6(a) 6(b) 6(c) 7 8 9 9(1) 9(2) 10 10(a) 10(b)
11 11(a) 11(b) 12 12(a) 12(a)(i) 12(a)(ii) 12(a)(iii) 12(b) 13 13(1) 13(2) 14 14(1) 14(2) 15 15(1) 15(2) 15(3)
15A 15A(1) 15A(2) 16 16(1) 16(2) 16(2)(a) 16(2)(b) 17 17(1) 17(1)(a) 17(1)(b) 17(1)(c) 17(2) 18 18(1) 18(2) 19
20 20(1) 20(2) 21 21(1) 21(1)(a) 21(1)(b) 21(1)(c) 21(1)(d) 21(1)(e) 21(1)(f) 21(2) 22 22(1) 22(1)(a) 22(1)(b)
22(2) 22(2)(a) 22(2)(b) 23 24 24(1) 24(2) 25 26 26(a) 26(b) 26(c) 26(d) 27 28 28(a) 28(b) 29 29(a) 29(b) 30 31
32 32(1) 32(2) 33 34 35 35(1) 35(2) 35(3) 36 36(1) 36(2) 36(3) 37 37(1) 37(2) Part1 Part2 Part3 Part4 Part5
Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.PreventionOfCorruptionAct
