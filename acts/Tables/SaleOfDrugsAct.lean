import Law
/-! Sale of Drugs Act 1914. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.SaleOfDrugsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (29 files). -/
def source : String := "d0108f0cbf7665b4c4f1463d2419a7d5527fe411792fd38053fa64e6c88dd5de"

noncomputable def provisions : Table := table% "
Sch 1 2 3 3(1) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(1)(c) 4(1)(d) 4(1)(e) 4(2) 4(3) 4(4) 4(5) 5 5(1) 5(2) 5(3) 5(4) 6
7 7(1) 7(2) 7(3) 7(4) 8 8(1) 8(2) 8(3) 8(4) 9 9(1) 9(2) 9(3) 9(4) 9(5) 10 10(1) 10(1)(a) 10(1)(b) 10(1)(c)
10(1)(d) 10(1)(e) 10(1)(f) 10(2) 10(3) 10(4) 11 12 13 13(1) 13(2) 14 15 15(a) 15(b) 15(c) 15(d) 15(e) 16 16(a)
16(b) 17 17(1) 17(2) 17(3) 18 18(1) 18(2) 18(3) 18(4) 19 20 20(1) 20(1)(a) 20(1)(b) 20(1)(c) 20(2) 20(3) 20(4)
20(5) 21 21(1) 21(2) 21(3) 22 23 23(1) 23(2) 24 24(1) 24(2) 25 25A 25A(1) 25A(2) 26 26(1) 26(1)(a) 26(1)(b)
26(1)(c) 26(1)(d) 26(1)(e) 26(1)(f) 26(1)(g) 26(1)(h) 26(1)(i) 26(1)(j) 26(1)(k) 26(2) 26(3) 26(4) 26(5) 27"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.SaleOfDrugsAct
