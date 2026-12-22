import Law
/-! Debtors Act 1934. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.DebtorsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (27 files). -/
def source : String := "26a9e4204f1ff702af0b0b9de15085cad8d30d4c88b25635798a997f4024507e"

noncomputable def provisions : Table := table% "
1 2 3 4 4(1) 4(2) 5 6 6(1) 6(2) 6(3) 6(4) 7 7(a) 7(b) 8 8(1) 8(2) 9 10 10(1) 10(2) 11 12 13 13(1) 13(1)(a)
13(1)(b) 13(1)(c) 13(2) 13(3) 14 14(1) 14(2) 15 15(1) 15(2) 15(2)(a) 15(2)(b) 16 17 17(1) 17(1)(a) 17(1)(b)
17(1)(c) 17(2) 17(3) 17(4) 18 19 20 21 21(1) 21(2) 22 23 23(1) 23(2) 24 24(1) 24(2) 24(3) 24(4) 24(5) 24(5)(a)
24(5)(b) 24(6) 24(6)(a) 24(6)(b) 24(7) 24(8) 24(9) 24(10) 24(11) 25 25(1) 25(2) 26 27 27(a) 27(b) 27(c) Part1
Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.DebtorsAct
