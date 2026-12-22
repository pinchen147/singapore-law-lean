import Law
/-! Education Service Incentive Payment Act 2001. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.EducationServiceIncentivePaymentAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (18 files). -/
def source : String := "f639a232b2fe75561360b29f462af5de229d00b902727a91947c64b6ea3b95bb"

noncomputable def provisions : Table := table% "
1 2 2(a) 2(b) 2(c) 3 3(1) 3(1)(a) 3(1)(b) 3(2) 3(2)(a) 3(2)(b) 3(2)(b)(i) 3(2)(b)(ii) 3(3) 3(3)(a) 3(3)(b)
3(3)(c) 4 5 6 6(a) 6(b) 7 7(1) 7(2) 8 8(1) 8(1)(a) 8(1)(b) 8(2) 8(2)(a) 8(2)(b) 9 10 11 11(1) 11(1)(a)
11(1)(b) 11(1)(c) 11(2) 11(3) 12 12(a) 12(b) 12(c) 13 14 14(1) 14(2) 15 15(1) 15(2) 15(3) 15(4) 16 16(1) 16(2)
16(3) 16(4) 16(5) 16(6) 16(7) 16(7)(a) 16(7)(b) 16(7)(c) 16(7)(d) 16(8) 16(8)(a) 16(8)(b) 16(9) 16(10) 17
17(1) 17(2) 17(3) 17(4) 18 Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.EducationServiceIncentivePaymentAct
