import Law
/-! Land Revenue Collection Act 1940. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.LandRevenueCollectionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (34 files). -/
def source : String := "071a3ecac0dfd3366e735aa7b24ee93c0051ac876720d4771e36696d2c57250a"

noncomputable def provisions : Table := table% "
Sch1 Sch2 Sch3 Sch4 Sch5 Sch5:1 Sch5:2 Sch5:3 1 2 2(1) 2(1)(a) 2(1)(b) 2(2) 3 4 4(1) 4(2) 4(3) 4(4) 5 5(1)
5(2) 5(2)(a) 5(2)(b) 5(3) 6 6(1) 6(2) 6(3) 7 7(1) 7(2) 8 9 10 11 12 12(a) 12(b) 12(c) 12(d) 13 13(1) 13(2) 14
14(1) 14(2) 14(3) 14(4) 14(5) 15 16 16(1) 16(2) 16(3) 17 18 18(1) 18(2) 19 19(1) 19(2) 20 21 21(1) 21(2) 22
22(1) 22(2) 23 24 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(3) 25(3)(a) 25(3)(b) 26 26(1) 26(1)(a) 26(1)(b) 26(1)(c)
26(1)(d) 26(1)(e) 26(2) 26(3) 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(1)(d) 27(2) 27(3) 27A 27A(1) 27A(2) 28
Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.LandRevenueCollectionAct
