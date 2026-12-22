import Law
/-! International Child Abduction Act 2010. 2020 Revised Edition. Every provision, in the order printed. -/
namespace Law.InternationalChildAbductionAct

/-- sha256 of the source: each provision file's name, a zero byte and its text, in name order (25 files). -/
def source : String := "ddc711cc1c4054de0673b2e39029316807cc9d96cd41ab7587f8887f0db96764"

noncomputable def provisions : Table := table% "
Sch Sch:ChapI Sch:Art1 Sch:Art1(a) Sch:Art1(b) Sch:Art3 Sch:Art3(a) Sch:Art3(b) Sch:Art4 Sch:Art5 Sch:Art5(a)
Sch:Art5(b) Sch:ChapII Sch:Art7 Sch:Art7(a) Sch:Art7(b) Sch:Art7(c) Sch:Art7(d) Sch:Art7(e) Sch:Art7(f)
Sch:Art7(g) Sch:Art7(h) Sch:Art7(i) Sch:ChapIII Sch:Art8 Sch:Art8(a) Sch:Art8(b) Sch:Art8(c) Sch:Art8(d)
Sch:Art8(e) Sch:Art8(f) Sch:Art8(g) Sch:Art9 Sch:Art10 Sch:Art12 Sch:Art13 Sch:Art13(a) Sch:Art13(b) Sch:Art14
Sch:Art15 Sch:Art17 Sch:Art18 Sch:Art19 Sch:Art20 Sch:ChapIV Sch:Art21 Sch:ChapV Sch:Art22 Sch:Art24 Sch:Art26
Sch:Art27 Sch:Art28 Sch:Art29 Sch:Art30 Sch:Art31 Sch:Art31(a) Sch:Art31(b) Sch:Art32 1 2 2(1) 2(1)(a) 2(1)(b)
2(2) 3 4 4(1) 4(2) 4(2)(a) 4(2)(b) 4(3) 5 6 6(1) 6(2) 6(3) 6(4) 6(4)(a) 6(4)(b) 6(5) 6(6) 7 7(1) 7(2) 7(3)
7(4) 8 8(1) 8(2) 8(2)(a) 8(2)(b) 8(3) 8(4) 8(5) 9 10 10(1) 10(2) 11 11(1) 11(2) 12 13 13(1) 13(2) 13(3) 13(4)
14 14(1) 14(2) 15 16 17 17(a) 17(b) 17(b)(i) 17(b)(ii) 18 18(a) 18(b) 19 20 21 22 22(1) 22(2) 22(3) 23 24
ChapI ChapII ChapIII ChapIV ChapV Part1 Part2 Part3 Part4 Part5"

theorem sorted : Sorted provisions := by unfold Sorted; decide +kernel

end Law.InternationalChildAbductionAct
