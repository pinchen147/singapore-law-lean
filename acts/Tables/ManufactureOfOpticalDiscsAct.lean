import Law
/-! Manufacture of Optical Discs Act 2004. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.ManufactureOfOpticalDiscsAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (32 files). -/
def source : String := "94921fe6c337df4ec85ee5658764f9514148af49d422c708d820afb0ce3e9a93"

noncomputable def provisions : Table := table% "
Sch Sch:1 Sch:2 Sch:3 Sch:4 Sch:5 1 2 3 3(1) 3(2) 3(3) 3(4) 4 4(1) 4(2) 4(3) 5 6 6(1) 6(2) 6(3) 7 7(1) 7(2)
7(2)(a) 7(2)(b) 7(2)(c) 7(3) 7(3)(a) 7(3)(a)(i) 7(3)(a)(ii) 7(3)(a)(iii) 7(3)(b) 8 9 9(1) 9(2) 9(2)(a) 9(2)(b)
10 10(1) 10(1)(a) 10(1)(b) 10(1)(c) 10(1)(d) 10(2) 10(2)(a) 10(2)(b) 10(3) 10(3)(a) 10(3)(b) 11 11(1) 11(2) 12
12(1) 12(2) 13 13(1) 13(2) 13(2)(a) 13(2)(b) 13(3) 13(4) 14 14(1) 14(2) 14(3) 15 15(1) 15(2) 15(3) 16 16(1)
16(2) 16(2)(a) 16(2)(b) 16(2)(c) 17 17(1) 17(2) 18 18(1) 18(2) 18(3) 19 19(1) 19(1)(a) 19(1)(b) 19(1)(c)
19(1)(d) 19(1)(e) 19(1)(f) 19(2) 19(3) 19(3)(a) 19(3)(b) 19(4) 19(4)(a) 19(4)(b) 20 20(1) 20(1)(a) 20(1)(b)
20(2) 20(2)(a) 20(2)(b) 20(3) 20(4) 21 21(1) 21(2) 22 22(a) 22(b) 23 23(1) 23(2) 23(2)(a) 23(2)(b) 23(2)(c)
23(3) 23(3)(a) 23(3)(b) 24 24(a) 24(b) 25 25(1) 25(1)(a) 25(1)(b) 25(2) 25(3) 25(3)(a) 25(3)(b) 25(4) 25(4)(a)
25(4)(b) 25(5) 25(5)(a) 25(5)(b) 25(6) 26 27 28 29 29(1) 29(2) 30 30(1) 30(2) 31 31(1) 31(2) 31(2)(a) 31(2)(b)
31(2)(c) 31(2)(d) 31(2)(e) 31(2)(f) 31(2)(g) 31(2)(h) Part1 Part2 Part3 Part4 Part5 Part6"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.ManufactureOfOpticalDiscsAct
