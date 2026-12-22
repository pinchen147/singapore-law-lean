import Law
/-! Bills of Sale Act 1886. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.BillsOfSaleAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (24 files). -/
def source : String := "41c9cdf8f304bb2191615bcaa0b31d70f68d4ebd41259ecf8f3548e0bbd9c1bb"

noncomputable def provisions : Table := table% "
Sch1 Sch2 Sch2:1 Sch2:2 Sch2:3 Sch2:4 Sch2:5 Sch2:6 Sch2:7 Sch2:8 Sch2:9 Sch2:10 Sch3 1 2 2(1) 2(2) 2(3) 3
3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(1)(d) 3(1)(e) 3(1)(f) 3(2) 4 4(1) 4(1)(a) 4(1)(b) 4(2) 4(3) 4(4) 5 5(1) 5(2)
5(3) 5(3)(a) 5(3)(b) 6 6(a) 6(b) 6(c) 7 8 8(1) 8(1)(a) 8(1)(b) 8(1)(c) 8(1)(d) 8(1)(e) 8(2) 8(3) 9 9(1) 9(2)
9(3) 10 10(1) 10(2) 10(2)(a) 10(2)(b) 10(2)(c) 10(2)(d) 10(3) 10(4) 11 12 13 13(1) 13(2) 14 14(1) 14(2) 14(3)
15 15(1) 15(2) 16 16(1) 16(2) 17 17(1) 17(2) 17(2)(a) 17(2)(b) 18 18(1) 18(2) 19 19(1) 19(2) 20 21 21(1)
21(1)(a) 21(1)(b) 21(1)(c) 21(1)(d) 21(1)(e) 21(1)(f) 21(2)"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.BillsOfSaleAct
