import Law
/-! Advance Medical Directive Act 1996. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.AdvanceMedicalDirectiveAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (22 files). -/
def source : String := "45a1449ff6e4b4c75a0d4c7aa88bd2451649068605d75030ee43c2ae0dca02a4"

noncomputable def provisions : Table := table% "
1 1(1) 1(2) 2 2(a) 2(b) 3 3(1) 3(2) 3(2)(a) 3(2)(b) 3(3) 3(3)(a) 3(3)(b) 3(3)(c) 3(3)(d) 3(3)(e) 4 4(a) 4(b)
4(c) 4(d) 5 5(1) 5(2) 5(3) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(2) 6(3) 6(3)(a) 6(3)(b) 6(3)(c) 6(4) 7 7(1)
7(1)(a) 7(1)(b) 7(1)(c) 7(2) 7(3) 7(4) 7(5) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(1)(a) 9(1)(b) 9(1)(c) 9(1)(d)
9(1)(e) 9(2) 9(3) 9(4) 9(4)(a) 9(4)(b) 9(5) 9(6) 9(7) 9(8) 9(9) 9(9)(a) 9(9)(b) 9(9)(c) 9(9)(d) 10 10(1) 10(2)
10(2)(a) 10(2)(b) 10(2)(c) 10(3) 10(3)(a) 10(3)(b) 10(3)(c) 10(4) 10(4)(a) 10(4)(b) 10(4)(c) 10(5) 10(6) 11 12
12(1) 12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 14 14(1) 14(1)(a) 14(1)(b) 14(1)(c) 14(2) 14(2)(a) 14(2)(b)
14(2)(c) 14(2)(d) 14(3) 14(4) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 15(2)(c) 15(3) 15(4) 16 16(1) 16(2) 17 17(1)
17(2) 18 18(1) 18(2) 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c) 19(1)(d) 19(2) 20 20(1) 20(2) 21 21(1) 21(2) 21(3) 22"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.AdvanceMedicalDirectiveAct
