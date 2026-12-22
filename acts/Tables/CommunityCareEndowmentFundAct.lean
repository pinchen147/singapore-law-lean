import Law
/-! Community Care Endowment Fund Act 2005. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.CommunityCareEndowmentFundAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (19 files). -/
def source : String := "50d97216d4f22a7ac5b683cb1c0b0098f14a9be17b20a16a45f7ae4c979e4771"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:1(1) Sch:1(2) Sch:1(3) Sch:1(3)(a) Sch:1(3)(b) Sch:1(3)(c) Sch:1(3)(d) Sch:2 Sch:3 Sch:4 Sch:5 1
2 3 3(1) 3(1)(a) 3(1)(b) 3(1)(c) 3(2) 3(3) 4 5 5(1) 5(2) 5(3) 5(4) 5(5) 6 6(1) 6(1)(a) 6(1)(b) 6(1)(c) 6(1)(d)
6(2) 6(2)(a) 6(2)(b) 6(2)(c) 7 7(1) 7(2) 7(3) 8 9 10 10(1) 10(2) 11 12 12(1) 12(2) 12(3) 12(4) 12(4)(a)
12(4)(b) 12(4)(c) 12(4)(d) 12(5) 12(5)(a) 12(5)(b) 12(6) 13 13(1) 13(2) 14 15 15(a) 15(b) 16 16(1) 16(1)(a)
16(1)(b) 16(2) 16(3) 16(3)(a) 16(3)(b) 16(4) 16(4)(a) 16(4)(b) 16(5) 16(5)(a) 16(5)(b) 17 17(1) 17(2) 17(3) 18
18(a) 18(b) 18(c) 18(d) Part1 Part2 Part3 Part4"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.CommunityCareEndowmentFundAct
