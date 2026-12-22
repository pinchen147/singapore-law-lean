import Law
/-! States of Malaya Customs Duties Collection Act 1958. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.StatesOfMalayaCustomsDutiesCollectionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (56 files). -/
def source : String := "e9fec7813d3ec531f7aedc2a403ab148b022492961310c23b2fa5c3b6dafe1f8"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 3 3(1) 3(2) 4 5 6 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 9 9(1) 9(2) 10 11 11(1) 11(1)(a)
11(1)(b) 11(2) 11(3) 11(4) 12 12(a) 12(b) 13 14 14(1) 14(1)(a) 14(1)(b) 14(2) 15 15(1) 15(2) 15(3) 15(4) 15(5)
16 16(1) 16(2) 16(3) 16(4) 16(5) 16(6) 17 17(1) 17(2) 18 19 19(1) 19(2) 20 20(a) 20(b) 20(c) 20(d) 21 22 22(1)
22(2) 22(3) 23 24 25 26 26(1) 26(2) 26(2)(a) 26(2)(b) 26(3) 26(4) 27 27(1) 27(1)(a) 27(1)(b) 27(1)(c) 27(2)
27(3) 28 28(1) 28(2) 28(3) 28(4) 28(5) 29 29(a) 29(b) 29(c) 30 31 32 33 34 35 35(1) 35(2) 35(3) 35(4) 35(5)
35(6) 36 36(a) 36(b) 36(c) 37 38 38(1) 38(2) 38(3) 39 40 40(1) 40(2) 40(3) 41 41(1) 41(2) 41(3) 41(4) 41(5) 42
43 43(1) 43(2) 43(3) 44 45 46 46(a) 46(b) 46(c) 46(c)(i) 46(c)(ii) 46(d) 47 47(a) 47(b) 47(c) 47(d) 47(e) 48
48(1) 48(1)(a) 48(1)(b) 48(1)(c) 48(2) 48(3) 49 50 51 51(1) 51(2) 52 53 54 55 56 56(a) 56(b) 56(c) 56(d) 56(e)
56(f) 56(g) 56(h) 56(i) 56(j) 56(k) 56(l) Part1 Part2 Part3 Part4 Part5 Part6 Part7 Part8 Part9 Part10"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.StatesOfMalayaCustomsDutiesCollectionAct
