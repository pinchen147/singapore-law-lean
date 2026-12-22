import Law
/-! Consumer Protection (Trade Descriptions and Safety Requirements) Act 1975. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ConsumerProtectionTradeDescriptionsAndSafetyRequirementsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (33 files). -/
def source : String := "4d01f3a527ba6de836358617f73eb5bd9fd03b055f475d11ef9bce488bf7f7a1"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 1 2 2(1) 2(1)(a) 2(1)(b) 2(1)(c) 2(1)(d) 2(1)(e) 2(1)(f) 2(1)(g) 2(1)(h) 2(1)(i) 2(1)(j)
2(1)(k) 2(2) 2(3) 2(4) 3 3(1) 3(2) 4 4(a) 4(b) 5 5(a) 5(a)(i) 5(a)(ii) 5(b) 6 6(1) 6(1)(a) 6(1)(a)(i)
6(1)(a)(ii) 6(1)(b) 6(1)(c) 6(2) 6(3) 7 7(1) 7(2) 7(2)(a) 7(2)(b) 7(3) 8 8(a) 8(b) 8(c) 8(d) 9 9(1) 9(2) 10
10(1) 10(2) 10(2)(a) 10(2)(b) 10(3) 11 11(1) 11(1)(a) 11(1)(b) 11(2) 11(3) 12 12(a) 12(b) 12(c) 12(d) 13 14
14(1) 14(2) 15 16 17 18 19 19(1) 19(1)(a) 19(1)(b) 19(2) 19(3) 20 20(a) 20(b) 21 22 22(a) 22(b) 23 23(1)
23(1)(a) 23(1)(b) 23(1)(c) 23(1)(d) 23(1)(e) 23(2) 23(3) 23(4) 23(4)(a) 23(4)(b) 24 24(1) 24(1)(a) 24(1)(b)
24(1)(c) 24(2) 25 25(a) 25(b) 26 26(1) 26(2) 26(3) 26(4) 26(5) 26(6) 26(7) 27 28 29 30 31 31(1) 31(2) 32 Part1
Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ConsumerProtectionTradeDescriptionsAndSafetyRequirementsAct
